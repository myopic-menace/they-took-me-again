class_name NorthSide
extends RefCounted
## The North Side: Waffle, Syrup and Butter Street, between the buildings. They put their clocks forward in April of 1966, and they
## never put them back, so it's an hour later there than it is in the rest of town. There's a clock as tall as a house that says so.
## What isn't on the arrow is the hour: it's been lost since then, and it's lying about in four pieces of fifteen minutes.
##
## Extras.box("north"): q_nap, q_fame, q_meter, q_sign (the quarters he's got), back (the hour's back, and the clock's right),
## t_<who> (how far through what they say), n_<id> (times used).

const LOT := "Y4" # where the clock is
const QUARTERS := ["nap", "fame", "meter", "sign"]
const FAR := 34.0 # nobody's about when he's further off than this
const STEEL := Color("b8bec0")
const RED := Color("c8483a")
const CREAM := Color("f2ead2")
const INKY := Color("26222a")
const WOOD := Color("8a6844")
const BRASS := Color("d8ae4c")
const WHITE := Color("f4f0e6")
const LOOKS := {
	"Dudley": {"skin": "c89878", "hair": "e0dcd0", "hair_style": "tufts", "beard": "tache", "top": "4a5a7a", "legs": "3a3a44", "hat": "cap", "hat_c": "a83a30", "glasses": "4a4030", "belly": 0.4, "tall": 0.94},
	"Prue": {"skin": "e4b498", "hair": "d8a43c", "hair_style": "updo", "top": "d86a8a", "legs": "4a7a9a", "glasses": "e8e0d0", "tall": 0.96},
	"Howie": {"skin": "8a5c42", "hair": "3a302c", "hair_style": "short", "top": "8aa0b8", "pat": 16, "legs": "8aa0b8", "belly": 0.5, "jowl": 1.0, "tall": 1.02},
	"Winslow": {"skin": "e0b090", "hair": "dcd2c0", "hair_style": "tufts", "beard": "full", "top": "7a6a4a", "legs": "5a5248", "belly": 0.6, "jowl": 0.4, "tall": 1.0},
	"Eunice": {"skin": "b07a58", "hair": "5a2a44", "hair_style": "updo", "dress": "e8c04a", "jowl": 0.4, "tall": 0.95, "belly": 0.4},
}
const NAMES := {"Dudley": "a8bcf0", "Prue": "ffa0b8", "Howie": "b8d4f0", "Winslow": "d8c890", "Eunice": "ffe070"}
## The street, x, how far from the road's edge, which way he's facing, how he stands.
const STANDERS := {"Dudley": ["y", 197.6, -4.2, 0, "hips"], "Eunice": ["u", 214.0, 7.6, 0, "stand"], "Winslow": ["y", 270.0, 7.6, 90, "asleep"]}
## The street, from x, to x, how far from the road's edge, how fast.
const WALKERS := {"Prue": ["u", 128.0, 292.0, -0.55, 1.7], "Howie": ["w", 128.0, 234.0, -0.55, 0.8]}
const MEDALS := {"ah_hour": ["The Lost Hour", "I found an hour. A whole one. Most people can't find their keys.", "Find out what's the matter with the time on the North Side."]}
const FACTS := [
	"In 1752 they skipped eleven days. Went to bed on the second, got up on the fourteenth. I'd have asked for a refund.",
	"A day used to be twenty two hours long. They've been ADDING to it. And I'm still behind.",
	"There's a clock in England that's right twice a day, and it's the most reliable thing they've got.",
	["@Dudley", "They set the first clocks by the sun, Dudley. So who set the sun?"],
]
const HEARD := {
	"U1": ["You're late! ...Oh, you're from down there. Then you're early!"], "U3": ["We've had dinner! ...What do you mean, it's lunch?"],
	"U5": ["It's bedtime! ...It's ALWAYS nearly bedtime!"], "U7": ["Come back in an hour! ...No, one of YOUR hours!"],
	"U8": ["Is it four? ...Then it's five!", "Don't tell me what time it is! I'm enjoying myself!"], "U10": ["The ball game's over! ...It hasn't started? Then I've got a bet to make!"],
	"U11": ["I've got something in the oven! ...It's been done for an hour! ...It says so HERE!"], "U12": ["Happy New Year! ...Not yet? ...We always go first!"],
	"Y1": ["We don't want any! ...We'd have wanted some an hour ago!"], "Y2": ["Good evening! ...Is it? ...Honey, look out the window!"],
	"Y6": ["Hold on! I'm setting the clock on the oven! ...It's flashing twelve! ...It's ALWAYS twelve!"], "Y7": ["My show's just finished! ...It was wonderful! ...You'll like it!"],
	"Y9": ["Nobody's up! ...You didn't hear that!"], "Y10": ["Six doormats, one price! It was a very good SALE!", "Wipe your feet! ...On all of them!"],
	"Y12": ["If you're the plumber, you're an hour late! If you're not, you're EARLY!"], "Y13": ["We're the last house! It's even later in HERE!"],
	"W2": ["I've got a yard sale at nine! ...It's over! ...I bought it all back!"], "W3": ["Just a minute! ...Fifty nine more, and I'm all yours!"],
	"W5": ["Is that the paper? What happens?"], "W7": ["Don't wake the baby! ...He's thirty! He works NIGHTS!"],
	"W8": ["I called my sister in Ohio! It's TOMORROW there!"], "W9": ["Hello? ...Goodbye! ...It saves time!"],
	"W11": ["The bus went at ten! ...It's nine? ...Then who got on?"], "W12": ["We've got the clock face down! ...We don't want to KNOW!"], "W13": ["Did you bring the cake? ...It's not till Saturday? ...It's Saturday HERE!"],
}
const TALKS := {
	"Dudley": [
		[["Norb", "Your clock's wrong."], ["Dudley", "No, sir. It's an hour ahead."], ["Norb", "That's what wrong is."], ["Dudley", "Not up here."]],
		[["Dudley", "April, 1966. They said to set the clocks ahead. So I did."], ["Norb", "And in the fall?"], ["Dudley", "Nobody came by."]],
		[["Norb", "So if I stand here, it's an hour from now?"], ["Dudley", "That's right."], ["Norb", "What happens?"], ["Dudley", "You're still standing there. You're very happy about it."]],
		[["Dudley", "I can't put it back. We had an hour to put back, and somebody lost it."], ["Norb", "Where did you last have it?"], ["Dudley", "All over. That's the trouble. It came apart. There's a sign."]],
		[["Dudley", "I wind it every morning. It takes till lunch."], ["Norb", "Whose lunch?"], ["Dudley", "...That's a very good question."]],
		[["Dudley", "Look at that. It's later than you think."]]],
	"Dudley, after": [
		[["Dudley", "It's the same time as everybody else's. I keep checking. It keeps BEING it."]],
		[["Dudley", "I got up this morning, and I had a whole hour. I didn't know what to do with it."], ["Norb", "What did you do?"], ["Dudley", "I came out here and looked at the clock."]],
		[["Norb", "How do people like it?"], ["Dudley", "They were all early for church. They've never SEEN the start."]]],
	"Prue": [
		[["Prue", "Can't stop. I'm early."], ["Norb", "What for?"], ["Prue", "Thursday."]],
		[["Norb", "Why are you walking so fast?"], ["Prue", "If I slow down, I'm only on time."]],
		[["Prue", "I was born three weeks early. I've been trying to keep it up."]],
		[["Prue", "I saw you coming, so I've already said goodbye."], ["Norb", "I didn't hear it."], ["Prue", "You were late."]],
		[["Norb", "Have you ever been late for anything?"], ["Prue", "Once. I got there, and they were all so pleased to see me."], ["Norb", "..."], ["Prue", "...I don't know why I never did it again."]],
		[["Prue", "Merry Christmas! ...I like to get it out of the way."]]],
	"Prue, after": [
		[["Prue", "I'm still early. But now it's on purpose."]],
		[["Prue", "I was on time for something yesterday. I met the nicest people. They're there every week."]]],
	"Howie": [
		[["Howie", "It's all in the paper. It says there's going to be some weather."], ["Norb", "That's TODAY'S paper."], ["Howie", "I know. I got it an hour before you did."]],
		[["Norb", "What does it say about ME?"], ["Howie", "\"Man in hat asks question.\""], ["Norb", "It does not."], ["Howie", "Page nine. It's a slow day."]],
		[["Howie", "Don't get the ham."], ["Norb", "What ham? Where?"], ["Howie", "I've said too much."]],
		[["Norb", "Who wins the game?"], ["Howie", "I can't tell you that. It wouldn't be right."], ["Norb", "You don't know."], ["Howie", "It says \"see tomorrow's paper\"."]],
		[["Norb", "Why are you in your pajamas?"], ["Howie", "I got up. Then it was an hour later. I'd missed the part with the pants."]],
		[["Howie", "Your horoscope says you'll meet a man in pajamas. ...I read them all. I like to be useful."]]],
	"Howie, after": [
		[["Howie", "The paper's the same as everybody's now. I've had to start reading the articles."]],
		[["Howie", "It turns out there WAS a part with the pants. I had an hour. I still didn't care for it."]]],
	"Eunice": [
		[["Eunice", "You'll have heard of me."], ["Norb", "...Have I?"], ["Eunice", "I was on the radio in 1966. I guessed how many beans were in a jar."], ["Norb", "How many were there?"], ["Eunice", "Fewer."]],
		[["Eunice", "They told me I'd get fifteen minutes. I've still got them. I never knew where to put them down."]],
		[["Norb", "Can I have your autograph?"], ["Eunice", "It's in the cement. Watch your foot. That's the E."]],
		[["Eunice", "People still stop me on the street. Mostly it's Prue. She walks right into me."]]],
	"Eunice, after": [
		[["Eunice", "I gave it up, you know. The fame. I've got so much more time."], ["Norb", "You've got fifteen minutes less."], ["Eunice", "And look how well I'm spending them."]],
		[["Eunice", "Do I know you? ...Isn't it nice? That's how it used to feel for everybody else."]]],
}
const PASSING := {"Dudley": ["Tick. ...Go on. Tick.", "It's later than you think!", "Hear that? That's four seconds you'll never see again.", "I'm winding down. You go ahead."], "Prue": ["Early! Coming through!", "Good evening! Good NIGHT!", "Merry spring! I like to get ahead!", "I've done tomorrow! It was fine!"], "Howie": ["Well, well. So that's how it ends.", "Huh. Says here I trip on a...", "Oh, that's a nice bit. You'll like Thursday.", "Don't tell me. I'm only up to lunch."], "Eunice": ["No pictures, please!", "Yes. It's me.", "You may look. Everybody does.", "Not my left side, dear."]}
const SAYS := {
	"ah_dial": ["It's a sundial. Somebody's turned the whole thing around by an hour. With a car jack.", "It's got a little umbrella. \"CLOSED ON ACCOUNT OF CLOUD.\" It's sunny. It's just tired."],
	"ah_slow": ["\"SLOW CHILDREN.\" It's been up since 1966. They'll be in their fifties. They'll be nearly at the corner.", "Somebody's added \"AND GEORGE\". George is a grown man. He sounds like a very RELAXED one."],
	"ah_table": ["It's breakfast. It's all laid out. It's for tomorrow. Two eggs, two forks, and a card. \"DON'T LET IT GET COLD.\"", "I didn't touch it. That's somebody's future."],
	"ah_bird": ["It's a statue of a bird. \"THE EARLY BIRD. 1966.\" There's a much smaller statue, next to it. That's the worm. He looks furious.", "Somebody's left flowers. For the worm."],
	"ah_mail": ["It's a mailbox. \"TOMORROW'S MAIL.\" I put my ear on it. It's empty. ...So nobody writes to them tomorrow. That's a very sad thing to know.", "There's something in it now. It says \"OCCUPANT\". He's going to be thrilled."],
}

static var crew := {}
static var _due := []
static var _in: Place
static var _last := {}
static var _awake := false
static var _struck := -1
static var _look_again := 0.0


static func box() -> Dictionary: return Extras.box("north")
static func num(k: String) -> int: return int(box().get(k, 0))
static func put(k: String, v: int) -> void: box()[k] = v
static func edge(k: String) -> float: return float(Streets.ROWS[k][1])
static func found() -> int: return QUARTERS.reduce(func(n: int, k: String) -> int: return n + num("q_" + k), 0)
static func medal(id: String) -> bool: return id == "ah_hour" and num("back") > 0


static func left() -> Array:
	if not Streets.out(LOT): return []
	return [["The North Side", found() + num("back"), 5, "Look for a quarter of an hour. Then another one.", "Take a walk up to Waffle Street, and ask somebody the time."]]


# ================================================================ what's there

static func street(p: Place) -> void:
	if not Streets.out(LOT): return
	var at := Streets.corner(LOT)
	p.ground(at.x + 2, at.y + 3, 10, 11, Places.WALK, 14)
	for q: Array in [[1.0, 2.6, 4], [12.9, 3.0, 2]]: p.put("tree", at.x + q[0], at.y + q[1], 0, {"n": q[2], "s": 0.75})
	_lay(p, "ah_dial", "w", 206.0, 8.2, 1.4, "A sundial", 1.4)
	_lay(p, "ah_bird", "w", 322.0, 8.2, 1.6, "A statue of a bird", 1.5)
	_lay(p, "ah_mail", "w", 168.0, 7.0, 0.8, "A mailbox", 1.2)
	_lay(p, "ah_slow", "y", 334.0, 7.0, 1.0, "A sign", 1.3)
	_lay(p, "ah_table", "y", 226.0, 8.6, 2.0, "Breakfast", 1.6)
	_lay(p, "ah_meter", "w", 151.0, 6.9, 1.0, "A parking meter", 1.2, 2.0)
	_lay(p, "ah_nap", "y", 270.0, 7.6, 2.6, "A bench, with a man on it", 1.7, 1.6)
	_lay(p, "ah_stand", "u", 330.0, 8.0, 2.6, "A lemonade stand", 1.9, 1.6)
	_room(214.0, edge("u") + 7.6, 3.0, 2.0)
	p.put("ah_star", 214.0, edge("u") + 5.0, 0, {}, {"free": true})
	_clear_out(p)


static func _lay(p: Place, id: String, row: String, x: float, z: float, wide: float, name_: String, reach: float, deep := 1.2) -> void:
	_room(x, edge(row) + z, wide, deep)
	p.put(id, x, edge(row) + z, 0, {}, {"id": id, "name": name_, "reach": reach, "look": SAYS[id][0] if SAYS.has(id) else ""})


static func _room(x: float, z: float, wide: float, deep: float) -> void: Noodle._wanted.append([x, z, wide / 2, deep / 2])
static func _clear_out(p: Place) -> void: Noodle.clear_out(p, Rect2(120, edge("u"), 260, edge("w") + 18.0 - edge("u")))


static func people(p: Place) -> void:
	if p.key != "pudding" or not Streets.out(LOT): return
	var at := Streets.corner(LOT)
	if not p.has_meta("north"):
		var n := p.put("ah_clock", at.x + 7, at.y + 6, 45, {}, {})
		var hands := []
		for k: String in ["h", "m"]:
			var h := Kit.prop("ah_hand", {"k": k})
			h.position = Vector3(0, 9.4, 1.0 if k == "h" else 1.08)
			n.add_child(h)
			hands.append(h)
		p.set_meta("north", hands)
	_set_clock(p)
	Noodle._swap(p, "ah_lost", "sign", at.x + 4.0, at.y + 12.0, {"t": "LOST\nONE HOUR" if num("back") == 0 else "FOUND\nONE HOUR", "w": 2.2, "h": 0.9, "y": 0.7, "px": 0.3, "c": "3a5a7a"}, {"name": "A sign", "reach": 1.6})
	if not p.things.has("ah_key"): p.put("ah_key", at.x + 7, at.y + 10.6, 0, {}, {"id": "ah_key", "name": "The clock", "reach": 1.4})
	for who: String in crew.keys(): _drop(who)
	if p != _in: _awake = false
	_in = p
	_due.clear()
	if G.hero != "Norb" or G.special != "": return
	_due = STANDERS.keys() + WALKERS.keys()
	if _awake:
		while not _due.is_empty(): _bring(p, _due.pop_back())


static func _drop(who: String) -> void:
	if is_instance_valid(crew[who]): _last[who] = crew[who].position
	crew.erase(who)


## They go in early. It's later than it looks.
static func dark() -> bool:
	var h := fposmod(G.hour + (0.0 if num("back") else 1.0), 24.0)
	return h >= 21.0 or h < 6.0


static func _bring(p: Place, who: String) -> void:
	if dark() or who == "Winslow" and num("q_nap"): return
	var q: Person
	if WALKERS.has(who):
		var w: Array = WALKERS[who]
		var from: Vector3 = _last.get(who, Vector3(lerpf(w[1], w[2], 0.4), 0, edge(w[0]) + w[3]))
		q = p.person(who, from.x, from.z, 90)
		q.set_meta("to", 1.0)
		if who == "Howie":
			q.pose = "hold"
			var n := Kit.prop("ah_paper", {})
			n.position = Vector3(0, 1.0, 0.42)
			q.add_child(n)
	else:
		var s: Array = STANDERS[who]
		q = p.person(who, s[1], edge(s[0]) + s[2], s[3], s[4])
		if s[4] == "asleep": q.position.y = 0.47
	q.set_meta("said", 5.0)
	crew[who] = q


static func _set_clock(p: Place) -> void:
	var h := G.hour + (0.0 if num("back") else 1.0)
	var hands: Array = p.get_meta("north")
	hands[0].rotation.z = -fposmod(h, 12.0) / 12.0 * TAU
	hands[1].rotation.z = -fposmod(h, 1.0) * TAU


static func tick(g: Game, dt: float) -> void:
	if _in == null or g.place != _in: return
	var me := g.norb.position
	var near := me.x > 122.0 - FAR and me.z < edge("w") + FAR and me.z > edge("u") - FAR
	if near != _awake:
		_awake = near
		for q: Variant in crew.values():
			if is_instance_valid(q): q.process_mode = Node.PROCESS_MODE_INHERIT if near else Node.PROCESS_MODE_DISABLED
	if not near: return
	if not _due.is_empty():
		_bring(_in, _due.pop_back())
		return
	_look_again -= dt
	if _look_again <= 0.0:
		_look_again = 1.0
		_set_clock(_in)
		var h := int(floorf(G.hour))
		if _struck >= 0 and h != _struck and me.distance_to(Vector3(193, 0, -28)) < 40.0 and g.busy == 0: Sound.play("bell", -6.0)
		_struck = h
		for who: String in STANDERS.keys() + WALKERS.keys():
			var here := crew.has(who)
			var from: Vector3 = _last.get(who, Vector3(0, 0, 900))
			if here and not is_instance_valid(crew[who]): return
			if here and dark() and crew[who].position.distance_to(me) > 21.0:
				_drop(who)
				_in.drop(who)
			elif not here and not dark() and from.distance_to(me) > 21.0: _bring(_in, who)
	for who: String in crew: _stroll(g, who, crew[who], dt, me)


static func _stroll(g: Game, who: String, p: Variant, dt: float, me: Vector3) -> void:
	if not is_instance_valid(p) or who == "Winslow": return
	var far: float = p.position.distance_to(me)
	var said: float = maxf(0.0, p.get_meta("said") - dt)
	if far < 3.2 and said <= 0.0 and g.busy == 0 and not g.robot and g.guards.is_empty() and g.norb.talking <= 0.0:
		said = randf_range(16.0, 34.0)
		g.bark(Fresh.of(PASSING[who]), p)
	p.set_meta("said", said)
	if not WALKERS.has(who): return
	var w: Array = WALKERS[who]
	var to: float = p.get_meta("to")
	var ahead: float = (me.x - p.position.x) * to
	if g.busy > 0 and far < 3.0 or absf(me.z - p.position.z) < 0.6 and ahead > 0.0 and ahead < 1.0:
		p.speed = 0.0
		return
	var d := Vector3(to, 0, clampf((edge(w[0]) + w[3] + 0.2 * to - p.position.z) * 1.5, -0.8, 0.8)).normalized()
	p.position += d * w[4] * dt
	p.speed = w[4]
	p.set_meta("out", true)
	p.turn(atan2(d.x, d.z))
	if to > 0 and p.position.x > w[2] or to < 0 and p.position.x < w[1]: p.set_meta("to", -to)


# ================================================================ what he can do

static func verb(id: String) -> String:
	match id:
		"ah_lost", "ah_slow": return "Read the sign"
		"ah_key": return "Put the hour back" if found() == 4 and num("back") == 0 else "Look up"
		"ah_meter": return "Look at the meter" if num("q_meter") else "Turn the knob"
		"ah_nap": return "Sit down" if num("q_nap") else "Read the note"
		"ah_stand": return "Look at the lemonade" if num("q_sign") else "Read the sign"
	return ""


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id.begins_with("@"):
		if not crew.has(id.substr(1)): return false
		await _chat(g, id.substr(1))
		return true
	if not id.begins_with("ah_"): return false
	var n := num("n_" + id)
	put("n_" + id, n + 1)
	match id:
		"ah_lost":
			if num("back"): g.bark(["\"FOUND. ONE HOUR. THANK YOU TO WHOEVER IT WAS.\" It was ME. I've written it on. It's a small ME.", "Somebody's put, \"HAS ANYBODY SEEN MY UMBRELLA?\" I'm not made of time."][n % 2])
			elif n == 0: await g.talk([["Norb", "\"LOST. ONE HOUR. LAST SEEN APRIL 1966, AT ABOUT TWO IN THE MORNING.\""], ["Norb", "\"MAY BE IN QUARTERS. IF FOUND, BRING TO CLOCK.\""], ["Norb", "...I KNEW there was one missing. I've been saying it for years."]])
			else: g.bark("\"LOST. ONE HOUR. MAY BE IN QUARTERS.\" %s" % _tally())
		"ah_key": await _clock(g, n)
		"ah_nap": await _nap(g, n)
		"ah_meter": await _meter(g, n)
		"ah_stand": await _stand(g, n)
		_:
			if not SAYS.has(id): return false
			g.bark(SAYS[id][n % 2])
	return true


static func _tally() -> String:
	return ["Quarters. So that's four things that say FIFTEEN MINUTES.", "I've got fifteen minutes. That's three more to find.", "I've got half an hour. In my coat.", "I've got forty five minutes. There's ONE more, somewhere up here.", "I've got all of them. It goes to the clock."][found()]


static func _quarter(g: Game, k: String) -> void:
	put("q_" + k, 1)
	Sound.play("ding")
	g.ui.toast("Fifteen minutes", ["", "It's a quarter of an hour. There's three more somewhere.", "That's half an hour, in his coat.", "That's three quarters of an hour.", "That's a whole hour. It belongs in a clock."][found()], Color("a8bcf0"))
	G.save()


static func _nap(g: Game, n: int) -> void:
	if num("q_nap"):
		Sound.play("creak", -8.0)
		G.nerve = 0.0
		g.bark(["It's still warm. It's had fifty years of ONE man.", "I sat down for a minute. I counted. It was a minute."][n % 2])
		return
	await g.talk([["Norb", "\"DO NOT WAKE. JUST TAKING FIFTEEN MINUTES.\" It's dated 1966."], ["Norb", "Sir. SIR. I'm going to need those back."], ["Winslow", "...Mm? Is it time?"], ["Norb", "It's PAST time."], ["Winslow", "Oh, good. I was having a dream that I was asleep."], ["Winslow", "Here. I've hardly used them."]])
	_quarter(g, "nap")
	if crew.has("Winslow"):
		_drop("Winslow")
		g.place.drop("Winslow")


static func _meter(g: Game, n: int) -> void:
	if num("q_meter"):
		g.bark(["\"EXPIRED.\" There isn't a car. There isn't a road. It's a meter for a bush.", "The bush got a ticket. That's MY fault. I'll write to them."][n % 2])
		return
	await g.talk([["Norb", "It's a parking meter. On a lawn."], ["Norb", "There's fifteen minutes left on it. It's stuck. Somebody paid a nickel in 1966, and they never used it."]])
	Sound.play("clunk")
	await g.talk([["Norb", "...It came out in my hand. The whole fifteen minutes."], ["Norb", "I've left a nickel. I'm not a thief."]])
	_quarter(g, "meter")


static func _stand(g: Game, n: int) -> void:
	if num("q_sign"):
		g.bark(["There's a new sign. \"BACK.\" That's all it says. There's nobody here.", "The lemonade's from 1966. It's not yellow any more. It's more of a warning."][n % 2])
		return
	await g.talk([["Norb", "\"BACK IN FIFTEEN MINUTES.\" The sun's bleached it. The tape's gone to powder."]])
	g.lock()
	var i := await g.ask(["Take the sign down", "WAIT"])
	g.hush()
	g.loose()
	if i == 1:
		await g.talk([["Norb", "I'll wait."], ["Norb", "...They're not COMING, are they."]])
		return
	await g.talk([["Norb", "Nobody's coming back for these. I'll take them somewhere they're wanted."]])
	_quarter(g, "sign")


static func _fame(g: Game) -> void:
	await g.talk([["Eunice", "I had fifteen minutes of fame, you know. In 1966."], ["Norb", "Have you still got them?"], ["Eunice", "...They're in my purse."], ["Eunice", "They're heavier than you'd think. You have to keep your chin up the whole time."], ["Norb", "I could take them off your hands."], ["Eunice", "...Would you? I'd love to go to the store in my slippers."]])
	_quarter(g, "fame")


static func _clock(g: Game, n: int) -> void:
	if num("back"):
		g.bark(["It's {clock}. It's {clock} down THERE, too. I did that.", "It's right. It's the biggest thing I've ever been right about."][n % 2])
		return
	if found() < 4:
		g.bark(["It's the size of a house. And it's an hour fast. That's not a mistake. That's a different time zone.", "There's a slot in the leg. \"INSERT HOUR.\" %s" % _tally()][mini(n, 1)])
		return
	await g.talk([["Norb", "\"INSERT HOUR.\""], ["Norb", "Fifteen. Thirty. Forty five..."]])
	g.lock()
	var hands: Array = g.place.get_meta("north")
	g.cam(Vector3(193, 6.0, -28), 20.0)
	Sound.play("whir")
	var h: float = hands[0].rotation.z
	var m: float = hands[1].rotation.z
	put("back", 1)
	_look_again = 99.0
	var t := g.create_tween().set_parallel()
	var long := 0.1 if g.robot else 3.0
	t.tween_property(hands[0], "rotation:z", h + TAU / 12.0, long)
	t.tween_property(hands[1], "rotation:z", m + TAU, long)
	await t.finished
	_look_again = 1.0
	Sound.play("bell")
	await g.wait(0.8)
	await g.talk([["Norb", "...SIXTY."], ["Norb", "It's now now."]])
	g.cam_back()
	g.loose()
	Purse.earn(g, 60, "It came out of the slot, in dimes. A dollar for every minute. They've been saving up.")
	people(g.place)
	G.save()


static func _chat(g: Game, who: String) -> void:
	var p: Person = crew[who]
	p.speed = 0.0
	p.face_to(g.norb.position)
	G.nerve = maxf(0.0, G.nerve - 0.02 * Traits.people())
	if who == "Winslow": await _nap(g, 0)
	elif who == "Eunice" and num("q_fame") == 0 and num("t_Eunice") > 0: await _fame(g)
	else:
		var key := who + (", after" if num("back") or who == "Eunice" and num("q_fame") else "")
		var l: Array = TALKS[key]
		var n := num("t_" + key)
		put("t_" + key, n + 1)
		await g.talk(l[n] if n < l.size() else l[l.size() - 2 + (n - l.size()) % 2])
	if crew.has(who) and is_instance_valid(p):
		p.set_meta("said", 14.0)
		if STANDERS.has(who): p.turn(deg_to_rad(STANDERS[who][3]))


# ================================================================ what it looks like

static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("ah_"): return false
	m.size = v(0, 0, 0)
	match kind:
		"ah_clock": # as tall as a house, and then some
			m.size = v(3.4, 13.0, 3.4)
			for x: float in [-1.0, 1.0]:
				m.bar(v(x * 1.9, 0.1, 0), v(x * 1.35, 7.4, 0), 0.3, STEEL, 0, 0, 10, 0.24).ball(v(x * 1.9, 0.2, 0), v(0.55, 0.34, 0.55), INKY)
				m.at(v(x * 1.6, 12.0, 0), v(0, 0, -x * 32)).ball(v(0, 0.15, 0), v(1.1, 0.75, 1.1), BRASS, 0, 0.12, 8, 14).cyl(v(0, -0.5, 0), 0.12, 0.12, 0.6, STEEL).at()
			m.bar(v(0, 0.1, -1.3), v(0, 7.4, -0.5), 0.26, STEEL, 0, 0, 10)
			m.bar(v(0, 12.2, 0), v(0, 13.3, 0), 0.1, STEEL).ball(v(0, 13.35, 0), v(0.42, 0.26, 0.26), STEEL)
			m.at(v(0, 9.4, -0.85), v(90, 0, 0)).cyl(v(0, 0, 0), 3.05, 3.05, 1.6, RED, 0, 0.04, 30).at()
			m.at(v(0, 9.4, 0.72), v(90, 0, 0)).cyl(v(0, 0, 0), 2.72, 2.72, 0.1, CREAM, 0, 0.35, 30).at()
			for i in 12:
				var a := i * TAU / 12
				m.at(v(sin(a) * 2.3, 9.4 + cos(a) * 2.3, 0.85), v(0, 0, -rad_to_deg(a))).box(v(0, 0, 0), v(0.24 if i % 3 == 0 else 0.13, 0.62 if i % 3 == 0 else 0.4, 0.05), INKY).at()
			m.say(v(0, 8.3, 0.84), v(0, 0, 0), "NORTH SIDE", 0.36, RED)
		"ah_hand":
			var long := 1.35 if o.get("k", "h") == "h" else 2.05
			m.box(v(0, long / 2 - 0.2, 0), v(0.26 if long < 2 else 0.17, long + 0.4, 0.05), INKY).ball(v(0, 0, 0.02), v(0.2, 0.2, 0.06), RED)
		"ah_key":
			m.size = v(1.0, 1.0, 0.6)
			m.soft(v(0, 0.5, 0), v(0.9, 1.0, 0.5), 0.06, RED).box(v(0, 0.98, 0), v(1.0, 0.08, 0.6), STEEL)
			m.box(v(0, 0.55, 0.26), v(0.42, 0.09, 0.02), INKY).box(v(0, 0.78, 0.26), v(0.74, 0.2, 0.02), CREAM).say(v(0, 0.78, 0.275), v(0, 0, 0), "INSERT HOUR", 0.12, INKY)
		"ah_dial":
			m.size = v(0.8, 1.0, 0.8)
			m.cyl(v(0, 0, 0), 0.3, 0.2, 0.75, Color("b8b4a8"), 13).cyl(v(0, 0.75, 0), 0.48, 0.48, 0.08, Color("c8c4b8"), 13, 0, 16)
			m.at(v(0, 0.83, 0), v(0, 30, 0)).box(v(0, 0.1, 0), v(0.03, 0.2, 0.34), BRASS).at()
			m.bar(v(0.3, 0.8, -0.2), v(0.18, 1.5, -0.1), 0.015, WOOD).cyl(v(0.17, 1.42, -0.09), 0.5, 0.02, 0.22, Color("e87a9a"), 15, 0, 10)
			m.box(v(-0.7, 0.12, 0.2), v(0.4, 0.1, 0.16), STEEL).bar(v(-0.6, 0.14, 0.2), v(-0.2, 0.3, 0.2), 0.03, STEEL)
		"ah_bird":
			m.size = v(1.0, 1.2, 0.7)
			var c := Color("8a9c92")
			m.box(v(0, 0.25, 0), v(0.7, 0.5, 0.6), Color("b0aca0"), 13).ball(v(0, 0.78, 0), v(0.2, 0.2, 0.3), c).ball(v(0, 1.05, 0.18), v(0.14, 0.14, 0.14), c).bar(v(0, 1.05, 0.28), v(0, 1.02, 0.46), 0.05, BRASS, 0, 0, 6, 0.01).box(v(0, 0.8, -0.32), v(0.16, 0.04, 0.26), c)
			for x: float in [-0.07, 0.07]: m.bar(v(x, 0.5, 0), v(x, 0.64, 0), 0.015, c).ball(v(x * 1.4, 1.1, 0.27), v(0.022, 0.022, 0.022), INKY)
			m.box(v(0.62, 0.1, 0.05), v(0.26, 0.2, 0.26), Color("b0aca0"), 13).bar(v(0.62, 0.2, 0.05), v(0.6, 0.34, 0.05), 0.03, c).bar(v(0.6, 0.34, 0.05), v(0.66, 0.44, 0.1), 0.03, c)
		"ah_mail":
			m.size = v(0.4, 1.2, 0.5)
			m.box(v(0, 0.45, 0), v(0.1, 0.9, 0.1), WOOD, 1).soft(v(0, 1.02, 0), v(0.3, 0.3, 0.52), 0.1, Color("6a8ac0")).box(v(0.17, 1.12, -0.1), v(0.02, 0.2, 0.08), RED)
			m.box(v(0, 0.72, 0.09), v(0.62, 0.2, 0.03), CREAM).say(v(0, 0.72, 0.11), v(0, 0, 0), "TOMORROW", 0.13, INKY)
		"ah_slow":
			m.size = v(0.3, 1.2, 0.2)
			m.bar(v(0, 0, 0), v(0, 1.2, 0), 0.035, STEEL).at(v(0, 0.98, 0.05), v(0, 0, 45)).box(v(0, 0, 0), v(0.72, 0.72, 0.03), Color("d8b440")).at()
			m.say(v(0, 0.98, 0.075), v(0, 0, 0), "SLOW\nCHILDREN", 0.15, INKY).box(v(0, 0.36, 0.05), v(0.62, 0.18, 0.03), CREAM).say(v(0, 0.36, 0.07), v(0, 0, 0), "AND GEORGE", 0.1, INKY, "hand")
		"ah_table":
			m.size = v(1.6, 0.8, 0.9)
			m.box(v(0, 0.72, 0), v(1.5, 0.06, 0.9), CREAM, 15).box(v(0, 0.62, 0.45), v(1.5, 0.2, 0.02), RED, 16)
			for x: float in [-0.65, 0.65]:
				for z: float in [-0.35, 0.35]: m.box(v(x, 0.35, z), v(0.07, 0.7, 0.07), WOOD, 1)
			for x: float in [-0.42, 0.42]:
				m.cyl(v(x, 0.75, 0.05), 0.2, 0.22, 0.02, Color("a8c4d8"), 0, 0, 14).ball(v(x, 0.78, 0.05), v(0.13, 0.02, 0.11), WHITE).ball(v(x + 0.02, 0.795, 0.06), v(0.05, 0.03, 0.05), Color("f0b030"))
				m.box(v(x * 1.2, 0.25, -0.75), v(0.4, 0.05, 0.4), WOOD, 1).box(v(x * 1.2, 0.55, -0.94), v(0.4, 0.55, 0.04), WOOD, 1).box(v(x * 1.2, 0.12, -0.75), v(0.32, 0.24, 0.32), WOOD.darkened(0.2), 1)
			m.at(v(0, 0.84, 0.25), v(-15, 0, 0)).box(v(0, 0, 0), v(0.26, 0.17, 0.01), WHITE).at()
		"ah_meter":
			m.size = v(0.3, 1.2, 0.3)
			m.bar(v(0, 0, 0), v(0, 0.95, 0), 0.045, STEEL).soft(v(0, 1.08, 0), v(0.26, 0.36, 0.18), 0.07, Color("6a7a82")).ball(v(0, 1.24, 0), v(0.13, 0.12, 0.09), Color("a8c8d0"), 0, 0.15).box(v(0.05, 1.27, 0.09), v(0.08, 0.06, 0.01), RED).ball(v(0, 1.05, 0.11), v(0.04, 0.04, 0.03), BRASS)
			m.ball(v(-0.9, 0.3, 0.1), v(0.42, 0.34, 0.36), Color("5f8244"), 6).ball(v(-0.6, 0.22, 0.3), v(0.28, 0.24, 0.26), Color("6a8e4a"), 6)
		"ah_nap":
			Props.build("bench", m, {})
			m.box(v(1.2, 0.3, 0.1), v(0.05, 0.6, 0.05), WOOD, 1).box(v(1.2, 0.62, 0.14), v(0.6, 0.34, 0.03), CREAM).say(v(1.2, 0.62, 0.16), v(0, 0, 0), "DO NOT\nWAKE", 0.13, INKY, "hand")
		"ah_stand":
			m.size = v(2.0, 1.1, 0.8)
			m.box(v(0, 0.42, 0), v(1.8, 0.84, 0.6), Color("e8c84a"), 1).box(v(0, 0.86, 0), v(2.0, 0.06, 0.8), WOOD, 1)
			m.box(v(0, 0.46, 0.31), v(1.3, 0.4, 0.03), CREAM).say(v(0, 0.46, 0.33), v(0, 0, 0), "LEMONADE", 0.28, Color("4a7a3a"))
			m.cyl(v(-0.55, 0.89, 0), 0.13, 0.15, 0.3, Color("8a8a5a"), 0, 0.05).box(v(0.4, 1.02, 0.1), v(0.6, 0.28, 0.03), CREAM).say(v(0.4, 1.02, 0.12), v(0, 0, 0), "BACK IN\n15 MINUTES", 0.11, INKY, "hand")
			for i in 3: m.cyl(v(-0.25 + i * 0.13, 0.89, 0.22), 0.045, 0.05, 0.11, WHITE)
		"ah_star": # in the cement, outside the house
			for i in 10:
				var a := i * TAU / 10
				var b := (i + 1) * TAU / 10
				var r := 0.62 if i % 2 == 0 else 0.26
				var q := 0.26 if i % 2 == 0 else 0.62
				m.bar(v(sin(a) * r, 0.012, -cos(a) * r), v(sin(b) * q, 0.012, -cos(b) * q), 0.03, BRASS, 0, 0.1, 4)
			m.say(v(0, 0.03, 0.02), v(-90, 0, 0), "EUNICE", 0.2, INKY, "hand")
		"ah_paper":
			for x: float in [-1.0, 1.0]: m.at(v(x * 0.15, 0, 0), v(0, x * 18, 0)).box(v(0, 0, 0), v(0.31, 0.42, 0.012), Color("d8d4c4")).box(v(0, 0.14, 0.009), v(0.24, 0.05, 0.005), INKY).at()
		_: return false
	return true


# ================================================================ the robot

## One thing used, and he has to be able to walk away from it afterwards.
static func _tried(g: Game, id: String) -> void:
	var was := g.busy
	await g.story.use(id)
	if g.busy != was: push_error("ROBOT FAILED: he can't move after \"%s\" (%d, and it was %d)" % [id, g.busy, was])


static func robot(g: Game) -> void:
	if not Streets.out(LOT): return print("The North Side isn't out yet")
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the North Side, " + t)
	box().clear()
	_last.clear()
	g.set_hour(13.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if Streets.LOTS[LOT] != "green": bad.call("there's something on the clock's lot")
	for lot: String in HEARD:
		if Streets.LOTS.get(lot, "") != "locked": bad.call("nobody's behind the door of %s" % lot)
	for who: String in TALKS:
		for l: Array in TALKS[who]:
			for q: Array in l:
				if q[1].length() > 150: bad.call("too much to say: " + q[1])
	if not crew.is_empty(): bad.call("they're out, and he's across town")
	_all_out(g)
	if crew.size() != 5: bad.call("only these are out: %s" % [crew.keys()])
	for id: String in p.things.keys():
		if id.begins_with("ah_") and p.path(Vector3(150, 0, edge("w") - 1.0), p.things[id].at).is_empty(): bad.call("can't walk to %s" % id)
	for who: String in WALKERS:
		var w: Array = WALKERS[who]
		for to: float in [-1.0, 1.0]:
			var x: float = w[1]
			while x < w[2]:
				if p.hits(Vector3(x, 0, edge(w[0]) + w[3] + 0.2 * to), 0.2): bad.call("%s walks into something at %.1f" % [who, x]); break
				x += 0.2
	for i in 3000: tick(g, 0.05)
	if absf(crew.Prue.position.z - edge("u") + 0.55) > 0.5: bad.call("Prue's at %s" % crew.Prue.position)
	await _tried(g, "ah_key")
	if num("back"): bad.call("the clock's right already")
	await _tried(g, "ah_lost")
	await _tried(g, "ah_lost")
	for id: String in ["ah_nap", "ah_meter"]: await _tried(g, id)
	for i in 12:
		if num("q_sign") == 0: await _tried(g, "ah_stand")
	if num("q_sign") == 0: _quarter(g, "sign")
	await _tried(g, "@Eunice")
	await _tried(g, "@Eunice")
	if found() != 4: bad.call("he's only got %d" % found())
	await _tried(g, "ah_key")
	if num("back") == 0 or not medal("ah_hour"): bad.call("the hour's still out")
	if absf(angle_difference(p.get_meta("north")[0].rotation.z, -G.hour / 12.0 * TAU)) > 0.03: bad.call("the clock's still wrong")
	for who: String in crew.keys():
		for i in 5: await _tried(g, "@" + who)
	for id: String in p.things.keys():
		if id.begins_with("ah_"):
			for i in 2: await _tried(g, id)
	G.extra["north"] = JSON.parse_string(JSON.stringify(box()))
	g.set_hour(22.0, true)
	await g.go("pudding", "porch")
	_all_out(g)
	if num("back") != 1 or not crew.is_empty(): bad.call("they're still up")
	print("The North Side: the hour's back")


static func _all_out(g: Game) -> void:
	g.norb.position = Vector3(240.0, 0, edge("y") + 5.0)
	for i in 8: tick(g, 0.01)

class_name SdTour
extends RefCounted
## The Three O'Clock Departure. Somebody's giving tours of the town, and he goes quiet when anybody local comes by. So Norb goes as a
## tourist: the first outfit. The one thing that would give him away is putting the guide right, and nearly every word's wrong.
## SPOILERS: docs/spoilers/disguise-SPOILERS.md
##
## Sides.sub("sd_tour"): got (she's given him the shirt), stop (how many stops he's heard), miss (how often he's slipped at this one),
## k, told (what he did at the end), over (only Mrs. Hendershot's left), wait (when the next one goes)

const SIDE := {"id": "sd_tour", "n": 3.15, "title": "The Three O'Clock Departure", "sticker": "eyes", "ahead": true,
	"lead": "Strangers stop outside Mrs. Hendershot's, and point. Then they point at MY house. If anybody from around here comes near, they all go quiet.",
	"truth": "Nearly everything on that tour is wrong. I ought to know. I wrote it. I was nine."}
const FIT := "tr"
const IDA := "Mrs. Hendershot"
const PILOT := "Retired Pilot"
const GROUP := ["Darla", "Lamar", "Woman Who's New Here"]
const NEWS := {"disguise": {"when": ["board", 7], "in": "pudding", "thing": "@Mrs. Hendershot", "say": ["Somebody's pointing at my house", "Mrs. Hendershot saw them. She's got it in the log, with times. She'd like a word."], "c": "ffb070"}}
const HOURS := [8.0, 21.0]
const FACTS := ["A tourist's the only spy who tells you where he's from.", "You can stand anywhere in the world with a camera and a map upside down, and somebody will come and tell you everything.",
	["@Retired Pilot", "He says a town looks the same from thirty thousand feet as it does from nine years old. You only see the big parts."]]

## Where it stops, and what's said there. "ask": the three things he could say; one's a tourist, one's putting it right, and one's something
## only somebody from around here would know. "no" is what happens to those.
const STOPS := [
	{"at": Vector3(96.5, 0, 32.4), "look": "statue", "says": [[PILOT, "Folks, if you'll look out the left side, that's Ezekiel Pudding. Founder of the town."], [PILOT, "He isn't bronze. That's what they tell you. He's holding his breath."], ["Norb", "(He's bronze. There's a receipt.)"], ["Norb", "(Don't say it. You're on vacation.)"]],
		"ask": ["He's bronze. Since 1911", "How long can he hold it?", "Was that before they moved the bench?"], "right": 1,
		"yes": [["Norb", "How long can he hold it?"], [PILOT, "Good question, sir. We're at a hundred and seven years. We believe that's the record."], ["Lamar", "I did a minute once. In Toledo."]],
		"no": [[["Norb", "He's bronze. Since 1911. It's on the..."], [PILOT, "It's on the what, sir?"], ["Norb", "...Postcard."]], [], [["Norb", "Was that before they moved the bench?"], [PILOT, "What bench would that be, sir?"], ["Norb", "...Any bench. I like a bench."]]]},
	{"at": Vector3(33.4, 0, 46.2), "look": "duckpond", "says": [[PILOT, "On your right, the duck pond. You'll notice the sign says there's no ducks."], [PILOT, "That's what the ducks want. They're all still here. They're on the bottom. Standing."], ["Norb", "(They migrated. I wrote a whole paper.)"]],
		"ask": ["Is Lambert down there?", "Ducks float. It's their whole thing", "What are they waiting for?"], "right": 2,
		"yes": [["Norb", "What are they waiting for?"], [PILOT, "Clearance, sir."], ["Darla", "Aren't we all, hon."]],
		"no": [[["Norb", "Is Lambert down there?"], [PILOT, "...Who's Lambert?"], ["Norb", "It's what I'd CALL one. If I met one. For the first time."]], [["Norb", "Ducks float. It's their whole thing."], [PILOT, "You sound pretty sure about that, sir."], ["Norb", "I've read about ducks. On the plane."]], []]},
	{"at": Vector3(30.8, 0, 36.4), "look": "idadoor", "says": [[PILOT, "Keep it down here, folks. This is the lookout post."], [PILOT, "The lady in that window's seen every single thing that ever happened on this street. She writes it all down. She's on our side."], ["Norb", "(...Whose side?)"], ["Darla", "Should we wave?"]],
		"ask": ["Does she ever wave back?", "Watch the sprinkler. It minds nobody", "Her name's Ida. She's the neighbor"], "right": 0,
		"yes": [["Norb", "Does she ever wave back?"], [PILOT, "Not once, sir. That's how you know she's on duty."], ["Woman Who's New Here", "I think it's lovely. I'd like somebody to be looking."]],
		"no": [[], [["Norb", "Watch the sprinkler. It minds nobody."], [PILOT, "It isn't on, sir."], ["Norb", "No. But you can tell."]], [["Norb", "Her name's Ida. She's the..."], [PILOT, "She's the what?"], ["Norb", "She looks like an Ida. Don't you think she looks like an Ida?"]]]},
	{"at": Vector3(11.6, 0, 37.0), "look": "", "says": []}]

const LEGS := { # on the way to each of them
	1: [[PILOT, "We'll be cruising at about two miles an hour."], ["Lamar", "Is this the way to Toledo?"], ["Darla", "He'll say, Lamar. When we get there."], ["Woman Who's New Here", "I live here. I think. I'm hoping we pass it."], [PILOT, "Folks, that's Butter Street under the left wing."], ["Darla", "You remind me of somebody, hon. He was nervous too."]],
	2: [[PILOT, "Just a short hop, this one. No beverage service."]],
	3: [[PILOT, "And we've begun our final descent. Hats on, please."]]}
const QUIET := [[[PILOT, "Nothing to see here. We're just some folks standing by a statue."], ["Norb", "What were you saying? Before I walked up?"], [PILOT, "We're in a holding pattern, sir. Until the local traffic's cleared."], ["Norb", "(Local traffic. That's me.)"]],
	[[PILOT, "Good day to you, sir. Lovely sidewalk."], ["Darla", "He was in the middle of a sentence, hon. It was a good one."], [PILOT, "It'll keep, ma'am."]]]
const OFF := [[PILOT, "Folks, I'm hearing we may have a local on board."], ["Norb", "Who? WHERE?"], [PILOT, "We'll just head back to the gate. Next departure's in a minute or two."]]
const ENDS := ["That's me. I'm the boy", "Say nothing. Buy a copy"]
const END := [
	[["Norb", "..."], ["Norb", "I'm not from out of town."], [PILOT, "No, sir?"], ["Norb", "I had a cold that week. That's why the falls are spelled wrong."], [PILOT, "..."], [PILOT, "Folks, if you'd all look straight ahead, please."], [PILOT, "That's the captain."],
		["Lamar", "Does HE know the way to Toledo?"]],
	[["Norb", "How much for one of those?"], [PILOT, "It's the last copy, sir. I couldn't."], ["Norb", "No. You hang on to it."], [PILOT, "If you ever run into him, you tell him something for me. Tell him we're full every day but Monday."], ["Norb", "...I'll see that he gets it."]]]

static var walk := {} # while they're on their way: {"to": stop, "paths": {who: path}, "said": how many, "t": seconds}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func stop() -> int: return int(sub().get("stop", 0))
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func can(p: Place) -> bool: return p.key == "pudding" and FIT in Disguise.picked and Pace.open("disguise") and p.things.has("duckpond") and p.things.has("statue")
static func flying() -> bool: return G.hour >= HOURS[0] and G.hour < HOURS[1]
static func waiting() -> bool: return G.seconds < float(sub().get("wait", 0.0)) and float(sub().get("wait", 0.0)) < G.seconds + 91.0


static func note() -> Dictionary:
	if has("over"): return {"hint": "Tell Mrs. Hendershot what they're pointing at. She's going to want to sit down. Or stand up straighter.", "at": "@" + IDA}
	if not flying(): return {"hint": "The tour goes from the statue in the square, from 8 in the morning till 9 at night. I'll need the shirt.", "at": "statue"}
	if Disguise.wearing() != FIT: return {"hint": "The tour goes from the statue in the square. First I put on the vacation shirt. It's in my coat, under Hats, and nobody can be watching.", "at": "statue"}
	if not walk.is_empty(): return {"hint": "Stay with the group. Look at everything as if I'd never seen it.", "at": "@" + PILOT}
	return {"hint": "I'm on vacation. I don't know a thing about this town, and nothing he says is wrong. NOTHING. He's by %s." % ["the statue", "the duck pond", "Mrs. Hendershot's", "my house"][stop()], "at": "@" + PILOT}


static func got() -> Array:
	var l: Array = ["He stops talking when anybody from around here walks up. So I'm not from around here."]
	l.append_array(["Ezekiel Pudding: holding his breath, it says here.", "The ducks: standing on the bottom.", "Mrs. Hendershot: on our side."].slice(0, stop()))
	if has("over"): l.append("It's all out of a pamphlet. \"PUDDING FALLS: WHAT THEY AREN'T TELLING YOU.\" By me. I drew the map in five colors.")
	return l


# ================================================================ who's there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or not Sides.on(SIDE.id) or not has("got") or has("over") or not walk.is_empty(): return
	if not flying():
		for who: String in [PILOT] + GROUP: if p.folk.has(who) and p.folk[who].has_meta("tour"): p.drop(who)
		return
	if p.folk.has(PILOT) and p.folk[PILOT].has_meta("tour"): return
	_gather(p, stop())


static func _place(at: Vector3, i: int) -> Vector3: return at + [Vector3(0, 0, 0), Vector3(-1.5, 0, 0.9), Vector3(-0.5, 0, 1.6), Vector3(1.4, 0, 1.3)][i]


static func _gather(p: Place, n: int) -> void:
	var at: Vector3 = STOPS[n].at
	var i := 0
	for who: String in [PILOT] + GROUP:
		var q := p.nearest_free(_place(at, i))
		var one := p.person(who, q.x, q.z, 0.0 if i == 0 else 180.0)
		one.set_meta("tour", true)
		i += 1


static func wants(id: String) -> bool:
	return id == "@" + IDA and (Sides.at(SIDE.id) == Sides.WAITING and Disguise.picked.has(FIT) or Sides.on(SIDE.id) and has("over"))


static func use(s: Story, id: String) -> bool:
	if id != "@" + IDA or Sides.at(SIDE.id) != Sides.WAITING or s.g.place.key != "pudding": return false
	var g := s.g
	g.lock()
	await g.talk([[IDA, "Norbert. The three o'clock lot. Four persons. They stopped outside, and they pointed at my window."], ["Norb", "Pointed HOW?"], [IDA, "With interest, dear."], ["Norb", "...That's bad."], [IDA, "And then they pointed at yours."],
		["Norb", "What did they say?"], [IDA, "That's just it. I went out to ask, and he stopped in the middle of a word. A man with a mustache. He said, \"Lovely gnomes.\""], ["Norb", "They ARE lovely gnomes."], [IDA, "He hadn't looked at them."],
		["Norb", "So he won't talk in front of anybody who lives here. I'll have to live somewhere else."], [IDA, "I thought you might. My sister's Herbert left these behind in 1988. He was only here for the weekend."]])
	Disguise.give(g, FIT, true)
	sub()["got"] = 1
	Sound.play("clue")
	await g.talk([["Norb", "There's a pineapple on it."], [IDA, "He was very happy in it, dear. Nobody ever asked him a thing."]])
	g.loose()
	Sides.begin(g, SIDE.id)
	g.ui.toast("New outfit: The vacation shirt", "Under Hats, in his coat ({bag}). He can only change where nobody's looking.".format({"bag": Controls.key("bag")}), Color("ffb070"))
	people(g.place)
	return true


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if g.place.key != "pudding": return false
	if id == "@" + IDA and has("over") and not over():
		await _report(s)
		return true
	var who := id.trim_prefix("@")
	if not id.begins_with("@") or not g.place.folk.has(who) or not g.place.folk[who].has_meta("tour"): return false
	if not walk.is_empty():
		g.bark(Fresh.of(["We're still in the air, hon.", "He'll say when we've landed."]) if who == "Darla" else "Please stay with the group, sir.", g.place.folk[who])
		return true
	var n := int(sub().get("k", 0))
	if Disguise.wearing() != FIT:
		sub()["k"] = n + 1
		await g.talk(QUIET[n % QUIET.size()])
		if n == 0: g.ui.toast("He won't talk to a local", "The vacation shirt's in his coat, under Hats. He'll have to change around a corner.", Color("ffb070"))
		return true
	if waiting():
		await g.talk([[PILOT, "We're just refueling, folks. That's Lamar's sandwich."]])
		return true
	await _stop(s)
	return true


# ================================================================ the tour

static func _stop(s: Story) -> void:
	var g := s.g
	var p := g.place
	var i := stop()
	var q: Dictionary = STOPS[i]
	g.lock()
	g.face(g.norb, p.folk[PILOT])
	if i == 3:
		await _home(s)
		g.loose()
		return
	if i == 0 and not has("met"):
		sub()["met"] = 1
		await g.talk([[PILOT, "Welcome aboard, sir. Where are we joining from today?"], ["Norb", "Away."], [PILOT, "Beautiful this time of year."], ["Darla", "We're from Toledo, hon. We're trying to get back in."]])
	if p.things.has(q.look): g.face(p.folk[PILOT], p.things[q.look].node)
	p.folk[PILOT].pose = "point"
	await g.talk(q.says)
	p.folk[PILOT].pose = "stand"
	var k := await g.ask(q.ask)
	g.hush()
	if k != q.right:
		sub()["miss"] = int(sub().get("miss", 0)) + 1
		await g.talk(q.no[k])
		if int(sub().miss) >= 2:
			await _off(s)
			g.loose()
			return
		g.bark(Fresh.of(["(That was close. I don't KNOW anything. I'm from Away.)", "(A tourist doesn't know. A tourist asks.)"]))
		g.ui.toast("He nearly gave himself away", "A tourist wouldn't put him right, or know a name. Once more, and the tour's off.", UI.AMBER)
		g.loose()
		return
	await g.talk(q.yes)
	sub()["miss"] = 0
	sub()["stop"] = i + 1
	Sound.play("clue")
	G.save()
	g.loose()
	_set_off(g, i + 1)


## They go back to the statue. The next one starts where he'd got to.
static func _off(s: Story) -> void:
	var g := s.g
	await g.talk(OFF)
	sub()["miss"] = 0
	sub()["wait"] = G.seconds + 45.0
	await g.ui.fade(1.0, 0.4)
	_gather(g.place, stop())
	var at: Vector3 = STOPS[stop()].at
	g.norb.position = g.place.nearest_free(at + Vector3(4.5, 0, 1.5))
	g.ui.fade(0.0, 0.5)
	g.bark("They've been around the block, and come back. So have I. I've got a new walk.")


static func _set_off(g: Game, to: int) -> void:
	walk = {"to": to, "paths": {}, "said": 0, "t": 0.0, "far": 0.0}
	var i := 0
	for who: String in [PILOT] + GROUP:
		if not g.place.folk.has(who): return
		walk.paths[who] = g.place.path(g.place.folk[who].position, g.place.nearest_free(_place(STOPS[to].at, i)))
		i += 1


static func tick(g: Game, dt: float) -> void:
	if walk.is_empty(): return
	var p := g.place
	if p == null or p.key != "pudding" or not p.folk.has(PILOT) or not Sides.on(SIDE.id): # he's gone off somewhere. They'll be there when he's back
		walk = {}
		return
	var lead: Person = p.folk[PILOT]
	var behind := g.norb.position.distance_to(lead.position)
	var gone := true
	for who: String in walk.paths:
		if not p.folk.has(who): continue
		var one: Person = p.folk[who]
		var way: PackedVector3Array = walk.paths[who]
		if way.is_empty():
			one.speed = 0.0
			continue
		gone = false
		if behind > 13.0 and not g.robot: # they wait for him
			one.speed = 0.0
			continue
		var d: Vector3 = (way[0] - one.position) * Vector3(1, 0, 1)
		var pace := 2.35 if not g.robot else 40.0
		if d.length() < maxf(0.12, pace * dt):
			way.remove_at(0)
			walk.paths[who] = way
			continue
		one.position += d.limit_length(pace * dt)
		one.speed = minf(pace, 3.0)
		one.turn(atan2(d.x, d.z))
	walk.t += dt
	if behind > 13.0:
		walk.far += dt
		if walk.far > 7.0 and g.busy == 0:
			walk.far = 0.0
			g.bark(Fresh.of(["We're holding for one passenger.", "Would the gentleman in the pineapple please come to the front."]), lead)
	elif walk.t > 4.5 and g.busy == 0 and int(walk.said) < LEGS[walk.to].size():
		var l: Array = LEGS[walk.to][walk.said]
		walk.said += 1
		walk.t = 0.0
		if p.folk.has(l[0]): g.bark(l[1], p.folk[l[0]])
	if gone:
		walk = {}
		for who: String in GROUP: if p.folk.has(who): g.face(p.folk[who], lead)
		g.face(lead, g.norb)
		if not g.robot: g.bark(["", "We've landed, folks. Watch the... that's a puddle.", "And we're here. Quietly.", "Last stop. This is the big one."][stop()], lead)


static func _home(s: Story) -> void:
	var g := s.g
	var p := g.place
	var pilot: Person = p.folk[PILOT]
	g.cam(Vector3(11.6, 0.6, 36.2), 7.0)
	if p.things.has("frontdoor"): g.face(pilot, p.things.frontdoor.node)
	pilot.pose = "point"
	await g.talk([[PILOT, "And this is it, folks. This is headquarters."], ["Norb", "(That's my house.)"], [PILOT, "There's a boy who lives here. He's nine. He's worked it all out."], [PILOT, "He's going to tell everybody. Just as soon as he's allowed out after supper."], ["Norb", "..."]])
	pilot.pose = "stand"
	g.face(pilot, g.norb)
	await g.talk([["Norb", "Where did you get all this?"], [PILOT, "Library sale, sir. Ten cents."], ["Norb", "(It's a pamphlet. It's stapled on the wrong side. It's in crayon.)"],
		[PILOT, "\"PUDDING FALLS: WHAT THEY AREN'T TELLING YOU. By N. Plunkett. Age 9. WITH MAP.\""], ["Norb", "...It's in five colors."], [PILOT, "It is, sir. How did you know that?"], ["Norb", "I can see it from here."]])
	await g.talk([[PILOT, "Thirty years I flew over this town. It was a water tower and a field."], [PILOT, "Then I read this, and I thought, well, I'd better go down and have a look."], ["Norb", "Why do you stop talking when anybody comes?"],
		[PILOT, "First week, a fella laughed. I don't mind that. But he read a page of it out loud, in a voice."], [PILOT, "So I don't board locals now. That's the boy's work. I'm just the pilot."]])
	await g.wait(0.6)
	var k := await g.ask(ENDS)
	g.hush()
	sub()["told"] = k
	await g.talk(END[k])
	if k == 0: pilot.pose = "cheer"
	await g.wait(0.6)
	await g.talk([[PILOT, "There's a jar, sir. \"FOR THE AUTHOR.\" I never knew where to send it."], ["Norb", "...I'll take it to him."]])
	pilot.pose = "stand"
	Purse.earn(g, 12, "Royalties. Four copies, and a tour.")
	sub()["over"] = 1
	Sides.found(g, SIDE.id, "It was me. Now I've got to tell Mrs. Hendershot whose side she's on.")
	g.cam_back()
	for who: String in [PILOT] + GROUP: p.folk[who].remove_meta("tour")


static func _report(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "It's a tour, Ida. You're the third stop."], [IDA, "I'm the what, dear?"], ["Norb", "\"The lookout post. The lady in the window's seen everything that ever happened on this street.\""], [IDA, "..."], [IDA, "Who said that?"],
		["Norb", "I did. In 1993."], [IDA, "And what else did you say?"], ["Norb", "That you're on our side."], [IDA, "Well."], [IDA, "All day, did you say? Every day?"], ["Norb", "Off and on."], [IDA, "I'll want my good hat."]])
	g.loose()
	Sides.finish(g, SIDE.id)


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the tour, " + t)
	var s := g.story
	var had := Disguise.picked
	Disguise.picked = Disguise.WEAR.keys()
	G.extra.erase("sides")
	G.extra.erase("disguise")
	Pace.sub("on")["disguise"] = 1
	g.set_hour(12.0, true)
	await g.go("pudding", "porch")
	if not can(g.place): return bad.call("it can't happen")
	Sides.put(SIDE.id, Sides.WAITING)
	if not wants("@" + IDA): bad.call("she doesn't say so")
	await use(s, "@" + IDA)
	if not Sides.on(SIDE.id) or not Disguise.has(FIT): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	Sides.nip(g, STOPS[0].at + Vector3(0, 0, 3))
	if not g.place.folk.has(PILOT): return bad.call("there's no tour")
	await s.use("@" + PILOT)
	if stop() != 0 or has("met"): bad.call("he let a local on")
	for i in 3:
		if note().hint == "": bad.call("no hint")
		Disguise.put_on(g, FIT)
		if g.norb.look.get("outfit", "") != FIT: bad.call("he hasn't got it on")
		if i == 1: # twice wrong
			for k in 2:
				s.right = (int(STOPS[i].right) + 1) % 3
				await s.use("@" + PILOT)
			if not waiting() or stop() != 1: bad.call("he can say anything he likes")
			sub().wait = 0.0
		s.right = STOPS[i].right
		await s.use("@" + PILOT)
		if stop() != i + 1: return bad.call("he's right, and it doesn't count: %d" % i)
		if walk.is_empty(): bad.call("they don't set off")
		for who: String in walk.get("paths", {}): if walk.paths[who].is_empty(): bad.call("%s can't get to stop %d" % [who, i + 1])
		for k in 900:
			if walk.is_empty(): break
			tick(g, 0.05)
		if not walk.is_empty(): bad.call("they never get there")
	s.right = 0
	await s.use("@" + PILOT)
	if not has("over"): return bad.call("it doesn't end")
	Sides.nip(g, g.place.spots.ida)
	await s.use("@" + IDA)
	if not over() or g.busy != 0: bad.call("it isn't over")
	Disguise.put_on(g, "")
	Disguise.picked = had
	G.follow = ""
	print("ROBOT the tour's landed")

class_name Nabbed
extends RefCounted
## SPOILERS (small ones). What happens when a guard gets him: story.caught() comes here first. He gets to say something, and which
## excuse works depends on who's asking. If they believe him, he stays where he is, and they look the other way for a bit. If they
## don't, he's walked back as far as the last place nobody could see him. They look harder for a while, and from the second time in
## the same part they hold on to something of his till it's over. The very first guards in the game (EASY) do none of that.
##
## Anybody else who sends him back does it with `await Nabbed.back(s)`. Files in extras/ can join in:
## `static func takeable() -> Array`, `hold(id, on)`, `name_of(id)`: things of his that could be held on to.
##
## Extras.box("nabbed"): "it" [kind, id] what they've got, "step" the part they'll give it back after, "told".

const EASY := ["sneak1"]
const KIND_ONES := ["tail"] # she'd never keep anything of his
const AWAY := 7.0 # how long they look the other way
const SHARP := 40.0
const FARTHER := 1.15
const SHORT_WAY := 6.0 # at least this far from where they got him
const FACTS := ["The oldest excuse there is was found on a clay tablet. He'd been brewing beer, and he couldn't come in.",
	"\"Alibi\" is just Latin for \"somewhere else\". I'm nearly always somewhere else. In spirit."]

## By part of the story, one for each time: what they ask him, and then what he could say and what they say to that. The first one works.
const EXCUSES := {
	"sneak2": [
		["Sir? The pad's for luggage.", ["\"I'm luggage.\"", "...So you are. Wide load. Watch the door."], ["\"I'm stretching my legs.\"", "They look long enough to me, sir."], ["\"I'm lost.\"", "Then it's lucky I found you."]],
		["Have we met, sir?", ["(Arms out. Be a coat rack.)", "...Could you hold this? It's only till six."], ["\"Never.\"", "You said that last time."], ["\"At lunch.\"", "Lunch is the other way, sir. I'll walk with you."]]],
	"lanyard": [
		["What's this cow doing in the corridor?", ["\"Moo.\"", "Fair enough."], ["\"I'm looking for the bathroom.\"", "Cows don't ask."], ["\"What cow?\"", "That's just what a cow would say, if it was up to something."]],
		["This cow's standing up.", ["(Look at nothing. Chew.)", "...I could watch that all day. Where was I?"], ["\"It's a back thing.\"", "It talks. I'm not filling in that form twice."], ["(Get down on all fours.)", "Now there's a sandal sticking out of it."]]],
	"records": [
		["Mr. Elver? From Payroll?", ["\"I'm on my way to fix your pay.\"", "Straight on, sir. Don't let me keep you. PLEASE don't let me keep you."], ["\"Who?\"", "It's on your lanyard, sir."], ["\"I'm a cow.\"", "We're all tired, Mr. Elver."]],
		["There's still nothing in my account, Mr. Elver.", ["\"I need your file. Where's Records?\"", "South side, sir. I'll stand here and not breathe."], ["\"Money isn't everything.\"", "That's easy to say from Payroll, sir."], ["\"How much do you want?\"", "I don't think that's how it works, sir. ...Is it?"]]],
	"arrive": [
		["Stop there! Is that a human?", ["\"It's a costume.\"", "It's a very sad one. The knees are all wrong. Go on."], ["\"Yes.\"", "That's very brave of you, sir. Back in line."], ["\"I'm from Ohio.\"", "Everybody SAYS they're from Ohio, sir."]],
		["It's that costume again.", ["\"I'm taking it back to the gift shop.\"", "I would too. It's across the plaza."], ["\"I'm in the parade.\"", "That's next month, sir. You're going to be early."], ["\"Can you see the zipper?\"", "If YOU don't know where it is, sir, I'm worried."]]],
	"coat": [
		["Sir. Are you here?", ["\"No.\"", "Good. Neither am I."], ["\"Yes.\"", "Then I'll have to have seen you. That's a whole form."], ["\"Who wants to know?\"", "Nobody, sir. That's the department."]],
		["Sir. That's a very noticeable robe.", ["\"I'm on my way to find a beige one.\"", "The cloakroom's across the corridor. We never spoke."], ["\"Thank you.\"", "It wasn't a compliment, sir. We don't stock them."], ["\"It's camouflage.\"", "For WHERE, sir?"]]],
	"blend": [
		["You were nearly interesting just then, sir.", ["\"It won't happen again.\"", "I've already forgotten what it was."], ["\"I've got a theory about that.\"", "A theory, sir? In a corridor?"], ["\"Look behind you!\"", "I never look, sir. It only leads to seeing."]],
		["Do we know each other?", ["\"I hope not.\"", "That's how I like it."], ["\"I'm new.\"", "New gets noticed, sir."], ["\"I'm Norbert.\"", "That's a name, sir. We don't do those."]]],
	"gas": [
		["Where are you walking to, sir?", ["\"Another room.\"", "There are several. Good luck."], ["\"The green door.\"", "There isn't a green door, sir. I'd know. I painted it."], ["\"Somewhere exciting.\"", "Not in this building, sir."]],
		["Did you just sniff, sir?", ["\"No more than usual.\"", "Then I won't write it down."], ["\"I smell a cover-up.\"", "That's the carpet, sir."], ["\"I smell the truth.\"", "That's upstairs, sir. It's a mattress store."]]],
	"fj_halls": [
		["Evening, sir. Can I help you?", ["\"Just looking.\"", "That's what it's for, sir. Take your time."], ["\"I was never here.\"", "Oh. Only, we count everybody in, sir. Come and be uncounted."], ["\"This isn't a robbery.\"", "What isn't, sir? ...Would you like to sit down?"]],
		["You're crawling, sir.", ["\"I've dropped something.\"", "I'll watch where I step, then."], ["\"It's for my back.\"", "There's a bench for that, sir. This way."], ["\"No, I'm not.\"", "You're still doing it, sir."]]],
	"fj_beams": [
		["Are you finding everything all right, sir?", ["\"I'm waiting for my friends.\"", "It's nice to have friends who like a museum."], ["\"Everything but the vault.\"", "I'll walk you back to the map, sir."], ["\"I'M the guard.\"", "Then you're on my shift, sir. I'll show you where the coffee pot is."]],
		["It's getting late, sir.", ["\"Five more minutes?\"", "That's all anybody ever wants. Go on."], ["\"Late for WHAT?\"", "Bed, mostly, sir."], ["\"Time isn't real.\"", "It is on my timecard, sir."]]],
	"cu_sneak": [
		["Sir. This is a closed set.", ["\"I'm the light stand.\"", "...Well, don't block the fire exit."], ["\"I'm TALENT.\"", "Talent's got a trailer, sir. And a towel."], ["\"It's open now.\"", "That's what's the matter with it, sir."]],
		["Sir. It's half past three in the morning.", ["\"I'm here to turn the lights off.\"", "FINALLY. There's a moth in my booth the size of a hat."], ["\"Is it? Good night, then.\"", "The gate's this way, sir. I'll walk you."], ["\"Not in Hawaii.\"", "...No. That's true. You still can't be here."]]],
	"tail": [
		["Norbert? Is that you, hon?", ["\"I'm taking the trash out.\"", "Oh, GOOD boy. Don't be too late."], ["\"I'm a shrub.\"", "You're a lovely shrub, sweetie. You want to be back there, with the others."], ["\"I'm not following you.\"", "That's nice, hon. Could you not follow me from a bit farther off?"]],
		["I can hear your sandals, sweetheart.", ["\"I'm getting some fresh air.\"", "On your own? Outdoors? ...I won't say another word."], ["\"What sandals?\"", "They're the ones on your feet, hon."], ["\"Where are you going?\"", "Only out, sweetie. Go on, it's chilly."]]],
	"z_wand": [
		["It's YOU again.", ["\"I forgot to take a leaflet.\"", "...You can't go home without a leaflet. Go on."], ["\"I'm an exhibit.\"", "Then you're in the wrong case. Come along."], ["\"Are you closing already?\"", "We closed at SIX, Zib."]],
		["Zib. It's ten at night.", ["\"There's a word spelled wrong on a sign.\"", "Not again. Go and see to it. Quietly."], ["\"Humans get up at night.\"", "And look where it's got them."], ["\"I only want to hold it.\"", "That's what you said about the stapler."]]],
}

static var _step := ""
static var _asked := 0 # how many excuses he's had a go at in this part
static var _sent := 0 # and how often he's been walked back
static var _away := 0.0
static var _sharp := 0.0
static var _trail: Array = [] # where he's been standing with nobody able to see him, newest last
static var _where := ""
static var _next := 0.0


static func box() -> Dictionary: return Extras.box("nabbed")


static func _here(s: Story) -> void:
	var at := str(s.now.get("id", ""))
	if at == _step and _where == G.place: return
	if at != _step:
		_asked = 0
		_sent = 0
		_away = 0.0
		_sharp = 0.0
	_step = at
	_where = G.place
	_trail.clear()


## How hard they're looking: 0, or 1 for a while after he's been walked back, or 2 if that wasn't the first time.
static func sharp() -> int: return 0 if _sharp <= 0.0 or Settings.level == 0 else mini(_sent, 2)
static func reach() -> float: return FARTHER if sharp() > 0 else 1.0


## They believed him, and nobody's looking.
static func fooled() -> bool: return _away > 0.0


## Whether they've got this of his just now.
static func held(id: String) -> bool: return box().has("it") and str(box().it[1]) == id


# ================================================================ what comes of it

## He's been seen, by whoever's nearest to being sure of it. True if that's been dealt with.
static func by(s: Story) -> bool:
	_here(s)
	if not EXCUSES.has(_step) or s.g.guards.is_empty(): return false
	if _asked >= EXCUSES[_step].size(): return false # they've heard them all
	var g := s.g
	var seer: Person = null
	for q: Dictionary in g.guards:
		if is_instance_valid(q.p) and q.sleep <= 0.0 and (seer == null or q.p.position.distance_to(g.norb.position) < seer.position.distance_to(g.norb.position)): seer = q.p
	if seer == null: return false
	var who := _name(seer.who)
	var row: Array = EXCUSES[_step][_asked]
	_asked += 1
	g.route = PackedVector3Array()
	g.norb.sneaking = false
	g.face(seer, g.norb)
	g.face(g.norb, seer)
	if not box().has("told"):
		box()["told"] = 1
		g.ui.toast("Say something, quick", "The right excuse depends on who's asking.", UI.AMBER)
	await s.say(who, row[0])
	var l := [1, 2, 3]
	if G.hero == "Norb" and Traits.level("talk") >= 5: l.erase(2) # he can hear for himself that it's a bad one
	l.shuffle()
	s.right = l.find(1)
	var i := await g.ask(l.map(func(n: int) -> String: return row[n][0]))
	s.right = -1
	await s.say(who, row[l[i]][1])
	if l[i] == 1:
		g.hush()
		_away = AWAY * Settings.by(1.4, 1.0)
		Sound.play("clue", -8.0)
		return true
	await back(s)
	return true


static func _name(who: String) -> String:
	if who.begins_with("Guard") or who.begins_with("Museum guard"): return "Guard"
	return "Gate Guard" if who == "Other Gate Guard" else who


## Walked back as far as the last place where nobody could see him. If there isn't one, it's to `spot`, or where this part starts.
static func back(s: Story, spot: Variant = null, turn := 180.0) -> void:
	_here(s)
	var g := s.g
	if spot == null and s.now.has("sent"): spot = s.now.sent.call() # this part starts somewhere it'd be silly to be put back
	var at := _last(g)
	_sent += 1
	g.hush()
	if at == Vector3.INF: await g.go(G.place, spot if spot != null else s.now.get("back", s.now.get("spot", g.place.spots.keys()[0])), turn)
	else:
		await g.ui.fade(1.0, 0.35 if not g.robot else 0.01)
		g.route = PackedVector3Array()
		g.norb.speed = 0.0
		g.norb.sneaking = false
		g.norb.position = at
		g.place.enter(at)
		g.stage.focus = at + Vector3(0, 0.8, 0)
	for q: Dictionary in g.guards:
		q.saw = 0.0
		q.erase("yelled")
	g.ui.fade(0.0, 0.4)
	if _step in EASY: return
	Clean.seen_()
	_sharp = SHARP
	if _sent >= 2: _keep(s)


## The newest place he was safe in, a short way off, if nobody can see it now either.
static func _last(g: Game) -> Vector3:
	var from := g.norb.position
	for i in range(_trail.size() - 1, -1, -1):
		var at: Vector3 = _trail[i]
		if at.distance_to(from) >= SHORT_WAY and _safe(g, at):
			_trail = _trail.slice(0, i + 1)
			return at
	return Vector3.INF


static func _safe(g: Game, at: Vector3) -> bool:
	return g.guards.all(func(q: Dictionary) -> bool:
		if not is_instance_valid(q.p): return true
		var far: float = q.p.position.distance_to(at)
		return far > 2.5 and (far > float(q.reach) * FARTHER + 1.0 or not g.place.clear(q.p.position, at)))


# ================================================================ something of his

static func _keep(s: Story) -> void:
	if box().has("it") or Settings.level == 0 or G.hero != "Norb" or _step in KIND_ONES or not EXCUSES.has(_step): return
	var it := []
	var what := ""
	for f: GDScript in Extras.having("takeable"):
		var l: Array = f.call("takeable")
		if l.is_empty(): continue
		it = ["gear", l.pick_random()]
		f.call("hold", it[1], true)
		what = f.call("name_of", it[1])
		break
	if it.is_empty():
		var l := G.finds.keys().filter(func(k: String) -> bool: return Loot.FINDS.has(k) and int(G.finds[k]) > 0)
		if l.is_empty(): return
		it = ["find", l.pick_random()]
		G.finds[it[1]] = int(G.finds[it[1]]) - 1
		what = Loot.FINDS[it[1]][0]
	box()["it"] = it
	box()["step"] = _step
	s.g.ui.toast("They're holding on to it: " + what, "You'll get it back when this part's over.", Color("ff8a7a"))


## Which file it's out of: each of them only knows its own.
static func _whose(id: String) -> GDScript: return Disguise as GDScript if Disguise.WHAT.has(id) else Gear as GDScript


## That part's over, so it's his again. Says what it was.
static func give_back(g: Game) -> String:
	if not box().has("it"): return ""
	var it: Array = box().it
	var what := ""
	if it[0] == "find":
		G.finds[it[1]] = int(G.finds.get(it[1], 0)) + 1
		what = Loot.FINDS[it[1]][0]
	else:
		var f := _whose(it[1])
		f.call("hold", it[1], false)
		what = f.call("name_of", it[1])
	box().erase("it")
	box().erase("step")
	g.ui.toast("Back in the coat: " + what, "There's a tag on it. \"THANK YOU FOR YOUR PATIENCE.\"", UI.GREEN)
	return what


static func tick(g: Game, dt: float) -> void:
	_here(g.story)
	if box().has("it") and str(box().get("step", "")) != _step: give_back(g)
	if g.guards.is_empty() and G.place != "moon": return
	_away = maxf(0.0, _away - dt)
	_sharp = maxf(0.0, _sharp - dt)
	_next -= dt
	if _next > 0.0: return
	_next = 0.3
	var at := g.norb.position
	if (_trail.is_empty() or at.distance_to(_trail[-1]) > 0.8) and _safe(g, at):
		_trail.append(at)
		if _trail.size() > 90: _trail.pop_front()


# ================================================================ a test

static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(w: String) -> void: push_error("ROBOT FAILED nabbed: " + w)
	for k: String in EXCUSES:
		var l := s.steps.filter(func(q: Dictionary) -> bool: return q.id == k)
		if l.is_empty() or not l[0].has("caught"): bad.call("nobody's looking for him in " + k)
		for row: Array in EXCUSES[k]:
			if row.size() != 4 or row.slice(1).any(func(q: Array) -> bool: return q.size() != 2): bad.call("not three things to say in " + k)
	var level := Settings.level
	Settings.level = 1
	G.finds = {"button": 2}
	s.go_aside("fj_crew")
	while s.now.id != "fj_crew" or g.busy > 0: await g.wait(0.1)
	s.done("fj_planned")
	while s.now.id != "fj_lawn" or g.busy > 0: await g.wait(0.1)
	s.done("fj_in")
	while s.now.id != "fj_halls" or g.busy > 0: await g.wait(0.1)
	var start: Vector3 = g.norb.position
	await g.wait(0.6)
	if _trail.is_empty() and _safe(g, start): bad.call("nobody can see him, and it isn't written down")
	var far := g.place.nearest_free(start + Vector3(0, 0, -7.5))
	_trail = [start]
	g.norb.position = far
	await s.caught() # the robot always says the right thing
	if g.norb.position.distance_to(far) > 0.5 or not fooled() or g.busy > 0: bad.call("they believed him, and he isn't where he was")
	_away = 0.0
	_asked = 9
	_trail = [start]
	g.norb.position = far
	await s.caught()
	if g.norb.position.distance_to(start) > 1.2 and g.norb.position.distance_to(far) < SHORT_WAY - 0.5: bad.call("he wasn't walked back")
	if sharp() != 1 or box().has("it"): bad.call("once is once: %d" % sharp())
	await s.caught()
	if sharp() != 2 or not held("button") or int(G.finds.button) != 1: bad.call("nobody's kept anything")
	await g.wait(1.0)
	if not held("button"): bad.call("he's got it back too soon")
	s.done("fj_keyed")
	while s.now.id == "fj_halls" or g.busy > 0: await g.wait(0.1)
	await g.wait(0.6)
	if box().has("it") or int(G.finds.button) != 2: bad.call("they've still got his button")
	for id: String in Gear.ORDER + Disguise.WHAT.keys(): # whatever it was, he's told what he's got back
		_whose(id).call("hold", id, true)
		box()["it"] = ["gear", id]
		if give_back(g) != _whose(id).call("name_of", id) or _whose(id).call("held", id): bad.call("he isn't told that he's got %s back" % id)
	Settings.level = level

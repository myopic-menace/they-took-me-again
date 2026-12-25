class_name Otherwise
extends RefCounted
## Something different about it: what he can pick when he starts again (plus.gd). One of WAYS, kept in G.extra.plus.way.
## None of it touches the story, and Mom can make it stop.

## [what it's called, what it does]
const WAYS := {
	"": ["The way it was", "Nothing's different. That he KNOWS of."],
	"hats": ["Everybody's got the hat", "The whole town's wearing it. He was first. Nobody believes him."],
	"goose": ["The goose is coming, too", "It follows him about. It's a very bad partner. People tell it things."],
	"map": ["He's lost his bearings", "No arrow to follow, in town. He'll have to ASK somebody. Harder."],
	"sure": ["No second guesses", "Name the wrong name, and it's back for the last clue. Harder."]}
const LOOKS := {"The goose": {"goose": true, "tall": 0.95}}
const NAMES := {"The goose": "f4f0e6"}
const MEDALS := {"np_other": ["Something Was Off", "The WHOLE story, and there was something wrong with it. Nobody else noticed. Nobody EVER notices.", "Finish the story again, with something different about it."]}

const HATTED := [
	[["@", "Nice hat."], ["Norb", "It's MY hat."], ["@", "They all are, now."]],
	[["Norb", "Where did you GET that?"], ["@", "Get what?"], ["Norb", "On your HEAD."], ["@", "I've always had this."]],
	[["Norb", "It's a trilby, you know. Not a fedora."], ["@", "It's a fedora."], ["Norb", "...Who TOLD you that?"], ["@", "You did."]],
	[["@", "I tip it now. Watch."], ["Norb", "That's too FAST. It's from the wrist."], ["@", "M'lady."], ["Norb", "Don't. Don't do that. ...Is that what it SOUNDS like?"]],
	[["Norb", "I wore it first."], ["@", "It suits you."], ["Norb", "It suits me BECAUSE I wore it first."], ["@", "It's a bit small on you."]],
	[["Norb", "Take it off."], ["@", "It's keeping my head warm."], ["Norb", "That isn't what it's FOR."], ["@", "What's it for?"], ["Norb", "...Presence."]],
	[["@", "There was a fella on the bus with two on."], ["Norb", "TWO? At ONCE?"], ["@", "He seemed very sure of himself."]]]
const HATS_ON := ["Eleven hats. I've counted eleven. Two more and it's a COUNTRY.", "I used to be the only one. I used to be SOMEBODY.", "Is this what it's like? Being NORMAL? I hate it.", "They're wearing it too far BACK. All of them."]
const HONKS := [
	[["The goose", "HONK."], ["Norb", "I'm THINKING."], ["The goose", "Honk."], ["Norb", "That's what I was thinking."]],
	[["Norb", "Report."], ["The goose", "HONK."], ["Norb", "Four of them? By the MAILBOX?"], ["The goose", "..."], ["Norb", "Good work."]],
	[["Norb", "Why are you following me?"], ["The goose", "HONK."], ["Norb", "Well, I'm following somebody ELSE."]],
	[["Norb", "One of us has to be the good cop."], ["The goose", "HONK. HONK HONK."], ["Norb", "All right. I'LL do it."]],
	[["Norb", "That's my sandwich."], ["The goose", "..."], ["Norb", "That WAS my sandwich."]],
	[["Norb", "Do you want a hat?"], ["The goose", "HONK."], ["Norb", "They don't come in GOOSE."]]]
const NEAR_IT := ["Is that goose with you?", "It's LOOKING at me.", "Call it off, Norbert.", "I'll tell you anything. Just move the goose.", "There's a leash law. I think. I hope.", "It took my keys. It hasn't even got a CAR."]
const CRACKED := [
	[["Norb", "Hm. No. My partner'd like a word."], [null, "honk"], ["The goose", "HONK."], ["@", "All right! ALL RIGHT! I'll talk!"], ["Norb", "He's never LOST one."]],
	[["@", "...Why is it standing on my foot?"], ["Norb", "He doesn't believe you."], ["The goose", "Honk."], ["@", "Fine! You were close! I'll tell you!"]],
	[["Norb", "I'm going to go and stand over there. You two TALK."], [null, "honk"], ["@", "NORBERT! I'll tell YOU! Come back!"]]]
const BACK := ["That's not it. I was so SURE. I'd better go and look at the last one again.", "Wrong. I've got to look at that last clue again. With my OTHER eye.", "No. No, I can't guess twice. It's a matter of HONOR. Back I go.", "I had it. It was right there. One more look at the last clue."]
const ASKED := [
	[["Norb", "I'm not lost."], ["@", "I didn't say anything."], ["Norb", "If I WERE lost."]],
	[["Norb", "Which way would YOU go? As an experiment."]],
	[["Norb", "They've moved everything. Overnight. ALL of it."], ["@", "It's where it's always been, Norbert."]],
	[["Norb", "Hypothetically. Where am I?"], ["@", "Here."], ["Norb", "And where should I BE?"]]]
const ENOUGH := {
	"hats": [["Norb", "Mother. Make them all take it OFF."], ["Mom", "Did you ask nicely?"], ["Norb", "I asked LOUDLY."], ["Mom", "I'll ring around."]],
	"goose": [["Norb", "Mother. The goose has got to go."], ["Mom", "Oh, but he's just had his supper."], ["Norb", "He had MY supper."], ["Mom", "...I'll have a word with him."]],
	"map": [["Norb", "Mother. Where IS everything?"], ["Mom", "Where it was, hon. Here. I drew you a map."], ["Norb", "This is just an arrow."], ["Mom", "It's the RIGHT arrow."]],
	"sure": [["Norb", "Mother. What if I'm wrong TWICE?"], ["Mom", "Then you try again, sweetie. Everybody does."], ["Norb", "Everybody? Even the ALIENS?"], ["Mom", "Especially them."]]}

static var _trail: Array = [] # where he's been, for the goose
static var _next := 20.0


static func way() -> String:
	return str(G.extra.get("plus", {}).get("way", ""))


static func is_(k: String) -> bool:
	return G.hero == "Norb" and G.special == "" and way() == k


static func medal(id: String) -> bool:
	return id == "np_other" and way() != "" and G.did("after_in")


# ================================================================ picking one

## What's different this time? Then the form. `go` is given which.
static func pick(g: Game, go: Callable) -> void:
	var rows := WAYS.keys().map(func(k: String) -> Array: return [WAYS[k][0], go.bind(k), 0, WAYS[k][1]])
	rows.append(["Not now", g._shut])
	g.ui.over.add_child(Mini.Menu.new({"head": "SOMETHING'S DIFFERENT", "back": g._shut, "rows": rows, "sub": "What is it, this time? It's the same story. Mom can put a stop to it, whenever he asks."}))


# ================================================================ the hats

static func look(who: String, was: Dictionary) -> Dictionary:
	if not is_("hats") or who == "Norb" or was.has("goose") or was.has("sock") or was.has("cube") or was.get("hat", "") == "fishbowl": return was
	var l := was.duplicate()
	l["hat"] = "fedora"
	return l


# ================================================================ the last guess

## He's named the wrong one. "" and he can try again, "back" for another look at the last clue, or "told" if they've cracked.
static func wrong(s: Story, c: Dictionary) -> String:
	if is_("goose") and str(c.at).begins_with("@"):
		var by := str(c.at).substr(1)
		for l: Array in CRACKED[absi(str(c.id).hash()) % CRACKED.size()]:
			if l[0] == null:
				Sound.play(l[1])
				await s.g.wait(0.5)
			else: await s.say(by if l[0] == "@" else l[0], l[1])
		return "told"
	if not is_("sure"): return ""
	var last: Dictionary = c.stops[-1]
	for k: String in ["story", "beam", "cast", "play", "mini"]:
		if last.has(k): return "" # that isn't a thing to look at twice
	await s.say("Norb", BACK[absi(("%s%d" % [c.id, int(G.seconds)]).hash()) % BACK.size()])
	G.cases[c.id] = c.stops.size() - 1
	G.extra.plus.mem.erase(c.id)
	s.g.ui.toast("Back for another look", str(last.get("hint", "")), UI.AMBER)
	G.save()
	return "back"


# ================================================================ the way there

## Nothing points the way, in town. On a mission, it still does.
static func lost(g: Game) -> bool:
	return is_("map") and g.place.sky and g.at_large()


## Which way that is, the way the picture's turned: up the screen is north.
static func compass(from: Vector3, to: Vector3) -> String:
	var d := to - from
	var on := Vector2(d.x - d.z, d.x + d.z)
	return ["east", "southeast", "south", "southwest", "west", "northwest", "north", "northeast"][posmod(roundi(on.angle() / (TAU / 8)), 8)]


static func _directions(s: Story, who: String) -> void:
	var g := s.g
	var to: Variant = s.target(s.case_id()) if s.case_id() != "" else null
	if to == null: to = s.target()
	var n := int(G.extra.plus.get("asked", 0))
	G.extra.plus["asked"] = n + 1
	g.lock()
	for l: Array in ASKED[n % ASKED.size()]: await s.say(who if l[0] == "@" else l[0], l[1])
	if to == null: await s.say(who, "It isn't around here, Norbert. You'll want to go out of town a way.")
	else:
		var far := (to as Vector3).distance_to(g.norb.position)
		await s.say(who, "%s. %s" % ["You're standing on it" if far < 5.0 else "Go %s" % compass(g.norb.position, to), "It's behind you. It's usually behind you." if far < 5.0 else "It's just there." if far < 14.0 else "It's a bit of a walk." if far < 40.0 else "Keep going till your feet hurt. Then a bit more."])
	g.hush()
	g.loose()


static func chat(s: Story, who: String) -> Array:
	if way() == "" or G.hero != "Norb" or G.special != "": return []
	var l := []
	if lost(s.g) and who != "The goose": l.append(["\"Which way is it?\"", _directions.bind(s, who)])
	if who == "Mom" and G.place == "basement" or who == "Mom" and G.did("files"): l.append(["\"Mother. Make it STOP.\"", _enough.bind(s)])
	return l


static func _enough(s: Story) -> void:
	await s.g.talk(ENOUGH[way()])
	G.extra.plus["way"] = ""
	_shoo(s.g)
	for who: String in s.g.place.folk:
		var p: Person = s.g.place.folk[who]
		if who == p.who and p.look.get("hat", "") == "fedora": p.wear(Cast.look(who))
	s.g.ui.toast("Back to normal", "It's what they call it.", UI.GREEN)
	G.save()


# ================================================================ hello

static func verb(id: String) -> String:
	return "Talk to the goose" if id == "@The goose" else ""


static func hello(s: Story, who: String) -> bool:
	if who == "The goose":
		Sound.play("honk")
		var n := int(G.extra.plus.get("honks", 0))
		G.extra.plus["honks"] = n + 1
		await s.g.talk(HONKS[n % HONKS.size()])
		return true
	if not is_("hats") or who == "Regular Steve": return false
	var said: Dictionary = G.extra.plus.said
	if said.has("hat_" + who): return false
	var m := int(G.extra.plus.get("hatted", 0))
	if m >= HATTED.size(): return false
	said["hat_" + who] = 1
	G.extra.plus["hatted"] = m + 1
	await s.g.talk(HATTED[m].map(func(l: Array) -> Array: return [who if l[0] == "@" else l[0], l[1]]))
	return true


# ================================================================ every frame

static func tick(g: Game, dt: float) -> void:
	if is_("hats") and g.place.key == "pudding":
		_next -= dt
		if _next <= 0.0:
			_next = 240.0
			var n := int(G.extra.plus.get("moaned", 0))
			G.extra.plus["moaned"] = n + 1
			g.bark(HATS_ON[n % HATS_ON.size()])
	if is_("goose"): _follow(g, dt)


static func _shoo(g: Game) -> void:
	_trail.clear()
	if g.place.folk.has("The goose"): g.place.drop("The goose")


## Out of doors, in town, and never on a mission. It walks where he's walked, so it can't get stuck on anything.
static func _follow(g: Game, dt: float) -> void:
	var at := g.norb.position
	if not g.place.sky or not g.at_large():
		_shoo(g)
		return
	if not g.place.folk.has("The goose"):
		if g.place.inside >= 0: _trail.clear()
		elif _trail.is_empty() or at.distance_to(_trail[0]) > 6.0: _trail = [at]
		elif at.distance_to(_trail[0]) > 1.3: # he's stepped off it, and there it is
			g.place.person("The goose", _trail[0].x, _trail[0].z, rad_to_deg(g.norb.rotation.y))
			g.place.things["@The goose"].reach = 0.9 # it doesn't get between him and what he's after
		return
	var it: Person = g.place.folk["The goose"]
	if _trail.is_empty() or at.distance_to(_trail[-1]) > 14.0: _trail = [at] # he's somewhere else all at once
	elif at.distance_to(_trail[-1]) > 0.35: _trail.append(at)
	if it.position.distance_to(_trail[0]) > 14.0: it.position = _trail[0]
	var far := it.position.distance_to(at)
	if far > 1.5 and not _trail.is_empty():
		it.speed = clampf(far * 1.3, 1.2, 6.0)
		var before := it.position
		it.position = it.position.move_toward(_trail[0], it.speed * dt)
		var d := it.position - before
		if d.length() > 0.001: it.turn(atan2(d.x, d.z))
		if it.position.distance_to(_trail[0]) < 0.05 and _trail.size() > 1: _trail.pop_front()
	else: it.speed = 0.0
	g.place.things["@The goose"].at = it.position
	_next -= dt
	if _next > 0.0 or far > 8.0: return
	for who: String in g.place.folk:
		var p: Person = g.place.folk[who]
		if who in ["Norb", "The goose"] or p.pose == "asleep" or p.position.distance_to(it.position) > 3.2: continue
		_next = 50.0
		var n := int(G.extra.plus.get("feared", 0))
		G.extra.plus["feared"] = n + 1
		Sound.play("honk", -6.0)
		g.ui.bark(p, NEAR_IT[n % NEAR_IT.size()])
		return


# ================================================================ the robot

static func robot(g: Game) -> void:
	var s := g.story
	G.owned = []
	Plus.begin({})
	G.flags["files"] = true
	var plain: Array = Cases.LIST.filter(func(c: Dictionary) -> bool: return c.has("q") and c.stops.size() > 1 and str(c.at).begins_with("@") and not c.stops.any(func(q: Dictionary) -> bool: return q.has("story") or q.has("cast") or q.has("beam") or q.has("play") or q.has("mini"))).slice(0, 8)
	if plain.size() < 8: push_error("ROBOT FAILED not enough cases to try")
	for k: String in WAYS:
		if k == "": continue
		G.extra.plus["way"] = k
		await g.go("pudding", "diner", 45.0)
		g.ui.fade(0.0, 0.0)
		await g.get_tree().process_frame
		if look("Wanda", Cast.look("Wanda")).get("hat", "") != ("fedora" if k == "hats" else Cast.look("Wanda").get("hat", "")): push_error("ROBOT FAILED the wrong hat")
		for c: Dictionary in plain:
			var told := await wrong(s, Cases.find(c.id))
			if told != {"hats": "", "goose": "told", "map": "", "sure": "back"}[k]: push_error("ROBOT FAILED a wrong guess, %s: %s" % [k, told])
			if k == "sure" and int(G.cases[c.id]) != Cases.find(c.id).stops.size() - 1: push_error("ROBOT FAILED it didn't go back: %s, at %s of %d" % [c.id, G.cases[c.id], Cases.find(c.id).stops.size()])
		G.cases.clear()
		if lost(g) != (k == "map"): push_error("ROBOT FAILED lost: " + k)
		if k == "goose":
			await g.go("pudding", "farm_road", 45.0)
			g.ui.fade(0.0, 0.0)
			var from := g.norb.position
			for i in 240:
				g.norb.position = from + Vector3(minf(i, 60) * 0.1, 0, 0) # along the road
				await g.get_tree().process_frame
			if not g.place.folk.has("The goose"):
				push_error("ROBOT FAILED there isn't a goose")
				return
			var it: Person = g.place.folk["The goose"]
			if it.position.distance_to(g.norb.position) > 3.0 or not it.visible: push_error("ROBOT FAILED the goose is lost: %.1f" % it.position.distance_to(g.norb.position))
			for i in HONKS.size(): await hello(s, "The goose")
		for who: String in ["Wanda", "Mom", "Kiran", "Dot", "Gus", "Carl", "Tammy", "Brad"]: await hello(s, who)
		if k == "map":
			for i in ASKED.size(): await _directions(s, "Wanda")
			if compass(Vector3.ZERO, Vector3(1, 0, 1)) != "south" or compass(Vector3.ZERO, Vector3(1, 0, -1)) != "east" or compass(Vector3.ZERO, Vector3(-1, 0, -1)) != "north": push_error("ROBOT FAILED the compass")
		G.flags["after_in"] = true
		if not medal("np_other"): push_error("ROBOT FAILED no medal")
		if chat(s, "Mom").is_empty(): push_error("ROBOT FAILED Mom can't stop it")
		await _enough(s)
		if way() != "" or g.place.folk.has("The goose") or lost(g) or not chat(s, "Mom").is_empty(): push_error("ROBOT FAILED it didn't stop: " + k)
	print("%d things that could be different" % (WAYS.size() - 1))

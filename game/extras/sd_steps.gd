class_name SdSteps
extends RefCounted
## On A Scale Of One To Five. Somebody's following him. They stop when he stops, only one step late. This time it's him who has to get away, and
## then there's nobody behind him, and he can go around and be behind THEM (chase.gd). SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_steps"): asked (how many of her questions he's answered), shaken (he got away), knows (it's over but for the talk), at, said [his answers].

const SIDE := {"id": "sd_steps", "n": 1.75, "title": "On A Scale Of One To Five", "sticker": "print",
	"lead": "Somebody's walking behind me. When I stop, they stop. They stop one step late.",
	"truth": "Four percent of people in Pudding Falls felt like they were being followed. So she followed them, to ask again. Now it's everybody."}
const HER := "Girl With A Clipboard"
const THING := "sd_st_pencil"
const AT := Vector3(228, 0, 92.6)
const GO := ["There. THERE. Steps. Small ones. I'm not turning around.", "They've started again. So have I."]
const SHOUTS := ["I KNOW you're there!", "I've got EYES back here! ...I don't!", "This is a FREE SIDEWALK!"]
const ASKS := [
	[[HER, "Excuse me. On a scale of one to five?"], ["Of WHAT?", "Five", "One. I'm very calm"], [[HER, "I can't tell you that. It would change your answer."], [HER, "Five. Thank you. You're my fifth five."], [HER, "You're sweating, though. I'll put \"one, wet\"."]]],
	[[HER, "And is it more on the left, or more on the right?"], ["It's BEHIND me", "The left", "Both. They take turns"], [[HER, "\"Behind.\" That's not on here. I'll draw you a box."], [HER, "Everybody says left. I'm left-handed. I hadn't thought of that."], [HER, "I'm going to need another page."]]],
	[[HER, "Last one. When did it start?"], ["1993", "About ten minutes ago", "Who SENT you?"], [[HER, "I only go back to September."], [HER, "Ten minutes. That matches."], [HER, "Mrs. Beem. She's got the scissors."]]]]
const FACTS := ["If you think somebody's staring at the back of your head, and you turn around, then they look at you. Because you turned around. So the test RUINS the test."]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func asked() -> int: return int(sub().get("asked", 0))
static func day() -> bool: return G.hour >= 8.0 and G.hour < 20.0
static func can(p: Place) -> bool:
	return p.key == "pudding" and Streets.STAGE >= 2 and (not Pace.new_game() or G.chapter > 7 or Cases.closed() >= 17 or Sides.at(SIDE.id) >= Sides.ON)


static func note() -> Dictionary:
	var p := Game.me.place
	if has("shaken"): return {"hint": "I got away. They're standing %s, looking for me. So now I'm behind them." % Chase.said(p, Chase.where(SIDE.id, AT)), "at": "@" + HER}
	if not day(): return {"hint": "Whoever it is goes home at night. They'll be back in the morning. Out on Biscuit Street.", "at": ""}
	return {"hint": "I'm being followed. If I run, and I take a couple of corners, they'll lose me. Then I can see who it is." if Chase.with(SIDE.id) else "They stopped when I stopped. They're somewhere near %s. I'll walk by, and I'll listen." % Chase.said(p, Chase.where(SIDE.id, AT)).trim_prefix("at "), "at": "" if Chase.with(SIDE.id) else "@" + HER}


static func got() -> Array:
	var l: Array = ["A pencil, on the sidewalk. It was still rolling.", "There's tooth marks on it. Small ones. So they're small, and they're nervous."]
	if asked() > 0: l.append("They caught up with me. They've got a clipboard. They've got questions.")
	if has("shaken"): l.append("I took a corner, and there was nobody behind me. That's the first time since 1993.")
	return l


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb": return
	if Sides.at(SIDE.id) == Sides.WAITING and not p.things.has(THING):
		var at := p.nearest_free(AT)
		p.put(THING, at.x, at.z, 0, {}, {"id": THING, "name": "A pencil", "reach": 1.6, "free": true})
	elif Sides.at(SIDE.id) != Sides.WAITING and p.things.has(THING): p.remove(THING)
	if not Sides.on(SIDE.id) or not day():
		if Game.me.busy == 0: Walks.let_go(p, HER)
	elif not (Walks.taken.has(HER) and p.folk.has(HER)): Walks.take(p, HER, p.nearest_free(Chase.where(SIDE.id, AT)))


static func tick(g: Game, _dt: float) -> void:
	if Chase.on() or g.place == null or g.place.key != "pudding" or not Sides.on(SIDE.id) or not day() or has("shaken") or not Walks.taken.has(HER) or not g.place.folk.has(HER) or g.tied() or g.place.inside >= 0 or not Chase.clear(g): return
	var q: Person = g.place.folk[HER]
	if q.position.distance_to(g.norb.position) < 11.0: _after(g)


static func _after(g: Game) -> void:
	if Bike.on: Bike.get_off(g)
	Chase.run(g, {"id": SIDE.id, "how": "shake", "n": g.place.folk[HER], "go": GO, "shouts": SHOUTS, "grace": 2.5, "then": func(what: String) -> void: over(g, what)})
	g.bark(Fresh.of(GO))


static func verb(id: String) -> String: return "Pick it up" if id == THING else ""
static func wants(id: String) -> bool: return id == THING and Sides.at(SIDE.id) == Sides.WAITING or id == "@" + HER and Sides.on(SIDE.id) and has("shaken")


static func use(s: Story, id: String) -> bool:
	if id != THING: return false
	var g := s.g
	await g.talk([["Norb", "It's a pencil. It's still rolling."], ["Norb", "I heard steps behind me, just now. I stopped, and they stopped."], ["Norb", "They stopped one step late."], ["Norb", "There's tooth marks on it. Small ones. ...Whoever it is, they've been waiting a while."]])
	Sides.begin(g, SIDE.id)
	var p := g.place
	var me := g.norb.position
	sub()["from"] = [me.x, me.z]
	people(p)
	var best := me
	for a in 12: # behind him, and not too near
		var at := p.nearest_free(me - g.norb.facing().rotated(Vector3.UP, (a - 6) * 0.25) * 8.5)
		if at.distance_to(me) > 6.5 and at.distance_to(me) < 11.0 and p.clear(at, me): best = at
	if best != me and p.folk.has(HER): p.folk[HER].position = best
	if day() and Chase.clear(g) and p.folk.has(HER): _after(g)
	return true


## She's caught up with him, or she's lost him.
static func over(g: Game, what: String) -> void:
	var p := g.place
	var q: Person = p.folk.get(HER)
	if q == null: return
	if what == "asked":
		var l: Array = ASKS[asked() % 3]
		var me := g.norb.position
		var from: Array = sub().get("from", [])
		if from.size() < 2 or Vector2(from[0], from[1]).distance_to(Vector2(me.x, me.z)) > 8.0: sub()["went"] = true
		sub()["from"] = [me.x, me.z]
		g.lock()
		g.face(q, g.norb)
		await g.talk([l[0]])
		var i := clampi(await g.ask(l[1]), 0, 2)
		g.hush()
		await g.talk([l[2][i]])
		sub()["asked"] = asked() + 1
		g.loose()
		if asked() < 3:
			g.bark(Fresh.of(["She's writing it down. Go. Go!", "Her head's down. NOW."]))
			G.save()
			return
		Chase._end()
		await _tell(g, q)
		return
	var at := Chase.rest_at(p, q.position)
	if at.distance_to(g.norb.position) < 6.0: at = q.position
	q.position = at
	p.things["@" + HER].at = at
	sub()["at"] = [at.x, at.z]
	sub()["shaken"] = true
	q.turn(atan2(at.x - g.norb.position.x, at.z - g.norb.position.z))
	Sides.found(g, SIDE.id, "There's nobody behind me. They're standing %s, turning around and around." % Chase.said(p, at))


static func first(s: Story, id: String) -> bool:
	if id != "@" + HER or not Sides.on(SIDE.id) or not Walks.taken.has(HER): return false
	if has("shaken"): await _tell(s.g, s.g.place.folk[HER])
	else: s.g.bark("Don't look at her. Keep walking.")
	return true


static func _tell(g: Game, q: Person) -> void:
	g.lock()
	g.face(q, g.norb)
	if has("shaken"):
		await g.talk([["Norb", "Looking for somebody?"], [HER, "AAH!"], [HER, "That's not how it works! I'm behind YOU!"]])
	elif not has("went"): await g.talk([["Norb", "All right! You've got me. It was the RUNNING that gave me away."], [HER, "You didn't run. You didn't walk. I've got it written down."], ["Norb", "I was BLENDING IN."]])
	else: await g.talk([["Norb", "All right! You've got me. You've been behind me for SIX BLOCKS."], [HER, "Four and a half. I've got it written down."]])
	await g.talk([["Norb", "Who do you work for?"], [HER, "Fourth grade."], ["Norb", "..."], [HER, "It's for the science fair. \"DO PEOPLE IN PUDDING FALLS FEEL LIKE THEY'RE BEING FOLLOWED?\""],
		["Norb", "Finally! Finally somebody's LOOKING into it! What have you got?"], [HER, "In September it was four percent."], ["Norb", "And now?"], [HER, "Well, people kept walking off before the last question. So I had to go after them."], [HER, "Now it's a hundred."],
		["Norb", "A HUNDRED PERCENT?"], [HER, "It goes up every time I check."], ["Norb", "That's the most important thing anybody's found out in this town."], [HER, "It's due Monday. I still need a conclusion."]])
	var i := clampi(await g.ask(["\"They ARE being followed\"", "\"Check less often\"", "\"Walk faster\""]), 0, 2)
	g.hush()
	await g.talk([[[HER, "\"They are being followed.\" By who?"], ["Norb", "Put \"UNKNOWN\"."], [HER, "It's a very good word. How do you spell it?"]], [[HER, "But then I wouldn't know."], ["Norb", "That's what I tell people about the moon."]],
		[[HER, "I tried that. The fast ones are the MOST worried."], ["Norb", "They'd have to be. Look who's behind them."]]][i])
	await g.talk([[HER, "Thank you for taking part. You were my best one. " + ("Most people only run for a block." if has("shaken") or has("went") else "Most people leave.")], ["Norb", "Here's your pencil."], [HER, "That's not mine."], ["Norb", "..."], ["Norb", "Then WHOSE is it?"]])
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 13 + (3 if has("shaken") else 0), "from the fourth grade, in an envelope marked SUBJECT 41")
	people(g.place)


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != THING: return false
	m.size = Vector3.ZERO
	m.bar(Vector3(-0.16, 0.03, 0), Vector3(0.12, 0.03, 0.05), 0.022, Color("f0b83a"), 0, 0.25, 6).bar(Vector3(0.12, 0.03, 0.05), Vector3(0.17, 0.03, 0.059), 0.014, Color("e8cfa0"), 0, 0.1, 6)
	m.bar(Vector3(-0.2, 0.03, -0.007), Vector3(-0.16, 0.03, 0), 0.024, Color("e88a9a"), 0, 0.2, 6)
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: one to five, " + t)
	var s := g.story
	var was := Settings.level
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	var p := g.place
	for level in 4:
		for slow: bool in [false, true]: # he runs for it, or he stands there
			Settings.level = level
			G.extra.erase("sides")
			g.set_hour(11.0, true)
			G.hour = 11.0
			Sides.put(SIDE.id, Sides.WAITING)
			Sides.nip(g, AT + Vector3(1, 0, 0))
			if not wants(THING) or not p.things.has(THING): return bad.call("there's no pencil")
			await use(s, THING)
			if not Chase.on(): return bad.call("nobody's after him")
			var took := 0.0
			for k in 5:
				var t := Chase.play(g, 0.0 if slow else 0.97, 60.0 if not slow else 9.0)
				took += maxf(t, 0.0)
				for j in 400: if g.busy > 0: await g.get_tree().process_frame
				if not Chase.on(): break
			for j in 200: if g.busy > 0: await g.get_tree().process_frame
			print("  level %d, %s: %.0f seconds, %d questions, away: %s" % [level, "standing" if slow else "running", took, asked(), has("shaken")])
			if slow:
				if asked() != 3 or has("shaken"): bad.call("she never gets to the end of it")
			elif not has("shaken"): bad.call("he can't get away on level %d" % level)
			else: await first(s, "@" + HER)
			if Sides.at(SIDE.id) != Sides.DONE or Walks.taken.has(HER): return bad.call("it isn't over")
	Settings.level = was
	if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("sides")
	print("ROBOT thank you for taking part")

class_name KnRace
extends RefCounted
## Cardio (knacks.gd): three races on foot against the Jogging Man, each longer than the last. There's no clock. There's him, the arrow, and
## Norb's breath (wind.gd): whoever runs it all out at the start walks the end of it. SPOILERS: docs/spoilers/knacks-SPOILERS.md

const HIM := "Jogging Man"
const FROM := "square"
## "pace" is his, in meters a second, on Gentle and on anything else.
const LIST := [
	{"id": "race_1", "at": 2, "to": "et_ic", "where": "the ice cream place", "pace": [2.75, 3.0], "pay": 4, "won": [[HIM, "You're not even... you ARE out of breath!"], ["Norb", "I'm between breaths."], [HIM, "That's the most fun I've had since the dog!"]]},
	{"id": "race_2", "at": 5, "to": "cv_rec", "where": "the rec center", "pace": [2.9, 3.2], "pay": 7, "won": [[HIM, "How? You're wearing SANDALS!"], ["Norb", "There's less to lift."], [HIM, "..."], [HIM, "I paid a hundred and forty dollars for these."]]},
	{"id": "race_3", "at": 8, "to": "cv_mid", "where": "the middle school", "pace": [2.95, 3.25], "pay": 12, "won": [[HIM, "Wait. Wait, wait. I've got to..."], [HIM, "..."], ["Norb", "You've stopped."], [HIM, "I've stopped."], ["Norb", "What happens?"], [HIM, "...It's quiet. There's a bird."],
		["Norb", "That's a sparrow."], [HIM, "Has he always been there?"]]}]
const LOST := [[[HIM, "Good race! You were right behind me! In the sense of behind!"], ["Norb", "I was pacing myself. I overdid it."]], [[HIM, "So close! I could HEAR you!"], ["Norb", "Everybody could hear me."]],
	[[HIM, "Tip! Walk before you HAVE to! Then run again!"], ["Norb", "That's the best advice I've ever hated."]]]
const SHOUTS := ["Lovely form! What IS it?", "Breathe! It's free!", "I'm not even at my second wind!", "Left! It's LEFT! ...It's sort of left!", "Is that you or a truck?"]

static var _on := {} # {"q", "p": place, "him": Person, "way": path, "was": errand, "said": seconds, "t"}


static func on() -> bool: return not _on.is_empty()
static func _tape(g: Game) -> bool: return g.errand.size() > 1 and g.errand[1] == "kn_tape"


static func next() -> Dictionary: # the first he hasn't won, and after that whichever's the longest he can run
	var last := {}
	for q: Dictionary in LIST:
		if not Knacks.can("cardio", q.at): break
		last = q
		if not Knacks.did(q.id): break
	return last


static func chat(s: Story, who: String) -> Array:
	if who != HIM or s.g.place.key != "pudding" or on() or not Knacks.shown(s): return []
	var q := next()
	if q.is_empty(): return [["Race him" + Knacks.how("cardio", 2), func() -> void: s.g.bark("He said, \"To where?\" I looked at the corner, and my knees said no. Out LOUD.")]]
	return [["Race him to %s" % q.where, func() -> void: await start(s, q)]]


static func start(s: Story, q: Dictionary) -> void:
	var g := s.g
	var p := g.place
	if ResourceLoader.exists("res://extras/chase.gd") and load("res://extras/chase.gd").call("on"): return g.bark("One thing at a time. I've only got the two legs.") # he's after somebody
	if Bike.on: return g.bark("He says it has to be on foot. He's looking at my bell.")
	g.lock()
	await g.talk([["Norb", "From the square, to %s. On foot." % q.where], [HIM, "You're ON! I mean, I was going that way! I'm always going that way!"]])
	await g.ui.fade(1.0, 0.35)
	var to: Vector3 = p.nearest_free(p.spots[q.to] + Vector3(0, 0, 1.0))
	if not p.things.has("kn_tape"): p.put("kn_tape", to.x, to.z, 0, {}, Places.u("kn_tape", "The finish", "It says FINISH. It's a really good word.", {"free": true, "reach": 0.9}))
	var from: Vector3 = p.nearest_free(p.spots[FROM])
	g.norb.position = from
	var him := KnFolk.bring(p, HIM, p.nearest_free(from + Vector3(1.0, 0, 0.6)))
	var way := p.path(him.position, to)
	for n: Person in [g.norb, him]: n.turn(atan2(way[mini(1, way.size() - 1)].x - from.x, way[mini(1, way.size() - 1)].z - from.z), true)
	_on = {"q": q, "p": p, "him": him, "way": way, "was": g.errand, "said": 7.0, "t": 0.0, "to": to}
	g.errand = ["pudding", "kn_tape", "The finish, at %s" % q.where] # and whoever plays without the arrow can follow him
	Wind.reset()
	G.fizz = maxf(G.fizz, 0.5)
	p.enter(g.norb.position)
	await g.ui.fade(0.0, 0.35)
	for t: String in ["READY!", "STEADY!"]:
		Sound.play("tick")
		g.bark(t, him)
		await g.wait(0.8)
	Sound.play("whistle" if ResourceLoader.exists("res://sounds/whistle.ogg") else "bell")
	g.bark("GO!", him)
	g.loose()


static func tick(g: Game, dt: float) -> void:
	if _on.is_empty(): return
	if _on.p != g.place or not is_instance_valid(_on.him) or G.hero != "Norb":
		stop(g)
		return
	if Bike.on:
		stop(g)
		g.bark("I got on the bike. That's the end of the race. He's right. It's cheating with a bell on.")
		return
	_on.t += dt
	_on.said -= dt
	var way: PackedVector3Array = _on.way
	var there := KnFolk.step(_on.him, way, Settings.by(_on.q.pace[0], _on.q.pace[1]), dt)
	_on.way = way
	var far: float = _on.him.position.distance_to(g.norb.position)
	if _on.said <= 0.0 and far < 9.0:
		_on.said = 8.0
		g.bark(Fresh.of(SHOUTS), _on.him)
	var mine: bool = Vector2(g.norb.position.x - _on.to.x, g.norb.position.z - _on.to.z).length() < 1.5
	if mine or there or _on.t > 400.0: _finish(g, mine)


static func _finish(g: Game, won: bool) -> void:
	var o := _on
	_on = {}
	g.errand = o.was
	var p: Place = o.p
	g.lock()
	g.norb.speed = 0.0
	if not won: # he comes back for him, or else they'd be talking across three streets
		await g.ui.fade(1.0, 0.3)
		g.norb.position = p.nearest_free(o.to + Vector3(-0.9, 0, 0.8))
		p.enter(g.norb.position)
	else: Sound.play("win")
	var him: Person = o.him
	if is_instance_valid(him):
		if won and him.position.distance_to(o.to) > 5.0: await g.ui.fade(1.0, 0.3)
		him.position = p.nearest_free(o.to + Vector3(0.9, 0, 0.6))
		him.speed = 0.0
		g.face(him, g.norb)
		g.face(g.norb, him)
	await g.ui.fade(0.0, 0.3)
	var q: Dictionary = o.q
	var first := won and not Knacks.did(q.id)
	var n := Knacks.num("race_lost")
	if won: await g.story._case_talk(q.won if first else [[HIM, "AGAIN! You got me AGAIN! Same time tomorrow? Or now?"]])
	else:
		await g.story._case_talk(LOST[n % LOST.size()])
		Knacks.box()["race_lost"] = n + 1
	if p.things.has("kn_tape"): p.remove("kn_tape")
	g.loose()
	Traits.learn("cardio", 10.0 if won else 5.0)
	if first:
		Knacks.done(q.id)
		Purse.earn(g, q.pay, "He says it was in his shoe. For emergencies.")
	if q.id == "race_3" and first and is_instance_valid(him): await g.wait(0.5)
	KnFolk.leave(g)
	G.save()


static func stop(g: Game) -> void:
	var o := _on
	_on = {}
	if not o.is_empty() and is_instance_valid(o.p) and o.p.things.has("kn_tape"): o.p.remove("kn_tape")
	if _tape(g): g.errand = o.get("was", [])
	KnFolk.away()


## How long it takes him, running when he can and walking when he must, along the same way. For the robot.
static func _time(p: Place, far: float) -> float:
	var left := 1.0
	var t := 0.0
	var rest := false
	while far > 0.0 and t < 600.0:
		if rest and left >= 0.95 or not rest and left <= 0.06: rest = not rest
		left = clampf(left + (0.1 / Wind.back() * 0.5 if rest else -0.1 / Wind.lasts()), 0.0, 1.0)
		far -= 0.1 * (2.55 if rest else 4.5 * 0.93 * lerpf(0.84, 1.0, clampf(left / 0.35, 0.0, 1.0)))
		t += 0.1
	return t


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: race, " + t)
	await g.go("pudding", "square")
	Knacks.box().clear()
	G.chapter = maxi(G.chapter, 2)
	G.skills["cardio"] = 0.0
	if chat(g.story, HIM).size() != 1 or not next().is_empty(): bad.call("he can race at nothing")
	for q: Dictionary in LIST:
		G.skills["cardio"] = Traits.need(q.at)
		if next() != q: bad.call("it isn't %s's turn" % q.id)
		for win: bool in [false, true]:
			await start(g.story, q)
			var o := _on
			if o.is_empty() or not _tape(g): return bad.call("it didn't start")
			var far := 0.0
			for i in range(1, o.way.size()): far += o.way[i - 1].distance_to(o.way[i])
			var his: float = far / Settings.by(q.pace[0], q.pace[1])
			var mine := _time(g.place, far)
			if not win: print("RACE %s: %d m, him %.0f s, Norb %.0f s" % [q.id, far, his, mine])
			if mine > his * 0.95 or mine < his * 0.6: bad.call("%s isn't a fair race: %.0f and %.0f" % [q.id, his, mine])
			if win: g.norb.position = o.to
			for i in 9000:
				if _on.is_empty(): break
				tick(g, 0.05)
			for i in 200:
				if g.busy == 0: break
				await g.get_tree().process_frame
			if on() or g.busy != 0 or g.place.things.has("kn_tape"): bad.call("it didn't end")
			if Knacks.did(q.id) != win: bad.call("%s, won: %s" % [q.id, win])
			await g.wait(0.6)
			KnFolk.away()
	if g.place.folk.keys().any(func(k: String) -> bool: return k.begins_with(KnFolk.NAME)): bad.call("he's still here")

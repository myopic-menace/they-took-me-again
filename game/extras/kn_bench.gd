class_name KnBench
extends RefCounted
## Sitting (knacks.gd): a man who sits well enough has room beside him. Somebody comes over, sits down and says something. One each
## time he sits down on a park bench, with a rest in between, and nobody comes twice. SPOILERS: docs/spoilers/knacks-SPOILERS.md

const REST := 150.0
const LIST := [
	{"id": "bench_tom", "at": 2, "who": "Man With One Tomato", "say": [["Man With One Tomato", "Is there room for two?"], ["Norb", "There's room for one and a half."], ["Man With One Tomato", "That's us."],
		["Norb", "Does he want the sunny end?"], ["Man With One Tomato", "He's had his sun. Ten minutes a side."], ["Norb", "What happens if he gets more?"], ["Man With One Tomato", "He'd be a different tomato."]]},
	{"id": "bench_cape", "at": 2, "who": "Kid In A Cape", "say": [["Kid In A Cape", "Are you a statue?"], ["Norb", "No."], ["Kid In A Cape", "I can sit as long as you can."], ["Norb", "Go ahead."],
		["Kid In A Cape", "..."], ["Kid In A Cape", "Who won?"], ["Norb", "That was four seconds."], ["Kid In A Cape", "How long did YOU do?"], ["Norb", "I started in 2007."], ["Kid In A Cape", "...Do you need a snack?"]]},
	{"id": "bench_cup", "at": 2, "who": "Lady With A Full Cup", "say": [["Lady With A Full Cup", "Don't get up, dear. It'll rock."], ["Norb", "I wasn't going to."], ["Lady With A Full Cup", "Marjorie said that. Then she sneezed."],
		["Lady With A Full Cup", "You're very still."], ["Norb", "I practice at home. I've got a chair."], ["Lady With A Full Cup", "..."], ["Lady With A Full Cup", "Would you hold it? Only for a minute."], ["Norb", "..."], ["cup", "Norb"], ["Norb", "I've got it."],
		["Lady With A Full Cup", "Well, look at that. I've got thumbs."], ["cup", "back"]]},
	{"id": "bench_pilot", "at": 5, "who": "Retired Pilot", "say": [["Retired Pilot", "Thirty one years, I sat down for a living."], ["Norb", "How was it?"], ["Retired Pilot", "Good view. You can't pull over."], ["Norb", "Did you ever see anything? Up there?"],
		["Retired Pilot", "A fella in 14C asked me that every week. I told him to look out the left side."], ["Norb", "What was on the left side?"], ["Retired Pilot", "Cleveland. He was thrilled."]]},
	{"id": "bench_side", "at": 5, "who": "Woman With Daffodils", "say": [["Woman With Daffodils", "You've left his side open."], ["Norb", "I can move over."], ["Woman With Daffodils", "Don't you dare, dear. You're keeping the wind off."],
		["Woman With Daffodils", "He sat like that. Both feet flat, like he was guarding something."], ["Norb", "I am guarding something."], ["Woman With Daffodils", "Are you? What?"], ["Norb", "...Your side."]]},
	{"id": "bench_mime", "at": 5, "who": "Town Mime", "say": [["Town Mime", "..."], ["Norb", "Is that a door?"], ["Town Mime", "..."], ["Norb", "After you."], [null, "creak"], ["Norb", "You've put a window in. It's brighter over here."],
		["Town Mime", "..."], ["Norb", "No, I like the drapes."]]},
	{"id": "bench_gramps", "at": 8, "who": "Grandpa On A Bench", "say": [["Grandpa On A Bench", "You're in my office."], ["Norb", "I didn't see a sign."], ["Grandpa On A Bench", "It's at the printer's. Sit, sit."], ["Norb", "What kind of work is it?"],
		["Grandpa On A Bench", "Pigeons. Deliveries, mostly."], ["Norb", "Are you hiring?"], ["Grandpa On A Bench", "There's a fella retires in the spring."], ["Norb", "Who?"], ["Grandpa On A Bench", "Me. You'd start on crumbs."]]},
	{"id": "bench_coat", "at": 8, "who": "Man In A Long Coat", "pay": 10, "say": [["Man In A Long Coat", "The pigeon flies at midnight."], ["Norb", "They don't fly at night. They can't see."], ["Man In A Long Coat", "..."],
		["Man In A Long Coat", "Nine years, I've been saying that on benches. They nod, and they hand me an envelope."], ["Norb", "What's in the envelope?"], ["Man In A Long Coat", "Ten dollars. I thought it was for the pigeon."],
		["Man In A Long Coat", "You have this one."]]},
]


## Whoever's next, if it's been long enough and he's good enough at it.
static func next() -> Dictionary:
	if G.seconds < float(Knacks.box().get("bench_next", 0.0)) and float(Knacks.box().get("bench_next", 0.0)) < G.seconds + REST + 1.0: return {}
	for q: Dictionary in LIST: if not Knacks.did(q.id) and Knacks.can("sit", q.at): return q
	return {}


## He's just sat down on one. True if somebody joined him, and then there's no need for him to talk to himself.
static func join(g: Game, bench: Vector3, turn: float) -> bool:
	var q := next()
	if q.is_empty() or g.hour < 7.0 or g.hour > 21.0 or not g.story.cases_open(): return false
	var p := g.place
	var side := Vector3(cos(turn), 0, -sin(turn)) # his left, sitting down
	var front := Vector3(sin(turn), 0, cos(turn))
	g.lock()
	KnFolk.away()
	var was: Variant = p.folk.get(q.who)
	var from: Vector3 = was.position if was != null and is_instance_valid(was) and was.position.distance_to(bench) < 12.0 else p.nearest_free(bench + side * 6.5 + front * 3.0)
	await g.wait(1.6)
	var n := KnFolk.bring(p, q.who, from)
	var way := p.path(from, p.nearest_free(bench + side * 0.45 + front * 0.9))
	var t := 0.0
	while is_instance_valid(n) and g.place == p and t < 9.0 and not g.robot:
		if g.get_tree().paused:
			await g.get_tree().process_frame
			continue
		var dt := g.get_process_delta_time()
		t += dt
		if KnFolk.step(n, way, 2.4 if q.who == "Kid In A Cape" else 1.5, dt): break
		if t > 1.0: g.norb.position = g.norb.position.lerp(bench - side * 0.4 + front * 0.08, minf(1.0, dt * 4.0)) # he makes room
		await g.get_tree().process_frame
	if not is_instance_valid(n) or g.place != p:
		g.loose()
		return true
	g.norb.position = bench - side * 0.4 + front * 0.08
	n.speed = 0.0
	n.position = bench + side * 0.4 + front * 0.08
	n.turn(turn, true)
	n.pose = "sit"
	Sound.play("creak", -16.0)
	await g.wait(0.7)
	var held: Node = null
	for l: Array in q.say:
		if l[0] == "cup": # it goes from her hands into his, and back
			if held == null: held = n.get_child(-1)
			held.reparent(g.norb if l[1] == "Norb" else n, false)
		elif l[0] == null:
			g.hush()
			Sound.play(l[1], -8.0)
			await g.wait(0.7)
		else: await g.say(l[0], l[1])
	g.hush()
	g.loose()
	Knacks.box()["bench_next"] = G.seconds + REST
	if q.has("pay"): Purse.earn(g, q.pay)
	G.nerve = 1.0
	Traits.learn("sit", 8.0)
	Traits.learn("talk", 1.5)
	Knacks.done(q.id)
	KnFolk.leave(g)
	return true


## Everybody sits down once, one at a time, and nobody's left on the bench.
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: bench, " + t)
	G.skills["sit"] = Traits.need(1)
	await g.go("pudding", "square")
	g.set_hour(12.0, true)
	Knacks.box().clear()
	var id := "pk_sit_big"
	g.norb.position = g.place.nearest_free(g.place.things[id].at + Vector3(0, 0, 1.2))
	await g.story.use(id)
	if LIST.any(func(q: Dictionary) -> bool: return Knacks.did(q.id)): bad.call("somebody came at level 1")
	for lv: int in Knacks.AT:
		G.skills["sit"] = Traits.need(lv)
		for i in 6:
			Knacks.box()["bench_next"] = 0.0
			await g.story.use(id)
			await g.wait(0.1)
			KnFolk.away()
		for q: Dictionary in LIST: if Knacks.did(q.id) != (q.at <= lv): bad.call("%s at level %d" % [q.id, lv])
	if g.place.folk.keys().any(func(k: String) -> bool: return k.begins_with(KnFolk.NAME)) or g.busy != 0: bad.call("somebody's still there")
	print("BENCH: %d sat down" % LIST.size())

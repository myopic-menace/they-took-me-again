class_name StandIn
extends RefCounted
## Standing in. Three people in town have got jobs that nobody's covering, and Norb will do anything once: the paper round, the
## crossing on Maple Street, and the lost property window. It isn't a job. It's three AFTERNOONS. The games are in standin_games.gd.
##
## They're dealt again every time, and they grow with him: three stars, and the next one's a grade harder, with something the
## matter with it (TWISTS). He can always ask for an easier one. The town remembers how it went: a window he's broken has boards
## on it on the next round, and somebody whose mat he always hits leaves something out for him.
##
## Extras.box("standin"): <job>: {"grade", "stars" (the most), "best" (in points), "runs", "paid" (when), "had" [twists]},
## "broken" {who: 1}, "mats" {who: how often}, "talk" [[who, words, when]], "met" [jobs]

const NEWS := {"standin": {"when": ["card", 10], "in": "pudding", "thing": "si_papers", "say": ["Somebody's got to do it", "The paper route, the crossing, and the lost and found. They're all short of a person. I'm a PERSON."], "c": "9ad07a"}}
const KEEPS := ["standin"]
const HATS := [["si_cap", "The Regional Cap", "It says \"PRESS\". You're not supposed to press it. I've PRESSED it.", "won"]]
const MEDALS := {"si_three": ["Pillar Of The Community", "Three stars, three jobs, no contract. That's called being a FREELANCER.", "Get three stars at each of the jobs he stands in for."],
	"si_grade": ["Employee Of The Year", "They've run out of ways to make it harder. I've asked.", "Get to the top grade at one of them."]}
const FACTS := ["In New York they used to fold a paper so that it'd fly. Now it's on a PHONE. You can't hit a dog with a PHONE.", "The man who invented the crosswalk never got to the other side. I can't prove that.",
	"The most common thing on lost and found shelves is one umbrella. Not umbrellas. It's the SAME one.", "The first stop sign was in Detroit. It was white. Nobody stopped. They thought it was SHY.",
	"Pigeons know when it's safe to cross. They've got the whole street TIMED.", ["pudding", "Every newspaper's upside down to somebody."], ["@Sheriff Buckley", "Finders keepers isn't the law, Sheriff. I've looked it up. It's only a RHYME."]]

const JOBS := {
	"round": {"name": "The Paper Route", "id": "si_papers", "at": [47.6, 43.3], "thing": "A wagon full of papers", "verb": "Do the paper route",
		"first": [["Norb", "It's a wagon. There's forty papers in it, and a note. \"BACK'S GONE. SOMEBODY ELSE THROW THEM. R. PAPERBOY.\""], ["Norb", "I've got two arms. I've got a wagon, and it's DOWNHILL. What else is there to know?"]],
		"how": "The doormat's best. Not the windows. NOT the windows."},
	"cross": {"name": "The Crossing", "id": "si_sign", "at": [44.7, 36.7], "thing": "A stop sign on a stick", "verb": "Mind the crossing",
		"first": [["Norb", "\"CROSSING GUARD WANTED. LAST ONE CROSSED.\" There's a sign, on a stick. There's a VEST."], ["Norb", "It says STOP on both sides. I've been waiting my whole life to be this CLEAR."]],
		"how": "Stop the cars. Wave the people over. Not the other way around."},
	"lost": {"name": "Lost Property", "id": "si_lost", "at": [82.5, 36.4], "thing": "The lost property table", "verb": "Mind the lost property",
		"first": [["Norb", "It's the lost property. The Sheriff's lost the man who does it."], ["Norb", "People come up, and they describe things. BADLY. I've been waiting for people to describe things to me since I was SIX."]],
		"how": "Listen to what they say. One thing on the shelf fits. Sometimes nothing does."},
}
const GRADES := ["First day", "Second day", "They know my name", "Old hand", "Nobody does it better", "It's a calling", "Legend"]
const TWISTS := {
	"round": {"wind": ["A BIT OF A BREEZE", "Watch the flag. The papers do."], "fog": ["FOG", "I can see as far as my own feet. They're not on the route."], "sunday": ["THE SUNDAY EDITION", "It's got nine sections. It's like throwing a DOG."], "dogs": ["DOG DAY", "They're all out. They've had a MEETING."], "wet": ["SPRINKLERS", "Every lawn's on. If it lands on grass, it's SOUP. Mats only."]},
	"cross": {"rush": ["RUSH HOUR", "All seven cars. At the same TIME."], "slick": ["IT'S BEEN RAINING", "They can't stop. They'd LIKE to. Give them more room."], "ducks": ["DUCK SEASON", "They're moving house. All of them. In a LINE."], "jog": ["FUN RUN", "They don't stop. They CAN'T stop. It's for charity."]},
	"lost": {"fib": ["EVERYBODY'S A BIT WRONG", "One thing each of them says isn't so. Just the ONE."], "back": ["OPPOSITE DAY", "It's all backward. Every WORD of it. It's nobody's fault."], "quiet": ["MUMBLERS", "They only say one thing at a time. I've got to WAIT for it."]},
}
const PAY := [2, 5, 8, 12]
const AGAIN := 300.0 # seconds till it's a whole day's pay again
const DONE := {"round": ["It's all over the STREET. Some of it's in the right houses.", "They've got news. Most of them've got windows.", "That's a good route. I've got ink on my BEARD.", "EVERY one. I don't throw papers. I ADDRESS them."],
	"cross": ["Everybody's home. Not on the side they WANTED.", "They got over. Some of them said thank you. One of them was a DUCK.", "That's a tidy crossing. I've got an ARM now.", "Not a scratch. Not a HONK. Moses had it easier, he only did it ONCE."],
	"lost": ["They've all got SOMETHING. It's a start.", "Half of them are happy. The other half have got a new umbrella.", "Nearly all of it's gone home. The shelf looks LONELY.", "All of it. Every one. I looked them in the eye, and I KNEW."]}


static func box() -> Dictionary: return Extras.box("standin")
static func sub(k: String) -> Dictionary: return box().get_or_add(k, {})
static func num(job: String, k: String) -> int: return int(box().get(job, {}).get(k, 0))
static func ready() -> bool: return G.did("files") and G.special == "" and G.hero == "Norb" and Pace.open("standin")
static func grade(job: String) -> int: return clampi(num(job, "grade"), 0, GRADES.size() - 1)
static func medal(id: String) -> bool: return JOBS.keys().all(func(k: String) -> bool: return num(k, "stars") == 3) if id == "si_three" else JOBS.keys().any(func(k: String) -> bool: return grade(k) == GRADES.size() - 1)


static func job_of(id: String) -> String:
	for k: String in JOBS: if JOBS[k].id == id: return k
	return ""


static func left() -> Array:
	var n := 0
	for k: String in JOBS: n += num(k, "stars")
	return [["Stars for standing in", n, JOBS.size() * 3, "The paper route, the crossing, and the lost and found, all on Maple Street.", "There's a wagon full of papers on Maple Street."]] if ready() else []


static func people(p: Place) -> void:
	if p.key != "pudding" or not ready() or Game.me and Game.me.story.now.get("no_cases", false): return
	for k: String in JOBS:
		var j: Dictionary = JOBS[k]
		if not p.things.has(j.id): p.put(j.id, j.at[0], j.at[1], 0, {}, {"id": j.id, "name": j.thing, "reach": 1.7, "free": true})


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"si_papers":
			m.box(Vector3(0, 0.32, 0), Vector3(0.95, 0.06, 0.5), Color("b83230"))
			for z: float in [-0.25, 0.25]: m.box(Vector3(0, 0.42, z), Vector3(0.95, 0.16, 0.04), Color("c83a36"))
			for x: float in [-0.47, 0.47]: m.box(Vector3(x, 0.42, 0), Vector3(0.04, 0.16, 0.5), Color("c83a36"))
			for q: Vector2 in [Vector2(-0.3, 0.29), Vector2(0.3, 0.29), Vector2(-0.3, -0.29), Vector2(0.3, -0.29)]: m.ball(Vector3(q.x, 0.15, q.y), Vector3(0.15, 0.15, 0.035), Color("26262a"))
			for i in 9: m.at(Vector3(-0.3 + (i % 3) * 0.3, 0.44 + (i / 3) * 0.09, (i % 2) * 0.1 - 0.05), Vector3(0, i * 13 - 40, 0)).box(Vector3.ZERO, Vector3(0.26, 0.09, 0.36), Color("ece6d6")).box(Vector3(0, 0, 0), Vector3(0.27, 0.1, 0.05), Color("c89a5a")).at()
			m.bar(Vector3(0.48, 0.34, 0), Vector3(0.95, 0.75, 0), 0.02, Color("26262a"))
		"si_sign":
			m.cyl(Vector3.ZERO, 0.2, 0.16, 0.06, Color("4a4a50")).cyl(Vector3(0, 0.04, 0), 0.025, 0.025, 1.45, Color("d8c8a0"))
			m.at(Vector3(0, 1.62, 0), Vector3(90, 0, 0)).cyl(Vector3(0, -0.02, 0), 0.3, 0.3, 0.04, Color("c8302a"), 0, 0, 8).at()
			m.say(Vector3(0, 1.62, 0.04), Vector3.ZERO, "STOP", 0.18, Color("fff8ea"))
			m.box(Vector3(0.0, 0.98, 0.06), Vector3(0.42, 0.5, 0.05), Color("e8e83a"), 0, 0.25).box(Vector3(0, 0.98, 0.09), Vector3(0.42, 0.07, 0.01), Color("f4f4f0"), 0, 0.5)
		"si_lost":
			m.box(Vector3(0, 0.72, 0), Vector3(1.4, 0.06, 0.6), Color("8a6a48"), 1)
			for q: Vector2 in [Vector2(-0.62, -0.24), Vector2(0.62, -0.24), Vector2(-0.62, 0.24), Vector2(0.62, 0.24)]: m.box(Vector3(q.x, 0.35, q.y), Vector3(0.06, 0.7, 0.06), Color("6a5038"))
			m.box(Vector3(0, 0.55, 0.31), Vector3(1.2, 0.26, 0.02), Color("f0e8d0")).say(Vector3(0, 0.55, 0.33), Vector3.ZERO, "LOST PROPERTY", 0.13, Color("3a2a20"))
			m.bar(Vector3(-0.5, 0.78, 0.1), Vector3(-0.1, 0.78, -0.1), 0.045, Color("3a6ab8")).ball(Vector3(0.12, 0.86, 0.02), Vector3(0.1, 0.11, 0.1), Color("b88850")).ball(Vector3(0.12, 1.0, 0.02), Vector3(0.075, 0.075, 0.075), Color("b88850"))
			m.box(Vector3(0.46, 0.86, 0), Vector3(0.36, 0.22, 0.2), Color("7a3a3a"))
		_: return false
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "si_cap": return false
	m.cyl(Vector3(0, y - 0.01, 0), 0.2, 0.17, 0.12, Color("7a6a50"), 15, 0, 18).ball(Vector3(0, y + 0.1, 0), Vector3(0.21, 0.05, 0.21), Color("8a7a5c"), 15)
	m.at(Vector3(0, y + 0.01, 0.15), Vector3(14, 0, 0)).box(Vector3(0, 0, 0.05), Vector3(0.28, 0.014, 0.13), Color("5a4c38")).at()
	m.box(Vector3(0.12, y + 0.1, 0.16), Vector3(0.14, 0.09, 0.01), Color("fff6dc")).say(Vector3(0.12, y + 0.1, 0.168), Vector3.ZERO, "PRESS", 0.035, Color("3a2a20"))
	return true


static func wants(id: String) -> bool:
	var k := job_of(id)
	return k != "" and num(k, "runs") == 0


static func verb(id: String) -> String: return JOBS[job_of(id)].verb if job_of(id) != "" else ""


static func use(s: Story, id: String) -> bool:
	var job := job_of(id)
	if job == "": return false
	var g := s.g
	if not s.cases_open():
		g.bark("Not NOW. I've got something on already. I've got a whole CASE on.")
		return true
	var j: Dictionary = JOBS[job]
	if job not in box().get_or_add("met", []):
		box().met.append(job)
		await Workshop.say(s, j.first)
	var n := grade(job)
	var opts := ["Do it. (%s)" % GRADES[n]]
	if n > 0: opts.append("An easier one. (%s)" % GRADES[n - 1 - int(n > 3)])
	opts.append("Not today.")
	g.lock()
	s.right = 0
	var i := await g.ask(opts)
	s.right = -1
	g.hush()
	g.loose()
	if i < 0 or i == opts.size() - 1: return true
	if i == 1: n = n - 1 - int(n > 3)
	await work(s, job, n)
	return true


## What's the matter with it today. Nothing, on the first day. Two things, once he's very good.
static func deal(job: String, n: int) -> Array:
	if n == 0: return []
	var had: Array = sub(job).get_or_add("had", [])
	var l: Array = TWISTS[job].keys().filter(func(k: String) -> bool: return k not in had)
	if l.is_empty():
		had.clear()
		l = TWISTS[job].keys()
	var a: String = l.pick_random()
	had.append(a)
	if n < 4: return [a]
	var other: Array = TWISTS[job].keys().filter(func(k: String) -> bool: return k != a and not (a in ["fib", "back"] and k in ["fib", "back"]))
	return [a, other.pick_random()]


static func make(job: String, o: Dictionary) -> Mini: return StandInGames.Round.new(o) if job == "round" else StandInGames.Cross.new(o) if job == "cross" else StandInGames.Lost.new(o)


static func work(s: Story, job: String, n: int) -> void:
	var g := s.g
	var tw := deal(job, n)
	for k: String in tw: await Workshop.say(s, [["Norb", "\"%s.\" %s" % [TWISTS[job][k][0], TWISTS[job][k][1]]]])
	if tw.is_empty(): await Workshop.say(s, [["Norb", JOBS[job].how]])
	var m: Mini = make(job, {"grade": n, "twists": tw, "broken": sub("broken").keys(), "mats": sub("mats").duplicate()})
	var k := await g.play(m)
	if k < 0.0: return # he's thought better of it
	await finish(s, job, n, m)


static func finish(s: Story, job: String, n: int, m: Mini) -> void:
	var g := s.g
	var stars: int = m.stars()
	var d := sub(job)
	d["runs"] = int(d.get("runs", 0)) + 1
	var new_ := maxi(0, stars - int(d.get("stars", 0)))
	d["stars"] = maxi(stars, int(d.get("stars", 0)))
	var record: bool = m.points > int(d.get("best", 0)) and int(d.runs) > 1
	d["best"] = maxi(m.points, int(d.get("best", 0)))
	var up := stars == 3 and n == grade(job) and n < GRADES.size() - 1
	if up: d["grade"] = n + 1
	var full := not d.has("paid") or G.seconds - float(d.paid) > AGAIN
	if full: d["paid"] = G.seconds
	var tips: int = mini(m.tips, 4)
	g.bark(DONE[job][stars])
	Purse.earn(g, (PAY[stars] if full else 2) + tips, "%s  %s%s" % ["★".repeat(stars) + "☆".repeat(3 - stars), JOBS[job].name, "" if full else ". (He's had today's pay. That's a tip.)"])
	G.points += new_
	if up: g.ui.toast("Moved up: %s" % GRADES[n + 1], "It's a bit harder, next time. And there'll be something the matter with it.", UI.AMBER)
	elif record: g.ui.toast("Best yet: %d" % m.points, JOBS[job].name, UI.AMBER)
	for q: Array in m.talk: tell(q[0], q[1])
	if job == "round":
		for w: String in sub("broken").keys(): # they've had a man in
			if w not in m.smashed: sub("broken").erase(w)
		for w: String in m.smashed: sub("broken")[w] = 1
		for w: String in m.hits: sub("mats")[w] = int(sub("mats").get(w, 0)) + 1
	if medal("si_three") and "si_cap" not in G.owned: await s._new_hat("si_cap")
	Medals.give(g)
	G.save()


## Something for somebody to bring up, the next time.
static func tell(who: String, words: String) -> void:
	var l: Array = box().get_or_add("talk", [])
	for q: Array in l.duplicate(): if q[0] == who: l.erase(q)
	l.append([who, words, G.seconds])
	while l.size() > 6: l.pop_front()


static func hello(s: Story, who: String) -> bool:
	if not ready() or s.now.get("no_cases", false) or not s.cases_open(): return false
	for q: Array in box().get("talk", []):
		if q[0] != who or G.seconds - float(q[2]) < 45.0: continue
		box().talk.erase(q)
		await s.g.talk([[who, q[1]]])
		return true
	return false


static func play(w: String) -> Mini: # for the pictures: round, round_fog, cross, lost_back
	var job := w.get_slice("_", 0)
	var m := make(job, {"grade": 2 if "_" in w else 0, "twists": [w.get_slice("_", 1)] if "_" in w else [], "broken": ["Dot"], "mats": {"Wanda": 4}})
	m.ready.connect(func() -> void:
		m.ai = 0.1
		var secs := 14.0 if job != "lost" else 2.0
		while secs > 0.0:
			m.step(0.033)
			secs -= 0.033)
	return m


## Each of them, played by people of three sorts, at every grade. And once through the front door.
static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED standing in: " + w)
	var s := g.story
	Pace.sub("on")["standin"] = 1
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	for job: String in JOBS:
		var j: Dictionary = JOBS[job]
		if not g.place.things.has(j.id): return bad.call("%s isn't there" % j.id)
		var to := g.place.nearest_free(g.place.things[j.id].at)
		if g.place.path(g.norb.position, to).is_empty() or to.distance_to(g.place.things[j.id].at) > 1.6: bad.call("can't get to %s" % j.id)
		await use(s, j.id)
		if num(job, "runs") != 1: bad.call("%s wasn't played" % job)
		for level in [0, 1, 3]:
			var was: int = Settings.level
			Settings.level = level
			var line := "STANDIN %s, level %d:" % [job, level]
			for n: int in [0, 2, 4, 6]:
				var tw: Array = TWISTS[job].keys()
				var got := [0.0, 0.0]
				for who in 2:
					for go in 36 if level == 1 else 12: # a dozen can all be unlucky
						var o := {"grade": n, "twists": [] if n == 0 else [tw[go % tw.size()]] if n < 4 else [tw[go % tw.size()], tw[(go + 1) % tw.size()]], "quiet": true, "broken": [], "mats": {}}
						if "fib" in o.twists and "back" in o.twists: o.twists = ["fib", "quiet"]
						var m := make(job, o)
						m.ai = [0.12, 0.5][who] # good at it, and only so so
						m.begin()
						var secs := 0.0
						while not m.ended and secs < 400.0:
							m.step(0.025)
							secs += 0.025
						if not m.ended: bad.call("%s never ends (%s)" % [job, o.twists])
						got[who] += m.stars() / (36.0 if level == 1 else 12.0)
						m.free()
				line += "  grade %d: %.1f and %.1f" % [n, got[0], got[1]]
				if level == 1 and got[0] < (2.0 if n < 3 else 1.5): bad.call("%s, grade %d: too hard, %.1f stars" % [job, n, got[0]])
				if level == 1 and n == 0 and got[1] < 1.0: bad.call("%s: too much for a first day, %.1f" % [job, got[1]])
			print(line)
			Settings.level = was
	# he breaks a window, and hears about it
	var m := StandInGames.Round.new({"grade": 0, "twists": [], "quiet": true, "broken": [], "mats": {}})
	m.begin()
	m.smashed = ["Dot"]
	m.talk = [["Dot", "words"]]
	await finish(s, "round", 0, m)
	m.free()
	G.seconds += 60.0
	if not sub("broken").has("Dot") or not await hello(s, "Dot") or await hello(s, "Dot"): bad.call("Dot doesn't mind about the window")
	for job: String in JOBS: sub(job).merge({"stars": 3, "grade": 6}, true)
	if not medal("si_three") or not medal("si_grade"): bad.call("no medal")
	G.extra["standin"] = JSON.parse_string(JSON.stringify(box()))
	for job: String in JOBS:
		if grade(job) != 6 or deal(job, 6).size() != 2: bad.call("it's forgotten after a save")

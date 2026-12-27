class_name SnowFight
extends RefCounted
## Once there's snow on the ground, the town's kids throw it at his hat. He can throw it back, or walk on. They come one at a time first,
## and then in a gang, minutes apart, by day, and never when he's got something else to do (Trouble.free_ says when that is).
## Losing costs nothing. Extras.box("snowfight"): "n" fights, "won", "hit" how often they've got him in the street, "next" when.

const MEDALS := {"sf_five": ["Snow Marshal", "They had the numbers. I had the longer coat.", "Win five snowball fights."]}
const FACTS := ["The best snow for a snowball is just above freezing. Any colder and it won't stick. The kids on this street check a THERMOMETER.",
	"George Washington met his bodyguard by breaking up a snowball fight. It's how I'd hire.",
	"No two snowflakes are the same. Somebody looked at about five thousand of them and called it a day.",
	["@Some Kid", "A snowball should be the size of an orange. Any bigger, and you're only moving snow."]]

## Who comes, what they say when he turns around, and once it's over: if he's won, and if he hasn't.
const GANGS := [
	{"who": ["Some Kid"],
		"dare": [["Some Kid", "You've got snow on you."], ["Norb", "I noticed. It's going down my back in stages."], ["Some Kid", "Do you want to throw one back?"]],
		"won": [["Some Kid", "You're good at this."], ["Norb", "I've had training."], ["Some Kid", "What kind?"], ["Norb", "I was a short kid with a hat."]],
		"lost": [["Some Kid", "You can stop now. You're all white."], ["Norb", "It's camouflage."], ["Some Kid", "I can see your sandals."]]},
	{"who": ["Augie", "Posy"],
		"dare": [["Augie", "We've got a wall, and you DON'T have a wall!"], ["Posy", "We made you one too. It's only fair."], ["Norb", "It comes up to my knees."], ["Posy", "It comes up to MY neck."]],
		"won": [["Augie", "You're not supposed to win! You're a grown up!"], ["Norb", "What are grown ups supposed to do?"], ["Posy", "Go \"ooh, you got me\", and fall over."], ["Norb", "Let me write that down."]],
		"lost": [["Posy", "Dad only ever lasts a minute."], ["Norb", "What gets him?"], ["Augie", "His phone."]]},
	{"who": ["Augie", "Moe", "Posy"],
		"dare": [["Augie", "Moe's playing. You can't throw hard at Moe."], ["Moe", "You can."], ["Norb", "What's that he's rolling?"], ["Posy", "His snowball."], ["Norb", "It's bigger than he is."], ["Moe", "It's for later."]],
		"won": [["Moe", "You missed my big one."], ["Norb", "I got out of the way of your big one."], ["Moe", "It had a carrot in it. It was going to be a man."]],
		"lost": [["Norb", "I'd like to discuss terms."], ["Posy", "You have to say we're good."], ["Norb", "You're organized. It's worse."], ["Moe", "We practice on a mailbox."]]},
]
## And all the times after that.
const DARES := [
	[["Augie", "You came BACK!"], ["Norb", "I live here."], ["Posy", "That's what we said you'd say."]],
	[["Posy", "We've got a plan this time."], ["Norb", "What is it?"], ["Augie", "Don't TELL him, Moe."], ["Moe", "It's throwing."]],
	[["Moe", "I've got mittens."], ["Norb", "Those are socks."], ["Moe", "I've got socks."]],
	[["Augie", "Losers have to say what's in the coat!"], ["Norb", "There isn't time. It gets dark at five."]],
]
const WINS := [
	[["Posy", "Again tomorrow?"], ["Norb", "I'll have to check my calendar."], ["Posy", "Have you got anything on it?"], ["Norb", "It's got a very nice picture of a barn."]],
	[["Augie", "How do you know when to duck?"], ["Norb", "You breathe in before you throw. All three of you."], ["Moe", "I'm going to stop breathing."], ["Norb", "Don't stop breathing, Moe."]],
	[["Moe", "I ate mine."], ["Norb", "All of them?"], ["Moe", "That's why we lost."]],
]
const LOSSES := [
	[["Augie", "That's your hat, your other side, and your hat again!"], ["Norb", "Did you have to do the hat twice?"], ["Posy", "It's the part that sticks up."]],
	[["Norb", "There's snow in my notebook."], ["Posy", "What does it say?"], ["Norb", "\"Watch out for the kids.\" It's all run together."]],
	[["Moe", "Are you sad?"], ["Norb", "I'm wet."], ["Moe", "That goes away."]],
]
const ALONE := [["Some Kid", "Why aren't you throwing?"], ["Norb", "I'm assessing."], ["Some Kid", "Why?"]]
const OUCH := ["Somebody's got my range.", "That one had a TRAJECTORY.", "Thirty two degrees, and very well aimed.", "It's gone in at the collar. It's taking the scenic route.", "That was packed. That was packed by somebody who CARED."]
const AFTER := {"Some Kid": "Why did it hit you?", "Augie": "RIGHT in the hat!", "Posy": "That was Augie.", "Moe": "I did that."}
const BYE := ["He's boring today.", "Next time, mister!", "He's got to go to work. He's got the face."]

static var ev := {} # what's going on now. It isn't saved


static func box() -> Dictionary: return Extras.box("snowfight")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return id == "sf_five" and num("won") >= 5


## Whether anybody'd be out here with a snowball now.
static func fits(g: Game) -> bool:
	return Trouble.free_(g) and g.place.key == "pudding" and Seasons.white(g.place) and not Hours.dark(G.hour) and WeeHours.between(8.0, 18.0) and not BigDay.dark(g.place)


static func tick(g: Game, dt: float) -> void:
	if not ev.is_empty():
		if ev.g != g or ev.at != g.place: ev = {}
		else: _go(g, dt)
		return
	if g.robot or not Trouble.ev.is_empty() or not fits(g) or Pace.hush(g.story) or G.seconds - g.story.since < 20.0: return
	if not box().has("next"): box()["next"] = G.seconds + 45.0
	if G.seconds < float(box().next) or g.ui.toasts.get_child_count() > 0: return
	start(g)


static func gang() -> Dictionary:
	var n := num("n")
	return GANGS[n] if n < GANGS.size() else GANGS[2] if n % 4 != 3 else GANGS[0]


## They turn up a street's width away, and come nearer.
static func start(g: Game) -> void:
	box()["next"] = G.seconds + randf_range(480.0, 720.0)
	Trouble.box()["next"] = maxf(float(Trouble.box().get("next", 0.0)), G.seconds + 120.0)
	var p := g.place
	var me := g.norb.position
	var from := Vector3.INF
	for i in 24:
		var at := p.nearest_free(me + Vector3(15.0, 0, 0).rotated(Vector3.UP, i * 2.4))
		if p.room_of(at) >= 0 or at.distance_to(me) < 11.0: continue
		var way := p.path(at, me)
		if way.is_empty() or way.size() > 40: continue
		from = at
		break
	if from == Vector3.INF:
		box()["next"] = G.seconds + 40.0
		return
	ev = {"g": g, "at": p, "gang": gang(), "kids": [], "t": 0.0, "step": "come", "ball": null}
	for who: String in ev.gang.who: ev.kids.append(_fetch(g, who, p.nearest_free(from + Vector3(ev.kids.size() * 0.9, 0, 0.5 * ev.kids.size()))))


## One who's out already comes from wherever he was, and goes back there.
static func _fetch(g: Game, who: String, at: Vector3) -> Dictionary:
	var k := {"who": who, "path": PackedVector3Array(), "own": g.place.folk.has(who)}
	if k.own:
		var p: Person = g.place.folk[who]
		k.was = [p.position, p.rotation.y, p.pose, p.visible]
		p.visible = true
		k.p = p
	else: k.p = g.place.person(who, at.x, at.z)
	k.p.position = at
	k.p.pose = "stand"
	k.path = g.place.path(at, g.norb.position)
	return k


static func over() -> void:
	for k: Dictionary in ev.get("kids", []):
		if not is_instance_valid(k.p): continue
		if k.own:
			k.p.position = k.was[0]
			k.p.turn(k.was[1], true)
			k.p.pose = k.was[2]
			k.p.visible = k.was[3]
			k.p.speed = 0.0
		else: (ev.at as Place).drop(k.who)
	if is_instance_valid(ev.get("ball")): ev.ball.queue_free()
	if is_instance_valid(ev.get("cap")): ev.cap.queue_free()
	ev = {}


static func people(_p: Place) -> void:
	if not ev.is_empty() and is_instance_valid(ev.at): over()
	ev = {}


static func _lump(r: float) -> Node3D:
	return Kit.show(Kit.Mesher.new().ball(Vector3.ZERO, Vector3(r, r * 0.8, r), Color("eef4ff"), 0, 0.12).done())


static func _go(g: Game, dt: float) -> void:
	ev.t += dt
	var me := g.norb.position
	for c: Dictionary in g.life.crew: # Some Kid has somewhere to be, but not now
		if c.who == "Some Kid" and ev.kids.any(func(k: Dictionary) -> bool: return k.who == "Some Kid"):
			c.path = PackedVector3Array()
			c.wait = 3.0
			c.with = 0.0
	if g.busy > 0: return
	if ev.step != "leave" and (not Trouble.free_(g) or g.place.inside >= 0): return leave(g, false)
	match ev.step:
		"come":
			var near := false
			for i in ev.kids.size():
				var k: Dictionary = ev.kids[i]
				_run(k, dt, 3.4)
				if k.p.position.distance_to(me) < 5.5 + i * 0.5 and g.place.clear(k.p.position, me):
					k.path = PackedVector3Array()
					near = near or i == 0
				elif k.path.is_empty(): k.path = g.place.path(k.p.position, me)
			if near:
				ev.step = "throw"
				ev.t = 0.0
				ev.from = ev.kids[0].p.position + Vector3(0, 1.1, 0)
				ev.ball = _lump(0.1)
				g.place.add_child(ev.ball)
				ev.ball.position = ev.from
				Sound.play("whoosh", -8.0)
			elif ev.t > 14.0: leave(g, false)
		"throw":
			for k: Dictionary in ev.kids:
				k.p.speed = 0.0
				k.p.face_to(me)
			var how := clampf(ev.t / 0.55, 0.0, 1.0)
			ev.ball.position = (ev.from as Vector3).lerp(me + Vector3(0, 1.9, 0), how) + Vector3(0, sin(how * PI) * 1.3, 0)
			if how >= 1.0:
				ev.ball.queue_free()
				Sound.play("thump", -4.0, 1.3)
				box()["hit"] = num("hit") + 1
				ev.cap = _lump(0.17)
				g.norb.add_child(ev.cap)
				ev.cap.position = Vector3(0.04, 2.02, 0.02)
				ev.step = "wait"
				ev.t = 0.0
				g.bark(Fresh.of(OUCH))
				if num("hit") <= 2: g.ui.toast("Snowball", "Go up to them to throw one back. Or walk on, and they'll find somebody else.", Color("cfe4ff"))
		"wait":
			for k: Dictionary in ev.kids:
				k.p.speed = 0.0
				k.p.face_to(me)
				k.p.pose = "cheer" if ev.t < 2.2 else "stand"
			if ev.t > 2.4 and not ev.has("said"):
				ev.said = true
				g.bark(AFTER[ev.kids[0].who], ev.kids[0].p)
			if ev.t > 30.0 or ev.kids[0].p.position.distance_to(me) > 13.0: leave(g, true)
		"leave":
			var gone := true
			for k: Dictionary in ev.kids:
				_run(k, dt, 3.0)
				if not k.path.is_empty() and k.p.position.distance_to(me) < 19.0: gone = false
				elif k.p.position.distance_to(me) < 15.0 and ev.t < 25.0: gone = false
			if gone: over()


static func _run(k: Dictionary, dt: float, pace: float) -> void:
	var p: Person = k.p
	if k.path.is_empty():
		p.speed = 0.0
		return
	var d: Vector3 = (k.path[0] - p.position) * Vector3(1, 0, 1)
	if d.length() < 0.15:
		k.path.remove_at(0)
		return
	p.pose = "stand"
	p.position += d.limit_length(minf(d.length(), pace * dt))
	p.speed = pace
	p.turn(atan2(d.x, d.z))


static func leave(g: Game, says: bool) -> void:
	if says and ev.kids[0].p.position.distance_to(g.norb.position) < 14.0: g.bark(Fresh.of(BYE), ev.kids[0].p)
	ev.step = "leave"
	ev.t = 0.0
	var me := g.norb.position
	var to := Vector3.INF
	for i in 12:
		var at := g.place.nearest_free(me + Vector3(24.0, 0, 0).rotated(Vector3.UP, i * TAU / 12.0))
		if g.place.room_of(at) < 0 and at.distance_to(me) > 19.0 and (to == Vector3.INF or at.distance_to(ev.kids[0].p.position) < to.distance_to(ev.kids[0].p.position)): to = at
	for k: Dictionary in ev.kids: k.path = g.place.path(k.p.position, to) if to != Vector3.INF else PackedVector3Array()


static func _here(id: String) -> bool:
	return not ev.is_empty() and ev.step in ["wait", "leave"] and ev.kids.any(func(k: Dictionary) -> bool: return "@" + k.who == id)


static func verb(id: String) -> String: return "Snowball fight" if _here(id) else ""
static func wants(id: String) -> bool: return _here(id) and ev.step == "wait" and "@" + ev.kids[0].who == id


static func use(s: Story, id: String) -> bool:
	if not _here(id): return false
	await fight(s)
	return true


static func _dare() -> Array:
	var n := num("n")
	if n < GANGS.size(): return GANGS[n].dare
	return ALONE if ev.gang.who.size() == 1 else DARES[n % DARES.size()]


static func fight(s: Story, sure := false) -> void:
	var g := s.g
	var first := num("n")
	ev.step = "wait"
	for k: Dictionary in ev.kids: k.p.pose = "stand"
	await g.talk(_dare())
	if not sure and await g.ask(["Throw one back", "Another time"]) != 0:
		g.bark("I've got a case on. Hold your fire.")
		leave(g, false)
		return
	var got := await g.play(Fight.new({"who": ev.gang.who}))
	var won := got >= 0.7
	box()["n"] = first + 1
	if won:
		box()["won"] = num("won") + 1
		if num("won") <= 3: G.cred += 1
	G.nerve = minf(1.0, G.nerve + 0.15)
	var set_: Dictionary = GANGS[first] if first < GANGS.size() else {}
	if not set_.is_empty(): await g.talk(set_["won" if won else "lost"])
	elif ev.gang.who.size() == 1: await g.talk(GANGS[0]["won" if won else "lost"])
	else: await g.talk((WINS if won else LOSSES)[first % 3])
	Medals.give(g)
	if not ev.is_empty(): leave(g, false)


## Some Kid's always up for it, once he's been shown how.
static func chat(s: Story, who: String) -> Array:
	if who != "Some Kid" or num("n") == 0 or not ev.is_empty() or not fits(s.g): return []
	return [["Snowball fight?", func() -> void:
		ev = {"g": s.g, "at": s.g.place, "gang": GANGS[0], "kids": [_fetch(s.g, who, s.g.place.folk[who].position)], "t": 0.0, "step": "wait", "ball": null}
		var got := await s.g.play(Fight.new({"who": GANGS[0].who}))
		box()["n"] = num("n") + 1
		if got >= 0.7: box()["won"] = num("won") + 1
		await s.g.talk([["Some Kid", "Again?"], ["Norb", "My sandals are full."], ["Some Kid", "Why?"]])
		Medals.give(s.g)
		ev = {}]]


static func robot(g: Game) -> void:
	await g.go("pudding", "porch")
	Seasons.hold = 3.6
	g.set_hour(11.0, true)
	for i in 5:
		start(g)
		if ev.is_empty():
			push_error("ROBOT FAILED: nobody came with a snowball")
			break
		var who: Array = ev.gang.who
		for j in 1200:
			if ev.is_empty() or ev.step == "wait": break
			_go(g, 0.033)
		if ev.is_empty() or ev.step != "wait":
			push_error("ROBOT FAILED: the snowball never got there")
			break
		if not who.all(func(w: String) -> bool: return g.place.folk.has(w)): push_error("ROBOT FAILED: not all of the kids are here")
		var n := num("n")
		await fight(g.story, true)
		if num("n") != n + 1: push_error("ROBOT FAILED: the snowball fight didn't count")
		over()
	if not medal("sf_five"): push_error("ROBOT FAILED: no medal for five snowball fights")
	Seasons.hold = -1.0


# ================================================================ the fight

class Fight extends HandsOn.Hands:
	## He's behind one bank of snow, and they're behind the other. Whoever's up can be hit, and that goes for him too.
	const SPOTS := [150.0, 290.0, 430.0, 570.0, 710.0]
	const BACK := 206.0 # where they stand
	const FRONT := 372.0 # and he does
	## how long the arm's up, how long it flies, how wide it lands, how often it's only pretending, how long till the next
	const HOW := {
		"Some Kid": [0.7, 0.85, 44.0, 0.0, 0.8], "Augie": [0.8, 0.72, 44.0, 0.0, 1.2],
		"Posy": [0.7, 0.88, 44.0, 0.45, 1.1], "Moe": [1.3, 1.7, 92.0, 0.0, 2.6]}
	const SAYS := {
		"Some Kid": ["Why are you ducking?", "Does it hurt?", "That one had a leaf in it."],
		"Augie": ["INCOMING!", "This one's got your NAME on it!", "Heads UP!"],
		"Posy": ["Made you look.", "That wasn't it. This isn't either.", "Wait for it."],
		"Moe": ["Here it comes.", "This is the big one.", "I need help lifting. No I don't."]}
	const GOT := ["Good arm, for a robe.", "Hey! That was my EAR!", "He's been PRACTICING!", "I meant to do that.", "It's in my boot. How's it in my BOOT?"]
	const HURT := ["That's the hat.", "That's the hat again. It's a big target. It's a great hat.", "There's some in my ear. I can hear the ocean.", "I felt that in my childhood.", "My glasses are a snow globe.", "That one had a carrot in it."]
	var x := 420.0
	var duck := 0.0
	var pack := -1.0 # how much of a snowball he's got in his hand, or -1
	var up_for := 0.0 # he can't be down while he throws
	var kids: Array = []
	var ours: Array = [] # [from, to x, how far, whose it'd hit]
	var theirs: Array = [] # [from, to x, how far, how long, how wide]
	var hits := 0
	var got := 0
	var need := 5
	var most := 6
	var going := 0.0 # how fast he's moving, which the older two have worked out
	var shake := 0.0
	var by_mouse := false

	func matters() -> int: return 1

	func teach() -> Array:
		return ["Hold the button to pack a snowball, and let go to throw it straight ahead.", "They have to be up from behind the snow. So do you, to throw.", "A shadow shows where theirs will land. Move away, or duck."]

	func begin() -> void:
		var l: Array = o.get("who", ["Some Kid"])
		need = [4, 6, 7, 8][mini(l.size(), 4) - 1]
		need = o.get("need", need)
		most = int(Settings.by(9, 6)) + int(o.get("most", 0))
		for i in l.size(): kids.append({"who": l[i], "x": SPOTS[[2, 0, 4, 1][i]], "up": 0.0, "to": 0.0, "wait": 1.4 + i * 0.9, "wind": -1.0, "fake": false, "sore": 0.0, "stay": 0.0})
		say("They've got a wall. I've got a smaller wall." if not o.has("wall") else "They've got a wall. I've got a BETTER wall.")

	func auto() -> void: # the robot can throw, too: it stands in front of whoever's up
		for k: Dictionary in kids:
			if k.up > 0.5 and ours.is_empty():
				x = k.x
				pack = 1.0
				throw()
				return

	func _free(k: Dictionary) -> float:
		var l := SPOTS.filter(func(a: float) -> bool: return a != k.x and kids.all(func(q: Dictionary) -> bool: return q == k or absf(q.x - a) > 60.0))
		return l.pick_random() if not l.is_empty() else k.x

	func step(dt: float) -> void:
		said_t += dt
		shake = maxf(0.0, shake - dt)
		if ended or t < 0.6: return
		var s := Controls.stick()
		if absf(s.x) > 0.05: by_mouse = false
		var was := x
		if by_mouse: x = move_toward(x, clampf(mouse_at_x - pic().position.x, 50.0, 790.0), 330.0 * dt)
		var down := s.y > 0.55 and absf(s.x) < 0.7
		up_for = maxf(0.0, up_for - dt)
		duck = move_toward(duck, 1.0 if down and up_for <= 0.0 else 0.0, dt * 7.0)
		x = clampf(x + s.x * dt * 330.0 * (0.65 if pack >= 0.0 else 1.0) * (0.5 if duck > 0.5 else 1.0), 50.0, 790.0)
		going = lerpf(going, (x - was) / maxf(dt, 0.001), 0.2)
		if pack >= 0.0: pack = minf(1.0, pack + dt / Settings.by(0.32, 0.45))
		if not robot and pack >= 0.0 and not Input.is_action_pressed("g_use") and not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): throw()
		for k: Dictionary in kids: _kid(k, dt)
		for b: Array in ours.duplicate():
			b[2] += dt / 0.4
			if b[2] < 1.0: continue
			ours.erase(b)
			var hit := {}
			for k: Dictionary in kids:
				if k.up > 0.35 and k.sore <= 0.0 and absf(k.x - float(b[1])) < Settings.by(58.0, 46.0) and (hit.is_empty() or absf(k.x - float(b[1])) < absf(hit.x - float(b[1]))): hit = k
			var at := pic().position + Vector2(b[1], BACK - 44.0)
			if hit.is_empty():
				Sound.play("thump", -16.0, 1.4)
				poof(at + Vector2(0, 26), "", Color("eef4ff"), 7)
				continue
			hits += 1
			hit.sore = 0.9
			hit.wind = -1.0
			Sound.play("pop", -3.0, 1.0 + 0.05 * hits)
			poof(at, "", Color("eef4ff"), 16)
			if hits < need: say(Fresh.of(GOT), UI.GREEN)
			else:
				say("They're out of snow. They're standing in it, but they're out of it.", UI.GREEN)
				end(1.0 - 0.3 * clampf(float(got) / most, 0.0, 1.0), 1.2)
				return
		for b: Array in theirs.duplicate():
			b[2] += dt / float(b[3])
			if b[2] < 1.0: continue
			theirs.erase(b)
			var big: bool = b[4] > 60.0
			var at := pic().position + Vector2(b[1], FRONT - 80.0)
			poof(at, "", Color("eef4ff"), 26 if big else 12)
			if absf(x - float(b[1])) > float(b[4]) or duck > 0.5 and not big:
				Sound.play("thump", -14.0, 1.3)
				continue
			got += 1
			pack = -1.0
			shake = 0.35
			Sound.play("thump", -2.0, 0.9 if big else 1.2)
			if got < most: say(Fresh.of(HURT), Color("ffb0a0"))
			else:
				say("I can't see. It's very peaceful.", Color("ffb0a0"))
				end(0.25 + 0.4 * float(hits) / need, 1.4)
				return

	func _kid(k: Dictionary, dt: float) -> void:
		var h: Array = HOW.get(k.who, HOW["Some Kid"])
		k.up = move_toward(k.up, k.to, dt * 5.0)
		if k.sore > 0.0:
			k.sore -= dt
			if k.sore <= 0.0: k.merge({"to": 0.0, "wait": h[4]}, true)
			return
		if k.stay > 0.0:
			k.stay -= dt
			if k.stay <= 0.0: k.merge({"to": 0.0, "wait": float(h[4]) * randf_range(0.7, 1.2) * Settings.by(1.25, 1.0)}, true)
			return
		if k.wind >= 0.0:
			k.wind += dt
			if k.wind < float(h[0]) * Settings.by(1.25, 1.0): return
			k.wind = -1.0
			k.stay = 0.7
			if k.fake: return
			theirs.append([k.x, clampf(x + (going * 0.3 if k.who in ["Augie", "Posy"] else 0.0), 50.0, 790.0), 0.0, float(h[1]) * Settings.by(1.25, 1.0), h[2]])
			Sound.play("whoosh", -12.0, 0.7 if k.who == "Moe" else 1.2)
			return
		k.wait -= dt
		if k.wait <= 0.0 and k.up <= 0.0:
			k.x = _free(k)
			k.to = 1.0
			k.wind = 0.0
			k.fake = randf() < float(h[3])
			if randf() < 0.3 and said_t > 2.0: say(Fresh.of(SAYS[k.who]))

	func throw() -> void:
		var full := pack >= 0.6
		pack = -1.0
		if not full:
			say("It fell apart. It has to be packed.")
			return
		up_for = 0.3
		duck = 0.0
		ours.append([x, x, 0.0])
		Sound.play("whoosh", -5.0)

	var mouse_at_x := 420.0

	func _input(e: InputEvent) -> void:
		if ended or robot: return
		if e is InputEventMouseMotion:
			by_mouse = true
			mouse_at_x = mouse_at(e).x
		if t > 0.6 and Mini.pressed(e) and pack < 0.0:
			get_viewport().set_input_as_handled()
			pack = 0.0

	var yard: Scenery
	var wall: Scenery

	func _banks(s: Scenery, y: float, tall: float) -> void:
		var c := Color("e4ecf8")
		s.m.soft(s.floor_at(420, y) + Vector3(0, tall * 0.42, 0), Vector3(12.4, tall * 0.84, 0.46), 0.14, c, 0, 0.03)
		for i in 34: # built by hand, by people with small hands
			var j := Looker.speck(i + 60)
			s.m.ball(s.floor_at(i * 26.0 + j.x * 14.0, y) + Vector3(0, tall * (0.8 - 0.08 * (i % 3)), 0), Vector3(0.24 + j.y * 0.22, 0.09 + j.x * 0.07, 0.2 + j.y * 0.05), c, 0, 0.03, 6, 10)
			if i % 2 == 0: s.m.ball(s.floor_at(i * 26.0 + j.y * 20.0, y) + Vector3(0, 0.03, 0.2), Vector3(0.3 + j.x * 0.25, 0.1 + j.y * 0.06, 0.14), c, 0, 0.03, 5, 10)

	func _make() -> void:
		yard = Scenery.new(self, Vector2(840, 420), 116, {"sky": Looker.sky(Color("9cc4e4")), "tilt": 24.0})
		yard.homes(1)
		yard.m.box(yard.floor_at(420, 300) + Vector3(0, 0.02, 0), Vector3(11.6, 0.04, 1.7), Looker.ground(Color("55575f"), 0.7), 7)
		wall = Scenery.new(self, Vector2(840, 110), 60, {"clear": true, "tilt": 24.0})
		_banks(wall, 72, 0.62)

	func _ball(at: Vector2, r: float) -> void:
		draw_circle(at, r + 1.5, Color("8fa4c4"))
		draw_circle(at, r, Color("f4f8ff"))
		draw_circle(at - Vector2(r, r) * 0.3, r * 0.35, Color.WHITE)

	func _draw() -> void:
		frame("SNOWBALL FIGHT", "Hold %s to pack, let go to throw. %s moves, down ducks." % [Controls.key("use"), Controls.sides()])
		var r := pic()
		var a := r.position
		if yard == null: _make()
		yard.show(self, a)
		var order := kids.duplicate()
		for k: Dictionary in order:
			if k.up <= 0.02: continue
			var foot := a + Vector2(k.x, BACK + 62.0 * (1.0 - k.up) - 22.0)
			var windy: bool = k.wind >= 0.0
			var o_ := {"face": clampf((x - float(k.x)) / 300.0, -0.6, 0.6), "walk": 0.0, "clip": Rect2(a, Vector2(840, BACK + 4.0)), "slot": k.who}
			if windy: o_["right"] = foot + Vector2(26, -92 - 6 * sin(t * 16.0))
			if k.sore > 0.0: o_["tip"] = sin(t * 22.0) * 0.06
			Dolls.draw(self, k.who, foot, 1.05, o_)
			if windy: _ball(foot + Vector2(28, -98 - 6 * sin(t * 16.0)), 20.0 if k.who == "Moe" else 8.0)
			if k.sore > 0.0:
				for i in 3: draw_circle(foot + Vector2(-9 + i * 9, -84 + (i % 2) * 7), 7.0, Color("f4f8ff"))
		wall.show(self, a + Vector2(0, BACK - 66))
		var shift := sin(t * 60.0) * 6.0 * shake
		var foot := a + Vector2(x + shift, FRONT + 14.0 + duck * 58.0)
		var him := {"turn": 180.0, "crouch": duck * 0.8, "clip": Rect2(a, Vector2(840, 374))}
		if pack >= 0.0: him["right"] = foot + Vector2(34, -96)
		elif up_for > 0.0: him["right"] = foot + Vector2(22, -150)
		Dolls.draw(self, "Norb", foot, 0.95, him)
		for i in mini(got, 6): draw_circle(foot + Vector2([-14, 12, -2, 20, -22, 4][i], [-124, -120, -132, -88, -82, -70][i]), [7, 6, 8, 8, 7, 9][i], Color("f4f8ff"))
		if pack >= 0.0:
			_ball(foot + Vector2(36, -100), 4.0 + 7.0 * pack)
			if pack >= 0.6: ringed(foot + Vector2(36, -100), 17.0, 0, TAU, 24, UI.GREEN, 3.0)
		wall.show(self, a + Vector2(0, FRONT - 62))
		for b: Array in theirs: # where it's going to land
			var how: float = b[2]
			var wide: float = b[4] * lerpf(0.5, 1.0, how)
			draw_set_transform(a + Vector2(b[1], FRONT - 40.0), 0.0, Vector2(1.0, 0.28))
			draw_circle(Vector2.ZERO, wide, Color(0.1, 0.14, 0.3, 0.16 + 0.24 * how))
			ringed(Vector2.ZERO, wide, 0, TAU, 32, Color(1.0, 0.45, 0.3, 0.5 + 0.5 * how), 4.0)
			draw_set_transform(Vector2.ZERO)
		for b: Array in ours:
			var how: float = b[2]
			_ball(a + Vector2(float(b[1]) + 30.0 * (1.0 - how), lerpf(FRONT - 110.0, BACK - 50.0, how) - sin(how * PI) * 46.0), lerpf(11.0, 7.0, how))
		for b: Array in theirs:
			var how: float = b[2]
			var big: bool = b[4] > 60.0
			_ball(a + Vector2(lerpf(b[0], b[1], how), lerpf(BACK - 80.0, FRONT - 90.0, how) - sin(how * PI) * (150.0 if big else 70.0)), lerpf(20.0, 44.0, how) if big else lerpf(8.0, 15.0, how))
		dots(a + Vector2(26, 26), need, func(i: int) -> Color: return UI.GREEN if i < hits else Color("4a505c"))
		dots(a + Vector2(840 - 26 - (most - 1) * 26, 26), most, func(i: int) -> Color: return Color("f4f8ff") if i < got else Color("4a505c"))
		strip()

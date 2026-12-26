class_name SdPaper
extends RefCounted
## Somebody Took The Paper. Norb sits on a piece of paper so that nobody else can read it, and when he gets up it's gone. Everybody he asks has
## seen who's got it. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_paper"): lunch, rush, yoyo (who he's asked), no (how often he's been wrong), back (he's found it), show (the small game, 0 to 1),
## mark (it's printed on his coat, till Mom's seen it), k (talks since).

const SIDE := {"id": "sd_paper", "n": 3.6, "title": "Somebody Took The Paper", "sticker": "question",
	"lead": "There was a piece of paper on a bench. I sat on it, so nobody could read it. When I got up, it was gone.",
	"truth": "It was never more than an inch away from me. That's how GOOD he is."}
const LUNCH := "Man With A Sandwich"
const RUSH := "Woman In A Hurry"
const YOYO := "Kid With A Yo-Yo"
const TWEED := "Officer Tweed"
const MOM := "Mom"
const NAMES := {LUNCH: "e8c89a", RUSH: "f09ab0", YOYO: "9ae0f0"}
const LOOKS := {
	LUNCH: {"skin": "d8a080", "hair": "6a4a30", "hair_style": "ring", "top": "e0d4b8", "legs": "5a5040", "belly": 0.5, "tie": "8a4a3a", "tall": 0.98},
	RUSH: {"skin": "8a5a40", "hair": "2a1c18", "hair_style": "bun", "top": "e8dcd0", "legs": "3a3a4a", "glasses": "a83a4a", "shoes": "a83a4a", "tall": 1.02},
	YOYO: {"skin": "f0c8a8", "hair": "e0b050", "hair_style": "spike", "top": "e87a5a", "legs": "4a5a8a", "shorts": true, "shoes": "f0f0e8", "tall": 0.68},
}
const FACTS := ["Most park benches are green because somebody decided it, once, and nobody's checked.", "The yo-yo went to space in 1985. It works up there. You can throw it, but it won't sleep.",
	"The Earl of Sandwich didn't invent it. He just wouldn't put his cards down."]
const BENCH := [100.4, 34.0] # clear of the line (the_line.gd)
const WHERE := {LUNCH: [91.2, 36.4, 40], RUSH: [73.6, 36.6, 300], YOYO: [105.4, 36.6, 330]} # all on the one sidewalk
const KEYS := {LUNCH: "lunch", RUSH: "rush", YOYO: "yoyo"}
const PAINT := Color("2c8f4a")
const RED := Color("e0442e")
const AGAIN := {
	LUNCH: [[LUNCH, "You find him yet?"], ["Norb", "I'm close."], [LUNCH, "I'd say so."]],
	RUSH: [["Norb", "You're still here."], [RUSH, "I'm late. I've been late since eight. It's a hurry, it's not a direction."]],
	YOYO: [[YOYO, "Turn around again."], ["Norb", "Why?"], [YOYO, "No reason."]],
}
const ASK := ["The man in the black coat's got it", "The people with the stripes have got it", "It's on my BACK"]
const NO := [
	[["Norb", "The man in the black coat. He's big. He's got my hat. He's got my socks."], ["Norb", "So where IS he? Everybody's seen him. And every time, I was standing right..."], ["Norb", "...I'll start again."]],
	[["Norb", "They've all got the stripes, so they're all in on it. They hand it along."], ["Norb", "But not one of them had anything in their hands. Except the sandwich. I LOOKED at the sandwich."], ["Norb", "I'll start again."]],
]
const LEAN := ["What sign?", "I've been here the whole TIME", "Have you tried looking at the bench?"]
const LEANT := [
	[["Norb", "What sign?"], [TWEED, "The one you're leaning on, sir."], ["Norb", "Oh. THAT one."]],
	[["Norb", "I've been here the whole time."], [TWEED, "Then you'll have seen who took it."], ["Norb", "Took WHAT? It's right behind me."]],
	[["Norb", "Have you tried looking at the bench?"], [TWEED, "...It wasn't there a minute ago."], ["Norb", "They never are."]],
]
const DRY := ["It's dry now. I checked with a pigeon.", "Four boards. I'll never look at four of anything the same way.", "I'm not sitting down. That's how it got me the LAST time."]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func asked() -> int: return KEYS.values().filter(func(k: String) -> bool: return has(k)).size()
static func day() -> bool: return G.hour >= 8.0 and G.hour < 20.0
static func can(p: Place) -> bool: return p.key == "pudding" and p.things.has("statue") and p.nearest_free(Vector3(BENCH[0], 0, BENCH[1] + 0.9)).distance_to(Vector3(BENCH[0], 0, BENCH[1] + 0.9)) < 1.2


static func note() -> Dictionary:
	if has("back"): return {"hint": "I've got to put it back on that bench before anybody finds out who took it.", "at": "sd_pa_bench"}
	if asked() == 3: return {"hint": "I've asked everybody. Now I've got to stand still, by the bench, and think.", "at": "sd_pa_bench"}
	var p: Place = Game.me.place
	var l := WHERE.keys().filter(func(k: String) -> bool: return not has(KEYS[k]))
	l.sort_custom(func(a: String, b: String) -> bool: return absf(WHERE[a][0] - Game.me.norb.position.x) < absf(WHERE[b][0] - Game.me.norb.position.x))
	return {"hint": "Somebody on Maple Street must've seen who took it. I'll ask everybody. (By day. %d of 3.)" % asked(), "at": "@" + l[0] if p.key != "pudding" or p.folk.has(l[0]) else "sd_pa_bench"}


static func got() -> Array:
	var l: Array = ["A piece of paper, face down, on a bench. I sat on it. I got up. It was gone."]
	if has("lunch"): l.append("The man with the sandwich saw who's got it. Big. Long black coat. A hat. He's dressed as me.")
	if has("rush"): l.append("The woman in a hurry has READ it. \"It says an hour. I'd give it two.\" Two what?")
	if has("yoyo"): l.append("The kid isn't allowed to tell me. He was very happy about it.")
	if asked() > 0: l.append("Green stripes, on the back. %s They don't like being asked." % ("Grown-ups get four, and the kid gets three." if has("yoyo") and asked() > 1 else "Three of them." if has("yoyo") else "Four of them, very straight."))
	if has("back"): l.append("It was on my back. \"WET PAINT. BACK IN AN HOUR.\" It's not an organization. It's a bench.")
	return l


# ================================================================ what's out there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE: return
	var on := Sides.on(SIDE.id)
	if not p.things.has("sd_pa_bench"): _bench(p, 1 if Sides.at(SIDE.id) == Sides.WAITING else 2 if Sides.at(SIDE.id) == Sides.DONE else 0)
	for k: String in WHERE:
		if on and day() and G.special == "":
			if not p.folk.has(k):
				var q := p.nearest_free(Vector3(WHERE[k][0], 0, WHERE[k][1]))
				_striped(p.person(k, q.x, q.z, WHERE[k][2]))
		elif Game.me.busy == 0: p.drop(k)


static func _bench(p: Place, n: int) -> void:
	p.remove("sd_pa_bench")
	p.put("sd_pa_bench", BENCH[0], BENCH[1], 0, {"n": n}, {"id": "sd_pa_bench", "name": ["A green bench", "Some paper, on a bench", "A green bench"][n], "reach": 1.5})


static func _on_back(who: Person, kind: String, called: String, at: Vector3) -> void:
	if who == null or who._torso == null or who._torso.has_node(called): return
	var n := Kit.prop(kind, {"n": 3 if who.tall < 0.8 else 4})
	n.name = called
	n.position = at
	who._torso.add_child(n)


static func _striped(who: Person) -> void: _on_back(who, "sd_pa_stripes", "sd_stripes", Vector3(0, 0, -0.128 - float(who.look.get("belly", 0.0)) * 0.03))


static var _t := 0.0

static func tick(g: Game, dt: float) -> void:
	if g.norb == null or g.norb._torso == null: return
	var mine := G.hero == "Norb" and G.special == ""
	_wear(g.norb, "sd_paper", mine and Sides.on(SIDE.id) and not has("back"))
	_wear(g.norb, "sd_mark", mine and has("mark"))
	_wear(g.norb, "sd_own", mine and (Sides.on(SIDE.id) or has("mark")))
	_t += dt
	if _t > 1.0 and Sides.on(SIDE.id) and g.place.key == "pudding":
		_t = 0.0
		people(g.place)


## What's on the back of his coat: the stripes, and the paper, or what came off it.
static func _wear(n: Person, called: String, on: bool) -> void:
	var is_on := n._torso.has_node(called)
	if is_on == on: return
	if not on:
		var old := n._torso.get_node(called)
		n._torso.remove_child(old)
		old.queue_free()
	elif called == "sd_paper": _on_back(n, "sd_pa_paper", called, Vector3(0, 0, -0.205))
	elif called == "sd_own": _on_back(n, "sd_pa_own", called, Vector3(0, 0, -0.205))
	else:
		# it came off a sign, so it's the wrong way round: these are the words from behind
		var l := Kit.label(Transform3D(Basis.IDENTITY, Vector3(0, 0.24, -0.215)), "WET\nPAINT", 0.15, RED.lightened(0.6), "bold")
		l.name = called
		l.double_sided = true
		n._torso.add_child(l)


static func verb(id: String) -> String: return "" if id != "sd_pa_bench" else "Sit on it" if Sides.at(SIDE.id) == Sides.WAITING else "Put the sign back" if has("back") and Sides.on(SIDE.id) else "Think" if Sides.on(SIDE.id) and asked() == 3 else "Look at the bench"
static func wants(id: String) -> bool:
	if id == "sd_pa_bench": return Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and asked() == 3
	return Sides.on(SIDE.id) and KEYS.has(id.trim_prefix("@")) and not has(KEYS[id.trim_prefix("@")])


static func use(s: Story, id: String) -> bool:
	var who := id.trim_prefix("@")
	if KEYS.has(who):
		if not Sides.on(SIDE.id) or has(KEYS[who]): await s.g.talk(AGAIN[who])
		else: await _ask(s, who)
		return true
	if id != "sd_pa_bench": return false
	if Sides.at(SIDE.id) == Sides.WAITING: await _sit(s)
	elif Sides.at(SIDE.id) == Sides.DONE: s.g.bark(Fresh.of(DRY))
	elif has("back"): await _put_back(s)
	elif asked() == 3: await _think(s)
	else: s.g.bark("Nothing on it. Nothing UNDER it. Four boards, and it's still a little cold.")
	return true


## Mom's the first to say anything about his coat.
static func first(s: Story, id: String) -> bool:
	if id != "@" + MOM or not has("mark") or Sides.at(SIDE.id) != Sides.DONE: return false
	await s.g.talk([[MOM, "Norbert, who's Tew Tniap?"], ["Norb", "Who? Where did you hear that name?"], [MOM, "It's on your coat, hon."], ["Norb", "He SIGNED it."], [MOM, "Give it here. I've got the good soap out."]])
	sub().erase("mark")
	G.save()
	return true


# ================================================================ the scenes

static func _sit(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	await g.talk([["Norb", "There's a piece of paper on this bench. Face down."], ["Norb", "Somebody wants me to pick it up. So I won't. I'll SIT on it. Then nobody can."]])
	var at: Vector3 = p.things.sd_pa_bench.at
	var was := g.norb.position
	g.norb.position = at + Vector3(0, 0, 0.12)
	g.norb.turn(0.0, true)
	g.norb.pose = "sit"
	Sound.play("creak")
	await g.wait(1.6)
	await g.talk([["Norb", "Nobody's getting that."], ["Norb", "..."], ["Norb", "It's a little cold."]])
	Sound.play("rustle")
	g.norb.pose = "stand"
	g.norb.position = p.nearest_free(was if was.distance_to(at) < 2.5 else at + Vector3(0, 0, 1.1))
	_bench(p, 0)
	Sides.begin(g, SIDE.id)
	tick(g, 0.0)
	g.norb.turn(PI)
	await g.wait(0.9)
	await g.talk([["Norb", "It's gone."]])
	g.ui.fade(1.0, 0.4)
	await g.wait(0.7)
	g.ui.fade(0.0, 0.6)
	await g.wait(0.7)
	await g.talk([["Norb", "I've looked behind the statue. I've looked up a tree. I've sat back down, and got up again fast."], ["Norb", "Somebody took it out from UNDER me. I didn't feel a thing."], ["Norb", "That's a professional. I need witnesses."]])
	people(p)
	g.loose()


static func _ask(s: Story, who: String) -> void:
	var g := s.g
	var p := g.place
	var him: Person = p.folk.get(who)
	g.lock()
	match who:
		LUNCH: await g.talk([["Norb", "Did you see anybody go by with a piece of paper?"], [LUNCH, "Sure."], ["Norb", "You saw him? What's he look like?"], [LUNCH, "Big. Long black coat. Hat."], ["Norb", "What kind of hat?"], [LUNCH, "Like yours."], ["Norb", "...He's dressed as me."],
			[LUNCH, "He's done a good job."], ["Norb", "Which way did he go?"], [LUNCH, "He came over here."], ["Norb", "Here? When?"], [LUNCH, "You want half of this?"]])
		RUSH:
			await g.talk([["Norb", "Stop right there. I'm looking for a piece of paper."], [RUSH, "Hold on. Stand still."]])
			if him:
				him.position = p.nearest_free(g.norb.position - g.norb.facing() * 0.75)
				g.face(him, g.norb)
				him.pose = "point"
			Sound.play("bonk", -12.0)
			await g.wait(0.8)
			if him: him.pose = "stand"
			await g.talk([[RUSH, "Nope. Still tacky."], ["Norb", "TACKY? It's a classic."], [RUSH, "It says an hour. I'd give it two."], ["Norb", "What says an hour?"], [RUSH, "The paper."], ["Norb", "You've READ it? Where is it?"], [RUSH, "Right where I read it. I'm late."]])
		YOYO: await g.talk([[YOYO, "HA!"], ["Norb", "What?"], [YOYO, "Nothing."], ["Norb", "There's a man going around dressed as me. He's got a piece of paper. This is serious."], [YOYO, "Ha ha ha HA!"], ["Norb", "You KNOW something."], [YOYO, "I'm not allowed to say. My mom says you don't point things out on people."],
			["Norb", "On what people?"], [YOYO, "Are you gonna sit in anybody's car today?"], ["Norb", "I don't think so. Why?"], [YOYO, "Good."]])
	sub()[KEYS[who]] = 1
	if him and p.folk.get(who) == him:
		him.face_to(him.position * 2.0 - _eye(g, him)) # they turn around, and there it is
		g.cam(him, 5.5)
		Sound.play("clue", -8.0)
		await g.wait(1.3)
	await g.talk([["Norb", "(Three green stripes. He's only small. You must get the fourth one when you're tall.)" if who == YOYO else
		"(Green stripes. Four of them, right across the back, as straight as a ruler.)" if asked() == 1 or asked() == 2 and has("yoyo") else "(Four stripes. The same green. The same height. That's not a shirt. It's a rank.)"]])
	if asked() == 1: await g.talk([["Norb", "You've got stripes on your back."], [who, {LUNCH: "Thanks.", RUSH: "I've got a lot on my back.", YOYO: "I know. They're GOOD, right?"}[who]]])
	elif asked() == 3 and who == YOYO: await g.talk([["Norb", "You've got stripes on your back."], [YOYO, "So do you."], ["Norb", "...Nice try."], ["Norb", "All THREE of them. It's an organization. And they've got the paper."]])
	elif asked() == 3: await g.talk([["Norb", "All THREE of them. It's an organization. And they've got the paper."]])
	g.cam_back()
	if him and p.folk.get(who) == him: g.face(him, g.norb)
	g.loose()
	Sides.found(g, SIDE.id, "That's everybody. I'm going back to the bench. I've got to stand still and think." if asked() == 3 else
		{LUNCH: "He's big. He's got my coat and my hat. And they've got stripes.", RUSH: "She's READ it. And she's got stripes.", YOYO: "The kid knows. The kid's got stripes."}[who])


## Where Norb thinks they're looking at him from: the way the camera is, so that he sees their backs, and so does everybody else.
static func _eye(g: Game, him: Person) -> Vector3:
	var c: Camera3D = g.get_viewport().get_camera_3d()
	return him.position + (Vector3(c.global_basis.z.x, 0, c.global_basis.z.z).normalized() if c else Vector3(1, 0, 1))


static func _think(s: Story) -> void:
	var g := s.g
	g.lock()
	if not has("no"): await g.talk([["Norb", "Big. Black coat. My hat. Everybody's seen him, and everybody's READ it. Nobody's got it."], ["Norb", "So where's the paper?"]])
	var i := await g.ask(ASK)
	if g.robot and has("no"): i = 2
	g.hush()
	if i != 2:
		sub()["no"] = int(sub().get("no", 0)) + 1
		await g.talk(NO[i])
		g.loose()
		return
	await g.talk([["Norb", "No. It CAN'T be. I'd have..."]])
	for k in 9: # like a dog with a tail
		g.norb.turn(g.norb.rotation.y + PI * 0.55, true)
		if k % 3 == 0: Sound.play("whoosh", -14.0)
		await g.wait(0.13)
	Sound.play("paper")
	sub()["back"] = 1
	tick(g, 0.0)
	g.norb.turn(0.0)
	await g.wait(0.4)
	await g.talk([["Norb", "GOT it."], ["Norb", "\"WET PAINT. BACK IN AN HOUR.\""], ["Norb", "I'm the man."]])
	g.cam(g.place.things.sd_pa_bench.at + Vector3(0, 0.5, 0), 5.0)
	await g.wait(0.8)
	await g.talk([["Norb", "Four boards."], ["Norb", "It's not an organization. It's a bench."], ["Norb", "I took the sign. And then everybody in town sat down."]])
	g.cam_back()
	g.loose()
	Sides.found(g, SIDE.id, "I've got to put it back, before anybody finds out who took it.")


static func _put_back(s: Story) -> void:
	var g := s.g
	var p := g.place
	var at: Vector3 = p.things.sd_pa_bench.at
	g.lock()
	await g.ui.fade(1.0, 0.4)
	for k: String in WHERE: p.drop(k)
	p.drop(TWEED)
	var spots := {TWEED: [-1.7, 0.9], LUNCH: [-0.4, 1.7], RUSH: [1.0, 1.6], YOYO: [2.0, 0.8]}
	for k: String in spots:
		var q: Vector3 = at + Vector3(spots[k][0], 0, spots[k][1])
		_striped(p.person(k, q.x, q.z, rad_to_deg(atan2(at.x - q.x, at.z - q.z))))
	g.norb.position = p.nearest_free(at + Vector3(3.6, 0, 2.6))
	g.norb.face_to(at)
	g.cam(at + Vector3(0.6, 0.4, 1.0), 7.5)
	g.ui.fade(0.0, 0.5)
	await g.wait(0.9) # and all of them have got it, him included
	await g.talk([[TWEED, "Nobody leaves. Somebody has removed a public notice."], [LUNCH, "I thought it was mustard."], [RUSH, "This is my GOOD blouse."], [TWEED, "This is my only uniform. I sat down for one minute. When I find whoever it is, he's buying four shirts."],
		["Norb", "(FOUR.)"], ["Norb", "(It's behind my back. All I've got to do is keep my FRONT to everybody, till I get to that bench.)"]])
	var n := await g.play(Behind.new())
	if n <= 0.0:
		_scatter(p)
		await g.talk([["Norb", "(Not now. They're all awake.)"]])
		g.cam_back()
		g.loose()
		return
	sub()["show"] = n
	_bench(p, 2)
	g.norb.position = at + Vector3(0, 0, 0.12)
	g.norb.turn(0.0, true)
	g.norb.pose = "sit"
	Sound.play("creak")
	for k: String in spots: g.face(p.folk[k], g.norb)
	await g.wait(0.7)
	if n < 0.18: await g.talk([[TWEED, "Whatever it is, sir, I don't want to know."]])
	await g.talk([["Norb", "(It's back. Lean on it. Lean NATURALLY.)"], [TWEED, "Sir. Have you seen a sign?"]])
	var i := await g.ask(LEAN)
	g.hush()
	await g.talk(LEANT[i])
	await g.wait(0.5)
	await g.talk([[LUNCH, "...It's been there the whole time?"], [RUSH, "I sat right NEXT to it."], [TWEED, "Then there's been no crime. There's been four of US who can't read."], ["Norb", "It happens."], [YOYO, "Ha ha ha..."], ["Norb", "And no one needs to say anything else."]])
	sub()["mark"] = 1
	g.norb.pose = "stand"
	g.norb.position = p.nearest_free(at + Vector3(0, 0, 0.95))
	tick(g, 0.0)
	Sound.play("rustle")
	g.cam(g.norb, 5.5)
	var off := _eye(g, g.norb)
	g.norb.face_to(g.norb.position * 2.0 - off) # his back's to all of us
	for k: String in spots: g.face(p.folk[k], g.norb)
	await g.wait(1.4)
	await g.talk([["Norb", "The perfect crime."], ["Norb", "There's not a MARK on me."]])
	await g.wait(0.8)
	_scatter(p)
	g.cam_back()
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 10, "From the kid. \"I bet my sister you'd get it on you TWICE.\"")


static func _scatter(p: Place) -> void:
	p.drop(TWEED)
	for k: String in WHERE: p.drop(k)
	SdTicket.people(p) # he may have been at his meter


# ================================================================ keeping it behind him

class Behind extends Mini:
	## From above. He gets to the bench by himself, sideways, and everybody turns to look. Point his front at whoever's looking.
	const LONG := 21.0 # seconds, if nobody ever stops him
	const WIDE := 1.75 # how far round from his front somebody can stand, and not see it
	const HUH := ["What've you got there?", "Is something the matter, sir?", "What's behind you?", "Why's he walking like that?"]
	const SO := ["(MY HANDS. They're my HANDS.)", "(I've got a BAD BACK.)", "(It's a waltz.)", "(I'm just FACING you.)"]
	var folk := [[Vector2(250, 120), TWEED, "3a4a78"], [Vector2(420, 330), LUNCH, "e0d4b8"], [Vector2(560, 110), RUSH, "e8dcd0"], [Vector2(690, 330), YOYO, "e87a5a"]]
	var along := 0.0
	var way := PI * 0.5 # where his front is: 0 is right, and it goes round with the clock
	var looks: Array = [] # [who, how long till they look, how long they look for]
	var rest := 1.4
	var seen := 0.0
	var missed := 0
	var huh := 0.0
	var turns := 0
	var kind := 1.0
	var want := Vector2.ZERO # for whoever plays it by themselves
	var words := ""
	var who_says := ""

	func helped() -> void: kind = 0.6
	func begin() -> void:
		if Settings.easy: kind = 0.7

	func me() -> Vector2: return Vector2(lerpf(790, 110, along), 222 + sin(along * 9.0) * 16.0)

	static func off(a: float, b: float) -> float: return absf(wrapf(a - b, -PI, PI))

	func hidden(n: int) -> bool: return off(((folk[n][0] as Vector2) - me()).angle(), way) < WIDE

	func step(dt: float) -> void:
		if ended: return
		var v := want if want != Vector2.ZERO else Vector2.ZERO if robot else Input.get_vector("g_left", "g_right", "g_up", "g_down")
		if v.length() > 0.3: way = rotate_toward(way, v.angle(), dt * 7.0)
		huh = maxf(0.0, huh - dt)
		if huh <= 0.0: along += dt / LONG
		if along >= 1.0:
			end(clampf(1.0 - missed * 0.2, 0.2, 1.0), 0.3)
			return
		rest -= dt
		if rest <= 0.0: _turn()
		var bad := false
		for q: Array in looks:
			if q[1] > 0.0:
				q[1] -= dt
				if q[1] <= 0.0: Sound.play("tick", -10.0)
			else:
				q[2] -= dt
				if not hidden(q[0]) and huh <= 0.0:
					bad = true
					who_says = folk[q[0]][1]
		looks = looks.filter(func(q: Array) -> bool: return q[2] > 0.0)
		seen = maxf(0.0, seen + (dt * 1.9 * kind if bad else -dt * 0.8))
		if seen >= 1.0:
			seen = 0.0
			huh = 1.5
			words = HUH[missed % HUH.size()]
			missed += 1
			looks.clear()
			rest = 1.9
			along = maxf(0.0, along - 0.07)
			if missed == 4: # they've had enough of him
				if is_inside_tree(): end(0.15, 1.2)
				return
			Sound.play("bonk", -6.0)

	## Somebody else turns to look, and later on, two of them, but never from opposite sides of him.
	func _turn() -> void:
		turns += 1
		rest = lerpf(2.3, 1.7, along) + (0.4 if kind < 1.0 else 0.0)
		var l := range(4)
		l.shuffle()
		var on := looks.map(func(q: Array) -> int: return q[0])
		for n: int in l:
			if n in on: continue
			if on.any(func(k: int) -> bool: return off(((folk[k][0] as Vector2) - me()).angle(), ((folk[n][0] as Vector2) - me()).angle()) > 2.0): continue
			looks.append([n, 0.95 / kind, 1.25])
			on.append(n)
			if along < 0.4 or on.size() > 1 or turns % 2 == 0: return

	var square: Scenery
	var men: Array[Person] = []

	func _square() -> void:
		square = Scenery.new(self, Vector2(832, 346), 0, {"tilt": 60.0})
		square.open().ground(Looker.ground(Color("9a968a"), 0.6), 13, 2.0)
		for y in 5: square.m.box(square.floor_at(416, 8 + y * 82) + Vector3(0, 0.005, 0), Vector3(12, 0.03, 0.05), Color("7a766c"))
		for x in 11: square.m.box(square.floor_at(20 + x * 79, 173) + Vector3(0, 0.005, 0), Vector3(0.05, 0.03, 6.0), Color("7a766c"))
		square.prop("bench", 40, 176, {"c": PAINT.to_html(false)}, 90)
		for q: Array in [[60, 30], [300, 356], [470, 12], [790, 20], [800, 350]]: square.prop("bush", q[0], q[1], {}, q[0], 0.8)
		square.prop("lamppost", 210, 30, {}, 0.0, 0.5)
		for i in 4: men.append(square.person(folk[i][1], folk[i][0].x, folk[i][0].y, 0.0, 1.15))
		men.append(square.person("Norb", me().x, me().y, 0.0, 1.25))
		men[4].add_child(Kit.show(Kit.Mesher.new().box(Vector3(0, 1.02, -0.36), Vector3(0.5, 0.62, 0.03), Color("f8f4ea"), 0, 0.2).done())) # and that's what's behind him

	func _draw() -> void:
		frame("KEEP IT BEHIND YOU", "Face whoever's looking. (%s)" % "The arrows, or the stick")
		var a := area.position
		if square == null: _square()
		var m := a + me()
		_stand(men[4], me(), way)
		for i in 4: # everybody else
			var there: Vector2 = folk[i][0]
			_stand(men[i], there, (me() - there).angle() + (0.0 if looks.any(func(z: Array) -> bool: return z[0] == i) else PI + sin(t * 0.7 + i) * 0.5))
		square.again()
		square.show(self, a + Vector2(24, 62))
		for i in 4:
			var at: Vector2 = a + folk[i][0]
			var q := looks.filter(func(z: Array) -> bool: return z[0] == i)
			var now: bool = not q.is_empty() and q[0][1] <= 0.0
			var to := (m - at).angle()
			if now:
				var c := Color("ff6a4a") if not hidden(i) else Color("ffe08a")
				var side := Vector2.from_angle(to + PI / 2)
				draw_colored_polygon(PackedVector2Array([at, m + side * 34, m - side * 34]), Color(c, 0.32))
			if not q.is_empty(): middle(Vector2(at.x, maxf(at.y - 62, a.y + 96)), "!" if now else "?", 38, Color("ff6a4a") if now else Color("ffffff"), Kit.bold)
		draw_rect(Rect2(a + Vector2(24, 418), Vector2(832, 60)), Color("1c1f20"))
		if huh > 0.0: text(a + Vector2(44, 456), "\"%s\"  %s" % [words, SO[(missed - 1) % SO.size()]], 24, Color("ffb08a"), Kit.hand)
		else:
			text(a + Vector2(44, 456), "How much they've noticed", 18, UI.TEXT, Kit.bold)
			draw_rect(Rect2(a + Vector2(290, 440), Vector2(540, 18)), Color("0e1112"))
			draw_rect(Rect2(a + Vector2(290, 440), Vector2(540 * clampf(seen, 0.0, 1.0), 18)), Color("ffe08a").lerp(Color("ff5a3a"), seen))

	func _stand(p: Person, at: Vector2, look: float) -> void:
		var was := p.position
		p.position = square.floor_at(at.x - 24, at.y - 62 + 42) + Vector3(0, Scenery.HIGH, 0)
		p.rotation_degrees.y = 90.0 - rad_to_deg(look)
		p.speed = 1.3 if p.position.distance_to(was) > 0.002 else 0.0



# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_pa_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_pa_bench":
			m.size = Vector3(1.8, 0.95, 0.55)
			for i in 3: m.box(Vector3(0, 0.45, -0.1 + i * 0.16), Vector3(1.8, 0.04, 0.12), PAINT, 1)
			for i in 4: m.box(Vector3(0, 0.6 + i * 0.13, -0.24), Vector3(1.8, 0.085, 0.04), PAINT, 1)
			for x: float in [-0.75, 0.75]: m.box(Vector3(x, 0.22, 0), Vector3(0.06, 0.45, 0.45), Color("3c4245")).box(Vector3(x, 0.72, -0.27), Vector3(0.06, 0.6, 0.04), Color("3c4245"))
			var n := int(o.get("n", 0))
			if n == 1: m.at(Vector3(0.05, 0.6, -0.16), Vector3(-20, 0, 7)).box(Vector3.ZERO, Vector3(0.4, 0.3, 0.012), Color("fbf8ee")).at()
			elif n == 2:
				m.at(Vector3(0, 0.82, -0.2), Vector3(0, 0, -3)).box(Vector3.ZERO, Vector3(0.52, 0.36, 0.012), Color("fbf8ee"))
				m.say(Vector3(0, 0.0, 0.012), Vector3.ZERO, "WET\nPAINT", 0.13, RED).at()
		"sd_pa_stripes":
			for i in int(o.get("n", 4)): m.box(Vector3(0, 0.44 - i * 0.115, 0), Vector3(0.34, 0.06, 0.012), PAINT.lightened(0.1))
		"sd_pa_own":
			for i in 4: m.box(Vector3(0, 0.5 - i * 0.125, 0.0), Vector3(0.42, 0.06, 0.012), PAINT.darkened(0.3))
		"sd_pa_paper":
			m.at(Vector3(0.02, 0.3, -0.016), Vector3(0, 0, 7)).box(Vector3.ZERO, Vector3(0.34, 0.26, 0.01), Color("fbf8ee"))
			for i in 3: m.box(Vector3(0.02 * (i % 2), 0.07 - i * 0.065, -0.007), Vector3(0.24 - 0.05 * i, 0.026, 0.004), Color("6a7a6e"))
			m.at()
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the paper, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p): return bad.call("there's nowhere to sit")
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	for q: Vector3 in [p.things.sd_pa_bench.at + Vector3(0, 0, 1.0)] + WHERE.values().map(func(w: Array) -> Vector3: return Vector3(w[0], 0, w[1])):
		if p.path(g.norb.position, p.nearest_free(q)).is_empty() or p.nearest_free(q).distance_to(q) > 1.5: bad.call("he can't get to %s" % q)
	await s.use("sd_pa_bench")
	if not Sides.on(SIDE.id) or not g.norb._torso.has_node("sd_paper"): return bad.call("it isn't on his back")
	G.follow = SIDE.id
	for k: String in WHERE:
		if not p.folk.has(k): return bad.call(k + " isn't there")
		if not p.folk[k]._torso.has_node("sd_stripes"): bad.call(k + " never sat down")
		note()
		g.norb.position = p.nearest_free(p.folk[k].position + Vector3(0.8, 0, 0.8))
		await s.use("@" + k)
		await s.use("@" + k)
	if asked() != 3 or note().at != "sd_pa_bench": return bad.call("he hasn't asked everybody")
	for i in 4: if not has("back"): await s.use("sd_pa_bench")
	if not has("back") or g.norb._torso.has_node("sd_paper"): return bad.call("he never looks behind him")
	await s.use("sd_pa_bench")
	if Sides.at(SIDE.id) != Sides.DONE: return bad.call("it isn't over")
	if not g.norb._torso.has_node("sd_mark"): bad.call("he got away with it")
	for k: String in WHERE: if p.folk.has(k): bad.call(k + " is still standing there")
	await s.use("sd_pa_bench")
	await first(s, "@" + MOM)
	tick(g, 0.1)
	if has("mark") or g.norb._torso.has_node("sd_mark"): bad.call("it doesn't wash out")
	if g.busy != 0 or g.norb.pose != "stand": bad.call("he's stuck")
	for how in 2: # somebody a bit slow to turn, and somebody who never does
		var worst := 0
		for go in 12:
			var m := Behind.new()
			m.robot = true
			m.begin()
			var steps := 0
			var late: Array = []
			while m.along < 0.99 and m.missed < 4 and steps < 9000:
				var v := Vector2.ZERO
				for q: Array in m.looks: v += ((m.folk[q[0]][0] as Vector2) - m.me()).normalized()
				late.append(v)
				if how == 0 and late.size() > 18: m.want = late[-18]
				m.step(0.02)
				steps += 1
			if steps >= 9000: bad.call("he never gets to the bench")
			worst = maxi(worst, m.missed) if how == 0 else worst + m.missed
			m.free()
		if how == 0 and worst > 1: bad.call("somebody who's paying attention gets caught %d times" % worst)
		if how == 1 and worst < 36: bad.call("it can be won by doing nothing")
		print("ROBOT seen ", worst)
	print("ROBOT not a mark on him")
	G.extra.erase("sides")

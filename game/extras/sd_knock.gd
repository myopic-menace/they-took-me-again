class_name SdKnock
extends RefCounted
## And Then It Stops. At night somebody knocks "shave and a haircut" on the pipes, and never the last two, and the whole of Biscuit Street
## lies awake waiting. He goes after it by ear, with Brad, and it only plays while he's standing still. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_knock"): brad (he's come along), st (0 looking for it, 1 there's two of them, 2 he's bringing Kip), five and two
## (which of them he's talked to), t (when he last got anywhere), k and w (talks since).

const SIDE := {"id": "sd_knock", "n": 2.7, "title": "And Then It Stops", "sticker": "question",
	"lead": "\"WHOEVER IS KNOCKING AT NIGHT: PLEASE FINISH IT.\" Finish WHAT? The whole street's signed it. One of them signed it lying down.",
	"truth": "Somebody does the five, and somebody does the two. If you only ever hear the five, go and find out."}
const BRAD := "Brad, Whispering"
const FIVE := "Roxanne"
const TWO := "Kip"
const NAMES := {BRAD: "ff8a8a", FIVE: "e8b8d8", TWO: "a8d0b8"}
const LOOKS := {
	BRAD: {"skin": "e8b898", "hair": "e0c070", "hair_style": "spike", "top": "e8e8ee", "print": "ff4a4a", "legs": "2a3444", "shoes": "f0f0f0", "sleeves": false, "tall": 1.03},
	FIVE: {"skin": "c89878", "hair": "a83a2a", "hair_style": "curlers", "dress": "3a9a8a", "belly": 0.2, "tall": 1.04},
	TWO: {"skin": "e8c0a0", "hair": "3a2c24", "hair_style": "messy", "beard": "stubble", "glasses": "2a2a2a", "top": "8ab0d8", "legs": "8ab0d8", "shoes": "e8e0d0", "tall": 0.93, "wide": 0.9}}
const FACTS := ["\"Shave and a haircut\" is over a hundred years old. So somebody knocked it once, for the FIRST time, and had to explain it.", ["night", "Sound goes four times faster through a pipe than it does through the air. That's why you never hear a plumber coming."],
	"The other half of a secret knock is somebody who's been told. That's the expensive half."]

const SIGN := [87.6, 92.4]
const TUB := "hs_y_b7" # a bathtub, out in front
const HERS := "b4" # Biscuit Street, with a trampoline
const HIS := "n3" # Noodle Street
const BEAT := 0.4
const SONG := [0.0, 1.0, 1.5, 2.0, 3.0, 5.0, 6.0] # five, and then two
const SHOWN := ["TOK", "TOK, tok", "TOK, tok-a", "TOK, tok-a TOK", "TOK, tok-a TOK TOK", "tok", "tok TOK"]
const CLOSER := ["Louder. That's louder, bro. Why are we going where it's louder?", "Okay, that one had bass.", "I felt that one in my shoes.", "Getting warmer. I hate warmer.", "That was close. That was, like, neighbor close."]
const FARTHER := ["That's quieter. I love quieter. Can we live here?", "It's fading. Great. Good job, everybody.", "Farther off. My heart's slowing down, bro.", "Less. That was less. Let's keep doing less."]
const WALKING := ["Shh. You walk really loud. You walk like a guy with a clipboard.", "Stop a second. I can't hear it when we're going.", "Bro. Bro. Was that us?", "Every time we stop, it's like it was waiting for us to stop."]
const PATTER := [[TWO, "I'm not in a hurry. This is just how I walk."], [TWO, "Is she still mad?"], ["Norb", "She was mad when I got there."], [BRAD, "Bro. Is this a date?"], [TWO, "No."], [BRAD, "That was a really fast no."], [TWO, "How's my hair? Don't tell me. I don't care."]]
const RULE := ["He does it on her door. At ten", "You take TURNS", "Somebody has to STOP"]
const RULED := [
	[["Norb", "Ten o'clock. On the door. Leave the pipes out of it."], [TWO, "I'm not walking four streets every night to knock twice."], [FIVE, "Nobody asked you to."], [TWO, "..."], [TWO, "Ten, or ten fifteen?"]],
	[["Norb", "One night she does the five. The next night HE does."], [FIVE, "He'd rush it."], [TWO, "I'd rush it?"], [FIVE, "Come in here and show me, then."]],
	[["Norb", "Somebody's got to stop."], [FIVE, "Him."], [TWO, "Her."], [BRAD, "...Bro, nobody's stopping."]],
]
const AFTER := {
	HERS: [
		[[FIVE, "WHAT? Oh, it's you. He came at ten, and he knocked, and then he stayed till midnight telling me he was leaving."]],
		[["Norb", "Are you getting along?"], [FIVE, "No! He does the dishes wrong. He's done them wrong four nights this week."]],
		[[FIVE, "He was late. I had it all ready to go, what I was going to say. And he'd brought ice cream. Who DOES that?"]]],
	HIS: [
		[[TWO, "I'm not here."], ["Norb", "It's only Norb."], [TWO, "Oh. I'm here."]],
		[["Norb", "Do you still do the two?"], [TWO, "I said I'd stop by if I was passing."], ["Norb", "It's four streets."], [TWO, "I pass a lot."]],
		[[TWO, "She did six last night. Six. What am I supposed to do with that? I've been up since five trying things."]]],
}
const SIGNED := ["\"THANK YOU.\" It's the same sign, on the other side. And somebody's written, \"I TOLD YOU. NELL.\"", "\"THANK YOU.\" They've all signed it again. The handwriting's a lot better. They've slept.", "Somebody's drawn two little lines under Nell's name. She wants that kept."]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func st() -> int: return int(sub().get("st", 0))
static func dark() -> bool: return G.hour >= 20.5 or G.hour < 5.0
static func can(p: Place) -> bool:
	return p.key == "pudding" and Hours.whole() and [TUB, "hs_k_" + HERS, "hs_k_" + HIS].all(func(k: String) -> bool: return p.things.has(k)) and "bathtub" in str(p.things[TUB].name)


static func note() -> Dictionary:
	var g := Game.me
	if not dark(): return {"hint": "It only happens at NIGHT, on Biscuit Street. I could lie on my bed till the sun goes away."}
	if not has("brad"): return {"hint": "It's dark. There's somebody by that sign on Biscuit Street, and he's whispering.", "at": "@" + BRAD if g.place.folk.has(BRAD) else "sd_kn_sign"}
	if st() == 2: return {"hint": "I'm bringing Kip to her door. It's on Biscuit Street. He says he's not in a hurry. I can't keep up.", "at": "hs_k_" + HERS}
	var slow := G.seconds - float(sub().get("t", 0.0)) > (45.0 if Settings.level == 0 else 100.0)
	var way := func(id: String) -> String: return " I make it %s." % Sides.bearing(g.norb.position, g.place.things[id].at) if slow and g.place.key == "pudding" and g.norb != null and g.place.things.has(id) else ""
	if st() == 0: return {"hint": "I can't hear it over my own feet. Walk a bit, stand STILL, and go where it's loudest." + way.call(TUB)}
	if has("five"): return {"hint": "That's the five. Now for the two. It's faint. It's south of here, a couple of streets down. Walk, and stand still, and listen." + way.call("hs_k_" + HIS)}
	if has("two"): return {"hint": "I've got the two. Now for the five. That's the LOUD one. Walk, and stand still, and listen." + way.call("hs_k_" + HERS)}
	return {"hint": "Two of them. The loud one does five, the faint one two. Stand still, and see which way." + way.call("hs_k_" + HERS)}


static func got() -> Array:
	var l: Array = ["The sign: \"It's always the same five.\" \"I got up and did the last two myself. It didn't help.\"", "Also on the sign: \"There ARE two more, a long way off.\" \"You're dreaming, Nell.\""]
	if st() > 0: l.append("I did two. We heard four. There's two of them out there. ...NELL.")
	if has("five"): l.append("Roxanne does the five. The man next door always did the two. It's a war. He's stopped, and she thinks he's doing it on purpose.")
	if has("two"): l.append("Kip does the two. He says he doesn't. He moved four streets to get away from the five, and it comes up his radiator.")
	if Sides.at(SIDE.id) == Sides.DONE: l.append("Mother does two, as well. And something under the floor.")
	return l


# ================================================================ what's out there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE: return
	if not p.things.has("sd_kn_sign"): p.put("sd_kn_sign", SIGN[0], SIGN[1], 0, {"n": 1 if Sides.at(SIDE.id) == Sides.DONE else 0}, {"id": "sd_kn_sign", "name": "A sign", "reach": 1.4})
	if not Sides.on(SIDE.id) or has("brad"): return
	if dark() and not p.folk.has(BRAD): _brad(p, Vector3(SIGN[0] + 2.0, 0, SIGN[1] + 0.3))
	elif not dark(): p.drop(BRAD)


static func _brad(p: Place, at: Vector3) -> void:
	var q := p.nearest_free(at)
	p.person(BRAD, q.x, q.z, 300).add_child(Kit.prop("sd_kn_light"))


static func _kip(p: Place, at: Vector3) -> void:
	var q := p.nearest_free(at)
	p.person(TWO, q.x, q.z, 0)


static func verb(id: String) -> String: return "Read it" if id == "sd_kn_sign" else ""
static func wants(id: String) -> bool: return id == "sd_kn_sign" and Sides.at(SIDE.id) == Sides.WAITING or id == "@" + BRAD and Sides.on(SIDE.id) and not has("brad")


# ================================================================ by ear

static var _trail: PackedVector3Array = []
static var _still := 0.0 # how long he's been standing there
static var _next := 0.0 # till it starts again
static var _song: Array = [] # what's still to come of it: [secs, which of the seven]
static var _far := -1.0 # how far off it was the last time he heard it
static var _walked := 0.0
static var _said := 0
static var _spots := [null, null] # where the words hang, for the five and for the two


## Where it's coming from: the five, and the two. Vector3.INF for one that isn't to be heard.
static func from(p: Place) -> Array:
	var l := [Vector3.INF, Vector3.INF]
	if st() == 0: l[0] = p.things[TUB].at
	elif st() == 1:
		if not has("five"): l[0] = p.things["hs_k_" + HERS].at
		if not has("two"): l[1] = p.things["hs_k_" + HIS].at
	return l


static func tick(g: Game, dt: float) -> void:
	if g.place == null or g.norb == null or g.place.key != "pudding" or not Sides.on(SIDE.id): return
	var p := g.place
	var here := has("brad") and dark() and G.follow == SIDE.id and G.special == "" and G.hero == "Norb"
	if not here:
		_song.clear()
		if has("brad"): for w: String in [BRAD, TWO]: p.drop(w)
		elif dark() != p.folk.has(BRAD): people(p)
		return
	if not p.things.has(TUB): return
	_follow(p, g.norb.position, dt)
	if g.norb.speed > 0.05:
		_still = 0.0
		_next = 0.0
		_walked += dt
		if not _song.is_empty(): _song.clear()
		if _walked > 11.0:
			_walked = 0.0
			_said += 1
			if st() == 2: _bark(g, PATTER[(_said - 1) % PATTER.size()])
			else: _bark(g, [BRAD, WALKING[_said % WALKING.size()]])
		return
	if st() == 2: return
	_still += dt
	if _still < 0.7: return
	_next -= dt
	if _next <= 0.0 and _song.is_empty():
		_next = 6.5
		_walked = 0.0
		var l := from(p)
		for i in SONG.size():
			if l[0 if i < 5 else 1] != Vector3.INF: _song.append([SONG[i] * BEAT, i])
		_song.append([3.4, -1])
	for q: Array in _song: q[0] -= dt
	while not _song.is_empty() and _song[0][0] <= 0.0:
		var i: int = _song.pop_front()[1]
		if i >= 0: _tok(g, from(p)[0 if i < 5 else 1], i)
		else: _warmer(g, p)


static func _bark(g: Game, q: Array) -> void:
	if q[0] == "Norb": g.bark(q[1])
	elif g.place.folk.has(q[0]): g.bark(q[1], g.place.folk[q[0]])


## One knock. It's as loud as it's near, and the word for it hangs on the side it came from.
static func _tok(g: Game, at: Vector3, i: int) -> void:
	if at == Vector3.INF: return
	var d := (at - g.norb.position) * Vector3(1, 0, 1)
	Sound.play("thud", clampf(-3.0 - d.length() * 0.3, -24.0, -3.0), 1.7 if i in [2, 3] else 1.45)
	var k := 0 if i < 5 else 1
	if not is_instance_valid(_spots[k]) or _spots[k].get_parent() != g.place:
		_spots[k] = Node3D.new()
		g.place.add_child(_spots[k])
	_spots[k].position = g.norb.position + d.limit_length(3.4)
	var t: String = SHOWN[i]
	g.ui.bark(_spots[k], t.to_upper() + "!" if d.length() < 7.0 else t if d.length() < 26.0 else "(%s)" % t.to_lower(), Color("ffd890") if k == 0 else Color("a8e0f0"), 0.7)


static func _warmer(g: Game, p: Place) -> void:
	var d := INF
	for at: Vector3 in from(p): if at != Vector3.INF: d = minf(d, at.distance_to(g.norb.position))
	var was := _far
	_far = d
	if d < 5.0:
		g.bark("It's coming out of the bathtub." if st() == 0 else "It's in there. Behind that door.")
		return
	if was < 0.0 or absf(was - d) < 5.0: return
	_said += 1
	_bark(g, [BRAD, (CLOSER if d < was else FARTHER)[_said % 4]])


## They walk where he walked, one behind the other.
static func _follow(p: Place, me: Vector3, dt: float) -> void:
	if _trail.is_empty() or _trail[-1].distance_to(me) > 12.0: _trail = PackedVector3Array([me])
	elif _trail[-1].distance_to(me) > 0.25: _trail.append(me)
	if _trail.size() > 60: _trail = _trail.slice(20)
	var l := [BRAD, TWO] if st() == 2 else [BRAD]
	for k in l.size():
		if not p.folk.has(l[k]):
			if k == 0: _brad(p, me + Vector3(-1.3, 0, -0.4))
			else: _kip(p, me + Vector3(-2.2, 0, 0.4))
		var n: Person = p.folk[l[k]]
		var to := _trail[maxi(0, _trail.size() - 1 - 6 * (k + 1))]
		var d := (to - n.position) * Vector3(1, 0, 1)
		if d.length() > 16.0: n.position = to
		elif d.length() > 0.12 and _trail.size() > 6 * (k + 1):
			var v := clampf(d.length() * 2.0, 1.2, 7.0)
			n.position += d.normalized() * minf(d.length(), v * dt)
			n.speed = v
			n.turn(atan2(d.x, d.z))
			continue
		n.speed = 0.0


# ================================================================ the scenes

static func use(s: Story, id: String) -> bool:
	if id == "@" + TWO:
		s.g.bark("Why are we stopping? Not that I care.", s.g.place.folk[TWO])
		return true
	if id == "@" + BRAD:
		if has("brad"): _bark(s.g, [BRAD, ["I'm not scared. I'm lit from below.", "You go first. I'll film your back.", "Is it behind me? Don't tell me."][randi() % 3]])
		else: await _along(s)
		return true
	if id != "sd_kn_sign": return false
	if Sides.at(SIDE.id) == Sides.DONE: s.g.bark(Fresh.of(SIGNED))
	elif Sides.on(SIDE.id): s.g.bark("\"It's always the same five.\" \"I got up and did the last two myself. It didn't help.\" \"There ARE two more, a long way off.\" \"You're dreaming, Nell.\"")
	else: await _sign(s)
	return true


static func first(s: Story, id: String) -> bool:
	if id != TUB or not Sides.on(SIDE.id) or st() != 0 or not dark() or not has("brad"): return false
	await _tub(s)
	return true


static func _sign(s: Story) -> void:
	var g := s.g
	await g.talk([["Norb", "\"WHOEVER IS KNOCKING AT NIGHT: PLEASE FINISH IT.\""], ["Norb", "Finish what?"], ["Norb", "People have written on it. \"It's always the same five.\" \"I got up and did the last two myself. It didn't help.\""],
		["Norb", "\"There ARE two more, a long way off.\" And under that, \"You're dreaming, Nell.\""], ["Norb", "So it's five knocks. In the dark. And then it stops, and the whole street lies there and waits."], ["Norb", "I've got to HEAR this."]])
	Sides.begin(g, SIDE.id)
	people(g.place)


static func _along(s: Story) -> void:
	var g := s.g
	var b: Person = g.place.folk[BRAD]
	b.turn(PI)
	await g.talk([[BRAD, "What's up, Debunkers. It's super late, and I'm out here alone, and I'm totally..."], ["Norb", "Hello, Brad."]])
	b.pose = "panic"
	Sound.play("scream", -12.0)
	await g.wait(0.5)
	g.face(b, g.norb)
	await g.talk([[BRAD, "...fine. I'm totally fine."]])
	b.pose = "stand"
	await g.talk([["Norb", "Why are you whispering?"], [BRAD, "It's for the video, bro. It's called \"It's Only Pipes\"."], ["Norb", "Then why haven't you gone and looked?"], [BRAD, "I'm debunking it from here."],
		["Norb", "What does it do?"], [BRAD, "Five knocks. But only when you're standing still. You walk, and there's nothing. You stop, and it's like it was waiting for you to stop."], ["Norb", "So we walk, and we stop. And we go wherever it's loudest."], [BRAD, "Toward it?"], ["Norb", "TOWARD it."],
		[BRAD, "...I'll hold the light. Behind you. Facing the other way."]])
	sub()["brad"] = 1
	sub()["t"] = G.seconds
	_far = -1.0
	Sides.found(g, SIDE.id, "Walk a bit, then stand still. It's loudest where it's coming from.")


## The song, or a bit of it, in the middle of a scene.
static func _play(g: Game, a: int, b: int, db := -4.0) -> void:
	for i in range(a, b):
		Sound.play("thud", db, 1.7 if i in [2, 3] else 1.45)
		if i + 1 < b: await g.wait((SONG[i + 1] - SONG[i]) * BEAT)
	await g.wait(0.5)


static func _tub(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	_song.clear()
	g.norb.face_to(p.things[TUB].at)
	if p.folk.has(BRAD): g.face(p.folk[BRAD], g.norb)
	g.cam(p.things[TUB].at, 6.5)
	await _play(g, 0, 5, -2.0)
	await g.talk([["Norb", "It's coming out of the bathtub."], [BRAD, "There's somebody in the pipes."], ["Norb", "It's a very SMALL pipe, Brad."], [BRAD, "That's worse, bro."],
		["Norb", "Shave and a haircut. And no two bits."], [BRAD, "Every night. I lie there. I've got, like, a whole brand, and I'm lying there at two in the morning going, TWO BITS. TWO BITS."], ["Norb", "Has anybody tried answering?"], [BRAD, "Why would you want it to know you're home?"]])
	var how := await g.play(Answer.new())
	if how <= 0.0:
		await g.talk([["Norb", "I lost my place. It's very patient. It's gone back to the beginning."]])
		g.cam_back()
		g.loose()
		return
	await g.talk([[BRAD, "Bro. You did the last two. You FINISHED it."], ["Norb", "It's only manners."]])
	await g.wait(0.7)
	await _play(g, 5, 7, -19.0)
	await g.talk([["Norb", "..."], ["Norb", "I did two."], [BRAD, "I heard four."], ["Norb", "Did YOU do two?"], [BRAD, "I'm holding the light with both hands."]])
	await g.wait(0.4)
	await _play(g, 0, 5, -8.0)
	await _play(g, 5, 7, -19.0)
	await g.talk([["Norb", "The five's from over there. And that two's from the south. That's streets away."], ["Norb", "There's TWO of them. And there's somebody on this street who said so. She wrote it on the sign."], [BRAD, "..."], [BRAD, "Nell."], ["Norb", "NELL."]])
	sub()["st"] = 1
	sub()["t"] = G.seconds
	_far = -1.0
	g.cam_back()
	g.loose()
	Sides.found(g, SIDE.id, "One does five, and it's loud. One does two, and it's faint. They're both in houses.")


static func door(s: Story, lot: String) -> bool:
	if lot not in [HERS, HIS]: return false
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		var k: String = "k" if lot == HERS else "w"
		var n := int(sub().get(k, 0))
		sub()[k] = n + 1
		if n >= AFTER[lot].size(): return false
		await _knocks(g)
		await g.talk(AFTER[lot][n])
		return true
	if st() == 0 or not dark() or not has("brad"): return false
	if st() == 2:
		if lot == HIS: return false
		await _finish(s)
		return true
	if has("five" if lot == HERS else "two"):
		await g.talk([[FIVE, "Are you still out there, dear? It's very late."], ["Norb", "I'm WORKING on it."]] if lot == HERS else [[TWO, "I'm putting my shoes on."]])
		return true
	await _knocks(g)
	if lot == HERS: await _hers(s)
	else: await _his(s)
	return true


static func _knocks(g: Game) -> void:
	g.lock()
	Sound.play("thud", -8.0, 1.2)
	await g.wait(0.25)
	Sound.play("thud", -8.0, 1.2)
	await g.wait(0.6)
	g.loose()


static func _hers(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[FIVE, "WHAT?"], ["Norb", "Are you the one knocking on the pipes?"], [FIVE, "Did HE send you? What did he say? Did he say I started it?"], ["Norb", "Who?"],
		[FIVE, "Next door! I do five on the pipe under the sink. That's all I do. Then HE's got to do the two. Every night. He can't leave it. He's got to have the last word."], ["Norb", "How long has this been going on?"], [FIVE, "Six years. I brush my teeth, I do the five, he does the two, and I lie there just furious. I sleep like a baby."]])
	await g.talk([[FIVE, "And three weeks ago, he quits! Nothing! Who does that? So I do it louder. I know he's in there. He's sitting in the dark, not doing it. AT me."], ["Norb", "There's no curtains, next door. There's no furniture."], [FIVE, "That's how far he'll go."]])
	sub()["five"] = 1
	sub()["t"] = G.seconds
	_far = -1.0
	if has("two"):
		await g.talk([["Norb", "He moved. He's on Noodle Street. He's been doing the two the whole time."], [FIVE, "He moved? And he didn't say? Where on Noodle Street? What for? Is it nicer?"]])
		await _fetch(s)
	else: await g.talk([["Norb", "Somebody IS doing the two. He's a long way off. You've been too loud to hear him."], [FIVE, "I'm not loud! WHO'S LOUD? ...Which way?"]])
	g.loose()
	Sides.found(g, SIDE.id, "Roxanne, and the pipe under her sink. That's the five." if st() < 2 else "I've got the five, and I've got the two. Now they've got to have a DOOR between them.")


static func _his(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[TWO, "I'm asleep."], ["Norb", "You're talking."], [TWO, "This is the machine."], ["Norb", "..."], [TWO, "Beep."], ["Norb", "Are you the one who does the two?"], [TWO, "No."]])
	await _play(g, 0, 5, -20.0)
	await _play(g, 5, 7, -4.0)
	await g.talk([["Norb", "That was you."], [TWO, "That was the machine."], ["Norb", "..."], [TWO, "Okay! Okay. She does five. And then she stops, and it just sits there. You try it! You try lying there!"], [BRAD, "THANK you."],
		[TWO, "I moved four streets to get away from that woman. First night, it comes up the radiator. And I did the two. I was already in bed."], ["Norb", "Couldn't you just not do it?"], [TWO, "I tried that. My teeth itched."], ["Norb", "Did you tell her you moved?"], [TWO, "And let her think she won?"]])
	sub()["two"] = 1
	sub()["t"] = G.seconds
	_far = -1.0
	if has("five"): await _fetch(s)
	else: await g.talk([["Norb", "She's getting louder. It's coming out of a bathtub. The whole street's up."], [TWO, "Good. I hope she's exhausted."], [TWO, "...Is she all right? I'm not asking. That was the machine."]])
	g.loose()
	Sides.found(g, SIDE.id, "Kip. He's been doing the two. He'd like it known that he hasn't." if st() < 2 else "I've got the five, and I've got the two. Now they've got to have a DOOR between them.")


## He's heard about both of them, and Kip comes along. If it's her that he talked to last, he's come by himself.
static func _fetch(s: Story) -> void:
	var g := s.g
	var p := g.place
	var hers: bool = p.things["hs_k_" + HERS].at.distance_to(g.norb.position) < 6.0
	sub()["st"] = 2
	if hers:
		await g.talk([[BRAD, "So now we've got to go all the way back down to Noodle Street, and..."]])
		_kip(p, g.norb.position + Vector3(-2.2, 0, 0.8))
		g.face(p.folk[TWO], g.norb)
		await g.talk([[TWO, "Which house is it? I just happened to be going by."], ["Norb", "You lived next DOOR to it. You're in your pajamas."], [TWO, "They're running pants."]])
		return
	await g.talk([["Norb", "She thinks you're sitting in the dark, not doing it AT her."], [TWO, "I do it every night!"], ["Norb", "She can't HEAR you."], [TWO, "..."], [TWO, "She thinks I quit?"]])
	Sound.play("door")
	await g.wait(0.4)
	_kip(p, p.things["hs_k_" + HIS].at + Vector3(0.9, 0, 1.0))
	g.face(p.folk[TWO], g.norb)
	await g.talk([["Norb", "Those are your pajamas."], [TWO, "Good. I want her to see what she's done."]])


static func _finish(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	var at: Vector3 = p.things["hs_k_" + HERS].at
	if not p.folk.has(TWO): _kip(p, at + Vector3(0, 0, 1.0))
	if not p.folk.has(BRAD): _brad(p, at + Vector3(-2.6, 0, 1.6))
	var him: Person = p.folk[TWO]
	var brad: Person = p.folk[BRAD]
	him.speed = 0.0
	brad.speed = 0.0
	him.position = p.nearest_free(at + Vector3(0.1, 0, 0.9))
	g.norb.position = p.nearest_free(at + Vector3(-1.5, 0, 1.4))
	brad.position = p.nearest_free(at + Vector3(-2.7, 0, 2.0))
	him.face_to(at)
	g.face(g.norb, him)
	g.face(brad, him)
	g.cam(at + Vector3(-0.6, 0, 0.9), 6.0)
	await g.talk([[TWO, "I'm not knocking. She'll think I want something."], ["Norb", "What DO you want?"], [TWO, "Nothing. I'm out for a run."]])
	await _play(g, 0, 5, -5.0)
	await g.talk([[TWO, "..."], [BRAD, "Don't do it, bro."], ["Norb", "You don't HAVE to."], [TWO, "I know."]])
	await g.wait(1.2)
	him.pose = "point"
	await g.wait(0.3)
	await _play(g, 5, 7, -5.0)
	him.pose = "stand"
	await g.wait(1.1)
	await g.talk([[FIVE, "I KNEW you were in there!"], [TWO, "I'm out here!"]])
	Sound.play("door")
	await g.wait(0.4)
	var q := p.nearest_free(at + Vector3(1.3, 0, 0.7))
	var her := p.person(FIVE, q.x, q.z, 270)
	g.face(her, him)
	g.face(him, her)
	await g.wait(0.6)
	await g.talk([[FIVE, "You're shorter than you knock."], [TWO, "You're louder."], [FIVE, "You moved, and you never said!"], [TWO, "You'd have done a victory lap!"], [FIVE, "I'd have done TWO!"], [BRAD, "Norb. Bro. Say something. You're the grownup."], ["Norb", "I'm what?"]])
	var i := await g.ask(RULE)
	g.hush()
	await g.talk(RULED[i] + [[FIVE, "Is it nicer? Where you are?"], [TWO, "It's very quiet."], [FIVE, "Sounds awful."], [TWO, "It's awful."], [FIVE, "I've got pie. I'm not being nice. It's old."], [TWO, "I don't like pie."], [TWO, "..."], [TWO, "What kind?"]])
	Sound.play("door")
	p.drop(TWO)
	p.drop(FIVE)
	await g.wait(0.7)
	g.face(brad, g.norb)
	g.face(g.norb, brad)
	await g.talk([[BRAD, "So that's it? There's no ghost?"], ["Norb", "There's pie."], [BRAD, "That's the worst video I ever shot. It's two people yelling at a door."], ["Norb", "What are you going to call it?"], [BRAD, "\"It's Only Pie\"."],
		[BRAD, "..."], [BRAD, "The other side of my wall's a garage. In case you were wondering. I wasn't, like, wondering."]])
	g.norb.pose = "point"
	await _play(g, 0, 5, -8.0)
	g.norb.pose = "stand"
	await g.talk([["Norb", "..."], [BRAD, "..."]])
	await _play(g, 5, 7, -12.0)
	await g.talk([[BRAD, "Don't tell anybody I did that."]])
	await _home(s)
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 15, "In an envelope, from all of Biscuit Street. \"FOR THE SLEEP.\"")


## In his own bed, with a pipe over it.
static func _home(s: Story) -> void:
	var g := s.g
	await g.ui.fade(1.0, 0.9)
	g.place.drop(BRAD)
	await g.go("basement", Vector3(1.95, 0, 7.5), 0.0)
	g.norb.position = Vector3(1.95, 0.5, 7.5)
	g.norb.turn(0.0, true)
	g.norb.pose = "lie"
	g.cam(g.norb.position, 6.0)
	g.ui.fade(0.0, 1.0)
	await g.wait(1.4)
	await g.talk([["Norb", "I test the pipe, every night. The one over my bed. It's for security."]])
	await _play(g, 0, 5, -6.0)
	await g.wait(0.5)
	await _play(g, 5, 7, -13.0)
	await g.talk([["Norb", "And she bangs on the floor. She's done that since I was six."], ["Norb", "I always thought it meant, turn it down."], ["Norb", "..."]])
	await _play(g, 0, 5, -6.0)
	await g.wait(0.4)
	await _play(g, 5, 7, -13.0)
	await g.wait(1.3)
	await _play(g, 5, 7, -20.0)
	await g.talk([["Norb", "..."], ["Norb", "Mother? Was that YOU?"], ["Mom", "The first one was, sweetie."]])
	await g.wait(1.4)
	g.norb.pose = "stand"
	g.norb.position = g.place.nearest_free(Vector3(3.2, 0, 7.5))
	g.cam_back()


# ================================================================ knocking back

class Answer extends Mini:
	## It knocks, and he knocks the same. The last time, it stops after five, and he does the other two.
	const ROUNDS := [ # when it knocks, when he's got to, what he says first
		[[0.0, 1.0], [0.0, 1.0], "Two. It's being polite. I'll do the same."],
		[[0.0, 1.0, 1.5, 2.0, 3.0], [0.0, 1.0, 1.5, 2.0, 3.0], "That's the five. I'll do the five."],
		[[0.0, 0.5, 1.0, 2.0, 2.5, 3.0], [0.0, 0.5, 1.0, 2.0, 2.5, 3.0], "It's galloping. It's got a horse."],
		[[0.0, 0.75, 1.0, 2.0, 3.0, 4.0], [0.0, 0.75, 1.0, 2.0, 3.0, 4.0], "...Is it somebody's birthday?"],
		[[0.0, 1.0, 1.5, 2.0, 3.0], [5.0, 6.0], "It's stopped. It wants the last two."],
	]
	const YES := ["Again! It likes me.", "It did a little extra one. That's a laugh.", "Brad's gone behind the hedge.", "Many happy returns.", "Two bits."]
	const NO := ["Close. It's doing it again, slower. It thinks I'm new.", "Not quite. It waited. That's a very patient pipe."]
	const BEAT := 0.46
	var n := 0
	var clock := -0.9 # since the first knock
	var mine := false # it's his turn
	var origin := -1.0 # when his turn began, on that clock
	var next := 0 # the next knock that's to come out of the pipe
	var hits: Array = []
	var lit: Array = [] # which of them he's hit
	var again := false
	var gap := 0.0
	var good := 0
	var all := 0
	var lump: Array = [] # knocks on their way along the pipe: [how far, from it or from him]
	var says := ""
	var near := 0.17

	func helped() -> void: near = 0.3
	func begin() -> void:
		if Settings.easy: near = 0.28
		says = ROUNDS[0][2]

	func _beat() -> float: return BEAT * (1.25 if again else 1.0)
	func _last() -> bool: return n == ROUNDS.size() - 1

	func _round() -> void:
		clock = -0.8
		mine = false
		origin = -1.0
		next = 0
		hits = []
		lit = []

	func step(dt: float) -> void:
		for q: Array in lump: q[0] += dt * 1.9
		lump = lump.filter(func(q: Array) -> bool: return q[0] < 1.0)
		if ended: return
		if gap > 0.0:
			gap -= dt
			if gap > 0.0: return
			if not again:
				n += 1
				if n >= ROUNDS.size():
					n -= 1
					end(clampf(float(good) / maxi(all, 1), 0.2, 1.0), 0.5)
					return
				says = ROUNDS[n][2]
			_round()
			return
		clock += dt
		var its: Array = ROUNDS[n][0]
		if next < its.size():
			if clock >= its[next] * _beat():
				next += 1
				lump.append([0.0, 0])
				Sound.play("thud", -5.0, 1.45)
			return
		if not mine and clock > its[-1] * _beat() + 0.12:
			mine = true
			if _last(): origin = 0.0
		if origin >= 0.0 and clock - origin > ROUNDS[n][1][-1] * _beat() + _near() + 0.12: _judge()

	func knock() -> void:
		if not mine or gap > 0.0 or ended: return
		if origin < 0.0: origin = clock
		lump.append([0.0, 1])
		Sound.play("thud", -5.0, 1.9)
		var at := clock - origin
		hits.append(at)
		for i in ROUNDS[n][1].size():
			if i not in lit and absf(ROUNDS[n][1][i] * _beat() - at) <= _near():
				lit.append(i)
				break

	func _near() -> float: return near * 1.5 if _last() else near # it's only the two, and it's the good one
	func _judge() -> void:
		var want: int = ROUNDS[n][1].size()
		mine = false
		if lit.size() >= want - want / 4:
			good += want
			all += want
			again = false
			says = YES[n]
			Sound.play("good", -10.0)
			poof(area.position + Vector2(720, 170), "", UI.GREEN, 8)
			gap = 1.3
			return
		Sound.play("bonk", -10.0)
		if again: # it lets that one go
			again = false
			good += lit.size()
			all += want
			says = "It let me off. That's what I'D do."
		else:
			again = true
			says = NO[n % 2]
		gap = 1.6

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2 or (e is InputEventKey and e.echo): return
		if e.is_action_pressed("g_back"): end(0.0)
		elif e.is_action_pressed("g_use") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: knock()
		else: return
		get_viewport().set_input_as_handled()

	var cellar: Scenery

	func _cellar() -> void:
		cellar = Scenery.new(self, Vector2(832, 346), 310, {"dim": 0.5})
		cellar.wall(Color("5e6a74"), 2, Color("343c44")).ground(Color("5a5e62"), 13)
		var pipe := Color("8a949c")
		cellar.m.bar(cellar.wall_at(-10, 92, 0.3), cellar.wall_at(842, 92, 0.3), 0.29, pipe, 0, 0, 14)
		for x: float in [126.0, 416.0, 706.0]: cellar.m.bar(cellar.wall_at(x - 15, 92, 0.3), cellar.wall_at(x + 15, 92, 0.3), 0.36, pipe.darkened(0.25), 0, 0, 14).box(cellar.wall_at(x, 40, 0.3), Vector3(0.08, 0.8, 0.06), Color("4a5258"))
		cellar.m.bar(cellar.wall_at(-10, 28, 0.14), cellar.wall_at(842, 28, 0.14), 0.08, Color("a8683a")).bar(cellar.wall_at(780, 28, 0.14), cellar.wall_at(780, 300, 0.14), 0.08, Color("a8683a"))

	func _draw() -> void:
		frame("SOMEBODY'S IN THE PIPES", "It knocks. Then you knock the same, in time. %s: knock" % Controls.key("use"))
		var a := area.position
		if cellar == null: _cellar()
		cellar.show(self, a + Vector2(24, 62))
		draw_rect(Rect2(a + Vector2(44, 198), Vector2(792, 180)), Color(0.05, 0.05, 0.07, 0.82))
		for q: Array in lump: # it goes along the pipe
			var x := lerpf(40.0, 840.0, q[0] if q[1] == 0 else 1.0 - q[0])
			draw_circle(a + Vector2(x, 154), 27, UI.AMBER if q[1] == 0 else Color("8ad0e8"))
		var its: Array = ROUNDS[n][0]
		var own: Array = ROUNDS[n][1]
		var wide: float = maxf(its[-1], own[-1])
		var spot := func(b: float) -> float: return 200.0 + b / wide * 560.0
		for r in 2:
			var y := 240.0 + r * 92.0
			text(a + Vector2(56, y + 8), ["IT", "ME"][r], 24, UI.AMBER if r == 0 else Color("8ad0e8"), Kit.bold)
			draw_line(a + Vector2(180, y), a + Vector2(780, y), Color(1, 1, 1, 0.14), 3)
		for i in its.size(): draw_circle(a + Vector2(spot.call(its[i]), 240), 19, UI.AMBER if i < next else Color(1, 0.8, 0.4, 0.16))
		for i in own.size():
			var c := a + Vector2(spot.call(own[i]), 332)
			if i in lit: draw_circle(c, 19, Color("8ad0e8"))
			else: draw_arc(c, 19, 0, TAU, 28, Color(0.55, 0.82, 0.92, 0.75 if mine else 0.25), 3)
		var now := clock - maxf(origin, 0.0)
		if gap <= 0.0 and (not mine and next > 0 or origin >= 0.0) and now / _beat() <= wide + 0.3:
			var y := 332.0 if mine else 240.0
			draw_line(a + Vector2(spot.call(now / _beat()), y - 34), a + Vector2(spot.call(now / _beat()), y + 34), Color("f4f0e4"), 3)
		if mine and origin < 0.0 and fmod(t, 0.8) < 0.5: middle(a + Vector2(480, 392), "Your turn", 20, Color("8ad0e8"), Kit.bold)
		draw_rect(Rect2(a + Vector2(24, 418), Vector2(832, 60)), Color("1c1f20"))
		text(a + Vector2(44, 456), says, fit(Kit.hand, says, 27, 790), UI.TEXT, Kit.hand)


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind == "sd_kn_light": # in his hand
		m.size = Vector3.ZERO
		m.bar(Vector3(0.33, 0.78, 0.12), Vector3(0.33, 0.8, 0.34), 0.035, Color("2a2c30"), 0, 0, 8).ball(Vector3(0.33, 0.8, 0.36), Vector3(0.05, 0.05, 0.02), Color("fff4c0"), 1.0, 0, 6, 8)
		return true
	if kind != "sd_kn_sign": return false
	var wood := Color("8a6a48")
	m.size = Vector3(0.5, 1.4, 0.2)
	m.box(Vector3(0, 0.65, 0), Vector3(0.09, 1.3, 0.09), wood).box(Vector3(0, 1.2, 0.05), Vector3(0.92, 0.66, 0.04), Color("f2ecd8"))
	if int(o.get("n", 0)) == 1: m.say(Vector3(0, 1.3, 0.075), Vector3.ZERO, "THANK\nYOU", 0.15, Color("2a4a7a"))
	else: m.say(Vector3(0, 1.32, 0.075), Vector3.ZERO, "PLEASE\nFINISH IT", 0.15, Color("8a2a2a"))
	for i in 3: m.box(Vector3(-0.08 + i * 0.05, 1.04 - i * 0.055, 0.073), Vector3(0.5 - i * 0.07, 0.014, 0.004), Color("6a6a78"))
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the knocking, " + t)
	var s := g.story
	for turn in 2: # whichever of them he goes to first
		G.extra.erase("sides")
		G.hour = 14.0
		g.set_hour(14.0, true)
		await g.go("pudding", "porch")
		var p := g.place
		if not can(p):
			if Streets.STAGE >= 3: bad.call("something it needs isn't there")
			print("ROBOT nobody's knocking yet")
			return
		Sides.put(SIDE.id, Sides.WAITING)
		people(p)
		if p.path(g.norb.position, p.nearest_free(p.things.sd_kn_sign.at)).is_empty(): bad.call("he can't get to the sign")
		g.norb.position = p.nearest_free(p.things.sd_kn_sign.at + Vector3(0, 0, 0.9))
		await s.use("sd_kn_sign")
		G.follow = SIDE.id
		if not Sides.on(SIDE.id) or p.folk.has(BRAD): bad.call("it doesn't begin")
		g.set_hour(22.0, true)
		tick(g, 0.1)
		if note().get("at", "") != "@" + BRAD: return bad.call("nobody's whispering")
		await s.use("@" + BRAD)
		g.norb.speed = 0.0
		_song.clear()
		_next = 0.0
		_still = 0.0
		for i in 60: tick(g, 0.05)
		if not is_instance_valid(_spots[0]) or _spots[0].position.distance_to(g.norb.position) > 3.6: bad.call("he can't hear it")
		g.norb.position = p.nearest_free(p.things[TUB].at)
		await s.use(TUB)
		if st() != 1: return bad.call("nothing answers")
		for lot: String in ([HERS, HIS] if turn == 0 else [HIS, HERS]):
			if note().has("at"): bad.call("he's been told which house")
			g.norb.position = p.nearest_free(p.things["hs_k_" + lot].at)
			await s.use("hs_k_" + lot)
		if st() != 2 or note().at != "hs_k_" + HERS: return bad.call("he isn't bringing him")
		if not p.folk.has(TWO): bad.call("Kip didn't come")
		g.norb.position = p.nearest_free(p.things["hs_k_" + HERS].at)
		await s.use("hs_k_" + HERS)
		if Sides.at(SIDE.id) != Sides.DONE or g.place.key != "basement": bad.call("it isn't over")
		if g.norb.pose != "stand" or g.busy != 0: bad.call("he's stuck")
	await g.go("pudding", "porch")
	people(g.place)
	for i in 4:
		for lot: String in [HERS, HIS]: await s.use("hs_k_" + lot)
	await s.use("sd_kn_sign")
	var m := Answer.new() # it can all be done
	m.begin()
	var steps := 0
	while m.n < Answer.ROUNDS.size() - 1 or m.gap <= 0.0:
		m.step(0.02)
		steps += 1
		if steps > 5000: break
		if not m.mine or m.gap > 0.0 or m.hits.size() >= Answer.ROUNDS[m.n][1].size(): continue
		if m.origin < 0.0 or m.clock - m.origin >= Answer.ROUNDS[m.n][1][m.hits.size()] * m._beat(): m.knock()
	if steps > 5000 or m.good != m.all: bad.call("%d of %d knocks can be done" % [m.good, m.all])
	m.free()
	print("ROBOT two bits")
	G.extra.erase("sides")

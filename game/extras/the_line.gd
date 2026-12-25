class_name TheLine
extends RefCounted
## SPOILERS. There's a line in the square, and nobody in it knows what it's for. It's for a bench. The paint's wet.
## The five of them live up in Upper Pudding, so down here they go by another name: a night can't send that one home.

const WHO := [["Tyler", 94.4, 28.7, 200], ["Marlene", 94.4, 29.8, 180], ["Otis", 94.4, 30.9, 180], ["Monty", 94.4, 32.0, 180], ["Lyle", 94.4, 33.1, 180]]
const IN := ", in line"

const CASES := [
	{"id": "line", "from": 2, "sticker": "question", "tell": 2, "title": "Please Wait", "lead": "There's a LINE in the square. Five people, one behind the other. I've asked what it's for. They said, \"The back's over there.\"",
		"stops": [
			{"at": "@Lyle, in line", "place": "pudding", "hint": "Five people in a line, by the statue. I'll start at the BACK. That's where the rules are.", "got": "Nobody told Lyle what it's for. He saw a line, and he shut the SHOP.",
				"talk": [["Norb", "What's it FOR?"], ["Lyle", "I couldn't tell you, friend. I only just got here. I shut the shop."], ["Norb", "You shut the shop, and you don't know what it's FOR?"], ["Lyle", "Look at it, though. You don't get a line like that for NOTHING."], ["Norb", "..."], ["Norb", "I'd better hold a place. While I look into it."]],
				"mini": "turns:shuffle", "then": [["Norb", "We've moved up FIVE times. I'm nearly there."], ["Norb", "Nobody's gone IN. Nobody's come OUT. ...We've just all squeezed up."]]},
			{"at": "@Marlene, in line", "place": "pudding", "hint": "Marlene runs the bank. She won't stand in just any line. She's second. She'll KNOW something.", "got": "Marlene says it's a sale. Monty says it's a premiere. And Tyler's got green STRIPES on his back.",
				"talk": [["Norb", "You're second, Marlene. You've got to be able to SEE it."], ["Marlene", "I can see Tyler."], ["Norb", "What have you HEARD?"], ["Marlene", "I heard it's a dollar off."], ["Norb", "Off WHAT?"], ["Marlene", "It's a dollar, Norbert. You don't ask it questions."],
					["Monty", "It's a premiere, sir. You can smell the new curtain."], ["Otis", "I was here first. Then I was here third. I was playing myself."], ["Norb", "And what's Tyler got on his BACK? He's got STRIPES. Three of them. Green."], ["Marlene", "I assumed he'd been promoted."]]},
			{"at": "ln_sign", "place": "pudding", "hint": "There's a sign, right at the front. They're all looking at it. Has anybody READ it?", "got": "\"PLEASE WAIT.\" The bottom half's torn off. It's leaning on a very SHINY bench.",
				"talk": [["Norb", "\"PLEASE WAIT.\" That's it. That's all it says. They've been told to wait, so they're WAITING."], ["Norb", "It's torn. All along the bottom. There was more of it, and the wind's had it."], ["Norb", "And that's a very shiny bench. It wasn't that green on Monday."]]}],
		"at": "@Tyler, in line", "place": "pudding", "hint": "A sign with no bottom. A smell of new curtain. A shiny bench. And stripes on the man in FRONT. Tell Tyler what he's been waiting for.", "talk": [["Norb", "How long have you BEEN here, Tyler?"], ["Tyler", "Since eight. I sat down for a second. It was kind of sticky. I got up, and there was a lady behind me."], ["Norb", "And you didn't ask her WHY?"], ["Tyler", "She looked really sure."]],
		"q": ["They're picking a CREW. It's for the ship", "It hasn't got a front. It's a CIRCLE", "It's wet PAINT. You're in line for a BENCH"], "right": 2,
		"wrong": ["I can't go to space, man. I've got work at four.", "But I'm the front. I've been kind of proud of it.", ""],
		"after": [["Tyler", "...It's for a bench?"], ["Norb", "It's for PAINT! You sat on it! You've got the whole bench on your BACK! Then you stood next to a sign!"], ["Tyler", "Huh. Rhonda asked if I was a bee."], ["Norb", "Everybody! EVERYBODY! It's a BENCH! Five hours! You've been standing in line for a place to SIT!"],
			["Otis", "..."], ["Monty", "..."], ["Marlene", "Is it dry?"], ["Norb", "That's not the POINT, Marlene!"], ["Lyle", "But IS it?"], ["Norb", "..."], ["Norb", "...Nearly."], ["Marlene", "Then I'm second."]],
		"encore": {"mini": "turns:torn", "then": [["Norb", "\"THERE IS NO NEED TO FORM A LINE.\" It SAYS so! It's in WRITING!"], ["Tyler", "Wow. That would've been really useful."], ["Lyle", "Are you staying, friend? Only, there's a pigeon behind you."], ["Norb", "..."], ["Norb", "I was here before the PIGEON."]]},
		"truth": "Five people waited all day for some paint to dry. They had no information, no leader and no plan. I was SIXTH.",
		"end": "I got my turn at 4:40. I had the whole bench, for four minutes. It was a very good bench. Then Marlene said, \"Next.\"",
		"post": ["BENCH OPENS TO LARGE CROWD", "\"Worth the wait,\" says man with stripes", "A bench in the town square drew a line of six people and a pigeon on its first day in green. The Parks Department says there are eleven more benches to paint, and has asked everybody to please stay home."]},
]

const FACTS := ["The average person spends five years of their life waiting in LINE. I've been saving mine up. I'm going to use them all at once."]


static func at() -> int: return int(G.cases.get("line", 0)) if G.hero == "Norb" else -1


static func people(p: Place) -> void:
	if p.key != "pudding" or at() < 0 or not Cases.is_open("line"): return
	put_out(p)


static func put_out(p: Place) -> void:
	for q: Array in WHO: if not p.folk.has(q[0] + IN): p.person(q[0], q[1], q[2], q[3], "stand", q[0] + IN)
	if p.things.has("ln_sign"): return
	p.put("ln_bench", 93.2, 28.0, 90, {}, {"free": true}) # over the one that's there
	p.put("ln_sign", 93.2, 29.7, 45, {}, {"id": "ln_sign", "name": "A sign", "look": "\"PLEASE WAIT.\" I've been waiting since 1994."})


static var _wait := 0.0


## It can turn up while he's in town. They don't pop up in front of him, unless he's on his way.
static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0: return
	_wait = 1.0
	if g.place.key != "pudding" or g.busy > 0 or g.place.things.has("ln_sign") or at() < 0: return
	if G.follow == "line" or g.norb.position.distance_to(Vector3(94.0, 0, 30.0)) > 15.0: people(g.place)


## They've all got something to say about it, whoever he's meant to be asking.
static func use(s: Story, id: String) -> bool:
	if not id.ends_with(IN): return false
	await s.g.talk({"Tyler": [["Tyler", "I'm the front, man. I don't make the rules."]], "Marlene": [["Marlene", "One at a time, please."], ["Norb", "I'm only ONE."], ["Marlene", "Then you're doing very well."]],
		"Otis": [["Otis", "I'm letting myself go ahead of me. It's only fair."]], "Monty": [["Monty", "No talking during the line, sir."]], "Lyle": [["Lyle", "This is the back. It's a good back. I've made some friends."]]}[id.substr(1).trim_suffix(IN)])
	return true


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind == "ln_bench":
		var c := Color("3f9a50")
		m.size = Vector3(1.62, 0.86, 0.57)
		for i in 3: m.box(Vector3(0, 0.452, -0.12 + i * 0.16), Vector3(1.62, 0.05, 0.13), c)
		for i in 2: m.box(Vector3(0, 0.65 + i * 0.17, -0.24), Vector3(1.62, 0.13, 0.055), c)
		for i in 3: m.box(Vector3(-0.3, 0.66 + i * 0.07, -0.21), Vector3(0.34, 0.03, 0.006), Color("b8a070")) # where Tyler's been
		return true
	if kind != "ln_sign": return false
	m.size = Vector3(0.7, 1.3, 0.2)
	m.bar(Vector3(0, 0, -0.03), Vector3(0, 0.9, -0.03), 0.04, Color("8a6a48"))
	m.box(Vector3(0, 1.06, 0), Vector3(0.8, 0.42, 0.03), Color("f4efe2"))
	for i in 5: m.box(Vector3(-0.32 + i * 0.16, 0.83, 0), Vector3(0.09, 0.05 + 0.03 * (i % 3), 0.028), Color("f4efe2")) # it's been torn
	m.say(Vector3(0, 1.15, 0.02), Vector3.ZERO, "PLEASE", 0.13, Color("b03a2a"))
	m.say(Vector3(0, 0.99, 0.02), Vector3.ZERO, "WAIT", 0.13, Color("b03a2a"))
	return true


# ================================================================ move up when the one in front does
class Shuffle extends Turns.Desk:
	## It starts at the front and comes down the line, one at a time. Go when Lyle's gone. Nobody ever leaves, so all that happens is that there's less and less room.
	## good: what he says each time he's moved up. soon: he went too early. late: he didn't, and a pigeon did.
	const LATE := 1.7
	var went := 0
	var wave := -1.4 # how far down the line it's come. Under zero, nothing's happening
	var fidget := -1 # somebody who's only shifting their weight
	var fidgeted := 0.0
	var tells := 0
	var bump := 0.0
	var cut := false # there's a pigeon
	var at_: Array = [] # where each of them is standing, and him
	var done := false

	func begin() -> void:
		said = o.get("ask", "")
		for i in 6: at_.append(spot(i, 0))

	func spot(i: int, n: int) -> float: return 150.0 + i * (128.0 - n * 12.0)

	func open_() -> bool: return wave >= 5.0

	func auto() -> void: if wave > 5.2: move_up()

	func _input(e: InputEvent) -> void:
		if ended or done or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		move_up()

	func move_up() -> void:
		if done or bump > 0.0: return
		if not open_():
			bump = 0.7
			Sound.play("bonk", -8.0)
			say(o.soon[slips % o.soon.size()], false)
			return
		went += 1
		cut = false
		wave = -1.0 - randf() * 1.1
		tells = randi_range(0, 2)
		say(o.good[went - 1])
		if went >= o.good.size():
			done = true
			end(marks(), 4.0)

	func step(dt: float) -> void:
		super(dt)
		bump = maxf(0.0, bump - dt)
		for i in 6:
			var n := went + (1 if i < 5 and wave >= i else 0)
			at_[i] = move_toward(at_[i], spot(i, mini(n, o.good.size())), dt * 130.0)
		if done: return
		fidgeted = maxf(0.0, fidgeted - dt)
		if wave < 0.0:
			wave += dt
			if fidgeted <= 0.0 and tells > 0 and wave < -0.6:
				tells -= 1
				fidget = [4, 3, 4][randi() % 3]
				fidgeted = 0.45
		elif wave < 5.0: wave += dt * 4.6
		else:
			wave += dt / LATE
			if wave >= 6.0 and not cut:
				cut = true
				slips += 1
				say(o.late, false)
				Sound.play("whoosh", -10.0)

	func _draw() -> void:
		frame(o.title, "" if done else "%s: step up when Lyle does     %d of %d" % [Controls.key("use"), went, o.good.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("8fb4bc"))
		draw_rect(Rect2(r.position + Vector2(0, 276), Vector2(848, 100)), Color("9a968a"))
		var g := area.position + Vector2(0, 392)
		draw_rect(Rect2(g + Vector2(26, -116), Vector2(80, 64)), PAPER) # the sign
		draw_rect(Rect2(g + Vector2(62, -52), Vector2(8, 52)), Color("8a6a48"))
		block(Rect2(g + Vector2(30, -113), Vector2(72, 58)), "PLEASE WAIT", 20, RED, Kit.bold, true)
		for i in 6:
			var who: String = "Norb" if i == 5 else TheLine.WHO[i][0]
			var x: float = at_[i]
			if fidgeted > 0.0 and i == fidget: x += sin(fidgeted / 0.45 * PI) * -12.0
			if i == 5 and bump > 0.0: x -= sin(bump / 0.7 * PI) * 26.0
			var hop := absf(sin(at_[i] * 0.16)) * 7.0 if absf(at_[i] - spot(i, mini(went + (1 if i < 5 and wave >= i else 0), o.good.size()))) > 1.0 else 0.0
			_one(who, g + Vector2(x, -hop), i)
		if cut:
			var p := g + Vector2((float(at_[4]) + float(at_[5])) / 2.0, 6)
			draw_set_transform(p + Vector2(0, -20), -0.1, Vector2(1.5, 1.0))
			draw_circle(Vector2.ZERO, 12, Color("8a94a4"))
			draw_set_transform(Vector2.ZERO)
			draw_line(p + Vector2(-10, -24), p + Vector2(-15, -40), Color("5a8a7a"), 9)
			draw_circle(p + Vector2(-16, -42), 7, Color("6a7a90"))
			draw_circle(p + Vector2(-18, -43), 2, Color("f0a040"))
			draw_line(p + Vector2(-22, -42), p + Vector2(-30, -39), Color("3a3a40"), 4)
			for d: float in [-4.0, 5.0]: draw_line(p + Vector2(d, -9), p + Vector2(d, 0), Color("e07a5a"), 3)
		speaks(436)

	## Nobody's got a painting this small, so they're cut out of paper, from how they look in town.
	func _one(who: String, p: Vector2, i: int) -> void:
		var q: Dictionary = {"skin": "e8bc9c", "hair": "5a4030", "beard": "full", "top": "8a7a5a", "glasses": "2a2a2a", "hair_style": "long"} if who == "Norb" else Uptown.LOOKS[who]
		var skin := Color(q.skin)
		var hair := Color(q.hair)
		for d: float in [-14.0, 14.0]: draw_line(p + Vector2(d, -52), p + Vector2(d, 0), Color(q.get("legs", "4a4a58")), 17)
		draw_colored_polygon(PackedVector2Array([p + Vector2(-32, -46), p + Vector2(-26, -138), p + Vector2(26, -138), p + Vector2(32, -46)]), Color(q.get("top", q.get("dress", "8a7a5a"))))
		if q.has("apron"): draw_rect(Rect2(p + Vector2(-27, -112), Vector2(30, 62)), Color(q.apron))
		draw_line(p + Vector2(6, -128), p + Vector2(2, -78), Color(q.get("top", q.get("dress", "8a7a5a"))).darkened(0.18), 13)
		draw_circle(p + Vector2(1, -74), 7, skin)
		if i == 0: for k in 3: draw_rect(Rect2(p + Vector2(12, -126 + k * 24), Vector2(16, 11)), Color("4aa84e"))
		var h := p + Vector2(0, -166)
		if q.get("hair_style", "") == "long": draw_rect(Rect2(h + Vector2(-2, -14), Vector2(29, 44)), hair)
		draw_circle(h + Vector2(3, -5), 30, hair)
		draw_circle(h + Vector2(-4, 1), 27, skin)
		if q.get("beard", "") == "full": draw_colored_polygon(PackedVector2Array([h + Vector2(-31, 6), h + Vector2(22, 4), h + Vector2(8, 34), h + Vector2(-18, 40)]), hair)
		if q.get("beard", "") == "tache": draw_rect(Rect2(h + Vector2(-28, 9), Vector2(21, 7)), hair)
		if q.get("hair_style", "") == "curlers": for k in 4: draw_circle(h + Vector2(-20 + k * 16, -28 + absf(k - 1.5) * 5), 10, hair.lightened(0.15))
		draw_circle(h + Vector2(-18, -2), 3.2, INK)
		if q.has("glasses"):
			draw_arc(h + Vector2(-18, -2), 9, 0, TAU, 18, Color(q.glasses), 3)
			draw_line(h + Vector2(-9, -3), h + Vector2(14, -5), Color(q.glasses), 3)
		if q.has("tie"): draw_rect(Rect2(p + Vector2(-27, -132), Vector2(9, 34)), Color(q.tie))
		var c := Color("4a4038") if who == "Norb" else Color("d8b868")
		if who == "Norb" or q.get("hat", "") == "straw":
			draw_rect(Rect2(h + Vector2(-24, -46), Vector2(50, 27)), c)
			draw_rect(Rect2(h + Vector2(-42, -22), Vector2(84, 8)), c.darkened(0.15))


# ================================================================ the rest of the sign
class Torn extends Turns.Desk:
	## The next bit down is whichever one's torn the same way. says: [what's printed on it, top to bottom]. The first's already up.
	## stray: [what's on the ones that aren't from it]. good: what he says when each one fits. no: when it doesn't.
	const TEETH := 9
	var on := 1
	var pick := 0
	var tears: Array = [] # how each gap's torn
	var three: Array = [] # [which edge, what it says, whether it's the one]
	var back := -1 # one that's been turned over, and isn't from here
	var held_ := -1.0
	var done := false

	func begin() -> void:
		said = o.get("ask", "")
		for i in o.says.size(): tears.append(_edge())
		_deal()

	func _edge() -> Array:
		var l: Array = []
		for i in TEETH: l.append(randf_range(-13.0, 13.0))
		return l

	func _deal() -> void:
		three = [[tears[on - 1], o.says[on], true]]
		for i in 2: three.append([_edge(), o.stray[(on * 2 + i) % o.stray.size()], false])
		three.shuffle()
		pick = 0
		back = -1

	func auto() -> void:
		for i in 3: if three[i][2]: pick = i
		put()

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		if w != Vector2i.ZERO: pick = posmod(pick + w.x + w.y, 3)
		elif e is InputEventMouseMotion:
			for i in 3: if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			put()

	func put() -> void:
		if held_ >= 0.0 or done: return
		if not three[pick][2]:
			back = pick
			say(o.no[slips % o.no.size()], false)
			return
		held_ = 0.0
		Sound.play("paper")
		say(o.good[on - 1])

	func step(dt: float) -> void:
		super(dt)
		if held_ < 0.0 or done: return
		held_ += dt
		if held_ < 0.9: return
		held_ = -1.0
		on += 1
		if on < o.says.size(): _deal()
		else:
			done = true
			end(marks(), 4.5)

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(480, 84 + i * 114), Vector2(360, 96))

	func _strip(r: Rect2, top: Array, under: Array, c: Color) -> void:
		var l := PackedVector2Array()
		for i in TEETH: l.append(r.position + Vector2(r.size.x * i / (TEETH - 1.0), top[i] if not top.is_empty() else 0.0))
		for i in range(TEETH - 1, -1, -1): l.append(r.position + Vector2(r.size.x * i / (TEETH - 1.0), r.size.y + (under[i] if not under.is_empty() else 0.0)))
		draw_colored_polygon(l, c)

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pick     %s: hold it up" % [Controls.key("move"), Controls.key("use")])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		for i in mini(on + (1 if held_ >= 0.0 else 0), o.says.size()):
			var r := Rect2(area.position + Vector2(60, 72 + i * 86 + (24.0 * maxf(0.0, 1.0 - held_ * 3.0) if i == on and held_ >= 0.0 else 0.0)), Vector2(360, 84))
			_strip(r, [] if i == 0 else tears[i - 1], [] if i == o.says.size() - 1 else tears[i], Color("f4efe2"))
			block(Rect2(r.position + Vector2(14, 16), Vector2(332, 52)), o.says[i], 36 if i == 0 else 29, RED if i == 0 else INK, Kit.bold, true)
		if done: return
		for i in 3:
			if held_ >= 0.0 and i == pick: continue
			var r := spot(i)
			if i == pick: draw_rect(r.grow(5), UI.GREEN, false, 4.0)
			_strip(r.grow_individual(-8, -16, -8, -4), three[i][0], [], Color("d8d0bc") if back != i else Color("f4efe2"))
			block(Rect2(r.position + Vector2(24, 34), Vector2(312, 50)), three[i][1] if back == i else "(blank on this side)", 24, INK if back == i else Color("6a6250"), Kit.bold if back == i else Kit.hand, true)
		speaks(436)

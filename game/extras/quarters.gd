class_name Quarters
extends RefCounted
## Quarter Life, the arcade at Pudding Plaza: all five machines can be played, as often as he likes, with a board of scores each.
## The one he buys for the basement is the first of them. Tickets go to the prize counter. And the jobs in town that are a small
## game come round again: the mower, the fryer and the tower.
##
## Extras.box("quarters"): "best" {machine: score}, "plays" {}, "mom" {machine: her new score}, "back" {machine: when she's been in},
## "beat" [machines he's ever beaten her on], "tickets", "prizes" [], "told" things said once, "job" {which: [times, when next]}

const KEEPS := ["quarters"]
const HATS := [["ql_crown", "The Ticket Crown", "It's three hundred tickets. It's paper. I've never been this tall.", "won"]]
const MEDALS := {"ql_mom": ["Sorry, Mother", "She said she was proud. She said it through her teeth.", "Beat Mom's score on the four machines where it can be done."],
	"ql_all": ["Quarter Life Crisis", "Five machines. One me. My thumbs have got their own pulse.", "Play every machine at the arcade."]}
const FACTS := [
	"Pigeons can recognize a face. That one on the tower knows mine.",
	"A bowling ball can't feel you lean. I lean anyway. I'd want somebody to lean for me.",
	"Wrapping paper is sold by the yard and regretted by the foot.",
	["mall", "The first arcade game was in a bar in 1972. It broke in two weeks. It was too full of quarters."],
	["mall", "Raccoons can remember how to open a lock for three years. I can't remember my locker."],
	"A quarter's got a hundred and nineteen ridges on it. A dime's got a hundred and eighteen. And the dime knows.",
	"The first lawn mower was invented by a man who trimmed carpets. He looked outside and thought, \"That. But BIGGER.\"",
	"Receipts fade. It's the heat. In five years nobody'll be able to prove I bought anything.",
]

## The machines: which thing, what it plays, its name, and who's on the board, best first. Mom's own can't be beaten on the first.
const BOARDS := {
	"cab0": ["invaders", "GNOME INVADERS", [["MOM", 9999000], ["MOM", 9998500], ["MOM", 41000], ["WALT", 24000], ["GUS", 9000]]],
	"cab1": ["raccoon", "SPACE RACCOON", [["MOM", 14000], ["DOT", 8500], ["PETE", 5000], ["GUS", 2600], ["KID", 900]]],
	"cab2": ["tax", "TAX RETURN 2", [["MOM", 22000], ["QUILL", 14000], ["WALT", 8000], ["DOT", 4000], ["GUS", 1200]]],
	"cab3": ["lawn", "LAWN HERO", [["MOM", 9000], ["HNDRSHT", 6200], ["WALT", 3800], ["PETE", 2000], ["KID", 900]]],
	"cab4": ["pigeon", "PIGEON FIGHTER", [["MOM", 30000], ["LORRAINE", 18000], ["KID", 10000], ["DOT", 5000], ["GUS", 1500]]],
}
const PER := {"invaders": 250, "raccoon": 100, "tax": 200, "lawn": 120, "pigeon": 200} # points to a ticket
const PRIZES := [
	["ring", 25, "A spider ring", "It's a spider. It's a ring. It fits my smallest finger, up to the first knuckle."],
	["comb", 65, "One comb", "I'm keeping it in the wrapper. It's worth more if it's never seen a beard."],
	["specs", 110, "X-ray glasses", "I can see right through these. So they're fakes. Or they work."],
	["hand", 180, "A sticky hand", "It's on the ceiling. It's stuck to the ceiling. It's the best four seconds I've had all year."],
	["crown", 300, "The Ticket Crown", ""],
	["radio", 9000000, "One radio", ""],
]
const NORB := {
	"record": ["That's my best. That's my best ever. Is anybody WRITING this down?", "New record. My thumbs have gone numb. It's a good numb.", "Look at that. That's a number I made."],
	"close": ["%d short. That's nothing. That's one more go.", "I was %d away. I could SMELL it.", "%d points. I had it. The machine flinched."],
	"else": ["I was only warming up. In front of everybody.", "The joystick's sticky. Everything's sticky. It's all one big piece of evidence.", "It's my thumbs. They've been in my pockets.", "It ate my quarter, and then it ate me.", "I blinked. That's when they get you.", "Again. I'm not angry. Again."],
}
const JOB_EVERY := 600.0


static func box() -> Dictionary: return Extras.box("quarters")
static func sub(k: String) -> Dictionary: return box().get_or_add(k, {})
static func list(k: String) -> Array: return box().get_or_add(k, [])
static func best(id: String) -> int: return int(box().get("best", {}).get(id, 0))
static func tickets() -> int: return int(box().get("tickets", 0))
static func machine(id: String) -> String: return "cab0" if id == "own_cabinet9" else id if BOARDS.has(id) else ""


## Mom's at the top. If he goes past her, she's been in by the next time he looks. Three times. Then she lets him have it.
static func board(id: String) -> Array:
	var l: Array = BOARDS[id][2].duplicate(true)
	if box().get("mom", {}).has(id): l[0][1] = int(sub("mom")[id])
	if best(id) > 0: l.append(["NORB", best(id)])
	l.sort_custom(func(a: Array, b: Array) -> bool: return a[1] > b[1])
	return l


static func medal(id: String) -> bool:
	return box().get("beat", []).size() >= 4 if id == "ql_mom" else box().get("plays", {}).size() >= BOARDS.size()


static func left() -> Array:
	return [["Quarter Life: machines played", box().get("plays", {}).size(), BOARDS.size(), "The arcade at Pudding Plaza. All five of them work.", "The arcade at Pudding Plaza has a row of machines."]] if G.did("files") else []


static func open(s: Story) -> bool:
	return G.special == "" and G.hero == "Norb" and not s.now.has("no_cases") and not s.now.has("horde") and s.g.guards.is_empty()


static func commas(n: int) -> String:
	var s := str(n)
	for i in range(s.length() - 3, 0, -3): s = s.insert(i, ",")
	return s


static func verb(id: String) -> String:
	if id == "own_cabinet9": return "Play Gnome Invaders"
	if BOARDS.has(id): return "Play " + str(BOARDS[id][1]).capitalize()
	if id == "prizes" and tickets() > 0: return "Spend your tickets"
	return "Take the mower out" if id == "shed" and due("mow") else ""


static func use(s: Story, id: String) -> bool:
	if not open(s): return false
	if machine(id) != "":
		await _sit(s, machine(id))
		return true
	if id == "prizes" and tickets() > 0:
		await _counter(s)
		return true
	if id == "shed" and due("mow"):
		await _job(s, "mow")
		return true
	return false


static func make(which: String) -> Mini:
	match which:
		"raccoon": return Raccoon.new()
		"tax": return Tax.new()
		"lawn": return Lawn.new()
		"pigeon": return Pigeon.new()
	return Mini2.Invaders.new({"waves": 99})


static func play(which: String) -> Mini:
	if which == "board": return Board.new({"id": "cab1", "score": 3400, "won": 34, "was": 2100})
	if which == "prizes": return Counter.new()
	return make(which)


static func _sit(s: Story, id: String) -> void:
	var g := s.g
	var which: String = BOARDS[id][0]
	while true:
		var m := make(which)
		var got := [0]
		m.over.connect(func(_s: float) -> void: got[0] = int(m.points))
		await g.play(m)
		var score: int = got[0]
		sub("plays")[id] = int(sub("plays").get(id, 0)) + 1
		var was := best(id)
		var above := board(id).filter(func(q: Array) -> bool: return q[0] != "NORB" and q[1] >= score)
		var won := mini(ceili(float(score) / PER[which]), 60) if score > 0 else 0
		box()["tickets"] = tickets() + won
		if score > was: sub("best")[id] = score
		if above.is_empty() and score > was:
			if id not in list("beat"): list("beat").append(id)
			sub("back")[id] = G.seconds + 300.0
		var again := await g.play(Board.new({"id": id, "score": score, "won": won, "was": was})) > 0.5
		if again and not g.robot: continue
		if above.is_empty() and score > was: g.bark("I beat mother. ...I'll have to tell her. I'll have to tell her gently." if list("beat").size() == 1 else "Mother's second. MOTHER'S SECOND. I feel terrible. I feel amazing.")
		elif score > was: g.bark(Fresh.of(NORB.record))
		elif not above.is_empty() and above[-1][1] - score < above[-1][1] * 0.12: g.bark(Fresh.of(NORB.close) % (above[-1][1] - score))
		else: g.bark(Fresh.of(NORB["else"]))
		break
	G.save()


## She's been in. Checked when he turns up, not while he's standing there.
static func people(p: Place) -> void:
	if p.key != "mall": return
	for id: String in box().get("back", {}).keys():
		var times: int = sub("times").get(id, 0)
		if G.seconds < float(sub("back")[id]) or times >= 3: continue
		sub("back").erase(id)
		sub("times")[id] = times + 1
		sub("mom")[id] = best(id) + 100 * (times + 1)
		box()["news"] = id


static func hello(s: Story, who: String) -> bool:
	if who == "Mom" and G.special == "" and G.hero == "Norb" and box().has("news") and not s.now.has("no_cases"):
		var id: String = box().news
		box().erase("news")
		await s.g.talk([["Mom", "I stopped by the arcade, hon. Somebody'd been on my machine."], ["Norb", "Which... which machine?"], ["Mom", "%s. They did very well." % str(BOARDS[id][1]).capitalize()], ["Norb", "And you left it alone."], ["Mom", "Oh, I had a quarter in my pocket, sweetie."]] if int(sub("times").get(id, 0)) < 3
			else [["Mom", "I took another turn at %s." % str(BOARDS[id][1]).capitalize()], ["Norb", "Mother. PLEASE."], ["Mom", "Just the one. If you beat that, honey, it's yours. I've got a casserole in the oven."]])
		return true
	return false


## Fryer, tower, fryer.
static func chat(s: Story, who: String) -> Array:
	if who != "Wanda" or not open(s): return []
	for k: String in (["fry", "tower"] if int(sub("job").get("fry", [0])[0]) <= int(sub("job").get("tower", [0])[0]) else ["tower", "fry"]):
		if due(k): return [["Need a hand with the fryer?" if k == "fry" else "Want something stacked?", func() -> void: await _job(s, k)]]
	return []


const JOBS := {
	"mow": ["mow", "Mrs. Hendershot", "The grass is back. It's always back. It's the one thing in this town that never learns.", ["\"Straight lines, Norbert. I've got a ruler.\"", "\"I've put out a few more gnomes. For the company.\"", "\"My sister's coming. I want it to look like nobody LIVES here.\""]],
	"fry": ["catch", "Wanda", "", ["Fryer's in one of its moods, hon. Watch your eyebrows.", "It's spitting faster than yesterday. I think it KNOWS you.", "Same as before, sugar. Only more."]],
	"tower": ["stack", "Wanda", "", ["Higher than last time, hon. And quicker. There's a party of six who like to watch.", "Same tower. The table's got a wobble on it now.", "You know what to do, sugar. Don't sneeze."]],
}


## Which chore it was the first time.
static func done_first(k: String) -> bool:
	for c: Dictionary in Chores.LIST:
		for q: Dictionary in c.stops:
			if q.get("mini", "") == JOBS[k][0]: return int(G.cases.get(c.id, 0)) < 0
	return false


static func due(k: String) -> bool:
	return done_first(k) and G.seconds >= float(sub("job").get(k, [0, 0.0])[1])


static func _job(s: Story, k: String) -> void:
	var g := s.g
	var q: Array = JOBS[k]
	var n: int = int(sub("job").get(k, [0])[0])
	if q[1] == "Wanda": await g.talk([["Wanda", q[3][n % 3]]])
	else: await g.talk([["Norb", q[2]], ["Norb", "There's a note on the mower. %s" % q[3][n % 3]]])
	var hard := mini(n, 6)
	var m: Mini = Mini2.Mow.new({"gnomes": 5 + mini(hard, 4), "less": hard * 1.5}) if k == "mow" else Mini2.Catch.new({"need": 18 + hard, "fast": 1.0 + hard * 0.06}) if k == "fry" else Mini2.Stack.new({"title": "THE TENDER TOWER", "yes": "CRISP.", "no": "TIMBER.", "done": "LOAD BEARING.", "layers": 8, "room": "diner", "fast": 1.0 + hard * 0.07})
	m.set_meta("once", true) # he's being paid
	var how := await g.play(m)
	if g.skipped: how = minf(how, 0.3)
	sub("job")[k] = [n + 1, G.seconds + JOB_EVERY]
	var pay := 2 + roundi(how * 3.0) + hard / 2
	var top: bool = roundi(how * 100) > int(sub("how").get(k, 0))
	sub("how")[k] = maxi(int(sub("how").get(k, 0)), roundi(how * 100))
	await g.talk([[q[1], (["That'll do, hon. That'll more than do.", "You've got a gift, sugar. Don't tell your mother."] if q[1] == "Wanda" else ["{clock}. He's getting quicker.", "I've measured it. I've nothing to say. That's never HAPPENED before."])[n % 2] if how > 0.75 else "Well. It's more than there was, hon." if q[1] == "Wanda" else "I've seen a goat do it better. I've seen a goat do it for free."]])
	Purse.earn(g, pay, ("His best yet: %d%%. " % roundi(how * 100) if top and n > 0 else "") + "It'll want doing again in a while.")
	G.save()


static func _counter(s: Story) -> void:
	var g := s.g
	if not box().has("radio"):
		box()["radio"] = true
		await g.talk([["Norb", "%d tickets. Every one of them earned." % tickets()], ["Norb", "The radio's nine million. I've done the math. I'll be six thousand and four."]])
	var pick := int(await g.play(Counter.new()))
	if pick < 0: return
	var p: Array = PRIZES[pick]
	box()["tickets"] = tickets() - int(p[1])
	list("prizes").append(p[0])
	Sound.play("win")
	if p[0] == "crown": await s._new_hat("ql_crown")
	else:
		G.points += 1
		g.ui.toast(p[2], "He won it. By himself. That's worth a Good Boy Point.", UI.AMBER)
		g.bark(p[3])
	G.save()


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "ql_crown": return false
	for i in 14:
		var a := i * TAU / 14.0
		m.at(Vector3(cos(a) * 0.142, y + 0.075, sin(a) * 0.142), Vector3(0, -rad_to_deg(a) + 90, 0)).box(Vector3.ZERO, Vector3(0.066, 0.1 if i % 2 else 0.17, 0.008), Color("ff9a5a") if i % 2 else Color("ffc864"))
	m.at()
	return true


# ================================================================ after a go
class Board extends Mini:
	func begin() -> void: page_only = true

	func auto() -> void: end(0.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5: return
		if pressed(e):
			get_viewport().set_input_as_handled()
			end(1.0)
		elif e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			end(0.0)

	func _draw() -> void:
		var id: String = o.id
		frame(Quarters.BOARDS[id][1], "%s: again   %s: that'll do" % [Controls.key("use"), Controls.key("back")])
		var l := Quarters.board(id)
		var c := area.get_center().x
		middle(Vector2(c, area.position.y + 92), "%s" % Quarters.commas(roundi(o.score * smoothstep(0.0, 0.7, t))), 46, UI.AMBER, Kit.title)
		var fresh: bool = o.score > o.was
		middle(Vector2(c, area.position.y + 122), ("His best yet!" if o.was > 0 else "On the board!") if fresh else "His best: %s" % Quarters.commas(o.was), 22, UI.GREEN if fresh else UI.DIM)
		for i in l.size():
			var y := area.position.y + 168 + i * 42
			var me: bool = l[i][0] == "NORB"
			if me: draw_rect(Rect2(c - 260, y - 28, 520, 38), Color("24302a"))
			text(Vector2(c - 240, y), "%d" % (i + 1), 27, UI.DIM, Kit.pc)
			text(Vector2(c - 180, y), l[i][0], 27, UI.GREEN if me else Color("ff8ad0") if l[i][0] == "MOM" else UI.TEXT, Kit.pc)
			draw_string(Kit.pc, Vector2(c - 20, y), Quarters.commas(l[i][1]), HORIZONTAL_ALIGNMENT_RIGHT, 260, 27, UI.GREEN if me else UI.TEXT)
		middle(Vector2(c, area.end.y - 62), "%d ticket%s. He's got %d." % [o.won, "" if o.won == 1 else "s", Quarters.tickets()], 23, UI.AMBER)


class Counter extends Mini:
	var at_ := 0
	var no := 0.0

	func begin() -> void:
		page_only = true
		corner = false # his tickets are there

	func auto() -> void: end(-1.0)

	func step(dt: float) -> void: no = maxf(0.0, no - dt)

	func row(i: int) -> Rect2: return Rect2(area.position + Vector2(120, 74 + i * 62), Vector2(640, 56))

	func _input(e: InputEvent) -> void:
		if ended: return
		if e is InputEventMouseMotion:
			for i in Quarters.PRIZES.size(): if row(i).has_point(mouse_at(e)): at_ = i
			return
		if e.is_action_pressed("g_down"): at_ = (at_ + 1) % Quarters.PRIZES.size()
		elif e.is_action_pressed("g_up"): at_ = posmod(at_ - 1, Quarters.PRIZES.size())
		elif e.is_action_pressed("g_back") or pressed(e):
			get_viewport().set_input_as_handled()
			if e.is_action_pressed("g_back"): end(-1.0)
			elif Quarters.PRIZES[at_][0] in Quarters.box().get("prizes", []) or Quarters.PRIZES[at_][1] > Quarters.tickets():
				no = 1.6
				Sound.play("bad", -6.0)
			else: end(at_)
			return
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("PRIZES", "%s: that one   %s: not today" % [Controls.key("use"), Controls.key("back")])
		draw_string(Kit.bold, area.position + Vector2(190, 40), "%s tickets" % Quarters.commas(Quarters.tickets()), HORIZONTAL_ALIGNMENT_LEFT, 290, 27, UI.AMBER)
		for i in Quarters.PRIZES.size():
			var p: Array = Quarters.PRIZES[i]
			var r := row(i)
			var has: bool = p[0] in Quarters.box().get("prizes", [])
			draw_rect(r, Color("262c30") if at_ == i else Color("1a1d20"))
			if at_ == i: draw_rect(r, UI.GREEN, false, 2.0)
			text(r.position + Vector2(20, 37), p[2], 26, UI.DIM if has else Color.WHITE, Kit.bold)
			draw_string(Kit.bold, r.position + Vector2(360, 37), "His already" if has else "%s tickets" % Quarters.commas(p[1]), HORIZONTAL_ALIGNMENT_RIGHT, 260, 24, UI.DIM if has else UI.AMBER if p[1] <= Quarters.tickets() else Color("c88a6a"))
		if no > 0.0: middle(Vector2(area.get_center().x, area.end.y - 50), "There's a sign. \"NO CREDIT. NO CRYING.\"", 22, Color("ff9a8a"), Kit.bold)


# ================================================================ SPACE RACCOON
class Raccoon extends Mini:
	## He goes round and round. Let go at the right moment, and the next planet catches him. The trash is worth more than the planets.
	const OUT := 26.0
	const FAST := 430.0
	var list: Array = [] # planets: {p, r, c, spin, sway}
	var cans: Array = [] # [where, eaten]
	var on := 0
	var a := 0.0
	var way := 1.0
	var p := Vector2.ZERO
	var v := Vector2.ZERO
	var flying := false
	var air := 0.0
	var round_ := 0.0 # how far he's been round this one
	var streak := 0
	var lives := 3
	var points := 0
	var cam := 0.0
	var said := ""
	var said_t := 0.0
	var ai := -1.0

	func begin() -> void:
		list = [{"p": Vector2(440, 0), "r": 46.0, "c": Color("7a5ab8"), "s": 2.4, "sway": 0.0, "x": 440.0}]
		for i in 8: _more()

	func _more() -> void:
		var n := list.size()
		var was: Dictionary = list[-1]
		var hard := minf(1.0, n / 40.0)
		var x := clampf(float(was.x) + randf_range(-1.0, 1.0) * 260.0, 130.0, 750.0)
		var y := float(was.p.y) - randf_range(150.0, 195.0)
		var r := lerpf(44.0, 24.0, hard) + randf_range(-4.0, 6.0)
		list.append({"p": Vector2(x, y), "r": r, "c": Color.from_hsv(randf(), 0.5, 0.8), "s": lerpf(2.4, 4.8, hard) * Settings.by(0.8, 1.0), "sway": randf_range(30.0, 60.0) if n > 12 and randf() < 0.3 else 0.0, "x": x})
		if randf() < 0.7: cans.append([(was.p as Vector2).lerp(Vector2(x, y), 0.5) + Vector2(randf_range(-34, 34), 0), false])

	func catch_() -> float: return lerpf(Settings.by(24.0, 15.0), Settings.by(8.0, 2.0), minf(1.0, on / 45.0))
	func fuse() -> float: return TAU * lerpf(Settings.by(4.0, 3.0), Settings.by(1.8, 1.25), minf(1.0, on / 40.0)) # how far round before the planet's had enough of him

	func step(dt: float) -> void:
		if ended: return
		said_t -= dt
		for q: Dictionary in list: if q.sway > 0.0: q.p.x = q.x + sin(t * 1.1 + q.x) * q.sway
		if flying:
			air += dt
			p += v * dt
			for i in range(maxi(0, on - 1), mini(list.size(), on + 4)):
				var q: Dictionary = list[i]
				if i == on and air < 0.35: continue
				if p.distance_to(q.p) > q.r + OUT + catch_(): continue
				_land(i)
				break
			if flying and (p.x < -40 or p.x > 920 or p.y > cam + 330 or air > 2.0): _lost()
		else:
			var q: Dictionary = list[on]
			a += way * float(q.s) * dt
			round_ += float(q.s) * dt
			p = q.p + Vector2.from_angle(a) * (q.r + OUT)
			if round_ > fuse() and on > 0: # it's shaken him off
				_say("IT SHOOK HIM OFF.")
				hop()
			elif ai >= 0.0 and round_ > 0.15: _think()
		for c: Array in cans:
			if not c[1] and p.distance_to(c[0]) < 34.0:
				c[1] = true
				points += 50
				Sound.play("item", -8.0)
				_say(Fresh.of(["TRASH!", "Half a burrito. In space.", "Somebody threw this away?", "It's still warm.", "Somebody's homework. He got a C.", "A boot. There's never two."]))
		cam = lerpf(cam, minf(float(list[on].p.y) - 60.0, cam), 1.0 - exp(-dt * 4.0))

	func _land(i: int) -> void:
		var q: Dictionary = list[i]
		flying = false
		way = 1.0 if (p - q.p).cross(v) > 0.0 else -1.0
		a = (p - q.p).angle()
		if i > on:
			streak = streak + 1 if round_ < TAU * 0.8 else 1
			points += 100 * (i - on) + 20 * mini(streak - 1, 10)
			if i - on > 1: _say("SKIPPED ONE!")
			elif streak > 2 and streak % 3 == 0: _say("%d without going around!" % streak)
			Sound.play("good", -8.0, 1.0 + minf(streak, 10) * 0.05)
			while list.size() < i + 8: _more()
			on = i
		else: # back where he was
			streak = 0
			on = i
			Sound.play("thud", -8.0)
		round_ = 0.0

	func _lost() -> void:
		lives -= 1
		streak = 0
		Sound.play("bonk")
		if lives <= 0:
			_say("LOST IN SPACE. LIKE A SOCK.")
			end(clampf(points / 14000.0, 0.0, 1.0), 1.3)
			return
		_say(["He's fine. He bounced off a star.", "He's back. He's got nine of these. No. That's cats."][lives % 2])
		flying = false
		a = PI / 2
		round_ = 0.0

	func _say(w: String) -> void:
		said = w
		said_t = 1.4

	func hop() -> void:
		if flying or ended: return
		v = Vector2.from_angle(a + way * PI / 2) * FAST
		flying = true
		air = 0.0
		Sound.play("whoosh", -8.0, 1.2)

	## For the robot: goes when it'd hit, give or take how good it is.
	func _think() -> void:
		var d := Vector2.from_angle(a + way * PI / 2)
		var to: Vector2 = list[on + 1].p - p
		if d.dot(to) > 0.0 and absf(d.cross(to)) < 14.0: # give or take his thumbs
			a += way * randfn(0.0, ai + 0.03)
			hop()

	func _input(e: InputEvent) -> void:
		if ended or not pressed(e): return
		get_viewport().set_input_as_handled()
		hop()

	func _draw() -> void:
		frame("SPACE RACCOON", "%s: let go. The next planet catches him, if you're lucky." % Controls.key("use"))
		var box_ := Rect2(area.position + Vector2(24, 58), Vector2(832, 434))
		draw_rect(box_, Color("0a0a1c"))
		for i in 70: draw_circle(box_.position + Vector2(fmod(i * i * 37.7, 828) + 2, fposmod(i * i * 17.3 - cam * (0.2 + i % 3 * 0.12), 430) + 2), 1.4, Color(1, 1, 1, 0.2 + (i % 5) * 0.12))
		var at := func(w: Vector2) -> Vector2: return area.position + Vector2(w.x, w.y - cam + 330)
		var shows := func(w: Vector2, r: float) -> bool: return w.x > box_.position.x + r and w.x < box_.end.x - r and w.y > box_.position.y + r and w.y < box_.end.y - r
		for i in list.size():
			var q: Dictionary = list[i]
			var w: Vector2 = at.call(q.p)
			if not shows.call(w, q.r + 4): continue
			draw_circle(w, q.r, q.c)
			draw_circle(w + Vector2(-q.r * 0.3, -q.r * 0.3), q.r * 0.25, (q.c as Color).lightened(0.25))
			draw_circle(w + Vector2(q.r * 0.35, q.r * 0.2), q.r * 0.16, (q.c as Color).darkened(0.25))
			draw_arc(w, q.r + OUT, 0, TAU, 40, Color(1, 1, 1, 0.3 if i == on + 1 else 0.1), 1.5)
		if not flying and on > 0 and round_ > fuse() * 0.5: # how long he's got
			var w: Vector2 = at.call(list[on].p)
			if shows.call(w, 60): draw_arc(w, float(list[on].r) + OUT, a, a + way * maxf(0.0, fuse() - round_), 32, Color("ff7a6a"), 4.0)
		for c: Array in cans:
			var w: Vector2 = at.call(c[0])
			if c[1] or not shows.call(w, 14): continue
			draw_rect(Rect2(w + Vector2(-9, -9), Vector2(18, 21)), Color("9aa4ac"))
			draw_rect(Rect2(w + Vector2(-12, -13), Vector2(24, 5)), Color("c4ccd2"))
		var me: Vector2 = at.call(p)
		if shows.call(me, 12):
			if flying: draw_line(me, me - v.normalized() * 30.0, Color("ffc864", 0.6), 6)
			draw_circle(me, 15, Color("e8eef4", 0.35))
			draw_circle(me, 11, Color("8a8a92"))
			for x: float in [-1.0, 1.0]:
				draw_circle(me + Vector2(8 * x, -9), 4, Color("5a5a62"))
				draw_circle(me + Vector2(4.5 * x, -1), 4, Color("1c1c22"))
				draw_circle(me + Vector2(4.5 * x, -1.5), 1.6, Color.WHITE)
		draw_string(Kit.bold, area.position + Vector2(480, 40), "%d     %s" % [points, "lives: %d" % lives], HORIZONTAL_ALIGNMENT_RIGHT, 372, 27, UI.AMBER)
		if said_t > 0.0: shout(Vector2(area.get_center().x, area.position.y + 104), said, 27, UI.TEXT, Kit.bold)


# ================================================================ TAX RETURN 2
class Tax extends Mini:
	## Receipts. File it or shred it. The rule's at the top. The rule CHANGES.
	const ITEMS := [["One hat", 12, "hat"], ["Another hat", 14, "hat"], ["Hat wash and set", 6, "hat"], ["Tenders, bucket of", 9, "food"], ["Soup, hot", 4, "food"], ["Soup, cold", 3, "food"],
		["Cat haircut", 25, "cat"], ["Cat lawyer", 200, "cat"], ["Portrait of the cat", 45, "cat"], ["Gnome, used", 15, "gnome"], ["Gnome repair", 30, "gnome"], ["Gnome, no questions", 5, "gnome"],
		["Tin foil, 90 feet", 8, ""], ["Red string", 2, ""], ["Corkboard", 19, ""], ["Bus fare, one way", 2, ""], ["Blank tapes, forty", 22, ""], ["Mountain Fizz, a case of", 6, "food"],
		["Hat for the cat", 16, "cat hat"], ["Hat for the gnome", 4, "gnome hat"], ["Pie for the gnome", 7, "food gnome"], ["Casserole for the cat", 13, "food cat"], ["Pie shaped like a hat", 11, "food hat"]]
	const RULES := [["FILE IT IF IT'S FOOD", "food"], ["FILE IT IF THERE'S A HAT", "hat"], ["FILE IT IF THERE'S A CAT", "cat"], ["FILE IT IF THERE'S A GNOME", "gnome"], ["FILE IT IF IT'S UNDER $10", "<"], ["FILE IT IF IT'S OVER $10", ">"], ["FILE IT IF IT'S NOT FOOD", "!food"], ["SHRED IT IF THERE'S A HAT", "!hat"]]
	var rule := 0
	var it: Array = []
	var num := 0
	var for_ := 5 # till the rule changes
	var clock := 4.0
	var full := 4.0
	var streak := 0
	var strikes := 0
	var points := 0
	var gone: Array = [] # the last one, on its way: [item, way, how long]
	var said := ""
	var said_t := 0.0
	var fresh := 1.5 # the rule's new
	var ai := -1.0
	var ai_at := 0.0

	func begin() -> void:
		rule = randi() % RULES.size()
		_next()

	static func files(r: int, q: Array) -> bool:
		var k: String = RULES[r][1]
		if k == "<": return q[1] < 10
		if k == ">": return q[1] > 10
		return not k.substr(1) in q[2].split(" ") if k[0] == "!" else k in q[2].split(" ")

	func _next() -> void:
		var yes := randf() < 0.5
		var was: Array = it
		for i in 40:
			it = ITEMS.pick_random()
			if it != was and files(rule, it) == yes: break
		full = (maxf(0.85, 3.4 - num * 0.045) + (0.7 if fresh > 0.0 and num > 0 else 0.0)) * Settings.by(1.45, 1.0)
		clock = full
		ai_at = clock - 0.35 - randf() * 0.55 # what it takes to read one

	func step(dt: float) -> void:
		if ended or t < 0.6: return
		said_t -= dt
		fresh = maxf(0.0, fresh - dt)
		if not gone.is_empty():
			gone[2] += dt
			if gone[2] > 0.4: gone = []
		clock -= dt
		if ai >= 0.0 and clock <= ai_at: stamp(files(rule, it) != (randf() < ai))
		elif clock <= 0.0: _wrong("TOO SLOW.")

	func stamp(file: bool) -> void:
		if ended: return
		gone = [it, 1.0 if file else -1.0, 0.0]
		if file == files(rule, it):
			streak += 1
			points += 100 + 20 * mini(streak - 1, 10) + int(60.0 * clock / full)
			Sound.play("stamp" if file else "paper", -6.0)
			if streak % 10 == 0:
				_say("%d in a row. The Bureau's nervous." % streak)
				Sound.play("good", -6.0)
			_after()
		else: _wrong("THAT WAS A %s." % ("FILER" if not file else "SHREDDER"))

	func _wrong(w: String) -> void:
		strikes += 1
		streak = 0
		Sound.play("bad")
		_say(w)
		if strikes >= 3:
			_say("YOU HAVE BEEN AUDITED.")
			end(clampf(points / 22000.0, 0.0, 1.0), 1.5)
			return
		_after()

	func _after() -> void:
		num += 1
		for_ -= 1
		if for_ <= 0:
			for_ = randi_range(5, 8)
			rule = (rule + randi_range(1, RULES.size() - 1)) % RULES.size()
			fresh = 1.5
			Sound.play("alert", -10.0)
		_next()

	func _say(w: String) -> void:
		said = w
		said_t = 1.3

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6: return
		if e.is_action_pressed("g_left"): stamp(false)
		elif e.is_action_pressed("g_right"): stamp(true)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: stamp(mouse_at(e).x > area.get_center().x)
		else: return
		get_viewport().set_input_as_handled()

	func _slip(at: Vector2, q: Array, turn: float, dim: float) -> void:
		draw_set_transform(at, turn)
		draw_rect(Rect2(-160, -92, 320, 184), Color("f4efe0", dim))
		for i in 16: draw_colored_polygon(PackedVector2Array([Vector2(-160 + i * 20, 92), Vector2(-140 + i * 20, 92), Vector2(-150 + i * 20, 101)]), Color("f4efe0", dim))
		var ink := Color("2a2420", dim)
		draw_string(Kit.pc, Vector2(-150, -58), "RECEIPT", HORIZONTAL_ALIGNMENT_CENTER, 300, 22, Color("4a4038", dim))
		draw_multiline_string(Kit.bold, Vector2(-150, -12), q[0], HORIZONTAL_ALIGNMENT_CENTER, 300, 30, 2, ink)
		if dim == 1.0: draw_string(Kit.bold, Vector2(-150, 74), "$%d" % q[1], HORIZONTAL_ALIGNMENT_CENTER, 300, 38, Color("a83028", dim))
		draw_set_transform(Vector2.ZERO)

	func _draw() -> void:
		frame("TAX RETURN 2", "Left: shred it.   Right: file it.")
		var c := area.get_center()
		var r := Rect2(area.position + Vector2(24, 60), Vector2(832, 58))
		draw_rect(r, Color("5a2a1a") if fresh > 0.0 and int(t * 8) % 2 == 0 and Settings.jolts else Color("3a2a1a"))
		middle(r.get_center() + Vector2(0, 11), RULES[rule][0], 32, UI.AMBER, Kit.bold)
		for x: float in [-1.0, 1.0]:
			var b := Rect2(c.x + x * 330 - 86, area.position.y + 190, 172, 170)
			draw_rect(b, Color("2a3a30") if x > 0 else Color("3a2626"))
			if x > 0: for i in 3: draw_rect(Rect2(b.position + Vector2(20, 24 + i * 40), Vector2(132, 32)), Color("8a9298")); draw_rect(Rect2(b.position + Vector2(70, 36 + i * 40), Vector2(32, 7)), Color("3a4044"))
			else:
				draw_rect(Rect2(b.position + Vector2(18, 26), Vector2(136, 20)), Color("8a9298"))
				for i in 9: draw_line(b.position + Vector2(26 + i * 15, 50), b.position + Vector2(22 + i * 15 + sin(i * 2.0) * 5, 136), Color("e8e2d0"), 4)
			middle(Vector2(b.get_center().x, b.end.y + 30), "FILE" if x > 0 else "SHRED", 26, UI.GREEN if x > 0 else Color("ff9a8a"), Kit.bold)
		if not it.is_empty(): _slip(c + Vector2(0, 6), it, 0.0, 1.0)
		if not gone.is_empty() and float(gone[2]) < 0.35: _slip(c + Vector2(330.0 * float(gone[1]) * smoothstep(0.0, 0.35, float(gone[2])), 6), gone[0], float(gone[1]) * float(gone[2]), 0.99)
		bar(Vector2(c.x - 160, area.position.y + 400), 320, clock / full, UI.GREEN if clock > full * 0.35 else Color("ff7a6a"))
		draw_string(Kit.bold, area.position + Vector2(380, 40), "%d     strikes: %d of 3" % [points, strikes], HORIZONTAL_ALIGNMENT_RIGHT, 472, 27, UI.AMBER)
		if said_t > 0.0: shout(Vector2(c.x, area.end.y - 60), said, 27, UI.TEXT, Kit.bold)


# ================================================================ LAWN HERO
class Lawn extends Mini2.Mow:
	## The same as the real thing, only there's always another lawn. Whatever's left on the clock comes along.
	var points := 0
	var lawn := 0
	var had := 0

	func begin() -> void:
		o["title"] = "LAWN HERO"
		o["gnomes"] = 4
		super()
		left = Settings.by(48.0, 38.0)

	func step(dt: float) -> void:
		super(dt)
		if cut.size() > had:
			points += (cut.size() - had) * 10
		had = cut.size()

	func end(_score := 1.0, wait := 0.0) -> void:
		if ended: return
		if cut.size() < total() or left <= 0.0:
			super(clampf(points / 9000.0, 0.0, 1.0), maxf(wait, 0.9))
			return
		points += (cut.size() - had) * 10 + int(left) * 25
		lawn += 1
		cut = {}
		had = 0
		left += Settings.by(34.0, 27.0) - minf(lawn * 1.2, 9.0)
		o["gnomes"] = mini(4 + lawn, 10)
		_place()
		said = ["ANOTHER ONE.", "It grew back?", "This street goes on forever.", "I can hear more grass."][lawn % 4]
		said_t = 1.8

	func auto() -> void:
		left = 0.0

	func _draw() -> void:
		super()
		draw_string(Kit.bold, area.position + Vector2(250, 40), "Lawn %d     %s" % [lawn + 1, Kit.count(points, "point")], HORIZONTAL_ALIGNMENT_CENTER, 360, 26, UI.GREEN)


# ================================================================ PIGEON FIGHTER
class Pigeon extends Mini:
	## They lean back before they go high, and crouch before they go low. When one looks at a crumb, that's your chance.
	const THEM := [["GARY", "7a8a9a"], ["THE COMMODORE", "4a5a7a"], ["BREAD", "b89a6a"], ["YOUR UNCLE", "8a6a7a"], ["A DOVE (LAWYER)", "e8e8e4"], ["DARREN FROM THE ROOF", "5a7a6a"], ["TWO SMALLER PIGEONS", "9a7a5a"], ["THE CEO", "3a3a42"]]
	enum {REST, HIGH, LOW, CRUMB, HIT, FELL}
	var foe := 0
	var state := REST
	var clock := 1.6
	var full := 1.0
	var did := "" # up, down, or peck, this time
	var their := 3
	var mine := 3
	var points := 0
	var streak := 0
	var good := false
	var me_y := 0.0
	var lunge := 0.0
	var said := ""
	var said_t := 0.0
	var same := 0
	var ai := -1.0
	var ai_at := 0.0

	func quick() -> float: return (0.2 + 0.72 * exp(-foe * 0.17)) * Settings.by(1.35, 1.0)

	func step(dt: float) -> void:
		if ended or t < 0.6: return
		said_t -= dt
		clock -= dt
		me_y = move_toward(me_y, {"up": -1.0, "down": 1.0}.get(did, 0.0), dt * 12.0)
		lunge = move_toward(lunge, 1.0 if did == "peck" else 0.0, dt * 9.0)
		if ai >= 0.0 and state in [HIGH, LOW, CRUMB] and did == "" and clock <= ai_at: move({HIGH: "down", LOW: "up", CRUMB: "peck"}[state])
		if clock > 0.0: return
		match state:
			REST:
				var was := same
				same = [HIGH, LOW, CRUMB].pick_random()
				if same == was: same = [HIGH, LOW, CRUMB].pick_random() # not too many alike
				state = same
				clock = quick()
				full = clock
				did = ""
				ai_at = clock - 0.24 - absf(randfn(0.0, maxf(ai, 0.0)))
				Sound.play("tick", -12.0, {HIGH: 1.3, LOW: 0.8, CRUMB: 1.0}[state])
			HIGH, LOW:
				good = did == ("down" if state == HIGH else "up")
				if good:
					streak += 1
					points += 100 + 10 * mini(streak, 20)
					Sound.play("whoosh", -6.0)
				else: _hurt(Fresh.of(["RIGHT IN THE COO.", "THAT WAS MY GOOD EYE.", "FEATHERS. EVERYWHERE."]))
				if not ended: _rest(0.4)
			CRUMB:
				if did != "peck": _rest(0.25)
			HIT, FELL:
				if state == FELL:
					foe += 1
					their = 3
					if foe in [3, 6] and mine < 3: mine += 1
				_rest(0.5 if state == HIT else 0.9)

	func _rest(s: float) -> void:
		state = REST
		clock = s * maxf(0.55, 1.0 - foe * 0.05) + randf() * 0.35
		did = ""

	func _hurt(w: String) -> void:
		mine -= 1
		streak = 0
		Sound.play("bonk")
		_say(w)
		if mine <= 0:
			_say("%s KEEPS THE LEDGE." % THEM[foe % THEM.size()][0])
			end(clampf(points / 30000.0, 0.0, 1.0), 1.5)

	func move(w: String) -> void:
		if ended or did != "" or state in [HIT, FELL]: return
		if state == REST: return
		did = w
		if state == CRUMB and w == "peck":
			their -= 1
			streak += 1
			points += 250 + 10 * mini(streak, 20)
			Sound.play("thud")
			state = HIT
			clock = 0.35
			if their <= 0:
				state = FELL
				clock = 1.3
				points += 1000
				Sound.play("win", -4.0)
				_say("%s HAS LEFT THE LEDGE." % THEM[foe % THEM.size()][0])
		elif w == "peck": _say("NOT YET!")

	func _say(w: String) -> void:
		said = w
		said_t = 1.3

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6: return
		if e.is_action_pressed("g_up"): move("up")
		elif e.is_action_pressed("g_down"): move("down")
		elif pressed(e): move("peck")
		else: return
		get_viewport().set_input_as_handled()

	func _bird(at: Vector2, way: float, c: Color, lean: float, squash: float, eye: Color) -> void:
		draw_set_transform(at, lean * way, Vector2(way, squash))
		draw_colored_polygon(PackedVector2Array([Vector2(-56, 0), Vector2(-104, 22), Vector2(-96, -8), Vector2(-50, -24)]), c.darkened(0.25))
		draw_circle(Vector2(-10, 0), 50, c)
		draw_circle(Vector2(22, -18), 34, c)
		draw_circle(Vector2(36, -58), 25, c.lightened(0.08))
		draw_circle(Vector2(26, -34), 20, Color("5aa87a").lerp(c, 0.35))
		draw_colored_polygon(PackedVector2Array([Vector2(56, -64), Vector2(86, -54), Vector2(56, -48)]), Color("e8b040"))
		draw_circle(Vector2(42, -63), 7, Color.WHITE)
		draw_circle(Vector2(44, -63), 3.6, eye)
		draw_colored_polygon(PackedVector2Array([Vector2(-44, -16), Vector2(18, -12), Vector2(-26, 26)]), c.darkened(0.18))
		for x: float in [-14.0, 10.0]: draw_line(Vector2(x, 46), Vector2(x + 4, 76), Color("e08a5a"), 6)
		draw_set_transform(Vector2.ZERO)

	func _draw() -> void:
		var who: Array = THEM[foe % THEM.size()]
		frame("PIGEON FIGHTER", "They go high: down.   They go low: up.   A crumb: %s!" % Controls.key("use"))
		var b := Rect2(area.position + Vector2(24, 60), Vector2(832, 430))
		draw_rect(b, Color("2a2440"))
		for i in 9: draw_rect(Rect2(b.position + Vector2(i * 94, 150 + (i * 53) % 90), Vector2(80, 280 - (i * 53) % 90)), Color("1c1830"))
		draw_rect(Rect2(b.position + Vector2(0, 350), Vector2(832, 80)), Color("6a6470"))
		draw_rect(Rect2(b.position + Vector2(0, 350), Vector2(832, 8)), Color("8a8490"))
		var y := b.position.y + 276
		var k := 1.0 - clampf(clock / full, 0.0, 1.0)
		var at := Vector2(b.position.x + 580, y)
		var lean := 0.0
		var sq := 1.0
		if state == HIGH:
			lean = -0.4 if k < 0.8 else 0.35
			at += Vector2(-60.0 * smoothstep(0.8, 1.0, k), -46.0 * smoothstep(0.0, 0.3, k))
		elif state == LOW:
			sq = 0.62
			at += Vector2(-80.0 * smoothstep(0.8, 1.0, k), 30)
		elif state == CRUMB: lean = 0.55
		elif state == HIT: at.x += 34
		elif state == FELL:
			at += Vector2(60, 260.0 * smoothstep(1.2, 0.4, clock))
			lean = -1.2
		if state == CRUMB: draw_circle(Vector2(at.x - 92, y + 66), 8, Color("ffe08a"))
		if at.y < b.end.y - 30: _bird(at, -1.0, Color(who[1]), lean, sq, Color.BLACK)
		_bird(Vector2(b.position.x + 250 + lunge * 130, y + (-70.0 if me_y < 0 else 26.0) * absf(me_y)), 1.0, Color("9aa0b0"), 0.12 * lunge, 1.0 - 0.38 * maxf(me_y, 0.0), Color("c8382e"))
		if state in [HIGH, LOW, CRUMB] and (foe < 2 or Settings.easy): middle(Vector2(b.position.x + 580, b.position.y + 120), {HIGH: "HIGH!", LOW: "LOW!", CRUMB: "CRUMB!"}[state], 34, UI.AMBER if state != CRUMB else UI.GREEN, Kit.bold)
		for i in 3:
			draw_circle(b.position + Vector2(30 + i * 30, 30), 10, Color("ff6a7a") if i < mine else Color("4a4458"))
			draw_circle(Vector2(b.end.x - 30 - i * 30, b.position.y + 30), 10, Color("ff6a7a") if i < their else Color("4a4458"))
		draw_string(Kit.bold, Vector2(b.end.x - 430, b.position.y + 72), who[0], HORIZONTAL_ALIGNMENT_RIGHT, 410, 24, UI.TEXT)
		text(b.position + Vector2(20, 72), "YOU", 24, UI.TEXT, Kit.bold)
		draw_string(Kit.bold, area.position + Vector2(480, 40), "%d" % points, HORIZONTAL_ALIGNMENT_RIGHT, 372, 28, UI.AMBER)
		if said_t > 0.0: shout(Vector2(area.get_center().x, b.position.y + 402), said, 27, UI.TEXT, Kit.bold)


# ================================================================ the robot
static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED quarters: " + w)
	for q: Array in [["raccoon", [0.02, 0.12, 0.3]], ["tax", [0.01, 0.06, 0.16]], ["pigeon", [0.05, 0.14, 0.3]]]:
		for ai: float in q[1]: # somebody good, somebody all right, and somebody who isn't
			var l: Array = []
			var secs := 0.0
			for i in 12:
				seed(i + 1)
				var m := make(q[0])
				g.ui.over.add_child(m)
				m.set_process(false)
				m.set_process_input(false)
				m.ai = ai
				m.t = 1.0
				var n := 0
				while not m.ended and n < 30 * 600:
					m.t += 1.0 / 30
					m.step(1.0 / 30)
					n += 1
				if not m.ended: bad.call("%s never ends" % q[0])
				l.append(m.points)
				secs += n / 30.0
				g.ui.over.remove_child(m)
				m.queue_free()
				await g.get_tree().process_frame
			l.sort()
			print("QUARTERS %s at %.2f: half over %d, from %d to %d, %d seconds a go" % [q[0], ai, l[6], l[0], l[11], roundi(secs / 12)])
	if g.place.key != "mall": await g.go("mall", "bus")
	g.ui.fade(0.0, 0.0)
	G.cases["highscore"] = -1 # it has a stop at one of them
	for id: String in BOARDS:
		if not g.place.things.has(id): bad.call("no " + id)
		await g.story.use(id)
	if not medal("ql_all"): bad.call("he's played them all")
	box()["tickets"] = 700
	for p: Array in PRIZES:
		if p[1] > 1000: continue
		box()["tickets"] = 700
		await _counter(g.story)
	# he goes past Mom, and she's been in
	sub("best")["cab1"] = 20000
	sub("back")["cab1"] = 0.0
	people(g.place)
	if board("cab1")[0][0] != "MOM" or not await hello(g.story, "Mom"): bad.call("she let it go")
	for c: Dictionary in Chores.LIST: G.cases[c.id] = -1
	for k: String in JOBS:
		if not due(k): bad.call("no more %s" % k)
		var had := Purse.cash()
		await _job(g.story, k)
		if Purse.cash() <= had or due(k): bad.call("%s doesn't pay, or never stops" % k)

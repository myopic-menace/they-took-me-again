class_name LakeSays
extends RefCounted
## SPOILERS. The lake says it back, and it isn't always right. There's a man out there in the fog, finding out whether it's got an echo. He thinks it has. It's Norb.

const NAMES := {"Orval": "d8b070", "The lake": "8ac0d0"}
const LOOKS := {"Orval": {"skin": "e0b090", "hair": "8a5a3a", "hair_style": "short", "beard": "tache", "hat": "cap", "top": "b04a34", "pat": 16, "legs": "4a4436", "belly": 0.4, "tall": 1.08}}

const CASES := [
	{"id": "lakesays", "from": 4, "sticker": "question", "tell": 2, "title": "It Said It Back", "lead": "I said HELLO to the lake. The lake said HELLO. That's all RIGHT, a lake can do that. Then I told it my name.",
		"stops": [
			{"at": "lakescope", "place": "lake", "hint": "Lake Disappointment. The Number 9 goes there. I'll stand by the pay binoculars, and I'll say something it can't get wrong.", "got": "I said MARCO, and it said POLO. That's not a lake. That's SOMEBODY.",
				"talk": [["Norb", "Fog. It's ALL fog. I can't see the other side."], ["Norb", "HELLO!"], ["The lake", "HELLO!"], ["Norb", "...That's normal. That's what an echo's for."], ["Norb", "I'M NORB!"], ["The lake", "I'M NOT!"], ["Norb", "..."], ["Norb", "That isn't normal."]],
				"mini": "turns:shouts", "then": [["Norb", "It said POLO. It couldn't HELP it. Nobody can."], ["Norb", "There's a person in there."]]},
			{"at": "@Ranger Peg", "place": "lake", "hint": "It's Peg's lake. She'd KNOW if there was somebody in it. She's by the dock.", "got": "Peg says there's no echo here. It's a flat lake. There's nothing for it to come back off.",
				"talk": [["Norb", "Peg. This lake's got an echo."], ["Ranger Peg", "No, it hasn't, hon. It's flat. There's nothing for it to come back off."], ["Norb", "It KNOWS me. Listen. HELLO!"], [null, "splash"], ["Norb", "..."], ["Ranger Peg", "Do you do this a lot?"], ["Norb", "It's gone SHY! It does it when you're not HERE!"], ["Ranger Peg", "I'm going to go and look at a tree."], ["The lake", "...HELLO?"], ["Norb", "PEG!"], ["Ranger Peg", "Take a swan, hon. The white one. It's four dollars, and she pulls to the left."]]},
			{"at": "lakeswan", "place": "lake", "hint": "It's out in the fog. So I'M going out in the fog. Take the white swan boat. It's tied up by the dock.", "got": "There's another swan out there. It bumped me, and it dropped a clipboard. \"SUBJECT: ECHO.\"",
				"talk": [["Norb", "I can't see it, and it can't see me. But it's got to say POLO."], ["Norb", "It's the LAW."]],
				"mini": "turns:swan", "then": [["The lake", "Sorry."], ["Norb", "SORRY! ...No. Wait. Who's SORRY?"], [null, "splash"], ["Norb", "It's gone. It dropped something in my boat. It's a clipboard."],
					["Norb", "\"SUBJECT: ECHO. LINE ONE. I SAID HELLO. IT SAID HELLO. GOOD.\""], ["Norb", "\"LINE TWO. IT SAYS ITS NAME IS NORB.\""], ["Norb", "\"LINE NINE. IT SAID MARCO. I SAID POLO. I DON'T KNOW WHY I DID THAT.\""]]}],
		"at": "@Orval", "place": "lake", "hint": "He's come in. He's on the dock, looking at the water, with a pencil and nothing to write on. Tell him what I read on his clipboard.", "talk": [["Orval", "That's my clipboard."], ["Norb", "WHO are you?"], ["Orval", "Orval. I'm at the lumberyard. I look at a plank, and I say what grade it is."], ["Norb", "What does a PLANK have to do with a lake?"], ["Orval", "It's my day off."]],
		"q": ["You're from the COUNTY. You've been RECORDING me", "You're an echo, and you've gotten loose", "You think the echo's ME"], "right": 2,
		"wrong": ["I don't have a recorder. I've got a pencil.", "I weigh two hundred and ten pounds.", ""],
		"after": [["Orval", "Huh. It worked it out."], ["Norb", "I'm not an IT! I'm a PERSON! YOU'RE the echo! I said HELLO, and YOU said HELLO!"], ["Orval", "I said hello, and then you said it."], ["Norb", "That's what an echo would SAY!"], ["Orval", "That's what an echo would say."], ["Norb", "..."], ["Orval", "I was going to say that anyway."]],
		"encore": {"mini": "turns:jinx", "then": [["Norb", "HA! You went FIRST! An echo can't go FIRST!"], ["Orval", "Then I'm not one."], ["Norb", "EXACTLY! You're not an echo! You're just a..."], ["Norb", "..."], ["Orval", "You stood there a whole minute. You didn't say a word until I did."], ["Norb", "That was a TRICK!"], ["Orval", "I only write down what I see."],
			["Norb", "There's no echo, Orval. Peg said so. It's flat. It was only ever you and me. HELLO! See?"], ["Orval", "HELLO!"], ["The lake", "HELLO!"], ["Norb", "..."], ["Orval", "..."], ["Orval", "That's three."], ["Norb", "I'm going HOME."], ["Orval", "I'm going home."]]},
		"truth": "There's no echo on Lake Disappointment. There's a man from the lumberyard. He took his whole day off to find out if there was one, and he did find one. It was me.",
		"end": "He mailed me my grade. \"VOICE: NUMBER TWO, COMMON. SOME KNOTS. WOULD HOLD UP A SHED.\" I've put it on the wall. It would hold up a SHED.",
		"post": ["ECHO DISCOVERED AT LAKE", "It wears a hat, and it argues", "A lumber grader spent his day off testing Lake Disappointment for an echo. He reports that it has one, that its name is Norb, and that it owes the park four dollars for a swan."]},
]

const FACTS := ["An echo needs a wall at least fifty six feet away. Any closer, and it's just you, but worse."]


static func people(p: Place) -> void:
	if p.key != "lake" or G.hero != "Norb" or int(G.cases.get("lakesays", 0)) < 3 or not Cases.is_open("lakesays"): return
	if not p.folk.has("Orval"): p.person("Orval", 26.4, 19.0, 200)


## He comes in out of the fog while he's still standing there.
static func tick(g: Game, _dt: float) -> void: if g.place.key == "lake": people(g.place)


## Bits of paper, cut out in the shape of a swan boat with somebody in it. way: which way it's facing.
static func boat(c: CanvasItem, at: Vector2, way: float, who: String, k := 1.0, a := 1.0) -> void:
	var p := func(x: float, y: float) -> Vector2: return at + Vector2(x * way, y) * k
	var white := Color("f4f0e8") if who == "Norb" else Color("e8a8c0")
	var top := Color("8a7a5a") if who == "Norb" else Color("b04a34")
	var hat := Color("4a4038") if who == "Norb" else Color("3a5a4a")
	for q: Color in [white, top, hat]: q.a = a
	white.a = a
	top.a = a
	hat.a = a
	c.draw_rect(Rect2(at + Vector2(-13, -44) * k, Vector2(26, 34) * k), top)
	c.draw_circle(at + Vector2(0, -52) * k, 12.0 * k, Color("e8bc9c", a))
	if who == "Norb": c.draw_rect(Rect2(at + Vector2(-20, -62) * k, Vector2(40, 5) * k), hat)
	c.draw_rect(Rect2(at + Vector2(-12, -74 if who == "Norb" else -68) * k, Vector2(24, 13) * k), hat)
	c.draw_colored_polygon(PackedVector2Array([p.call(-44, -18), p.call(-30, -10), p.call(26, -10), p.call(40, -22), p.call(34, 8), p.call(-30, 8)]), white)
	c.draw_polyline(PackedVector2Array([p.call(32, -8), p.call(44, -34), p.call(36, -58), p.call(46, -68)]), white, 9.0 * k)
	c.draw_line(p.call(48, -67), p.call(60, -62), Color("e88a2a", a), 6.0 * k)


# ================================================================ say something it can't get wrong
class Shouts extends Turns.Desk:
	## says: [[what he shouts, what comes back, what he makes of it], ...]. He's got the voice for four of them, and then there's the last one.
	const VOICE := 4
	var pick := 0
	var had: Array = []
	var on := -1
	var out_ := 0.0 # how long since he shouted it
	var told := false
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void: go()

	func rows() -> Array: # which are still to be had
		if had.size() >= VOICE: return [o.says.size() - 1]
		return range(o.says.size() - 1).filter(func(i: int) -> bool: return i not in had)

	func spot(n: int) -> Rect2: return Rect2(area.position + Vector2(30, 66 + n * 60), Vector2(300, 52))

	func _input(e: InputEvent) -> void:
		if ended or done or on >= 0: return
		var l := rows()
		var w := way(e)
		if w != Vector2i.ZERO: pick = posmod(pick + w.x + w.y, l.size())
		elif e is InputEventMouseMotion:
			for i in l.size(): if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			go()

	func go() -> void:
		if on >= 0 or done: return
		on = rows()[mini(pick, rows().size() - 1)]
		had.append(on)
		out_ = 0.0
		told = false
		said = ""
		Sound.play("whoosh", -8.0)

	func step(dt: float) -> void:
		super(dt)
		if on < 0: return
		out_ += dt
		if out_ > 1.5 and not told:
			told = true
			Sound.play("whoosh", -14.0)
		if out_ < 2.6 or said != "" and not done: return
		if done: return
		say(o.says[on][2])
		if on == o.says.size() - 1:
			done = true
			end(1.0, 4.0)
			return
		on = -1
		pick = 0
		if had.size() == VOICE: said += " " + o.last

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pick     %s: shout it" % [Controls.key("move"), Controls.key("use")])
		var r := Rect2(area.position + Vector2(350, 54), Vector2(514, 376))
		draw_rect(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)), Color("3a4a44"))
		draw_rect(r, Color("b4c4c8"))
		for i in 9: draw_rect(Rect2(r.position + Vector2(0, 124 + i * 28), Vector2(514, 28)), Color("9ab4bc").lerp(Color("3a6274"), i / 8.0))
		for i in 14:
			var y := 150.0 + (i * 53) % 210
			draw_line(r.position + Vector2(20 + fmod(i * 97.0 + t * 8.0, 440.0), y), r.position + Vector2(50 + fmod(i * 97.0 + t * 8.0, 440.0), y), Color(1, 1, 1, 0.25), 2)
		for q: Array in [[60, 118, 0.0, 0.9], [118, 230, 0.9, 0.0]]: # nobody's ever seen the other side
			draw_polygon(PackedVector2Array([r.position + Vector2(0, q[0]), r.position + Vector2(514, q[0]), r.position + Vector2(514, q[1]), r.position + Vector2(0, q[1])]), PackedColorArray([Color("d4dcdc", q[2]), Color("d4dcdc", q[2]), Color("d4dcdc", q[3]), Color("d4dcdc", q[3])]))
		if on >= 0:
			var there := r.position + Vector2(257, 118)
			var here := r.position + Vector2(257, 330)
			if out_ < 1.0: _word(here.lerp(there, out_), o.says[on][0], lerpf(1.0, 0.35, out_), Color("fff6d8"))
			elif out_ > 1.5:
				var k := minf(1.0, out_ - 1.5)
				_word(there.lerp(here - Vector2(0, 60), k), o.says[on][1], lerpf(0.35, 1.0, k), Color("d0f0ff"))
		var l := rows()
		if on < 0 or done:
			for i in l.size() if not done else 0:
				paper(spot(i), PAPER, i == pick)
				block(spot(i).grow_individual(-10, -4, -10, -4), o.says[l[i]][0], 24, INK, Kit.bold, true)
		else:
			paper(spot(2), PAPER)
			block(spot(2).grow_individual(-10, -4, -10, -4), o.says[on][0], 24, INK, Kit.bold, true)
		speaks(436)

	func _word(at: Vector2, s: String, k: float, c: Color) -> void:
		var px := int(34.0 * k)
		while Kit.bold.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 480.0: px -= 1
		px = maxi(px, 14)
		var w := Kit.bold.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
		draw_rect(Rect2(at + Vector2(-w / 2.0 - 10, -px * 0.95), Vector2(w + 20, px * 1.35)), Color("24343c"))
		draw_string(Kit.bold, at + Vector2(-w / 2.0, 0), s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, c)


# ================================================================ Marco
class Swan extends Turns.Desk:
	## He shouts, and whoever's out there has to say POLO: the bigger it is, the nearer. She pulls to the left.
	const R := Vector2(848, 376)
	var me := Vector2(90, 300)
	var him := Vector2(720, 110)
	var facing := 1.0
	var steer := Vector2.ZERO
	var held_ := Vector2(-1, -1) # where the mouse is, while it's down
	var called := 9.0 # since he shouted
	var back_ := Vector2.ZERO # which way it came from
	var near := 0.0
	var bumped := 0.0
	var necked := false
	var weeds := false
	var lost := 0.0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void:
		steer = (him - me).normalized()
		if called > 2.4: call_()

	func _input(e: InputEvent) -> void:
		if ended or done: return
		if e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT: held_ = mouse_at(e) if e.pressed else Vector2(-1, -1)
		elif e is InputEventMouseMotion and held_.x >= 0.0: held_ = mouse_at(e)
		if Mini.pressed(e):
			get_viewport().set_input_as_handled()
			call_()

	func call_() -> void:
		if called < 1.4 or done: return
		called = 0.0
		Sound.play("whoosh", -8.0)

	func step(dt: float) -> void:
		super(dt)
		if done: return
		var was := called
		called += dt
		lost += dt
		bumped = maxf(0.0, bumped - dt)
		if was < 0.6 and called >= 0.6:
			back_ = (him - me).normalized().rotated(randf_range(-0.2, 0.2))
			near = clampf(1.0 - me.distance_to(him) / 650.0, 0.0, 1.0)
			Sound.play("clue", -6.0)
			said = o.far[0] if near < 0.4 else o.far[1] if near < 0.7 else o.far[2]
			good = true
		var v := Input.get_vector("g_left", "g_right", "g_up", "g_down")
		if v == Vector2.ZERO and held_.x >= 0.0:
			var d := held_ - (area.position + Vector2(16, 54) + me)
			if d.length() > 14.0: v = d.normalized()
		if steer != Vector2.ZERO: v = steer
		steer = Vector2.ZERO
		weeds = false
		for q: Array in o.weeds: if me.distance_to(Vector2(q[0], q[1])) < 44.0: weeds = true
		if v != Vector2.ZERO:
			if absf(v.x) > 0.2: facing = signf(v.x)
			me += v * dt * (45.0 if weeds else 105.0) + Vector2(-14.0, 0) * dt
		var neck := Vector2(o.neck[0], o.neck[1])
		if me.distance_to(neck) < 42.0:
			me = neck + (me - neck).normalized() * 60.0
			bumped = 0.4
			Sound.play("bonk", -6.0)
			said = o.bump[1 if necked else 0]
			good = false
			necked = true
		me = me.clamp(Vector2(50, 80), R - Vector2(60, 16))
		if lost > 30.0: him = him.move_toward(me, dt * 30.0) # he's looking, too
		else: him = Vector2(690 + sin(t * 0.35) * 70.0, 170 + cos(t * 0.5) * 60.0)
		if me.distance_to(him) < 62.0:
			done = true
			Sound.play("bonk")
			say(o.found)
			end(1.0, 3.0)

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pedal     %s: shout MARCO" % [Controls.key("move"), Controls.key("use")])
		var a := area.position + Vector2(16, 54)
		draw_rect(Rect2(a, R), Color("8aa4ac"))
		for i in 26:
			var q := a + Vector2(20 + fmod(i * 131.0, 780.0), 16 + fmod(i * 67.0, 344.0))
			draw_line(q, q + Vector2(26, 0), Color(1, 1, 1, 0.2), 2)
		for q: Array in o.weeds:
			var see := _seen(Vector2(q[0], q[1]))
			if see <= 0.0: continue
			for k in 5: draw_circle(a + Vector2(q[0], q[1]) + Vector2.from_angle(k * TAU / 5.0) * 24.0, 13, Color("4a7a4a", see))
		var n := Vector2(o.neck[0], o.neck[1])
		var see_ := _seen(n)
		if see_ > 0.0:
			draw_polyline(PackedVector2Array([a + n + Vector2(0, 14), a + n + Vector2(-4, -40), a + n + Vector2(12, -58)]), Color("3e5a4c", see_), 14)
			draw_circle(a + n + Vector2(18, -58), 12, Color("3e5a4c", see_))
			draw_circle(a + n + Vector2(21, -61), 2.5, Color("f0ead8", see_))
		var h := 1.0 if done else _seen(him) if me.distance_to(him) < 120.0 else 0.0
		if h > 0.0: LakeSays.boat(self, a + him, -1.0 if him.x > me.x else 1.0, "Orval", 0.8, h)
		for i in 16: # it's thinner where he is
			for k in 8:
				var pts := PackedVector2Array()
				var cs := PackedColorArray()
				for c: Vector2 in [Vector2(i, k), Vector2(i + 1, k), Vector2(i + 1, k + 1), Vector2(i, k + 1)]:
					var f := Vector2(c.x * R.x / 16.0, c.y * R.y / 8.0)
					pts.append(a + f)
					cs.append(Color("d4dcdc", (0.72 + 0.12 * sin(t * 0.4 + c.x * 1.3 + c.y * 0.9)) * clampf(f.distance_to(me) / 150.0 - 0.5, 0.0, 1.0)))
				draw_polygon(pts, cs)
		LakeSays.boat(self, a + me + Vector2(sin(bumped * 40.0) * 5.0, sin(t * 2.0) * 2.0), facing, "Norb", 0.8)
		if called < 0.6: _word(a + me + Vector2(0, -78), "MARCO!", 26, Color("fff6d8"))
		elif called < 2.6 and not done: _word(a + (me + Vector2(0, -24) + back_ * 118.0).clamp(Vector2(90, 40), R - Vector2(90, 20)), "POLO!", int(lerpf(18, 44, near)), Color("d0f0ff"))
		speaks(436)

	func _seen(p: Vector2) -> float: return clampf(1.6 - me.distance_to(p) / 90.0, 0.0, 1.0)

	func _word(at: Vector2, s: String, px: int, c: Color) -> void:
		var w := Kit.bold.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
		at.y = maxf(at.y, area.position.y + 54 + px)
		draw_rect(Rect2(at + Vector2(-w / 2.0 - 8, -px * 0.95), Vector2(w + 16, px * 1.3)), Color("24343c"))
		draw_string(Kit.bold, at + Vector2(-w / 2.0, 0), s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, c)


# ================================================================ an echo can't go first
class Jinx extends Turns.Desk:
	## Whatever he says, Orval says it too, at the same time. The only thing to do is to say nothing, till somebody else does.
	## rounds: [[three things to say, and what he makes of it], ...]. If he goes through all of them, he's got nothing left, and that does it too.
	const WAIT := 5.5
	var pick := 0
	var n := 0
	var both := ""
	var shown := 0.0
	var quiet := 0.0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void: if n < 2: go()

	func out_of() -> bool: return n >= o.rounds.size()

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(200, 306 + i * 42), Vector2(480, 37))

	func _input(e: InputEvent) -> void:
		if ended or done or out_of(): return
		var w := way(e)
		if w != Vector2i.ZERO: pick = posmod(pick + w.x + w.y, 3)
		elif e is InputEventMouseMotion:
			for i in 3: if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			go()

	func go() -> void:
		if done or shown > 0.0 or out_of(): return
		both = o.rounds[n][pick]
		shown = 1.5
		quiet = 0.0
		Sound.play("thump", -4.0)
		said = o.rounds[n][3]
		good = false
		n += 1
		pick = 0

	func step(dt: float) -> void:
		super(dt)
		if done: return
		shown = maxf(0.0, shown - dt)
		if shown > 0.0: return
		if n < 2: return # he's only reading
		quiet += dt
		if quiet < WAIT: return
		done = true
		say(o.won)
		end(1.0, 4.0)

	func _draw() -> void:
		frame(o.title, "" if done or out_of() else "%s: pick     %s: say it" % [Controls.key("move"), Controls.key("use")])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 244))
		draw_rect(r, Color("8aa4ac"))
		draw_rect(Rect2(r.position + Vector2(0, 170), Vector2(848, 74)), Color("7a5f42"))
		for i in 17: draw_line(r.position + Vector2(i * 53, 170), r.position + Vector2(i * 53, 244), Color("5a4430"), 3)
		_man(r.position + Vector2(250, 226), 1.0, "Norb")
		_man(r.position + Vector2(598, 226), -1.0, "Orval")
		if done: _bubble(r.position + Vector2(640, 40), o.first)
		elif shown > 0.0:
			_bubble(r.position + Vector2(208, 40), both)
			_bubble(r.position + Vector2(640, 40), both)
		elif quiet > 1.2 and quiet < WAIT - 1.4: # it's very quiet
			for i in 3: if quiet > 1.2 + i * 0.8: draw_circle(r.position + Vector2(404 + i * 20, 96), 5, Color("24343c"))
		if not done and not out_of():
			for i in 3:
				paper(spot(i), PAPER if shown <= 0.0 else PAPER.darkened(0.25), i == pick)
				block(spot(i).grow_individual(-8, -3, -8, -3), o.rounds[n][i], 22, INK, Kit.bold, true)
		elif not done: block(Rect2(area.position + Vector2(200, 320), Vector2(480, 80)), o.out, 24, UI.TEXT, Kit.bold, true)
		speaks(436)

	func _bubble(at: Vector2, s: String) -> void:
		var b := Rect2(at - Vector2(190, 30), Vector2(380, 62))
		draw_rect(b.grow(3), INK)
		draw_rect(b, Color("fbf8ee"))
		block(b.grow_individual(-10, -4, -10, -4), s, 25, INK, Kit.bold, true)

	func _man(p: Vector2, way_: float, who: String) -> void:
		var norb := who == "Norb"
		var top := Color("8a7a5a") if norb else Color("b04a34")
		var hair := Color("5a4030") if norb else Color("8a5a3a")
		var fidget := sin(quiet * 9.0) * 3.0 if not norb and quiet > WAIT * 0.45 and not done else 0.0
		for d: float in [-12.0, 12.0]: draw_line(p + Vector2(d, -44), p + Vector2(d + (fidget if d > 0 else 0.0), 0), Color("4a4a58"), 15)
		draw_colored_polygon(PackedVector2Array([p + Vector2(-28, -38), p + Vector2(-23, -104), p + Vector2(23, -104), p + Vector2(28, -38)]), top)
		var h := p + Vector2(fidget, -124)
		draw_circle(h - Vector2(3 * way_, 4), 24, hair)
		draw_circle(h + Vector2(3 * way_, 1), 22, Color("e8bc9c"))
		if norb: draw_colored_polygon(PackedVector2Array([h + Vector2(25 * way_, 5), h + Vector2(-18 * way_, 4), h + Vector2(-6 * way_, 28), h + Vector2(14 * way_, 32)]), hair)
		else: draw_rect(Rect2(h + Vector2(14 * way_ - 9, 7), Vector2(18, 6)), hair)
		draw_circle(h + Vector2(15 * way_, -2), 3, INK)
		var open_ := (shown > 0.9 or (not norb and (done or quiet > WAIT - 1.0)))
		if open_: draw_circle(h + Vector2(17 * way_, 13), 5, Color("5a2a2a"))
		var hat := Color("4a4038") if norb else Color("3a5a4a")
		draw_rect(Rect2(h + Vector2(-19, -37), Vector2(38, 20)), hat)
		if norb: draw_rect(Rect2(h + Vector2(-34, -19), Vector2(68, 6)), hat.darkened(0.15))
		else: draw_rect(Rect2(h + Vector2(-10 if way_ > 0 else -36, -19), Vector2(46, 6)), hat.darkened(0.15))

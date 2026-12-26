class_name LakeSays
extends RefCounted
## SPOILERS. The lake says it back, and it isn't always right. There's a man out there in the fog, finding out whether it's got an echo. He thinks it has. It's Norb.

const NAMES := {"Orval": "d8b070", "The lake": "8ac0d0"}
const LOOKS := {"Orval": {"skin": "e0b090", "hair": "8a5a3a", "hair_style": "short", "beard": "tache", "hat": "cap", "top": "b04a34", "pat": 16, "legs": "4a4436", "belly": 0.4, "tall": 1.08}}

const CASES := [
	{"id": "lakesays", "from": 4, "sticker": "question", "tell": 2, "title": "It Said It Back", "lead": "I said HELLO to the lake. The lake said hello. That's all right, a lake can do that. Then I told it my name.",
		"stops": [
			{"at": "lakescope", "place": "lake", "hint": "Lake Disappointment. The Number 9 goes there. I'll stand by the pay binoculars, and I'll say something it can't get wrong.", "got": "I said MARCO, and it said Polo. That's not a lake. That's somebody.",
				"talk": [["Norb", "Fog. It's ALL fog. I can't see the other side."], ["Norb", "HELLO!"], ["The lake", "HELLO!"], ["Norb", "...That's normal. That's what an echo's for."], ["Norb", "I'M NORB!"], ["The lake", "I'M NOT!"], ["Norb", "..."], ["Norb", "That isn't normal."]],
				"mini": "turns:shouts", "then": [["Norb", "It said Polo. It couldn't HELP it. Nobody can."], ["Norb", "There's a person in there."]]},
			{"at": "@Ranger Peg", "place": "lake", "hint": "It's Peg's lake. She'd KNOW if there was somebody in it. She's by the dock.", "got": "Peg says there's no echo here. It's a flat lake. There's nothing for it to come back off.",
				"talk": [["Norb", "Peg. This lake's got an echo."], ["Ranger Peg", "No, it hasn't, hon. It's flat. There's nothing for it to come back off."], ["Norb", "It knows me. Listen. HELLO!"], [null, "splash"], ["Norb", "..."], ["Ranger Peg", "Do you do this a lot?"], ["Norb", "It's gone SHY! It does it when you're not HERE!"], ["Ranger Peg", "I'm going to go and look at a tree."], ["The lake", "...HELLO?"], ["Norb", "PEG!"], ["Ranger Peg", "Take a swan, hon. The white one. It's four dollars, and she pulls to the left."]]},
			{"at": "lakeswan", "place": "lake", "hint": "It's out in the fog. So I'M going out in the fog. Take the white swan boat. It's tied up by the dock.", "got": "There's another swan out there. It bumped me, and it dropped a clipboard. \"SUBJECT: ECHO.\"",
				"talk": [["Norb", "I can't see it, and it can't see me. But it's got to say Polo."], ["Norb", "It's the law."]],
				"mini": "turns:swan", "then": [["The lake", "Sorry."], ["Norb", "SORRY! ...No. Wait. Who's sorry?"], [null, "splash"], ["Norb", "It's gone. It dropped something in my boat. It's a clipboard."],
					["Norb", "\"SUBJECT: ECHO. LINE ONE. I SAID HELLO. IT SAID HELLO. GOOD.\""], ["Norb", "\"LINE TWO. IT SAYS ITS NAME IS NORB.\""], ["Norb", "\"LINE NINE. IT SAID MARCO. I SAID POLO. I DON'T KNOW WHY I DID THAT.\""]]}],
		"at": "@Orval", "place": "lake", "hint": "He's come in. He's on the dock, looking at the water, with a pencil and nothing to write on. Tell him what I read on his clipboard.", "talk": [["Orval", "That's my clipboard."], ["Norb", "WHO are you?"], ["Orval", "Orval. I'm at the lumberyard. I look at a plank, and I say what grade it is."], ["Norb", "What does a PLANK have to do with a lake?"], ["Orval", "It's my day off."]],
		"q": ["You're from the COUNTY. You've been RECORDING me", "You're an echo, and you've gotten loose", "You think the echo's ME"], "right": 2,
		"wrong": ["I don't have a recorder. I've got a pencil.", "I weigh two hundred and ten pounds.", ""],
		"after": [["Orval", "Huh. It worked it out."], ["Norb", "I'm not an IT! I'm a PERSON! YOU'RE the echo! I said HELLO, and YOU said HELLO!"], ["Orval", "I said hello, and then you said it."], ["Norb", "That's what an echo would SAY!"], ["Orval", "That's what an echo would say."], ["Norb", "..."], ["Orval", "I was going to say that anyway."]],
		"encore": {"mini": "turns:jinx", "then": [["Norb", "HA! You went FIRST! An echo can't go FIRST!"], ["Orval", "Then I'm not one."], ["Norb", "EXACTLY! You're not an echo! You're just a..."], ["Norb", "..."], ["Orval", "You stood there a whole minute. You didn't say a word until I did."], ["Norb", "That was a TRICK!"], ["Orval", "I only write down what I see."],
			["Norb", "There's no echo, Orval. Peg said so. It's flat. It was only ever you and me. HELLO! See?"], ["Orval", "HELLO!"], ["The lake", "HELLO!"], ["Norb", "..."], ["Orval", "..."], ["Orval", "That's three."], ["Norb", "I'm going home."], ["Orval", "I'm going home."]]},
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
static func boat(c: Mini, at: Vector2, way: float, who: String, k := 1.0, a := 1.0) -> void:
	var key := "boat_" + who
	if not c.has_meta(key):
		var all := Node3D.new()
		all.add_child(Kit.prop("swanboat", {} if who == "Norb" else {"c": "e8a8c0"}))
		var him := Person.make("doll", Dolls.him() if who == "Norb" else LOOKS[who])
		him.pose = "sit"
		him.position = Vector3(0, 0.3, -0.3)
		all.add_child(him)
		all.rotation_degrees.y = 68
		all.scale = Vector3.ONE * 0.72
		var turned := Node3D.new()
		turned.add_child(all)
		c.set_meta(key, Scenery.alone(c, turned, Vector2(200, 170)))
	c.draw_set_transform(at, 0.0, Vector2(way, 1.0) * k)
	(c.get_meta(key) as Scenery).stand(c, Vector2(0, 14), Rect2(), Color(1, 1, 1, minf(a, 0.999)))
	c.draw_set_transform(Vector2.ZERO)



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

	var lake: Scenery

	func _lake() -> void:
		lake = Scenery.new(self, Vector2(514, 376), 126, {"sky": Looker.sky(Color("b4c4c8"))}).open()
		lake.m.box(Vector3(0, -0.1, 0), Vector3(20, 0.1, 60), Looker.water(Color("5a8090")), 19, Scenery.OPEN)
		lake.ice(Vector2(0, 134), Vector2(514, 134), 0.9).ice(Vector2(0, 340), Vector2(110, 366)).ice(Vector2(430, 366), Vector2(514, 330))
		for i in 9: lake.prop("pine", 10 + i * 62, 124, {}, i * 40.0, 0.62)
		lake.m.box(lake.floor_at(257, 372) + Vector3(0, 0.1, 0), Vector3(1.5, 0.12, 2.6), Color("8a6a48"), 1) # the end of the dock
		for x: float in [-0.7, 0.7]: lake.m.cyl(lake.floor_at(257, 340) + Vector3(x, -0.3, 0), 0.09, 0.09, 0.8, Color("6a5038"), 1)
		for q: Array in [[40, 330], [80, 352], [470, 336]]: lake.prop("reeds", q[0], q[1])
		lake.prop("lilypads", 410, 300)

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pick     %s: shout it" % [Controls.key("move"), Controls.key("use")])
		var r := Rect2(area.position + Vector2(350, 54), Vector2(514, 376))
		draw_rect(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)), Color("3a4a44"))
		if lake == null: _lake()
		lake.show(self, r.position)
		cork(Rect2(area.position + Vector2(16, 54), Vector2(334, 376)))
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

	var lake: Scenery
	var weed: Scenery
	var neck_: Scenery

	func _lake() -> void:
		lake = Scenery.new(self, R, 0, {"tilt": 50.0})
		lake.open().ground(Looker.water(Color("6a90a0")), 19, 4.0)
		weed = Scenery.alone(self, Kit.prop("lilypads"), Vector2(160, 90), {"tilt": 40.0})
		var c := Color("3e5a4c")
		var b := Kit.Mesher.new()
		for i in 7: b.bar(Vector3(sin(i * 0.5) * 0.12 - 0.1, i * 0.17, 0), Vector3(sin((i + 1) * 0.5) * 0.12 - 0.1, (i + 1) * 0.17, 0), 0.13 - i * 0.006, c.lightened((i % 2) * 0.04), 15, 0, 9)
		b.ball(Vector3(0.12, 1.24, 0), Vector3(0.24, 0.14, 0.15), c, 15).ball(Vector3(0.16, 1.32, 0.12), Vector3.ONE * 0.05, Color("f0ead8"), 0, 0.4).ball(Vector3(0.18, 1.32, 0.16), Vector3.ONE * 0.022, Color("14181a"))
		for x: float in [-0.7, 0.75]: b.ball(Vector3(x, 0.0, 0), Vector3(0.24, 0.16, 0.14), c, 15)
		neck_ = Scenery.alone(self, Kit.show(b.done()), Vector2(170, 130))

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pedal     %s: shout MARCO" % [Controls.key("move"), Controls.key("use")])
		var a := area.position + Vector2(16, 54)
		if lake == null: _lake()
		lake.show(self, a)
		for q: Array in o.weeds:
			var see := _seen(Vector2(q[0], q[1]))
			if see > 0.0: weed.stand(self, a + Vector2(q[0], q[1] + 24), Rect2(), Color(1, 1, 1, minf(see, 0.999)))
		var n := Vector2(o.neck[0], o.neck[1])
		if _seen(n) > 0.0: neck_.stand(self, a + n + Vector2(0, 16), Rect2(), Color(1, 1, 1, minf(_seen(n), 0.999)))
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

	var dock: Scenery

	func _dock() -> void:
		dock = Scenery.new(self, Vector2(848, 244), 96, {"sky": Looker.sky(Color("a4bcc4")), "night": Looker.dark()})
		dock.open().ground(Looker.water(Color("5a8a9a")), 19).ice(Vector2(0, 104), Vector2(848, 104), 0.5)
		dock.m.box(dock.floor_at(424, 92), Vector3(11.8, 0.16, 0.5), Looker.ground(Color("5c7a48")), 6)
		for i in 15: dock.prop("pine", 10 + i * 60, 88, {"s": 0.3 + (i * 5 % 4) * 0.05}, i * 50.0)
		dock.m.box(dock.floor_at(424, 224) + Vector3(0, 0.06, 0), Vector3(11.8, 0.16, 3.2), Color("6a4c34"))
		for i in 34: dock.m.box(dock.floor_at(12 + i * 25.3, 222) + Vector3(0, 0.16, 0), Vector3(0.31, 0.06, 3.1), Looker.ground(Color("a07c58").darkened((i * 5 % 3) * 0.05), 0.5), 1)
		for i in 5: dock.m.cyl(dock.floor_at(20 + i * 202, 172), 0.13, 0.13, 0.75, Color("7a5c40"), 1)

	func _draw() -> void:
		frame(o.title, "" if done or out_of() else "%s: pick     %s: say it" % [Controls.key("move"), Controls.key("use")])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 244))
		if dock == null: _dock()
		dock.show(self, r.position)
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
		var fidget := sin(quiet * 9.0) * 3.0 if not norb and quiet > WAIT * 0.45 and not done else 0.0
		var open_ := (shown > 0.9 or (not norb and (done or quiet > WAIT - 1.0)))
		Dolls.draw(self, who, p + Vector2(fidget, 0), 1.1, {"face": way_, "gape": 0.9 if open_ else 0.0, "walk": 0.0})

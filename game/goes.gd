class_name Goes
extends RefCounted
## SPOILERS. Having a go at something: two or three seconds of really doing it, for each thing there is to try in the "tries" of
## turns.gd. It can't stop him getting any further: what comes of it is the same, he only does it better or worse.
## And the sample at pump four, which is a game of its own, at the bottom.

## By the key in Turns.SETS, in the same order as its tries: [what he does, what it says in big letters, what it's done with].
##  shout: press it, fast.   still: touch nothing.   pour: hold it, and let go in the green.   drop: press it when it's over the mark.
##  moves: push the way each arrow points.   spin: push it round and round.   beat: press as each ring shuts.   lean: stay upright.
const FOR := {
	"mayor": [["shout", "LOUDER!", "PIE!"], ["drop", "ON THE HARD BIT!", "dollar"], ["still", "WAIT FOR HIM TO ANSWER", ""], ["spin", "AROUND HIM!", ""], ["moves", "POINT!", "Is it HIM?"]],
	"loaf": [["drop", "ONTO THE TRAY!", "loaf"], ["pour", "JUST A PINCH", "b07038"], ["shout", "SQUEEZE!", "SPLAT!"], ["moves", "PAT IT INTO SHAPE!", ""], ["still", "LOOK IT IN THE EYE", ""]],
	"snooze": [["spin", "TIE IT ROUND!", ""], ["pour", "ONLY A DUSTING", "f0ece0"], ["drop", "ON THE STEP!", "cracker"], ["still", "YOU'RE ASLEEP", ""], ["beat", "SET THEM BOTH", "CLICK"]],
	"voice": [["pour", "UP... AND STOP THERE", "e8a0c8"], ["beat", "GENTLY", "CLINK"], ["still", "THINK ABOUT IT", ""], ["lean", "SIT UP STRAIGHT!", ""], ["moves", "SHAKE YOUR HEAD!", "Tut.", ["left", "right", "left", "right"]]],
	"spook": [["pour", "A PINCH. NOT A POUND", "f4f4f0"], ["beat", "KNOCK FIRST", "KNOCK"], ["shout", "LOUDER!", "WHAT DO YOU WANT?"], ["moves", "STRAIGHT THROUGH!", "Sorry.", ["right", "right", "up", "right"]], ["lean", "HOLD IT STEADY!", ""]],
	"crow": [["spin", "WALK AROUND HIM!", ""], ["lean", "LEAN IN. CLOSER", ""], ["still", "DON'T BLINK", ""], ["beat", "PAT HIM", "There, there."], ["shout", "LOUDER!", "BOO!"]],
	"dessie": [["pour", "BLOW... AND STOP", "a8d8f0"], ["drop", "WHERE IT'S DEEP!", "sandwich"], ["shout", "LOUDER!", "I DON'T BELIEVE IN YOU!"], ["beat", "KNOCK ON IT", "SLAP"], ["lean", "TO THE END OF THE DOCK!", ""]],
	"knows": [["lean", "ONE LEG!", ""], ["still", "NOTHING AT ALL", ""], ["beat", "CHEW QUIETLY", "crunch"], ["moves", "GET YOUR TONGUE ROUND IT!", "Mar..."], ["drop", "IN THE BOX!", "hat"]],
	"hangup": [["still", "KEEP A STRAIGHT FACE", ""], ["beat", "COUNT THEM IN", "AND..."], ["pour", "HOLD THE NOTE... STOP", "a8e0a0"], ["spin", "UNSCREW IT!", ""], ["moves", "LEFT WINDOW, RIGHT WINDOW!", "Good night!", ["left", "right", "left", "right"]]],
	"lies": [["moves", "SALUTE!", "Ma'am!", ["up", "right", "down"]], ["still", "KEEP A STRAIGHT FACE", ""], ["pour", "SAY IT. THEN STOP TALKING", "f0d8a0"], ["shout", "JOG ON THE SPOT!", "HUFF!"]]}

const HOW := {"shout": "%s, again and again", "still": "Don't touch ANYTHING", "pour": "Hold %s. Let go in the green", "drop": "%s to let go of it", "moves": "%s the way it points", "spin": "%s round and round", "beat": "%s as each ring shuts", "lean": "%s to stay upright"}
const SECS := {"shout": 4.2, "still": 3.2, "pour": 4.5, "drop": 5.0, "moves": 5.0, "spin": 4.6, "beat": 9.0, "lean": 3.8}
## What he says when it didn't come off. It goes over what happened next, which happens anyway.
const OOPS := {"shout": ["That was more of a MURMUR.", "I've got a small voice. It's for close up."], "still": ["I TOUCHED something. I always touch something.", "I had an itch. It was a very good itch."],
	"pour": ["That was a lot more than I meant.", "My hand's got its own ideas."], "drop": ["It went somewhere else. It still counts.", "I was aiming near it. I got near it."], "moves": ["Wrong way. I styled it out.", "My arms were on a delay."],
	"spin": ["I got dizzy at a half.", "I went round once. It was a good once."], "beat": ["I came in early. And late.", "I've got rhythm. It's just not THIS one."], "lean": ["I fell over. SLOWLY. With dignity.", "The floor came up. I didn't go down."]}
const YES := ["NAILED IT.", "SMOOTH.", "LIKE A PRO.", "HA!", "TEXTBOOK.", "THAT'S HOW."]
const TEMPT := ["Is that a button?", "Your nose itches.", "Go on. Just a LITTLE press.", "There's something on your hat.", "Nobody would know.", "Quick! Press it! ...No. Don't."]
const WAY := {"left": Vector2(-1, 0), "right": Vector2(1, 0), "up": Vector2(0, -1), "down": Vector2(0, 1)}
const BEATS := [1.3, 2.3, 3.3]

var m: Turns.Desk
var set_ := ""
var kind := ""
var word := ""
var with := ""
var secs := 4.0
var since := -0.55 # it says what to do first, and then it's on
var k := 0.0 # how far he's got
var x := 0.0
var v := 0.0
var at := 0 # which arrow, or how many beats have gone
var hits := 0
var row: Array = []
var goal := 0.7
var held := false
var fell := -1.0 # how long it's been dropping
var free := false # the stick's been let go of since he picked
var was := Vector2.ZERO
var tell := 0 # what's trying to make him move
var over := 0 # 1 when it came off, and -1 when it didn't
var out := 0.0 # how long that's been on the page


static func has(key: String, i: int) -> bool: return FOR.has(key) and i < (FOR[key] as Array).size()


func _init(on: Turns.Desk, key: String, i: int) -> void:
	m = on
	set_ = key
	var q: Array = FOR[key][i]
	kind = q[0]
	word = q[1]
	with = q[2]
	secs = SECS[kind] * (Settings.by(1.25, 1.0) if kind not in ["still", "lean", "beat"] else 1.0)
	tell = randi() % TEMPT.size()
	match kind:
		"pour": goal = randf_range(0.6, 0.8)
		"drop":
			goal = randf_range(-0.5, 0.5)
			x = -1.0
		"lean": v = [-0.25, 0.25].pick_random()
		"moves":
			row = (q[3] as Array).duplicate() if q.size() > 3 else []
			while row.size() < 4 and q.size() < 4:
				var w: String = WAY.keys().pick_random()
				if row.is_empty() or w != row[-1]: row.append(w)


func hint() -> String:
	var s: String = HOW[kind]
	return s % Controls.key("move" if kind in ["moves", "spin", "lean"] else "use") if "%s" in s else s


## How near is near enough.
func slack() -> float: return {"pour": Settings.by(0.14, 0.1), "drop": Settings.by(0.26, 0.25), "beat": Settings.by(0.26, 0.19)}.get(kind, 0.0)


func finish(good: bool) -> void:
	if over != 0: return
	over = 1 if good else -1
	Sound.play("good" if good else "bonk", -4.0)
	if good: m.poof(m.area.position + Vector2(440, 172), Fresh.of(YES), UI.AMBER, 16, "star")


func step(dt: float) -> void:
	if over != 0:
		out += dt
		return
	since += dt
	if since < 0.0: return
	var s := Controls.stick()
	if s.length() < 0.25: free = true
	match kind:
		"shout": k = maxf(0.0, k - dt * 0.2)
		"still":
			if since > 0.35 and free and s.length() > 0.4: return finish(false)
			if since > secs: return finish(true)
			if int(since / 1.1) != int((since - dt) / 1.1): tell = (tell + 1) % TEMPT.size()
		"pour":
			var on := Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
			if on:
				held = true
				var had := k
				k += dt * Settings.by(0.4, 0.52)
				if int(k * 9.0) != int(had * 9.0): Sound.play("tick", -14.0, 0.8 + k)
				if k >= 1.0: return finish(false)
			elif held:
				if k > 0.12: return finish(absf(k - goal) < slack())
				held = false # only a tap
		"drop":
			if fell >= 0.0:
				fell += dt
				if fell > 0.42: finish(absf(x - goal) < slack())
				return
			x = -cos(since * Settings.by(1.6, 1.9))
		"spin":
			var to := s
			if s.length() > 0.5:
				if was != Vector2.ZERO:
					var had := k
					k += absf(was.angle_to(to)) / (TAU * 3.0)
					if int(k * 12.0) != int(had * 12.0): Sound.play("tick", -12.0, 0.8 + k * 0.6)
				was = to
			if k >= 1.0: return finish(true)
		"beat":
			if at < BEATS.size() and since > BEATS[at] + slack(): at += 1
			if at >= BEATS.size(): return finish(hits >= 2)
		"lean":
			var push := s.x
			if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): push = clampf((m.get_local_mouse_position().x - m.area.position.x - 440.0) / 120.0, -1.0, 1.0)
			v += (x * Settings.by(1.5, 2.3) + sin(since * 2.1 + tell) * 0.7 + push * 4.2) * dt
			v *= 1.0 - dt * 1.4
			x += v * dt
			if absf(x) > 1.0: return finish(false)
			if since > secs: return finish(true)
	if since > secs and kind != "beat": finish(false)


func input(e: InputEvent) -> void:
	if over != 0 or since < 0.0: return
	match kind:
		"shout":
			if Mini.pressed(e):
				k += 0.16
				Sound.play("step", -8.0, 0.8 + k * 0.7)
				if k >= 1.0: finish(true)
		"still":
			if since > 0.35 and Mini.pressed(e): finish(false)
		"drop":
			if Mini.pressed(e) and fell < 0.0:
				fell = 0.0
				Sound.play("whoosh", -12.0)
		"spin":
			if e is InputEventMouseMotion:
				var to: Vector2 = m.mouse_at(e) - m.area.get_center()
				if to.length() > 40.0:
					if was != Vector2.ZERO: k += absf(was.angle_to(to)) / (TAU * 3.0)
					was = to
		"beat":
			if Mini.pressed(e) and at < BEATS.size():
				if absf(since - BEATS[at]) < slack():
					hits += 1
					Sound.play("clunk" if set_ != "voice" else "ding", -6.0)
					m.poof(ring(at), with, UI.AMBER, 5)
				else: Sound.play("tick", -6.0, 0.6)
				if since > BEATS[at] - 0.5: at += 1 # that was his go at this one
		"moves":
			var to := ""
			for w: String in WAY: if e.is_action_pressed("g_" + w): to = w
			if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: # whichever side of the middle
				var d: Vector2 = m.mouse_at(e) - m.area.get_center()
				to = ("left" if d.x < 0 else "right") if absf(d.x) > absf(d.y) else ("up" if d.y < 0 else "down")
			if to == "" or at >= row.size(): return
			if to == row[at]:
				at += 1
				Sound.play("tick", -4.0, 1.0 + at * 0.1)
				if at >= row.size(): finish(true)
			else:
				hits += 1
				Sound.play("bonk", -8.0)
				if hits > 1: finish(false)


func ring(i: int) -> Vector2: return m.area.position + Vector2(330 + i * 110, 352)


# ================================================================ what it looks like

func draw() -> void:
	var r := Rect2(m.area.position + Vector2(16, 54), Vector2(848, 376))
	var a := r.position
	place(r)
	var foot := a + Vector2(176, 332)
	var tip := 0.0
	var arms := 0.0
	match kind:
		"shout":
			arms = k
			foot.y -= absf(sin(k * 40.0)) * 8.0
		"spin": # all the way round whatever it is
			if with == "" and set_ in ["mayor", "crow"]:
				foot = a + Vector2(610 - cos(k * TAU * 3.0) * 170.0, 332 + sin(k * TAU * 3.0) * 26.0)
			arms = 0.4 + 0.4 * sin(k * 60.0)
		"lean":
			tip = x * 0.55
			arms = 0.8
		"moves":
			arms = 1.0 if at % 2 else 0.4
			if at > 0 and over == 0: tip = WAY[row[at - 1]].x * 0.12
		"beat": arms = 0.7 if at < 3 and absf(since - BEATS[mini(at, 2)]) < 0.15 else 0.1
		"pour": arms = 0.6 if held else 0.1
	if over < 0 and kind == "lean": tip = signf(x) * 1.35
	var lying := set_ == "snooze" and kind == "still"
	if lying:
		m.draw_rect(Rect2(a + Vector2(60, 262), Vector2(300, 60)), Color("8a4038"))
		foot = a + Vector2(330, 262)
		tip = -PI / 2
	FirstGames.norb(m, foot, tip, lying or set_ == "voice" and kind == "still", arms, 1.75)
	if kind == "still" and over == 0 and since > 0.35: # what's trying to get him
		var c := a + Vector2(424, 300) + Vector2(sin(since * 5.0) * 3.0, 0)
		m.draw_circle(c + Vector2(0, 5), 34, Color("6a1c18"))
		m.draw_circle(c, 33, Color("e0453a"))
		m.middle(c + Vector2(0, 7), "PRESS", 18, Color.WHITE, Kit.bold)
		m.shout(a + Vector2(424, 250), TEMPT[tell], 22, UI.TEXT)
	widget(a)
	m.draw_rect(Rect2(a + Vector2(0, 0), Vector2(848, 62)), Color(0, 0, 0, 0.55))
	var pop := 1.0 + 0.35 * clampf(-since / 0.55, 0.0, 1.0)
	m.middle(a + Vector2(424, 46), word if over == 0 else ("" if over > 0 else "...NOT QUITE."), int(38 * pop) if not Settings.large else 34, UI.AMBER if over == 0 else Color("ff9a7a"), Kit.title)
	var left_ := clampf(1.0 - since / (secs if kind != "beat" else BEATS[-1] + 0.2), 0.0, 1.0)
	m.draw_rect(Rect2(a + Vector2(0, 370), Vector2(848, 6)), Color("22262a"))
	m.draw_rect(Rect2(a + Vector2(0, 370), Vector2(848 * left_, 6)), UI.AMBER if left_ > 0.3 else Color("ff6a5a"))


## What he's working at, over the picture.
func widget(a: Vector2) -> void:
	match kind:
		"shout":
			if k > 0.04 or over > 0:
				var px := int(16 + 24 * minf(k, 1.0))
				var at_ := a + Vector2(196 + Kit.title.get_string_size(with, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x / 2 + 60, 128)
				m.shout(at_ + Vector2(randf_range(-1, 1), randf_range(-1, 1)) * k * 3.0, with, px, UI.AMBER, Kit.title)
			m.bar(a + Vector2(324, 336), 200, k if over <= 0 else 1.0, UI.GREEN)
		"pour":
			var g := Rect2(a + Vector2(396, 96), Vector2(56, 230))
			m.draw_rect(g.grow(5), Color("121416"))
			m.draw_rect(g, Color("2a3034"))
			var high := g.size.y * clampf(k, 0.0, 1.0)
			m.draw_rect(Rect2(g.position + Vector2(0, g.size.y - high), Vector2(g.size.x, high)), Color(with))
			var w := slack()
			m.draw_rect(Rect2(g.position + Vector2(-10, g.size.y * (1.0 - goal - w)), Vector2(g.size.x + 20, g.size.y * w * 2)), Color(0.35, 1.0, 0.6, 0.42))
			m.draw_line(g.position + Vector2(-10, g.size.y * (1.0 - goal)), g.position + Vector2(g.size.x + 10, g.size.y * (1.0 - goal)), UI.GREEN, 3)
		"drop":
			var mark := a + Vector2(560 + goal * 200.0, 330)
			Net.Pic._oval(m, mark, Vector2(200.0 * slack(), 11), Color(0.35, 1.0, 0.6, 0.55))
			m.draw_circle(mark, 4, UI.GREEN)
			var f := clampf(fell / 0.42, 0.0, 1.0)
			thing(a + Vector2(560 + x * 200.0, 122 + 200.0 * f * f), fell * 5.0 if fell > 0.0 and over == 0 else 0.0)
		"moves":
			for i in row.size():
				var c := a + Vector2(424 + (i - (row.size() - 1) / 2.0) * 82.0, 300)
				var d: Vector2 = WAY[row[i]]
				var col := UI.GREEN if i < at else UI.AMBER if i == at else Color("7a8084")
				m.draw_circle(c, 35, Color(0.05, 0.05, 0.06, 0.85))
				if i == at and over == 0: m.draw_arc(c, 35, 0, TAU, 32, UI.AMBER, 3)
				m.draw_line(c - d * 18, c + d * 4, col, 10)
				m.draw_colored_polygon([c + d * 24, c + d * 2 + d.orthogonal() * 17, c + d * 2 - d.orthogonal() * 17], col)
			if at > 0 and with != "": m.shout(a + Vector2(262 + Kit.bold.get_string_size(with, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x / 2, 116), with, 20, UI.TEXT)
		"spin":
			var c := a + Vector2(424, 290)
			m.draw_circle(c, 40, Color(0.05, 0.05, 0.06, 0.8))
			m.draw_arc(c, 34, -PI / 2, -PI / 2 + TAU * clampf(k, 0.0, 1.0), 40, UI.GREEN, 9)
			var to := Vector2.from_angle(since * 9.0)
			m.draw_circle(c + to * 17.0, 7, UI.AMBER)
		"beat":
			for i in BEATS.size():
				var c := ring(i)
				var off: float = BEATS[i] - since
				m.draw_circle(c, 26, Color(0.05, 0.05, 0.06, 0.8))
				m.draw_circle(c, 18, UI.GREEN if i < at and i < 3 and off < slack() else UI.AMBER.darkened(0.2))
				if i >= at and off < 1.1: m.draw_arc(c, 24 + maxf(0.0, off) * 46.0, 0, TAU, 40, UI.GREEN if absf(off) < slack() else Color(1, 1, 1, 0.65), 5 if absf(off) < slack() else 3)
		"lean":
			var c := a + Vector2(176, 340)
			m.draw_arc(c, 262, -PI / 2 - 0.55, -PI / 2 + 0.55, 24, Color(1, 1, 1, 0.22), 6)
			m.draw_circle(c + Vector2.from_angle(-PI / 2 + x * 0.55) * 262.0, 9, UI.GREEN if absf(x) < 0.5 else UI.AMBER if absf(x) < 0.78 else Color("ff5a4a"))


## What he's dropping.
func thing(c: Vector2, turn: float) -> void:
	m.draw_set_transform(c, turn)
	match with:
		"dollar":
			m.draw_circle(Vector2.ZERO, 19, Color("c8ccd0"))
			m.draw_circle(Vector2.ZERO, 15, Color("e4e8ea"))
			m.draw_string(Kit.bold, Vector2(-6, 8), "$", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color("6a7074"))
		"loaf":
			m.draw_rect(Rect2(-36, -14, 72, 30), Color("7a4428"))
			m.draw_rect(Rect2(-36, -18, 72, 9), Color("b83a28"))
		"cracker":
			m.draw_rect(Rect2(-18, -18, 36, 36), Color("e0b468"))
			for i in 9: m.draw_circle(Vector2(-11 + (i % 3) * 11, -11 + (i / 3) * 11), 2, Color("a87830"))
		"sandwich":
			m.draw_colored_polygon([Vector2(-28, 14), Vector2(28, 14), Vector2(0, -20)], Color("e8cc98"))
			m.draw_colored_polygon([Vector2(-22, 11), Vector2(22, 11), Vector2(18, 4), Vector2(-18, 4)], Color("f4e070"))
		"hat":
			Net.Pic._oval(m, Vector2(0, 10), Vector2(38, 7), Color("26242a"))
			m.draw_rect(Rect2(-20, -14, 40, 24), Color("26242a"))
			m.draw_rect(Rect2(-20, 2, 40, 6), Color("5a3a3a"))
	m.draw_set_transform(Vector2.ZERO)


## Where he is, and who with. They look the way they do in town.
func place(r: Rect2) -> void:
	var a := r.position
	var spot := a + Vector2(610, 330)
	var jump := 0.0 # whoever it is notices a bit, when it goes well
	if over > 0: jump = absf(sin(out * 9.0)) * 7.0 * maxf(0.0, 1.0 - out)
	match set_:
		"mayor":
			outside(r, Color("8ab4cc"), Looker.ground(Color("b0aa98")))
			m.draw_rect(Rect2(a + Vector2(330, 120), Vector2(110, 140)), Color("a89a86"))
			m.draw_rect(Rect2(a + Vector2(700, 90), Vector2(148, 170)), Color("9a6a58"))
			for i in 4: m.draw_rect(Rect2(a + Vector2(716 + (i % 2) * 66, 108 + (i / 2) * 62), Vector2(40, 42)), Color("d8e4e8"))
			var c := spot
			m.draw_rect(Rect2(c + Vector2(-46, -6), Vector2(92, 10)), Color("c8a878")) # he doesn't notice anything. Not once
			m.draw_rect(Rect2(c + Vector2(-29, -92), Vector2(58, 90)), Color("3a3a4a"))
			m.draw_rect(Rect2(c + Vector2(-38, -160), Vector2(76, 74)), Color("4a4a5e"))
			m.draw_rect(Rect2(c + Vector2(-11, -160), Vector2(22, 70)), Color("f0ece0"))
			m.draw_rect(Rect2(c + Vector2(-4, -156), Vector2(8, 60)), Color("c83a32"))
			m.draw_circle(c + Vector2(0, -186), 26, Color("e8b898"))
			m.draw_rect(Rect2(c + Vector2(-20, -214), Vector2(40, 13)), Color("8a6a4a"))
			for q: float in [-10.0, 10.0]: m.draw_rect(Rect2(c + Vector2(q - 3, -194), Vector2(6, 6)), Color("20202a"))
			m.draw_rect(Rect2(c + Vector2(-13, -178), Vector2(26, 6)), Color.WHITE)
			m.draw_rect(Rect2(c + Vector2(22, -146), Vector2(9, 9)), Color("e8c83a"))
		"loaf", "lies":
			inside(r, Color("d8c890"), Color("9a7a58"))
			for i in 14: m.draw_rect(Rect2(a + Vector2(i * 62, 150), Vector2(30, 24)), Color("c8b478"))
			if set_ == "lies":
				m.draw_rect(Rect2(a + Vector2(690, 90), Vector2(120, 240)), Color("e4e8e6"))
				m.draw_line(a + Vector2(690, 180), a + Vector2(810, 180), Color("b0b8b8"), 4)
				FirstGames.mom(m, spot - Vector2(20, jump), 2.5)
			else:
				m.draw_rect(Rect2(a + Vector2(380, 326), Vector2(468, 50)), Color("7a5a40"))
				m.draw_rect(Rect2(a + Vector2(380, 318), Vector2(468, 12)), Color("e8e0d0"))
				if kind != "drop":
					var c := spot + Vector2(40, -12 - jump)
					if kind == "moves" and at >= row.size() - 1: # a heart, more or less
						for q: float in [-1.0, 1.0]: m.draw_circle(c + Vector2(q * 26, -34), 33, Color("7a4428"))
						m.draw_colored_polygon([c + Vector2(-56, -22), c + Vector2(56, -22), c + Vector2(0, 8)], Color("7a4428"))
					else: m.draw_rect(Rect2(c + Vector2(-70, -52), Vector2(140, 58)), Color("7a4428"))
					var red := 9.0 + (30.0 * k if kind == "shout" else 0.0)
					m.draw_rect(Rect2(c + Vector2(-66, -58 - red * 0.3), Vector2(132, red)), Color("b83a28"))
					if kind == "still": for q: float in [-22.0, 22.0]: # it's looking back
						m.draw_circle(c + Vector2(q, -26), 9, Color.WHITE)
						m.draw_circle(c + Vector2(q - 2, -25), 4, Color.BLACK)
		"snooze":
			inside(r, Color("4a4458"), Color("3a3236"))
			for i in 7: m.draw_rect(Rect2(a + Vector2(430 + i * 60, 304 - i * 36), Vector2(minf(420, 418 - i * 60), 40)), Color("7a5c44").darkened(i * 0.04))
			for i in 7: m.draw_rect(Rect2(a + Vector2(430 + i * 60, 304 - i * 36), Vector2(minf(420, 418 - i * 60), 8)), Color("98765a"))
			if kind == "spin":
				for i in 5: m.draw_line(a + Vector2(486, 200 + i * 9), a + Vector2(486 + 230.0 * clampf(k * 5.0 - i, 0.0, 1.0), 196 + i * 9), Color("f0e8d0"), 3)
			if kind == "beat": for i in 2:
				m.draw_rect(Rect2(a + Vector2(560 + i * 130, 250), Vector2(96, 52)), Color("22262a"))
				m.middle(a + Vector2(608 + i * 130, 286), "7:0%d" % i, 28, Color("ff5a4a"), Kit.pc)
		"voice":
			inside(r, Color("a88a98"), Color("7a6050"))
			m.draw_rect(Rect2(a + Vector2(440, 252), Vector2(370, 14)), Color("8a6648"))
			for q: float in [460.0, 780.0]: m.draw_rect(Rect2(a + Vector2(q, 266), Vector2(14, 90)), Color("6e5038"))
			m.draw_line(a + Vector2(540, 252), a + Vector2(540, 176), Color("8a9098"), 8)
			m.draw_circle(a + Vector2(540, 160), 25, Color("5a6068"))
			for i in 4: m.draw_line(a + Vector2(520, 148 + i * 8), a + Vector2(560, 148 + i * 8), Color("9aa0a8"), 2)
			m.draw_circle(a + Vector2(610, 240), 7, Color("ff4a3a") if fmod(m.t, 1.2) < 0.9 else Color("6a2a24")) # it's on
			gnome(a + Vector2(700, 252 - jump), 1.5)
		"spook":
			inside(r, Color("5c4c6e"), Color("4a3a44"))
			m.draw_rect(Rect2(a + Vector2(640, 214), Vector2(200, 60)), Color("e8e4dc"))
			m.draw_rect(Rect2(a + Vector2(640, 262), Vector2(200, 66)), Color("a85a5a"))
			for i in 2: # on their vacation
				var c := a + Vector2(520 + i * 110, 336 - jump * (1.0 + i * 0.5))
				var skin: Color = [Color("8ac0a8"), Color("c898c8")][i]
				var tall: float = [1.0, 1.2][i]
				Net.Pic._oval(m, c + Vector2(0, -58 * tall), Vector2(36, 56 * tall), skin)
				if i == 0: Net.Pic._oval(m, c + Vector2(0, -44), Vector2(34, 32), Color("ff8a4a"))
				var h := c + Vector2(0, -128 * tall)
				m.draw_circle(h, 31, skin)
				for q in 2 + i:
					var e := h + Vector2((q - (1 + i) / 2.0) * 21.0, -6)
					m.draw_circle(e, 10, Color.WHITE)
					m.draw_circle(e + Vector2(-3, 1), 4.5, Color.BLACK)
				m.draw_arc(h + Vector2(0, 8), 10, 0.3, PI - 0.3, 10, Color("2a2036"), 3)
				if i == 0:
					Net.Pic._oval(m, h + Vector2(0, -27), Vector2(44, 7), Color("e0c078"))
					m.draw_rect(Rect2(h + Vector2(-20, -48), Vector2(40, 22)), Color("e0c078"))
				else: for q in 5: m.draw_circle(h + Vector2(-26 + q * 13, -26 - sin(q * PI / 4.0) * 7.0), 11, Color("d8a850"))
		"crow":
			outside(r, Color("9ab8c8"), Looker.ground(Color("b89a58")))
			for i in 25: m.draw_line(a + Vector2(i * 34 + 6, 268), a + Vector2(i * 34 + 2, 168 + fmod(i * 37.0, 30)), Color("8a9a4a"), 8)
			var c := spot
			m.draw_line(c, c + Vector2(0, -200), Color("6a4a30"), 9)
			m.draw_line(c + Vector2(-92, -136), c + Vector2(92, -136), Color("6a4a30"), 8)
			m.draw_rect(Rect2(c + Vector2(-34, -152), Vector2(68, 88)), Color("8a4a3a"))
			for q: float in [-1.0, 1.0]:
				m.draw_rect(Rect2(c + Vector2(q * 56 - 28, -150), Vector2(56, 24)), Color("8a4a3a"))
				m.draw_circle(c + Vector2(q * 88, -138), 10, Color("d8b860"))
			m.draw_circle(c + Vector2(0, -180), 25, Color("c8ac78"))
			for q: float in [-9.0, 9.0]: m.draw_circle(c + Vector2(q, -182), 5, Color("20202a"))
			Net.Pic._oval(m, c + Vector2(0, -200), Vector2(46, 7), Color("a88a4a"))
			m.draw_colored_polygon([c + Vector2(-25, -202), c + Vector2(25, -202), c + Vector2(15, -230), c + Vector2(-15, -230)], Color("a88a4a"))
			for i in 1 + (m.did.size() if "did" in m else 0): # they come and sit with him
				var b: Vector2 = c + [Vector2(-70, -152), Vector2(66, -152), Vector2(-44, -154), Vector2(92, -152), Vector2(0, -232)][mini(i, 4)] - Vector2(0, jump)
				Net.Pic._oval(m, b + Vector2(0, -12), Vector2(15, 10), Color("22222a"))
				m.draw_circle(b + Vector2(-13, -24), 8, Color("22222a"))
				m.draw_colored_polygon([b + Vector2(-20, -27), b + Vector2(-20, -21), b + Vector2(-32, -23)], Color("c8963a"))
				m.draw_circle(b + Vector2(-15, -26), 2, Color.WHITE)
		"dessie":
			outside(r, Color("a0bcc8"), Looker.water(Color("4a7a90")))
			for i in 9: m.draw_line(a + Vector2(fmod(i * 173.0 + m.t * 9.0, 800), 260 + fmod(i * 47.0, 90)), a + Vector2(fmod(i * 173.0 + m.t * 9.0, 800) + 46, 260 + fmod(i * 47.0, 90)), Color(1, 1, 1, 0.25), 3)
			m.draw_rect(Rect2(a + Vector2(0, 326), Vector2(370, 18)), Color("9a7650"))
			for i in 4: m.draw_rect(Rect2(a + Vector2(20 + i * 100, 344), Vector2(16, 26)), Color("6e5236"))
			m.draw_rect(Rect2(a + Vector2(50, 180), Vector2(8, 148)), Color("6e5236"))
			m.draw_rect(Rect2(a + Vector2(8, 140), Vector2(92, 46)), Color("e8dcc0"))
			m.middle(a + Vector2(54, 170), "NO MONSTER", 15, Color("7a3a2a"), Kit.bold)
			m.draw_set_transform(a + Vector2(640, 306), 0.0, Vector2(1.0, 0.4)) # something's down there
			for i in 5: m.draw_arc(Vector2.ZERO, fmod(m.t * 26.0 + i * 22.0, 110.0), 0, TAU, 32, Color(1, 1, 1, 0.22 * (1.0 - fmod(m.t * 26.0 + i * 22.0, 110.0) / 110.0)), 3)
			m.draw_set_transform(Vector2.ZERO)
			if over > 0: for i in 5: m.draw_circle(a + Vector2(620 + i * 11, 300 - out * (40 + i * 9)), 4 + i % 3 * 3, Color(1, 1, 1, 0.5))
		"knows":
			inside(r, Color("4e4a56"), Color("3a3432"))
			m.draw_rect(Rect2(a + Vector2(470, 270), Vector2(330, 16)), Color("7a5a40"))
			for q: float in [486.0, 770.0]: m.draw_rect(Rect2(a + Vector2(q, 286), Vector2(14, 72)), Color("5e4430"))
			m.draw_rect(Rect2(a + Vector2(510, 82), Vector2(250, 176)), Color("d0c8b4"))
			m.draw_rect(Rect2(a + Vector2(528, 98), Vector2(214, 136)), Color("e8ecf4"))
			m.middle(a + Vector2(635, 132), "ISNORBERTUP.COM", 19, Color("2a3a6a"), Kit.bold)
			m.middle(a + Vector2(635, 192), "YES." if over == 0 else "HA." if over < 0 else "HM.", 44, Color("c83a32"), Kit.title)
			m.middle(a + Vector2(635, 222), "(we can see you)", 16, Color("6a7080"))
			if kind == "drop": m.draw_rect(Rect2(a + Vector2(560 + goal * 200.0 - 44, 316), Vector2(88, 48)), Color("b08a5a"))
		"hangup":
			outside(r, Color("2c3454"), Color("8e9cb0") if Looker.white() else Color("3c5040"))
			for i in 30: m.draw_circle(a + Vector2(Looker.speck(i).x * 848, 66 + Looker.speck(i).y * 130), 1.8, Color(1, 1, 1, 0.7))
			m.draw_rect(Rect2(a + Vector2(562, 256), Vector2(210, 58)), Color("5aa0a8"))
			m.draw_colored_polygon([a + Vector2(598, 256), a + Vector2(620, 212), a + Vector2(716, 212), a + Vector2(738, 256)], Color("f0ece0"))
			m.draw_rect(Rect2(a + Vector2(626, 220), Vector2(86, 34)), Color("c8d8e0"))
			for q: float in [604.0, 730.0]:
				m.draw_circle(a + Vector2(q, 316), 21, Color("20202a"))
				m.draw_circle(a + Vector2(q, 316), 10, Color("e8e4dc"))
			for i in 2: # one each side of it
				var c := a + Vector2([530, 812][i], 338 - jump)
				var toward: float = [1.0, -1.0][i]
				m.draw_rect(Rect2(c + Vector2(-20, -78), Vector2(40, 78)), [Color("3a5a7a"), Color("d8788a")][i])
				m.draw_circle(c + Vector2(0, -98), 21, [Color("7a5038"), Color("e6bea6")][i])
				if i == 0:
					for q: float in [-19.0, 19.0]: m.draw_circle(c + Vector2(q, -102), 6, Color("c8c4c0"))
					m.draw_rect(Rect2(c + Vector2(-10, -92), Vector2(20, 5)), Color("c8c4c0"))
				else:
					m.draw_circle(c + Vector2(0, -122), 11, Color("e4e0dc"))
					m.draw_arc(c + Vector2(0, -102), 20, PI, TAU, 16, Color("e4e0dc"), 9)
					for q: float in [-8.0, 8.0]: m.draw_circle(c + Vector2(q, -99), 6, Color("a83a32"), false, 2)
				for q: float in [-8.0, 8.0]: m.draw_circle(c + Vector2(q, -99), 2.5, Color("20202a"))
				m.draw_rect(Rect2(c + Vector2(toward * -24 - 7, -106), Vector2(14, 30)), Color("22262a"))
				m.draw_line(c + Vector2(toward * -24, -106), c + Vector2(toward * -24, -134), Color("9aa0a8"), 3)
	m.draw_rect(r, UI.LINE, false, 2)


func outside(r: Rect2, sky: Color, ground: Color) -> void:
	m.draw_rect(r, Looker.sky(sky) if set_ != "hangup" else sky) # that one's always at night
	m.draw_rect(Rect2(r.position + Vector2(0, 256), Vector2(848, 120)), ground)


func inside(r: Rect2, wall: Color, floor_: Color) -> void:
	m.draw_rect(r, wall)
	for i in 11: m.draw_rect(Rect2(r.position + Vector2(i * 80, 0), Vector2(3, 292)), wall.darkened(0.07))
	m.draw_rect(Rect2(r.position + Vector2(0, 292), Vector2(848, 84)), floor_)


func gnome(c: Vector2, big: float) -> void:
	m.draw_set_transform(c, 0.0, Vector2(big, big))
	m.draw_circle(Vector2(0, -14), 15, Color("3a6aa6"))
	m.draw_circle(Vector2(0, -30), 11, Color("e8c4a8"))
	m.draw_circle(Vector2(0, -22), 9, Color("f0ece0"))
	m.draw_colored_polygon([Vector2(-12, -36), Vector2(12, -36), Vector2(2, -62)], Color("c83a32"))
	m.draw_set_transform(Vector2.ZERO)


# ================================================================ one small sample
class Sample extends Turns.Desk:
	## Breathe in at pump four, and then try to sound like a serious man. The voice goes up by itself. Hold to push it down. Too far
	## down and he's somebody else. Then it's his own name, and there's nothing to be done about that.
	## words: what he says, a bit at a time. name: what goes wrong at the end of it.
	const SPEED := 200.0
	const GAP := 236.0
	var air := 0.0
	var talking := false
	var y := 0.5 # how high his voice is. Low is 0
	var v := 0.0
	var on := 0 # which word he's up to
	var off := -430.0 # how far they've come
	var how: Array = [] # how each of them came out: 0 is right, 1 too high, -1 too low
	var up := 0.0 # off the ground
	var held := false
	var done := 0.0
	var early := false

	func matters() -> int: return 2

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void: end(1.0)

	func pushing() -> bool: return Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func wide() -> float: return Settings.by(0.3, 0.265)

	## Where a serious voice is, for that word. It wanders a bit, once he's got the idea.
	func right_at(i: int) -> float: return 0.36 + (0.13 * sin(i * 2.4) if i > 1 else 0.0)

	func step(dt: float) -> void:
		super(dt)
		if ended: return
		if done > 0.0:
			done -= dt
			up = minf(1.0, up + dt * 0.8)
			y = minf(1.0, y + dt * 2.0)
			if done <= 0.0: end(clampf(0.25 + 0.75 * how.count(0) / float(o.words.size()), 0.0, 1.0), 0.1)
			return
		if not talking:
			if pushing() and t > 0.3:
				held = true
				var was := air
				air = minf(1.0, air + dt * 0.62)
				if int(air * 8.0) != int(was * 8.0): Sound.play("fizz", -16.0, 0.8 + air * 0.5)
			elif held and air < 0.25: air = maxf(0.0, air - dt * 0.4)
			if air >= 1.0 or held and not pushing() and air >= 0.25:
				talking = true
				held = pushing()
				Sound.play("squeak", -6.0)
				early = air < 0.8
				said = "Now. Something in a LOW, calm, serious voice." if not early else "That was a very small sample. It's still working."
				off = -430.0
			return
		up = move_toward(up, 0.25 + y * 0.35, dt * 0.5)
		if not pushing(): held = false
		var push := pushing() and not held
		v += ((-1.7 if push else 1.25) * Settings.by(0.8, 1.0) - v * 1.9) * dt
		y += v * dt
		if y < 0.0 or y > 1.0:
			y = clampf(y, 0.0, 1.0)
			v = 0.0
		off += SPEED * Settings.by(0.85, 1.0) * dt
		if off >= on * GAP:
			if on < o.words.size():
				var d := y - right_at(on)
				var came := 0 if absf(d) < wide() / 2 + 0.02 else (1 if d > 0 else -1)
				how.append(came)
				Sound.play("good" if came == 0 else "squeak" if came > 0 else "ribbit", -7.0, 1.0 if came == 0 else 1.2 if came > 0 else 0.7)
				if came == 0:
					var n := 0
					for i in range(how.size() - 1, -1, -1):
						if how[i] != 0: break
						n += 1
					poof(voice(), "%d IN A ROW" % n if n in [3, 6] else "", UI.GREEN, 6)
				else: slips += 1
				said = ["That's a man you'd lend a ladder.", "Too high. That's a kettle.", "Too low. That's a tractor."][came]
				good = came == 0
				on += 1
			else:
				how.append(1)
				done = 2.4
				said = o.last
				good = true
				Sound.play("squeak", 0.0, 1.5)
				juice().jolt(8.0)
				poof(voice() + Vector2(150, 30), "SQUEAK!", UI.AMBER, 24, "star")

	func lane() -> Rect2: return Rect2(area.position + Vector2(300, 70), Vector2(560, 300))

	func voice() -> Vector2: return Vector2(lane().position.x + 70, lane().end.y - 24 - y * 252.0)

	var wall: Scenery

	func _draw() -> void:
		frame(o.title, ("Hold %s to breathe in" if not talking else "%s: hold it to push your voice DOWN") % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 320))
		var a := r.position
		var p := Rect2(a + Vector2(18, 128), Vector2(74, 156)) # the least happy smiley face there is
		if wall == null: # around the back of the store
			wall = Scenery.new(self, Vector2(840, 320), 270, {"tilt": 14.0, "sky": Looker.sky(Color("7c94a0"))})
			wall.wall(Color("a88a74"), 2).ground(Looker.ground(Color("6a6c68"), 0.6), 7)
			wall.m.box(wall.wall_at(55, 206, 0.22), Vector3(0.99, 2.1, 0.44), Color("d8c83a")).box(wall.wall_at(55, 153, 0.45), Vector3(0.78, 0.42, 0.04), Color("22282a"))
			wall.m.at(wall.wall_at(55, 212, 0.44), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.33, 0.33, 0.05, Color("f4e468"), 0, 0, 20).at()
			wall.prop("bags", 250, 284)
		wall.show(self, a)
		middle(p.position + Vector2(37, 34), "4", 26, UI.AMBER, Kit.pc)
		var f := p.position + Vector2(37, 84)
		for q: float in [-8.0, 8.0]: draw_circle(f + Vector2(q, -5), 3, Color("20202a"))
		draw_line(f + Vector2(-9, 9), f + Vector2(9, 9), Color("20202a"), 3)
		var foot := a + Vector2(178, 296 - up * 96.0 + sin(t * 2.4) * 5.0 * up)
		Net.Pic._oval(self, a + Vector2(178, 300), Vector2(46 - up * 14.0, 8), Color(0, 0, 0, 0.25))
		draw_polyline(PackedVector2Array([p.position + Vector2(74, 60), a + Vector2(118, 232), a + Vector2(138, 200), foot + Vector2(-8, -146)]) if not talking else PackedVector2Array([p.position + Vector2(74, 60), a + Vector2(112, 250), a + Vector2(130, 286)]), Color("2a2a30"), 6)
		var puff := air if not talking else clampf(1.0 - off / (GAP * 8.0), 0.35, 1.0) * air
		FirstGames.norb(self, foot, sin(t * 1.7) * 0.12 * up, not talking and air > 0.05, 0.2 + up * 0.8, 1.6)
		for q: float in [-1.0, 1.0]: draw_circle(foot + Vector2(q * (16 + puff * 14.0), -148), 5 + puff * 15.0, Color("ecc4aa").lerp(Color("e89a8a"), puff * 0.5)) # his cheeks
		var l := lane()
		draw_rect(l, Color("121a20"))
		if not talking:
			var b := Rect2(l.position + Vector2(180, 120), Vector2(200, 40))
			draw_rect(b, Color("22303a"))
			draw_rect(Rect2(b.position, Vector2(200 * air, 40)), UI.GREEN if air > 0.8 else UI.AMBER)
			draw_rect(b, UI.LINE, false, 2)
			middle(b.position + Vector2(100, -18), "BREATHE IN" if air < 0.8 else "ENOUGH. ENOUGH!", 26, UI.TEXT, Kit.bold)
		else:
			var y_of := func(k: float) -> float: return l.end.y - 24 - k * 252.0
			for i in 5: draw_line(Vector2(l.position.x, y_of.call(i / 4.0)), Vector2(l.end.x, y_of.call(i / 4.0)), Color(1, 1, 1, 0.07), 2)
			text(l.position + Vector2(8, 20), "A KETTLE", 15, Color("ff9a7a"))
			text(Vector2(l.position.x + 8, l.end.y - 6), "A TRACTOR", 15, Color("ff9a7a"))
			for i: int in o.words.size() + 1:
				var last: bool = i == o.words.size()
				var x: float = voice().x + i * GAP - off
				if x < l.position.x - 100 or x > l.end.x + 100: continue
				var mid: float = right_at(i)
				var gate := Rect2(x - 7, y_of.call(mid + wide() / 2), 14, wide() * 252.0)
				var c: Color = Color("5a7a88") if i >= how.size() else UI.GREEN if how[i] == 0 else Color("ff6a5a")
				if last:
					middle(Vector2(clampf(x, l.position.x + 110, l.end.x - 110), y_of.call(0.36) + 8), o.name, 26, UI.AMBER, Kit.bold)
					continue
				draw_rect(gate.intersection(l), c)
				if i < how.size(): # how it came out: the higher, the smaller
					var px: int = [24, 15, 34][how[i]]
					middle(Vector2(maxf(x, l.position.x + 60), gate.position.y - 10), o.words[i], px, c, Kit.bold)
				elif x < l.end.x - 40: middle(Vector2(x, gate.position.y - 10), o.words[i], 22, UI.TEXT, Kit.bold)
			for i in 14: # and the line it leaves
				draw_circle(voice() - Vector2(5.0 * i, sin(t * 26.0 + i) * 3.0), 5 - i * 0.3, Color(UI.AMBER, 0.7 - i * 0.045))
			draw_circle(voice(), 13, UI.AMBER)
			draw_circle(voice() - Vector2(3, 3), 4, Color(1, 1, 1, 0.7))
		edges(r)
		draw_rect(r, UI.LINE, false, 2)
		speaks(392)

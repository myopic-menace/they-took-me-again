class_name MurderGames
## The pages of the murder mystery dinner (murder.gd): a footprint in the flour, the pulse machine, and the casebook, where he says who did it.

const BLOOD := Color("ff6a5a")
const PAPER := Color("efe6cf")
const INK := Color("3a2e2a")
const COLS := 5 # a shoe's five across and nine down
const ROWS := 9


static func by(gentle: float, regular: float) -> float: return Settings.by(gentle, regular)


## Is there any shoe there?
static func sole(c: int, r: int) -> bool:
	if r == 0 or r == ROWS - 1: return c in [1, 2, 3]
	return c in [1, 2, 3] if r in [4, 5] else true


class Print extends Mini:
	## Half a footprint, and four shoes. Which one made it?
	var made: Array = [] # each shoe: 45 bits of tread
	var right := 0
	var seen: Array = [] # which bits of the print came out
	var pick := 0
	var left := 20.0
	var wrong := -1.0
	var tries := 2

	func begin() -> void:
		left = MurderGames.by(40.0, 26.0)
		var base: Array = range(MurderGames.COLS * MurderGames.ROWS).map(func(_i: int) -> int: return randi() % 3)
		var close := roundi(MurderGames.by(12.0, 8.0)) # how many bits are different
		right = randi() % 4
		for k in 4:
			var l := base.duplicate()
			if k != right:
				var where: Array = range(l.size()).filter(func(i: int) -> bool: return MurderGames.sole(i % MurderGames.COLS, i / MurderGames.COLS))
				where.shuffle()
				for i: int in where.slice(0, close): l[i] = (l[i] + 1 + randi() % 2) % 3
			made.append(l)
		var some := MurderGames.by(0.72, 0.62)
		seen = range(base.size()).map(func(_i: int) -> bool: return randf() < some)
		for k in 4: # and there's always something to go by
			if k == right: continue
			var diff: Array = range(base.size()).filter(func(i: int) -> bool: return made[k][i] != made[right][i])
			while diff.filter(func(i: int) -> bool: return seen[i]).size() < 3: seen[diff.pick_random()] = true

	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		if ended: return
		left -= dt
		wrong -= dt
		if left <= 0.0:
			Sound.play("bad")
			end(0.0, 0.8)

	func box(k: int) -> Rect2: return Rect2(area.position + Vector2(300 + k * 142, 84), Vector2(132, 330))

	func choose() -> void:
		if pick == right:
			Sound.play("clue")
			end(1.0, 0.8)
			return
		tries -= 1
		wrong = 0.6
		Sound.play("bad")
		if tries <= 0: end(0.0, 0.8)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2 or (e is InputEventKey and e.echo): return
		if e is InputEventMouseMotion:
			for k in 4: if box(k).has_point(mouse_at(e)): pick = k
			return
		if e.is_action_pressed("g_left"): pick = posmod(pick - 1, 4)
		elif e.is_action_pressed("g_right"): pick = (pick + 1) % 4
		elif pressed(e):
			if not (e is InputEventMouseButton) or box(pick).has_point(mouse_at(e)): choose()
		else: return
		get_viewport().set_input_as_handled()

	func shoe(at: Vector2, l: Array, k: float, only: Array, c: Color) -> void:
		for i in l.size():
			var x := i % MurderGames.COLS; var y := i / MurderGames.COLS
			if not MurderGames.sole(x, y) or (not only.is_empty() and not only[i]): continue
			var p := at + Vector2(x - 2, y - 4) * k
			match l[i]:
				0: draw_circle(p, k * 0.3, c)
				1: draw_rect(Rect2(p - Vector2(0.42, 0.16) * k, Vector2(0.84, 0.32) * k), c)
				2: draw_polyline(PackedVector2Array([p + Vector2(-0.38, 0.24) * k, p + Vector2(0, -0.24) * k, p + Vector2(0.38, 0.24) * k]), c, k * 0.2)

	func _draw() -> void:
		frame("A FOOTPRINT, IN THE FLOUR", "Which shoe made it? %s: look. %s: that one. %s" % [Controls.key("move"), Controls.key("use"), "One more go." if tries == 1 else ""])
		var a := area.position
		Solid.table(self, Rect2(a + Vector2(2, 58), Vector2(876, 420)), Color("5e4232"))
		for i in 34: # it went everywhere
			var out := Vector2.from_angle(i * TAU / 34.0) * Vector2(126, 164)
			draw_circle(a + Vector2(149, 249) + out * (0.86 + 0.12 * Looker.speck(i).x), 13 + 10 * Looker.speck(i + 50).x, PAPER.darkened(0.1))
			draw_circle(a + Vector2(149, 249) + out * (1.02 + 0.1 * Looker.speck(i + 90).x), 1.5 + 2.5 * Looker.speck(i + 20).x, PAPER.darkened(0.16))
		Net.Pic._oval(self, a + Vector2(149, 249), Vector2(116, 152), PAPER.darkened(0.06))
		for i in 60: draw_circle(a + Vector2(149, 249) + Vector2.from_angle(Looker.speck(i).x * TAU) * Vector2(112, 148) * sqrt(Looker.speck(i + 70).x), 2 + 4 * Looker.speck(i + 9).x, PAPER)
		shoe(a + Vector2(149, 249), made[right], 33.0, seen, Color("6a5a4a"))
		for k in 4:
			var r := box(k)
			draw_rect(r, Color("2a2226")); draw_rect(r, (MurderGames.BLOOD if wrong > 0.0 else UI.AMBER) if k == pick else Color(1, 1, 1, 0.16), false, 4 if k == pick else 2)
			shoe(r.get_center(), made[k], 24.0, [], UI.GREEN if ended and k == right else Color("e0d0b8"))
		bar(a + Vector2(24, 440), 830, clampf(left / MurderGames.by(40.0, 26.0), 0.0, 1.0), MurderGames.BLOOD if left < 6.0 else UI.AMBER)


class Pulse extends Mini:
	## Somebody says where they were, with their thumb in a machine. Two bumps together's a real one. One's only a hiccup.
	## o: who, words. Press on the real ones, and leave the hiccups be.
	var beats: Array = [] # [when, real, how it went: 0 not yet, 1 right, -1 wrong]
	var speed := 1.0
	var flash := 0.0
	var good := false

	func begin() -> void:
		var gap := MurderGames.by(1.25, 0.95)
		var at := 2.2
		var l: Array = [true, true, true, true, true, false, false, false, false]
		l.shuffle()
		for real: bool in l:
			beats.append([at, real, 0])
			at += gap * randf_range(0.8, 1.35)

	func auto() -> void: end(1.0)
	func room() -> float: return MurderGames.by(0.26, 0.15)
	func now() -> float: return t

	func step(dt: float) -> void:
		if ended: return
		flash -= dt
		for b: Array in beats:
			if b[2] == 0 and t > b[0] + room():
				b[2] = -1 if b[1] else 1
				if b[1]:
					flash = 0.4
					good = false
		if t > beats[-1][0] + 0.9:
			var n := beats.filter(func(b: Array) -> bool: return b[2] == 1).size()
			Sound.play("clue" if n >= 7 else "bad")
			end(1.0 if n >= 7 else 0.0, 0.9)

	func _input(e: InputEvent) -> void:
		if ended or not pressed(e) or (e is InputEventKey and e.echo): return
		get_viewport().set_input_as_handled()
		var l := beats.filter(func(b: Array) -> bool: return b[2] == 0 and absf(b[0] - t) <= room())
		if l.is_empty(): return
		good = l[0][1]
		l[0][2] = 1 if good else -1
		flash = 0.4
		Sound.play("beep" if good else "bad", -6.0)

	func wave(z: float) -> float: # how high the line is, z seconds from the needle
		var y := sin((t + z) * 9.0) * 3.0
		for b: Array in beats:
			var d: float = t + z - b[0]
			if absf(d) > 0.4: continue
			if b[1]: y += 92.0 * exp(-pow((d + 0.09) / 0.045, 2.0)) + 70.0 * exp(-pow((d - 0.09) / 0.045, 2.0))
			else: y += 84.0 * exp(-pow(d / 0.055, 2.0))
		return y

	func _draw() -> void:
		frame("THE MACHINE", "%s on the DOUBLE bumps, on the line. Leave the single ones." % Controls.key("use"))
		var a := area.position
		Solid.table(self, Rect2(a + Vector2(2, 58), Vector2(876, 424)), Color("34504a"), 0, Color("5a7a70"), 13.0)
		for k in 2: Solid.piece(self, "roll", a + Vector2(440, 204 + k * 212), Vector2(420, 9), func(c: Solid) -> void: c.draw_line(Vector2(-412, 0), Vector2(412, 0), Color("a8b0b4"), 11.0))
		var p := Rect2(a + Vector2(24, 210), Vector2(832, 200))
		draw_rect(p, PAPER)
		for i in 17: draw_line(p.position + Vector2(fposmod(i * 52.0 - t * 208.0, 832.0), 0), p.position + Vector2(fposmod(i * 52.0 - t * 208.0, 832.0), 200), Color("d8c8a8"), 1)
		for i in 5: draw_line(p.position + Vector2(0, i * 40 + 20), p.position + Vector2(832, i * 40 + 20), Color("d8c8a8"), 1)
		var nx := p.position.x + 250.0
		var w := room() * 208.0
		draw_rect(Rect2(nx - w, p.position.y, w * 2, 200), Color(0.4, 0.8, 0.5, 0.28) if flash <= 0.0 else Color(0.3, 0.9, 0.4, 0.55) if good else Color(0.95, 0.3, 0.25, 0.5))
		draw_line(Vector2(nx, p.position.y - 14), Vector2(nx, p.end.y), MurderGames.BLOOD, 3)
		var line := PackedVector2Array()
		for i in 417: line.append(Vector2(p.position.x + i * 2, p.position.y + 150 - wave((i * 2 - 250.0) / 208.0)))
		draw_polyline(line, INK, 3)
		var say: PackedStringArray = String(o.get("words", "I was in the library. By myself.")).split(" ")
		var n := clampi(int((t - 0.6) / maxf(beats[-1][0] - 0.6, 1.0) * (say.size() + 1)), 0, say.size())
		text(a + Vector2(40, 110), String(o.get("who", "Somebody")), 24, UI.AMBER, Kit.bold)
		text(a + Vector2(40, 152), " ".join(say.slice(0, n)), 27, UI.TEXT, Kit.hand)
		for i in beats.size(): draw_circle(a + Vector2(560 + i * 34, 104), 11, [Color(1, 1, 1, 0.15), UI.GREEN, MurderGames.BLOOD][beats[i][2]])
		middle(a + Vector2(440, 452), ("THAT'S A READING" if beats.filter(func(b: Array) -> bool: return b[2] == 1).size() >= 7 else "IT'S JUST A DRAWING OF SOME HILLS") if ended else "Seven out of nine'll do it", 23, UI.DIM if not ended else UI.AMBER, Kit.hand)


class Casebook extends Mini:
	## Everything he's found out, and at the bottom, who did it. o: clues ([[what, what it says], ...]), rows ([who, looks, where, why, how well they fit]),
	## who, with, why (lists to pick from), help (the colours are on), last (no more time), best (for the robot: [who, with, why]).
	var at := 0
	var picks := [0, 0, 0]
	var said := false # he's made up his mind

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func begin() -> void:
		if o.has("picks"): picks = o.picks.duplicate()

	func auto() -> void:
		if o.has("best"): picks = o.best.duplicate()
		said = true
		end(1.0)

	func cell(i: int) -> Rect2:
		return Rect2(area.position + Vector2(20 + i * 218, 394), Vector2(208, 76)) if i < 3 else Rect2(area.position + Vector2(674, 394 + (i - 3) * 40), Vector2(186, 36))

	func many() -> int: return 4 if o.get("last", false) else 5
	func list(i: int) -> Array: return [o.who, o.with, o.why][i]

	func turn(i: int, by_: int) -> void:
		picks[i] = posmod(picks[i] + by_, list(i).size())
		Sound.play("tick")

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3 and not e.is_action("g_back") or (e is InputEventKey and e.echo): return
		if e is InputEventMouseMotion:
			for i in many(): if cell(i).has_point(mouse_at(e)): at = i
			return
		if e.is_action_pressed("g_left"): at = maxi(at - 1, 0)
		elif e.is_action_pressed("g_right"): at = mini(at + 1, many() - 1)
		elif e.is_action_pressed("g_up"):
			if at < 3: turn(at, -1)
			else: at = 3
		elif e.is_action_pressed("g_down"):
			if at < 3: turn(at, 1)
			else: at = many() - 1
		elif pressed(e):
			if e is InputEventMouseButton and not cell(at).has_point(mouse_at(e)): return
			if at < 3: turn(at, 1)
			else:
				said = at == 3
				Sound.play("stamp" if said else "paper")
				end(1.0)
		elif e.is_action_pressed("g_back"): # another look, or once the time's up, a moment to think
			Sound.play("paper")
			end(1.0)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("THE CASEBOOK", "Say who, with what, and why. %s: change it. %s: pick.%s" % [Controls.key("move"), Controls.key("use"), ("  %s for another look" if many() == 5 else "  %s to think a moment") % Controls.key("back")])
		var a := area.position
		draw_rect(Rect2(a + Vector2(2, 54), Vector2(876, 336)), PAPER)
		for i in o.clues.size():
			var r := Rect2(a + Vector2(20 + i * 212, 62), Vector2(204, 52))
			draw_rect(r, Color("dccfae"))
			text(r.position + Vector2(10, 19), o.clues[i][0], fit(Kit.bold, o.clues[i][0], 14, 188), Color("8a3a32"), Kit.bold)
			text(r.position + Vector2(10, 43), o.clues[i][1], fit(Kit.hand, o.clues[i][1], 21, 188), INK, Kit.hand)
		for i in 4: text(a + Vector2([24, 176, 408, 612][i], 136), ["WHO", "WHAT I'VE NOTICED", "WHERE THEY SAY THEY WERE", "WHY THEY'D DO IT"][i], 13, Color("8a3a32"), Kit.bold)
		for i in o.rows.size():
			var q: Array = o.rows[i]
			var y: float = 144.0 + i * 41
			if i % 2 == 0: draw_rect(Rect2(a + Vector2(12, y), Vector2(856, 41)), Color(0, 0, 0, 0.05))
			var fit: int = q[4] if o.get("help", false) else 0 # 1 fits so far, -1 can't be
			text(a + Vector2(24, y + 28), q[0], 21, [INK, Color("1a6a3a"), Color("85766a")][fit], Kit.bold)
			for j in 3: text(a + Vector2([176, 408, 612][j], y + 28), q[j + 1], fit(Kit.hand, q[j + 1], 18, [224, 196, 250][j]), INK if fit >= 0 else Color("85766a"), Kit.hand)
			if fit < 0: draw_line(a + Vector2(22, y + 21), a + Vector2(164, y + 21), Color("a8988a"), 2)
		for i in 3:
			var r := cell(i)
			draw_rect(r, Color("2a2226")); draw_rect(r, UI.AMBER if at == i else UI.LINE, false, 4 if at == i else 1)
			text(r.position + Vector2(10, 20), ["IT WAS", "WITH", "BECAUSE OF"][i], 14, UI.DIM, Kit.bold)
			middle(r.get_center() + Vector2(0, 18), list(i)[picks[i]], 21, UI.AMBER if at == i else UI.TEXT, Kit.hand)
			if at == i: draw_colored_polygon(PackedVector2Array([r.position + Vector2(180, 20), r.position + Vector2(196, 20), r.position + Vector2(188, 10)]), UI.AMBER); draw_colored_polygon(PackedVector2Array([r.position + Vector2(180, 60), r.position + Vector2(196, 60), r.position + Vector2(188, 70)]), UI.AMBER)
		for i in range(3, many()):
			var r := cell(i)
			draw_rect(r, Color("8a3a32") if i == 3 else Color("3a4a44")); draw_rect(r, UI.AMBER if at == i else UI.LINE, false, 4 if at == i else 1)
			middle(r.get_center() + Vector2(0, 7), ["J'ACCUSE!", "I need another look"][i - 3], 19, Color.WHITE, Kit.bold)

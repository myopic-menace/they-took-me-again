class_name Mini2
## More small games: mowing, stacking, catching and matching lids.


# ================================================================ the lawn
class Mow extends Mini:
	## Drive over all the grass before the soda gets warm. Gnomes do not like being hit.
	const W := 15
	const H := 8
	var cut := {}
	var gnomes: Array = []
	var pos := Vector2(0.5, 0.5)
	var dir := Vector2.RIGHT
	var left := 50.0
	var said := ""
	var said_t := 0.0
	var safe := 0.0
	var hits := 0

	func begin() -> void:
		left = 65.0 if Settings.easy else 50.0
		while gnomes.size() < 5:
			var c := Vector2i(randi_range(2, W - 2), randi_range(1, H - 2))
			var near := false
			for g: Vector2i in gnomes:
				if (g - c).length() < 2.5: near = true
			if not near: gnomes.append(c)

	func total() -> int:
		return W * H - gnomes.size()

	func step(dt: float) -> void:
		if ended:
			return
		left -= dt
		said_t -= dt
		safe -= dt
		var s := Controls.stick()
		if s.length() > 0.25:
			dir = dir.lerp(s.normalized(), 1.0 - exp(-dt * 12.0)).normalized()
			pos += dir * dt * 6.4
		pos = pos.clamp(Vector2(0.4, 0.4), Vector2(W - 0.4, H - 0.4))
		for g: Vector2i in gnomes:
			var d := pos - (Vector2(g) + Vector2(0.5, 0.5))
			if d.length() < 0.78:
				pos += d.normalized() * (0.8 - d.length()) + d.normalized() * 0.1
				if safe <= 0.0:
					safe = 1.0
					hits += 1
					left -= 3.0
					said = ["Sorry, Klaus.", "He was like that when I found him.", "Gnome down. GNOME DOWN."][hits % 3]
					said_t = 1.6
					Sound.play("bonk")
		for y in range(floori(pos.y - 0.6), floori(pos.y + 0.6) + 1):
			for x in range(floori(pos.x - 0.6), floori(pos.x + 0.6) + 1):
				var c := Vector2i(x, y)
				if c.x >= 0 and c.y >= 0 and c.x < W and c.y < H and c not in gnomes and not cut.has(c) and (Vector2(c) + Vector2(0.5, 0.5)).distance_to(pos) < 0.95:
					cut[c] = true
		if cut.size() >= total() or left <= 0.0:
			Sound.play("win" if left > 0.0 else "bonk")
			end(float(cut.size()) / total(), 0.9)

	func _draw() -> void:
		frame("MOW THE LAWN", "%s drives. Cut it all. Mind the gnomes." % Controls.key("move"))
		var k := 52.0
		var o_ := area.position + Vector2(50, 62)
		for y in H:
			for x in W:
				var c := Vector2i(x, y)
				var r := Rect2(o_ + Vector2(c) * k, Vector2(k, k))
				var short := cut.has(c)
				draw_rect(r, (Color("7fb04f") if (x + y) % 2 else Color("77a849")) if short else Color("3f6a2e"))
				if not short:
					for i in 5:
						var a := r.position + Vector2(6 + i * 10, 44 - (i * 7 + x) % 9)
						draw_line(a, a + Vector2(3 - (i % 3) * 3, -16), Color("6a9a40"), 3)
		for g: Vector2i in gnomes:
			var p := o_ + (Vector2(g) + Vector2(0.5, 0.5)) * k
			draw_circle(p + Vector2(0, 8), 15, Color("3a6aa6"))
			draw_circle(p + Vector2(0, -2), 11, Color("e8c4a8"))
			draw_circle(p + Vector2(0, 6), 9, Color("f0ece0"))
			draw_colored_polygon(PackedVector2Array([p + Vector2(-12, -8), p + Vector2(12, -8), p + Vector2(2, -34)]), Color("c83a32"))
		draw_set_transform(o_ + pos * k, dir.angle())
		draw_rect(Rect2(-26, -20, 46, 40), Color("c8382e"))
		draw_rect(Rect2(-14, -12, 22, 24), Color("3a3e42"))
		draw_line(Vector2(-26, -12), Vector2(-54, -12), Color("9aa0a4"), 5)
		draw_line(Vector2(-26, 12), Vector2(-54, 12), Color("9aa0a4"), 5)
		draw_circle(Vector2(-60, 0), 17, Color("2b2a30"))
		draw_circle(Vector2(-58, 0), 11, Color("33313a"))
		draw_set_transform(Vector2.ZERO)
		text(area.position + Vector2(650, 40), "%d%%   %d s" % [roundi(100.0 * cut.size() / total()), maxi(0, ceili(left))], 28, UI.AMBER, Kit.bold)
		if said_t > 0.0:
			middle(o_ + pos * k + Vector2(0, -44), said, 26, UI.TEXT, Kit.bold)


# ================================================================ a tower
class Stack extends Mini:
	## Each layer slides across. Press to drop it. What hangs over falls off.
	var layers: Array = [] # [left, width]
	var x := 0.0
	var way := 1.0
	var wide := 300.0
	var fell: Array = [] # [rect, speed]
	var need := 8
	var wobble := 0.0
	var said := ""

	func begin() -> void:
		need = o.get("layers", 8)
		wide = 340.0 if Settings.easy else 300.0
		layers = [[440.0 - wide / 2, wide]]
		x = 60.0

	func top() -> Array:
		return layers[layers.size() - 1]

	func step(dt: float) -> void:
		wobble = maxf(0.0, wobble - dt)
		for f: Array in fell:
			f[1] += dt * 1400.0
			f[0].position.y += f[1] * dt
		if ended:
			return
		x += way * dt * (300.0 + layers.size() * 34.0) * (0.75 if Settings.easy else 1.0)
		var w: float = top()[1]
		if x < 30.0: way = 1.0
		if x + w > 850.0: way = -1.0

	func _input(e: InputEvent) -> void:
		if ended or not pressed(e):
			return
		get_viewport().set_input_as_handled()
		var t_: Array = top()
		var a := maxf(x, t_[0])
		var b := minf(x + t_[1], t_[0] + t_[1])
		var y := level(layers.size())
		if b - a < 14.0:
			fell.append([Rect2(x, y, t_[1], 36), 0.0])
			said = o.get("no", "TIMBER.")
			Sound.play("bonk")
			end(float(layers.size() - 1) / need, 1.1)
			return
		if absf(x - t_[0]) < 9.0: # near enough is perfect
			a = t_[0]
			b = t_[0] + t_[1]
			said = o.get("yes", "PERFECT.")
			Sound.play("win")
		else:
			said = ""
			Sound.play("thud", -6.0)
			if x < a: fell.append([Rect2(x, y, a - x, 36), 0.0])
			if x + t_[1] > b: fell.append([Rect2(b, y, x + t_[1] - b, 36), 0.0])
		layers.append([a, b - a])
		wobble = 0.25
		x = 30.0 if way > 0 else 850.0 - (b - a)
		if layers.size() > need:
			Sound.play("win")
			said = o.get("done", "STRUCTURAL.")
			end(1.0, 1.2)

	func level(n: int) -> float:
		return 412.0 - n * 38.0

	func _draw() -> void:
		frame(o.get("title", "STACK"), "%s drops it. %d to go." % [Controls.key("use"), maxi(0, need + 1 - layers.size())])
		var at := area.position
		draw_rect(Rect2(at + Vector2(30, 450), Vector2(820, 10)), Color("5a4634"))
		for i in layers.size():
			piece(Rect2(at + Vector2(layers[i][0] + sin(i + t * 9.0) * wobble * 8.0, level(i)), Vector2(layers[i][1], 36)), i)
		if not ended:
			piece(Rect2(at + Vector2(x, level(layers.size())), Vector2(top()[1], 36)), layers.size())
		for f: Array in fell:
			if f[0].position.y < 440:
				piece(Rect2(at + f[0].position, f[0].size), 3)
		if said != "":
			middle(at + Vector2(440, 104), said, 34, UI.AMBER, Kit.title)

	func piece(r: Rect2, i: int) -> void:
		if o.get("of", "") == "lids":
			draw_rect(r, [Color("7ab0c8"), Color("c88a9a"), Color("8ac09a"), Color("d8c070")][i % 4])
			draw_rect(Rect2(r.position, Vector2(r.size.x, 9)), Color(1, 1, 1, 0.35))
			return
		draw_rect(r, Color("c8883a") if i % 2 else Color("d09448"))
		var n := int(r.size.x / 26.0)
		for j in n:
			draw_circle(r.position + Vector2(13 + j * 26, 10 + (j * 7 + i * 5) % 18), 5, Color("e8b468"))
			draw_circle(r.position + Vector2(20 + j * 26, 26 - (j * 5 + i) % 14), 3.5, Color("a86c28"))
		draw_rect(r, Color("8a5420"), false, 3)


# ================================================================ the fryer
class Catch extends Mini:
	## Catch the tenders. Do not catch the vegetables.
	var bits: Array = [] # [x, y, speed, kind, turn]
	var x := 440.0
	var got := 0
	var greens := 0
	var left := 28.0
	var next := 0.2
	var said := ""
	var said_t := 0.0

	func step(dt: float) -> void:
		if ended:
			return
		left -= dt
		said_t -= dt
		next -= dt
		x = clampf(x + Controls.stick().x * dt * 760.0, 80.0, 800.0)
		if next <= 0.0 and left > 2.0:
			next = randf_range(0.32, 0.62)
			bits.append([randf_range(70, 810), 60.0, randf_range(170, 270) * (0.8 if Settings.easy else 1.0), 0 if randf() < 0.72 else 1, randf() * 6.0])
		for b: Array in bits.duplicate():
			b[1] += b[2] * dt
			b[4] += dt * 2.0
			if b[1] > 388.0 and b[1] < 420.0 and absf(b[0] - x) < 68.0:
				bits.erase(b)
				if b[3] == 0:
					got += 1
					Sound.play("item", -8.0)
				else:
					greens += 1
					got = maxi(0, got - 2)
					said = ["BROCCOLI. GET IT OFF.", "That's a VEGETABLE.", "Who's THROWING these?"][greens % 3]
					said_t = 1.3
					Sound.play("bonk")
			elif b[1] > 470.0:
				bits.erase(b)
		if left <= 0.0:
			Sound.play("win")
			end(clampf(got / float(o.get("need", 18)), 0.0, 1.0), 0.8)

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseMotion:
			x = clampf(e.position.x - area.position.x, 80.0, 800.0)

	func _draw() -> void:
		frame("THE FRYER", "%s moves the basket. Tenders only." % Controls.key("move"))
		var at := area.position
		draw_rect(Rect2(at + Vector2(20, 56), Vector2(840, 420)), Color("241c18"))
		for b: Array in bits:
			draw_set_transform(at + Vector2(b[0], b[1]), b[4])
			if b[3] == 0:
				draw_rect(Rect2(-24, -11, 48, 22), Color("c8883a"))
				draw_circle(Vector2(-24, 0), 11, Color("c8883a"))
				draw_circle(Vector2(24, 0), 11, Color("d09448"))
				for i in 4:
					draw_circle(Vector2(-18 + i * 12, -3 + (i % 2) * 7), 4, Color("e8b468"))
			else:
				draw_rect(Rect2(-6, 0, 12, 24), Color("8ab85a"))
				for i in 5:
					draw_circle(Vector2(-16 + i * 8, -6 - (i % 2) * 8), 12, Color("3f7a34"))
			draw_set_transform(Vector2.ZERO)
		var p := at + Vector2(x, 412)
		draw_colored_polygon(PackedVector2Array([p + Vector2(-72, -14), p + Vector2(72, -14), p + Vector2(54, 44), p + Vector2(-54, 44)]), Color("a83a32"))
		for i in 6:
			draw_line(p + Vector2(-60 + i * 24, -14), p + Vector2(-46 + i * 18.4, 44), Color("efe8d2"), 5)
		draw_rect(Rect2(p + Vector2(-78, -20), Vector2(156, 10)), Color("c84a40"))
		text(at + Vector2(630, 40), "%d tenders   %d s" % [got, maxi(0, ceili(left))], 28, UI.AMBER, Kit.bold)
		if said_t > 0.0:
			middle(p + Vector2(0, -60), said, 28, UI.TEXT, Kit.bold)


# ================================================================ the lids
class Pairs extends Mini:
	## Two of everything, face down. Mom has a ledger.
	const N := 12
	const THINGS := ["Meatloaf", "Tuna bake", "Buttons", "Soup (1994)", "Secret soup", "Goo?"]
	const TINTS := ["c86a5a", "d8c070", "7ab0c8", "8ac09a", "b88ac8", "8affc8"]
	var deck: Array = []
	var up: Array = []
	var gone := {}
	var at_ := 0
	var wait := 0.0
	var turns := 0

	func begin() -> void:
		for i in N:
			deck.append(i / 2)
		deck.shuffle()

	func thing(i: int) -> String:
		return o.get("things", THINGS)[deck[i]]

	func spot(i: int) -> Rect2:
		return Rect2(area.position + Vector2(60 + (i % 4) * 194, 66 + (i / 4) * 128), Vector2(178, 114))

	func _input(e: InputEvent) -> void:
		if ended or wait > 0.0:
			return
		if e.is_action_pressed("g_right"): at_ = (at_ + 1) % N
		elif e.is_action_pressed("g_left"): at_ = (at_ + N - 1) % N
		elif e.is_action_pressed("g_down"): at_ = (at_ + 4) % N
		elif e.is_action_pressed("g_up"): at_ = (at_ + N - 4) % N
		elif e is InputEventMouseMotion:
			for i in N:
				if spot(i).has_point(e.position): at_ = i
		elif pressed(e):
			get_viewport().set_input_as_handled()
			if gone.has(at_) or at_ in up:
				return
			up.append(at_)
			Sound.play("tick")
			if up.size() == 2:
				turns += 1
				wait = 0.75

	func step(dt: float) -> void:
		if wait <= 0.0:
			return
		wait -= dt
		if wait > 0.0:
			return
		if deck[up[0]] == deck[up[1]]:
			gone[up[0]] = true
			gone[up[1]] = true
			Sound.play("clue")
		else:
			Sound.play("bonk", -10.0)
		up.clear()
		if gone.size() == N:
			Sound.play("win")
			end(1.0 if turns <= 11 else 0.6, 0.7)

	func _draw() -> void:
		frame(o.get("title", "MATCH THE LIDS"), o.get("hint", "%s lifts a lid. Find the two that belong together. Tries: %d") % [Controls.key("use"), turns])
		for i in N:
			var r := spot(i)
			var on: bool = i in up or gone.has(i)
			draw_rect(Rect2(r.position + Vector2(5, 7), r.size), Color(0, 0, 0, 0.4))
			draw_rect(r, Color(o.get("tints", TINTS)[deck[i]]).darkened(0.35 if gone.has(i) else 0.0) if on else Color("9ab4bc"))
			draw_rect(r.grow(-10), Color(1, 1, 1, 0.14))
			if on:
				middle(r.get_center() + Vector2(0, 9), thing(i), 27, Color("1c1814"), Kit.bold)
			else:
				middle(r.get_center() + Vector2(0, 9), o.get("back", "B. PLUNKETT"), 22, Color("3a4a52"), Kit.hand)
			if i == at_:
				draw_rect(r.grow(3), UI.GREEN, false, 5)


# ================================================================ the pump
class Gauge extends Mini:
	## Hold to pump. Stop on exactly nineteen dollars and eighty nine cents. Nobody ever has.
	const GOAL := 19.89
	var cash := 0.0
	var rate := 0.0
	var on := false
	var goes := 0
	var said := ""
	var pause := 0.0

	func step(dt: float) -> void:
		if ended:
			return
		if pause > 0.0:
			pause -= dt
			if pause <= 0.0:
				if absf(cash - GOAL) < 0.005 or goes >= 3:
					end(1.0 if absf(cash - GOAL) < 0.005 else 0.5)
				cash = 0.0
				said = ""
			return
		var was := on
		on = Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		if t < 0.5:
			on = false
		rate = move_toward(rate, (6.5 if cash < 15.0 else 2.4) * (0.7 if Settings.easy else 1.0) if on else 0.0, dt * 14.0)
		cash += rate * dt
		if on and int(cash * 2.0) != int((cash - rate * dt) * 2.0):
			Sound.play("tick", -12.0)
		if was and not on and cash > 14.0:
			judge()
		if cash > GOAL + 1.6:
			judge()

	func judge() -> void:
		goes += 1
		rate = 0.0
		var off := cash - GOAL
		if absf(off) < (0.4 if Settings.easy else 0.24):
			cash = GOAL
			said = "NINETEEN EIGHTY NINE. I'M A GOD."
			Sound.play("win")
		elif goes >= 3:
			said = "CLOSE ENOUGH. PUT IT ON BARB'S TAB."
			Sound.play("thud")
		else:
			said = "IT ALWAYS GOES OVER." if off > 0.0 else "UNDER. NOBODY'S EVER GONE UNDER."
			Sound.play("bonk")
		pause = 1.8

	func _draw() -> void:
		frame("SWAMP GAS, UNLEADED", "Hold %s to pump. Let go at $19.89." % Controls.key("use"))
		var at := area.position
		draw_rect(Rect2(at + Vector2(200, 90), Vector2(480, 170)), Color("0a120c"))
		draw_rect(Rect2(at + Vector2(200, 90), Vector2(480, 170)), Color("5a6a5a"), false, 6)
		middle(at + Vector2(440, 212), "$%05.2f" % cash, 104, Color("8affa8") if absf(cash - GOAL) < 0.005 else Color("ffd86a"), Kit.pc)
		middle(at + Vector2(440, 300), "%.2f gallons. Smell: %s" % [cash * 0.31, "faint" if cash < 7.0 else ("eggy" if cash < 14.0 else "ALIBI")], 24, UI.DIM)
		var r := Rect2(at + Vector2(140, 340), Vector2(600, 30))
		draw_rect(r, Color("0a0c0d"))
		draw_rect(Rect2(r.position, Vector2(600.0 * minf(cash / 22.0, 1.0), 30)), Color("8ab84a"))
		var w := 600.0 * (0.8 if Settings.easy else 0.48) / 22.0
		draw_rect(Rect2(r.position + Vector2(600.0 * GOAL / 22.0 - w / 2, -8), Vector2(w, 46)), Color(0.55, 1.0, 0.7, 0.75))
		draw_rect(r, UI.LINE, false, 2)
		text(at + Vector2(140, 420), "Goes left: %d" % maxi(0, 3 - goes), 24, UI.DIM)
		if said != "":
			middle(at + Vector2(440, 462), said, 32, UI.AMBER, Kit.title)

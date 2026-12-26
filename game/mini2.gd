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
	var hid := {} # what's in the long grass, till it's cut
	const HID := ["A GOLF BALL! +2 s", "A TENDER! +2 s", "MY OTHER SHOE! +2 s", "A KEY! TO WHAT? +2 s", "A COASTER! +2 s"]

	func matters() -> int: return 2

	func begin() -> void:
		left = Settings.by(65.0, 50.0) - float(o.get("less", 0.0))
		_place()

	func _place() -> void:
		gnomes = []
		var tries := 0
		while gnomes.size() < int(o.get("gnomes", 5)) and tries < 400:
			tries += 1
			var c := Vector2i(randi_range(2, W - 2), randi_range(1, H - 2))
			var near := false
			for g: Vector2i in gnomes:
				if (g - c).length() < 2.5: near = true
			if (Vector2(c) + Vector2(0.5, 0.5)).distance_to(pos) < 2.0: near = true
			if not near: gnomes.append(c)
		while hid.size() < 3:
			var c := Vector2i(randi_range(3, W - 1), randi_range(0, H - 1))
			if c not in gnomes: hid[c] = true

	func total() -> int:
		return W * H - gnomes.size()

	func helped() -> void: left += 20.0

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
					if hid.erase(c):
						left += 2.0
						said_t = 0.0
						Sound.play("item", -6.0)
						poof(area.position + Vector2(50, 62) + (Vector2(c) + Vector2(0.5, 0.5)) * 52.0, Fresh.of(HID), UI.AMBER, 10, "star")
		if cut.size() >= total() or left <= 0.0:
			Sound.play("win" if left > 0.0 or cut.size() > total() * 0.9 else "bonk")
			end(float(cut.size()) / total(), 0.9)

	const K := 52.0 # dots to a square
	var yard: Scenery
	var long := {} # Vector2i: the grass that's still up, or the snow
	var him: Person
	var pushed: Node3D

	func _yard() -> void:
		var snow: bool = o.get("snow", false)
		yard = Scenery.new(self, Vector2(W, H) * K, 0, {"per": K, "tilt": 60.0})
		for y in H:
			for x in W:
				var c := Vector2i(x, y)
				var at := yard.floor_at((x + 0.5) * K, (y + 0.5) * K)
				yard.m.box(at, Vector3(1, 0.06, 1.16), [Color("6aa850"), Color("7cba5c")][(x + y) % 2] if not snow else [Color("758763"), Color("7d8f6a")][(x + y) % 2], 6, 0.02)
				if c in gnomes:
					yard.put(Kit.prop("gnome", {"c": ["c83a3a", "3a6ac8", "e8b030"][(x + y) % 3]}), at + Vector3(0, 0.03, 0.12), 0.0, 1.35)
				elif snow:
					var b := Kit.Mesher.new().box(Vector3(0, 0.12, 0), Vector3(1, 0.2, 1.16), Color("dfe8f2"))
					for i in 3: b.ball(Vector3(-0.3 + i * 0.3, 0.2, sin(i * 4.0 + x * 7 + y * 3) * 0.36), Vector3(0.24, 0.09, 0.22), Color("eaf1f8"))
					long[c] = yard.put(Kit.show(b.done()), at)
				else:
					long[c] = yard.put(Kit.prop("od_grass", {"n": (x * 3 + y * 5) % 4}), at + Vector3(0, 0.02, 0))
					long[c].scale.z = 1.16
		for n: Node3D in long.values(): # there's a lot of it, and nobody misses its shadow
			for q: Node in [n] + n.find_children("*", "GeometryInstance3D", true, false):
				if q is GeometryInstance3D: (q as GeometryInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		if snow:
			pushed = Kit.show(Kit.Mesher.new().box(Vector3(0, 0.22, 0.1), Vector3(0.86, 0.42, 0.06), Color("c8382e")).bar(Vector3(0, 0.3, 0.06), Vector3(0, 0.98, -0.66), 0.03, Color("a87c50"), 1).soft(Vector3(0, 0.2, 0.3), Vector3(0.8, 0.34, 0.4), 0.14, Color("f4f8fc")).done())
			yard.put(pushed, Vector3.ZERO)
		else: pushed = yard.put(Kit.prop("mower", {"c": "c8382e"}), Vector3.ZERO)
		him = Person.make("Norb", Game.norb_look())
		him.pose = "hold"
		yard.put(him, Vector3.ZERO)

	func _set_out() -> void:
		for c: Vector2i in long: long[c].visible = not cut.has(c)
		var at := yard.floor_at(pos.x * K, pos.y * K) + Vector3(0, Scenery.HIGH + 0.03, 0)
		var on := Vector3(dir.x, 0, dir.y).normalized()
		pushed.position = at
		pushed.rotation.y = atan2(on.x, on.z)
		him.position = at - on * 0.8
		him.rotation.y = pushed.rotation.y
		him.speed = 3.0 if not ended and Controls.stick().length() > 0.25 else 0.0
		yard.again()

	func _draw() -> void:
		var snow: bool = o.get("snow", false) # then it's a shovel, and it all comes off in one go
		frame(o.get("title", "MOW THE LAWN"), ("%s pushes. Shift it all. Watch the gnomes." if snow else "%s drives. Cut it all. Watch the gnomes.") % Controls.key("move"))
		var k := K
		if yard == null: _yard()
		_set_out()
		var o_ := area.position + Vector2(50, 62)
		yard.show(self, o_)
		for y in H:
			for x in W:
				var c := Vector2i(x, y)
				if c in gnomes: continue
				var r := Rect2(o_ + Vector2(c) * k, Vector2(k, k))
				var short := cut.has(c)
				if not short and cut.size() > total() * 0.85: draw_rect(r, Color(1.0, 0.9, 0.4, 0.22 + 0.16 * sin(t * 6.0))) # where the last of it is
				if not short:
					if hid.has(c) and fmod(t + x * 0.37, 2.2) < 0.3: draw_circle(r.position + Vector2(34, 16), 4, Color(0.9, 0.62, 0.2) if snow else Color(1, 1, 0.85))
		text(area.position + Vector2(650, 40), "%d%%   %d s" % [roundi(100.0 * cut.size() / total()), maxi(0, ceili(left))], 28, UI.AMBER, Kit.bold)
		if said_t > 0.0:
			var half := Kit.bold.get_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, -1, 26).x / 2 + 14
			var by := o_ + pos * k + Vector2(0, -44 if pos.y > 0.7 else 58) # not over the title, or off the side
			by.x = clampf(by.x, area.position.x + half, area.end.x - half)
			draw_rect(Rect2(by.x - half, by.y - 27, half * 2, 38), Color(0, 0, 0, 0.7))
			middle(by, said, 26, UI.TEXT, Kit.bold)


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
	var running := 0 # how many perfect ones running
	var by: Looker = null # who's watching, on the left: then it all goes on to the right of them
	var from := 30.0
	var tall := 38.0

	func matters() -> int: return 2

	func begin() -> void:
		need = o.get("layers", 8)
		wide = Settings.by(340.0, 300.0)
		if o.has("by"):
			by = Looker.new(o.by)
			from = 206.0
		if need > 8: tall = 34.0
		layers = [[(from + 850.0) / 2 - wide / 2, wide]]
		x = from + 30.0

	func top() -> Array:
		return layers[layers.size() - 1]

	func step(dt: float) -> void:
		wobble = maxf(0.0, wobble - dt)
		if by: by.step(dt)
		for f: Array in fell:
			f[1] += dt * 1400.0
			f[0].position.y += f[1] * dt
		if ended:
			return
		x += way * dt * (300.0 + layers.size() * 34.0) * Settings.by(0.75, 1.0) * float(o.get("fast", 1.0))
		var w: float = top()[1]
		if x < from: way = 1.0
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
			if by: by.say("fall")
			Sound.play("bonk")
			end(float(layers.size() - 1) / need, 1.1)
			return
		if absf(x - t_[0]) < (18.0 if special(layers.size()) else 9.0): # near enough is perfect
			a = t_[0]
			b = t_[0] + t_[1]
			said = o.get("yes", "PERFECT.")
			if by: by.say("good")
			running += 1
			Sound.play("win", 0.0, 1.0 + minf(running - 1, 6) * 0.08)
			if running > 1 and t_[1] < layers[0][1]: # two running, and it gets a bit of its width back
				var more := minf(14.0 + running * 6.0, layers[0][1] - t_[1])
				a = maxf(from, a - more / 2)
				b = minf(850.0, a + t_[1] + more)
			poof(area.position + Vector2(minf(b + 60.0, 800.0), y + 40.0), "%d IN A ROW" % running if running > 1 else "", UI.AMBER if running > 1 else UI.GREEN, 8 + running * 4, "star" if running > 1 else "dot")
		else:
			running = 0
			said = ""
			if by: by.say("ok")
			Sound.play("thud", -6.0)
			if x < a: fell.append([Rect2(x, y, a - x, 36), 0.0])
			if x + t_[1] > b: fell.append([Rect2(b, y, x + t_[1] - b, 36), 0.0])
		layers.append([a, b - a])
		wobble = 0.25
		x = from if way > 0 else 850.0 - (b - a)
		if layers.size() > need:
			Sound.play("win")
			said = o.get("done", "STRUCTURAL.")
			if by: by.say("done")
			end(1.0, 1.2)
		elif special(layers.size()):
			Sound.play("chime", -8.0)
			if by: by.say("last")

	## The last one's not like the others, if it says what it is. It's easier to put down straight.
	func special(i: int) -> bool: return o.has("last") and i == need

	func level(n: int) -> float:
		return 412.0 - n * tall

	func _draw() -> void:
		frame(o.get("title", "STACK"), "%s drops it. %d to go." % [Controls.key("use"), maxi(0, need + 1 - layers.size())])
		var at := area.position
		if o.has("room"): Looker.room(self, Rect2(at + Vector2(16, 54), Vector2(848, 400)), o.room)
		draw_rect(Rect2(at + Vector2(30, 450), Vector2(820, 10)), Color("5a4634") if not o.has("room") else Color("a89a84"))
		for i in layers.size():
			piece(Rect2(at + Vector2(layers[i][0] + sin(i + t * 9.0) * wobble * 8.0, level(i)), Vector2(layers[i][1], tall - 2)), i)
		if not ended:
			var float_ := sin(t * 5.0) * 5.0 - 5.0 if special(layers.size()) and o.last == "hovers" else 0.0
			piece(Rect2(at + Vector2(x, level(layers.size()) + float_), Vector2(top()[1], tall - 2)), layers.size())
		for f: Array in fell:
			if f[0].position.y < 440:
				piece(Rect2(at + f[0].position, f[0].size), 3)
		if by:
			by.face(self, Rect2(at + Vector2(34, 76), Vector2(148, 148)))
			by.words(self, at + Vector2(28, 240), 170)
		if said != "":
			if by: shout(at + Vector2(108, 440), said, 22, UI.AMBER, Kit.title)
			else: middle(at + Vector2(440, 104), said, 34, UI.AMBER, Kit.title)
		if o.has("words"): # what he tells himself, a line for every few of them
			var w: Array = o.words
			middle(at + Vector2(440, 486), w[clampi((layers.size() - 1) * w.size() / need, 0, w.size() - 1)], 20, UI.DIM, Kit.hand)

	func piece(r: Rect2, i: int) -> void:
		if special(i):
			draw_rect(r.grow(5 + sin(t * 6.0) * 2.0), Color(0.55, 1.0, 0.78, 0.3) if o.last == "hovers" else Color(1.0, 0.82, 0.3, 0.35))
			if o.last == "hovers":
				draw_rect(Rect2(r.position + Vector2(5, 8), r.size - Vector2(10, 8)), Color("9ad8c0"))
				draw_rect(Rect2(r.position, Vector2(r.size.x, 9)), Color("d8fff0"))
				for j in int((r.size.x - 16) / 34.0): draw_arc(r.position + Vector2(26 + j * 34, 22), 5, 0, TAU, 12, Color("5a4a9a"), 2.5) # those aren't flowers
				return
		if o.get("of", "") == "lids":
			draw_rect(r, [Color("7ab0c8"), Color("c88a9a"), Color("8ac09a"), Color("d8c070")][i % 4])
			draw_rect(Rect2(r.position, Vector2(r.size.x, 9)), Color(1, 1, 1, 0.35))
			return
		if o.get("of", "") == "dishes": # casserole dishes: white inside, a rim, and a row of blue flowers
			var c: Color = [Color("e8e2d2"), Color("d8a05a"), Color("8ab4c0"), Color("c87a6a")][i % 4]
			draw_rect(Rect2(r.position + Vector2(5, 8), r.size - Vector2(10, 8)), c)
			draw_rect(Rect2(r.position, Vector2(r.size.x, 9)), c.lightened(0.35))
			draw_rect(Rect2(r.position + Vector2(5, 9), Vector2(r.size.x - 10, 3)), c.darkened(0.25))
			for j in int((r.size.x - 16) / 34.0):
				draw_circle(r.position + Vector2(26 + j * 34, 24), 5, Color("4a6a9a"))
				draw_circle(r.position + Vector2(26 + j * 34, 24), 2, Color("f4e8a0"))
			return
		draw_rect(r, Color("f0b83a") if special(i) else Color("c8883a") if i % 2 else Color("d09448"))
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
	var gold := 7.0 # till the next golden one
	var running := 0 # caught, since the last vegetable or miss
	var by: Looker = null

	func matters() -> int: return 2

	func need() -> int:
		return int(o.get("need", roundi(Settings.by(16.0, 24.0))))

	func begin() -> void: by = Looker.new(o.get("by", "fryer"))

	func step(dt: float) -> void:
		by.step(dt)
		if ended:
			return
		if left >= 8.0 and left - dt < 8.0: by.say("last")
		left -= dt
		said_t -= dt
		next -= dt
		x = clampf(x + Controls.stick().x * dt * 760.0, 98.0, 782.0)
		gold -= dt
		if gold <= 0.0 and left > 3.0: # worth three, and it doesn't hang about
			gold = randf_range(8.0, 11.0)
			bits.append([clampf(x + [-1, 1].pick_random() * randf_range(180, 330), 90, 790), 60.0, 300.0 * Settings.by(0.8, 1.0), 2, 0.0])
			Sound.play("chime", -10.0)
			by.say("gold")
		if next <= 0.0 and left > 2.0:
			next = randf_range(0.32, 0.62) * (0.62 if left < 8.0 else 1.0) # the dinner rush
			bits.append([randf_range(70, 810), 60.0, randf_range(170, 270) * Settings.by(0.8, 1.0) * float(o.get("fast", 1.0)), 0 if randf() < 0.72 else 1, randf() * 6.0])
		for b: Array in bits.duplicate():
			b[1] += b[2] * dt
			b[4] += dt * 2.0
			if b[1] > 388.0 and b[1] < 420.0 and absf(b[0] - x) < 68.0:
				bits.erase(b)
				if b[3] != 1:
					got += 3 if b[3] == 2 else 1
					running += 1
					Sound.play("item", -8.0, 1.0 + minf(running, 14) * 0.035)
					var here := area.position + Vector2(x, 372)
					if b[3] == 2:
						poof(here, "GOLDEN! +3", UI.AMBER, 26, "star")
						Sound.play("good", -6.0)
					elif running % 10 == 5: by.say("good")
					elif running % 10 == 0: poof(here, "%d IN A ROW" % running, UI.GREEN, 16, "crumb")
					else: poof(here, "", Color("e8b468"), 4)
				else:
					running = 0
					greens += 1
					got = maxi(0, got - 2)
					said = ["BROCCOLI. GET IT OFF.", "That's a vegetable.", "Who's THROWING these?"][greens % 3]
					said_t = 1.3
					by.say("ok")
					Sound.play("bonk")
			elif b[1] > 470.0:
				bits.erase(b)
				if b[3] != 1: running = 0
		if left <= 0.0:
			Sound.play("win" if got >= need() * 0.65 else "thud")
			if got >= need() * 0.65: by.say("done")
			end(clampf(got / float(need()), 0.0, 1.0), 0.8)

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseMotion:
			x = clampf(mouse_at(e).x - area.position.x, 98.0, 782.0)

	func _draw() -> void:
		frame("THE FRYER", "%s moves the basket. Tenders only." % Controls.key("move"))
		var at := area.position
		Looker.room(self, Rect2(at + Vector2(20, 56), Vector2(840, 420)), "diner")
		draw_rect(Rect2(at + Vector2(20, 440), Vector2(840, 36)), Color("7a5420")) # the oil
		for i in 14: draw_circle(at + Vector2(50 + i * 61, 446 - fmod(t * 22.0 + i * 13.0, 14.0)), 4 + i % 3, Color("c89038"))
		for b: Array in bits:
			draw_set_transform(at + Vector2(b[0], b[1]), b[4])
			if b[3] != 1:
				var c := Color("ffd23a") if b[3] == 2 else Color("c8883a")
				if b[3] == 2: draw_circle(Vector2.ZERO, 34.0 + sin(t * 12.0) * 4.0, Color(1.0, 0.85, 0.3, 0.22))
				draw_rect(Rect2(-24, -11, 48, 22), c)
				draw_circle(Vector2(-24, 0), 11, c)
				draw_circle(Vector2(24, 0), 11, c.lightened(0.08))
				for i in 4:
					draw_circle(Vector2(-18 + i * 12, -3 + (i % 2) * 7), 4, Color("e8b468"))
			else:
				draw_rect(Rect2(-6, 0, 12, 24), Color("8ab85a"))
				for i in 5:
					draw_circle(Vector2(-16 + i * 8, -6 - (i % 2) * 8), 12, Color("3f7a34"))
			draw_set_transform(Vector2.ZERO)
		# in front of what's falling, so she can be read
		by.face(self, Rect2(at + Vector2(36, 74), Vector2(112, 112)))
		by.words(self, at + Vector2(162, 84), 250, 80)
		var p := at + Vector2(x, 412)
		draw_colored_polygon(PackedVector2Array([p + Vector2(-72, -14), p + Vector2(72, -14), p + Vector2(54, 44), p + Vector2(-54, 44)]), Color("a83a32"))
		for i in 6:
			draw_line(p + Vector2(-60 + i * 24, -14), p + Vector2(-46 + i * 18.4, 44), Color("efe8d2"), 5)
		draw_rect(Rect2(p + Vector2(-78, -20), Vector2(156, 10)), Color("c84a40"))
		text(at + Vector2(570, 40), "%d of %d tenders   %d s" % [got, need(), maxi(0, ceili(left))], 28, UI.AMBER, Kit.bold)
		if left < 8.0 and left > 6.0: shout(at + Vector2(640, 130), "DINNER RUSH!", 40, UI.AMBER, Kit.title)
		if said_t > 0.0:
			var half := Kit.bold.get_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x / 2 + 16.0
			shout(Vector2(clampf(p.x, at.x + half, at.x + 880 - half) if half < 440.0 else at.x + 440, p.y - 60), said, 28, UI.TEXT, Kit.bold)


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
	var running := 0
	var by: Looker = null
	var misses := 0
	var crawl: Array = [] # the two places that are being swapped, and how far it's got
	const YES := ["REUNITED.", "THEY KNEW.", "LIKE OLD FRIENDS.", "OF COURSE.", "I REMEMBERED THAT.", "FAMILY."]

	func matters() -> int: return 2

	func begin() -> void:
		for i in N:
			deck.append(i / 2)
		deck.shuffle()
		if o.has("by"): by = Looker.new(o.by)

	func thing(i: int) -> String:
		return o.get("things", THINGS)[deck[i]]

	func spot(i: int) -> Rect2:
		if by: return Rect2(area.position + Vector2(212 + (i % 4) * 162, 70 + (i / 4) * 128), Vector2(148, 112))
		return Rect2(area.position + Vector2(60 + (i % 4) * 194, 66 + (i / 4) * 128), Vector2(178, 114))

	## One of the two with the goo in it moves along a place, where he can see it. Only now and then, and only if they're both still out.
	func creep() -> void:
		if o.has("things") or misses % 3 != 2: return
		var goo := range(N).filter(func(i: int) -> bool: return deck[i] == 5 and not gone.has(i))
		if goo.is_empty(): return
		var i: int = goo.pick_random()
		var to := [i - 1 if i % 4 > 0 else -1, i + 1 if i % 4 < 3 else -1, i - 4, i + 4].filter(func(j: int) -> bool: return j >= 0 and j < N and not gone.has(j) and deck[j] != 5)
		if to.is_empty(): return
		crawl = [i, to.pick_random(), 0.0]
		Sound.play("ribbit", -8.0, 0.7)
		if by: by.say("goo")

	func rolls() -> Array: return ["up", "down", "left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or wait > 0.0 or not crawl.is_empty():
			return
		if e.is_action_pressed("g_right"): at_ = (at_ + 1) % N
		elif e.is_action_pressed("g_left"): at_ = (at_ + N - 1) % N
		elif e.is_action_pressed("g_down"): at_ = (at_ + 4) % N
		elif e.is_action_pressed("g_up"): at_ = (at_ + N - 4) % N
		elif e is InputEventMouseMotion:
			for i in N:
				if spot(i).has_point(mouse_at(e)): at_ = i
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
		if by: by.step(dt)
		if not crawl.is_empty():
			crawl[2] += dt / 0.8
			if crawl[2] >= 1.0:
				var was: int = deck[crawl[0]]
				deck[crawl[0]] = deck[crawl[1]]
				deck[crawl[1]] = was
				crawl = []
		if wait <= 0.0:
			return
		wait -= dt
		if wait > 0.0:
			return
		if deck[up[0]] == deck[up[1]]:
			gone[up[0]] = true
			gone[up[1]] = true
			running += 1
			if by: by.say("good")
			Sound.play("clue", 0.0, 1.0 + minf(running - 1, 5) * 0.08)
			for i: int in up: poof(spot(i).get_center(), "" if i == up[0] else "%d RUNNING!" % running if running > 1 else YES[(gone.size() / 2 + deck[i]) % YES.size()], UI.AMBER if running > 1 else UI.GREEN, 8)
		else:
			running = 0
			misses += 1
			if by: by.say("ok")
			Sound.play("bonk", -10.0)
			creep()
		up.clear()
		if gone.size() == N:
			if by: by.say("done")
			Sound.play("win")
			end(clampf(1.0 - (turns - (12 if by else 11)) * 0.07, 0.5, 1.0), 0.7)

	func _draw() -> void:
		frame(o.get("title", "MATCH THE LIDS"), o.get("hint", "%s lifts a lid. Find the two that belong together. Tries: %d") % [Controls.key("use"), turns])
		if by:
			Looker.room(self, Rect2(area.position + Vector2(16, 54), Vector2(848, 408)), "kitchen")
			by.face(self, Rect2(area.position + Vector2(34, 76), Vector2(148, 148)))
			by.words(self, area.position + Vector2(28, 240), 170)
		for i in N:
			if not i in crawl.slice(0, 2): lid(spot(i), i)
		if not crawl.is_empty(): # the other one goes underneath
			var k := smoothstep(0.0, 1.0, crawl[2])
			for q in [1, 0]:
				var r := spot(crawl[q])
				r.position = r.position.lerp(spot(crawl[1 - q]).position, k) + Vector2(sin(crawl[2] * 25.0) * 4.0 if q == 0 else 0.0, 0)
				lid(r, crawl[q])

	func lid(r: Rect2, i: int) -> void:
		var on: bool = i in up or gone.has(i)
		var c := Color(o.get("tints", TINTS)[deck[i]]).darkened(0.35 if gone.has(i) else 0.0) if on else Color("9ab4bc")
		draw_rect(Rect2(r.position + Vector2(5, 7), r.size), Color(0, 0, 0, 0.4))
		draw_rect(r, c)
		if by: # it's got a rim, and a tab to lift it by
			draw_rect(r.grow(-4), c.lightened(0.25), false, 3)
			draw_rect(Rect2(r.position + Vector2(r.size.x / 2 - 18, r.size.y - 3), Vector2(36, 9)), c.darkened(0.1))
		draw_rect(r.grow(-10), Color(1, 1, 1, 0.14))
		var s := thing(i) if on else str(o.get("back", "B. PLUNKETT"))
		var f: Font = Kit.bold if on else Kit.hand
		var px := 27 if on else 22
		while px > 14 and f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > r.size.x - 18: px -= 1
		middle(r.get_center() + Vector2(0, 9), s, px, Color("1c1814") if on else Color("3a4a52"), f)
		if i == at_ and crawl.is_empty(): draw_rect(r.grow(3), UI.GREEN, false, 5)


# ================================================================ the pump
class Gauge extends Mini:
	## Hold to pump. Stop on exactly nineteen dollars pairs. Nobody ever has.
	const GOAL := 19.89
	var cash := 0.0
	var rate := 0.0
	var on := false
	var goes := 0
	var said := ""
	var pause := 0.0

	func matters() -> int: return 2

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
		rate = move_toward(rate, (6.5 if cash < 15.0 else 2.4) * Settings.by(0.7, 1.0) if on else 0.0, dt * 14.0)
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
		if absf(off) < Settings.by(0.4, 0.24):
			cash = GOAL
			said = "NINETEEN EIGHTY NINE. I'M A GOD."
			Sound.play("win")
			poof(area.position + Vector2(440, 170), "", UI.AMBER, 34, "star")
		elif goes >= 3:
			said = "CLOSE ENOUGH. PUT IT ON BARB'S TAB."
			Sound.play("thud")
		else:
			said = "IT ALWAYS GOES OVER." if off > 0.0 else "UNDER. NOBODY'S EVER GONE UNDER."
			Sound.play("bonk")
		if cash != GOAL and absf(off) < 1.0: poof(area.position + Vector2(140 + 600.0 * minf(cash / 22.0, 1.0), 392), "%d CENT%s %s" % [maxi(1, roundi(absf(off) * 100.0)), "" if roundi(absf(off) * 100.0) <= 1 else "S", "OVER" if off > 0.0 else "UNDER"], Color("ff8a7a"), 4)
		pause = 1.8

	func _draw() -> void:
		frame("SWAMP GAS, UNLEADED", "Hold %s to pump. Let go at $19.89." % Controls.key("use"))
		var at := area.position
		Looker.room(self, Rect2(at + Vector2(16, 54), Vector2(848, 430)), "moon")
		var full := minf(cash / GOAL, 1.0)
		var ship := at + Vector2(770, 262 + sin(t * 1.3) * 3.0 + (randf_range(-2.0, 2.0) if rate > 0.5 else 0.0)) # it gets rounder
		Net.Pic._oval(self, at + Vector2(770, 366), Vector2(64, 8), Color(0, 0, 0, 0.35))
		draw_circle(ship + Vector2(0, -16), 28, Color("9ad8e0"))
		Net.Pic._oval(self, ship, Vector2(76, 20 + full * 16.0), Color("a8b0bc"))
		Net.Pic._oval(self, ship + Vector2(0, 5), Vector2(60, 8 + full * 8.0), Color("8a94a4"))
		for i in 5: draw_circle(ship + Vector2(-52 + i * 26, 2), 5, Color("8affa8") if full * 5.0 > i else Color("3a4048"))
		FirstGames.norb(self, at + Vector2(108, 366), 0.0, false, 0.75 if rate > 0.1 else 0.25, 1.4)
		draw_rect(Rect2(at + Vector2(200, 90), Vector2(480, 170)), Color("0a120c"))
		draw_rect(Rect2(at + Vector2(200, 90), Vector2(480, 170)), Color("5a6a5a"), false, 6)
		middle(at + Vector2(440, 212), "$%05.2f" % cash, 104, Color("8affa8") if absf(cash - GOAL) < 0.005 else Color("ffd86a"), Kit.pc)
		middle(at + Vector2(440, 300), "%.2f gallons. Smell: %s" % [cash * 0.31, "faint" if cash < 7.0 else ("eggy" if cash < 14.0 else "ALIBI")], 24, UI.TEXT)
		var r := Rect2(at + Vector2(140, 392), Vector2(600, 30))
		draw_rect(r, Color("0a0c0d"))
		draw_rect(Rect2(r.position, Vector2(600.0 * minf(cash / 22.0, 1.0), 30)), Color("8ab84a"))
		var w := 600.0 * Settings.by(0.8, 0.48) / 22.0
		draw_rect(Rect2(r.position + Vector2(600.0 * GOAL / 22.0 - w / 2, -8), Vector2(w, 46)), Color(0.55, 1.0, 0.7, 0.75))
		draw_rect(r, UI.LINE, false, 2)
		text(at + Vector2(36, 86), "Tries left: %d" % maxi(0, 3 - goes), 24, UI.DIM)
		if said != "":
			middle(at + Vector2(440, 468), said, 32, UI.AMBER, Kit.title)


# ================================================================ gnomes, from above
class Invaders extends Mini:
	## The machine in the corner of the arcade. The high score is MOM.
	var gnomes: Array = [] # [column, row, alive]
	var off := Vector2.ZERO
	var way := 1.0
	var x := 440.0
	var shots: Array = []
	var hats: Array = [] # what they throw
	var cool := 0.0
	var lives := 3
	var points := 0
	var flash := 0.0
	var wave := 1
	var ship := -1.0 # a saucer, going over. It isn't on their side
	var ship_in := 9.0
	var twice := 0.0 # two shots at once, for this long

	func matters() -> int: return 2

	func begin() -> void:
		fill()

	func fill() -> void:
		gnomes.clear()
		off = Vector2.ZERO
		for r in 4:
			for c in 8:
				gnomes.append([c, r, true])

	func at(q: Array) -> Vector2:
		return Vector2(110 + q[0] * 72, 96 + q[1] * 46) + off

	func step(dt: float) -> void:
		if ended:
			return
		cool -= dt
		flash -= dt
		twice -= dt
		if ship < 0.0:
			ship_in -= dt
			if ship_in <= 0.0 and off.y > 29.0: # not till there's room over their heads
				ship = 0.0
				Sound.play("hoot", -10.0, 1.4)
		else:
			ship += dt * 190.0
			if ship > 800.0:
				ship = -1.0
				ship_in = randf_range(9.0, 13.0)
		x = clampf(x + Controls.stick().x * dt * 460.0, 50.0, 830.0)
		if (Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)) and cool <= 0.0 and t > 0.4:
			cool = 0.34
			if twice > 0.0: shots.append_array([Vector2(x - 15, 420), Vector2(x + 15, 420)])
			else: shots.append(Vector2(x, 416))
			Sound.play("tick", -8.0)
		var up := gnomes.filter(func(q: Array) -> bool: return q[2])
		if up.is_empty():
			wave += 1
			if wave > int(o.get("waves", 2)):
				Sound.play("win")
				end(1.0, 0.8)
				return
			fill()
			return
		var pace := (38.0 + (32 - up.size()) * 5.5 + wave * 12.0) * Settings.by(0.75, 1.0)
		off.x += way * pace * dt
		var lo := 9999.0
		var hi := 0.0
		var deep := 0.0
		for q: Array in up:
			lo = minf(lo, at(q).x)
			hi = maxf(hi, at(q).x)
			deep = maxf(deep, at(q).y)
		if (hi > 836.0 and way > 0.0) or (lo < 44.0 and way < 0.0):
			way = -way
			off.y += 15.0
		if randf() < dt * (0.9 + wave * 0.35):
			hats.append(at(up.pick_random()))
		for i in range(shots.size() - 1, -1, -1):
			shots[i].y -= 560.0 * dt
			var gone: bool = shots[i].y < 60.0
			if ship >= 0.0 and shots[i].distance_to(Vector2(40.0 + ship, 78)) < 32.0:
				gone = true
				points += 500
				twice = 9.0
				poof(area.position + Vector2(40.0 + ship, 100), "DOUBLE SHOT!", UI.AMBER, 24, "star")
				Sound.play("good")
				ship = -1.0
				ship_in = randf_range(12.0, 16.0)
			for q: Array in up:
				if not gone and q[2] and at(q).distance_to(shots[i]) < 25.0:
					q[2] = false
					points += 100 * (4 - q[1])
					Sound.play("squeak", -10.0, 1.3)
					poof(area.position + at(q), "", [Color("ff5a5a"), Color("ffb84a"), Color("6ac8ff"), Color("c88aff")][q[1]], 6)
					gone = true
					break
			if gone:
				shots.remove_at(i)
		for i in range(hats.size() - 1, -1, -1):
			hats[i].y += 210.0 * dt
			if absf(hats[i].x - x) < 32.0 and absf(hats[i].y - 430.0) < 18.0 and flash <= 0.0:
				hats.remove_at(i)
				lives -= 1
				flash = 1.2
				Sound.play("bonk")
			elif hats[i].y > 470.0:
				hats.remove_at(i)
		if lives <= 0 or deep > 400.0:
			Sound.play("bonk")
			end(clampf(points / 16000.0, 0.0, 1.0), 1.2)

	func _draw() -> void:
		frame("GNOME INVADERS", "%s moves. %s fires. They only want your lawn." % [Controls.key("move"), Controls.key("use")])
		var o_ := area.position
		draw_rect(Rect2(o_ + Vector2(20, 56), Vector2(840, 420)), Color("06100a"))
		for i in 40:
			draw_rect(Rect2(o_ + Vector2(20 + fmod(i * 137.0, 838.0), 58 + fmod(i * 71.0, 380.0)), Vector2(2, 2)), Color(1, 1, 1, 0.35))
		draw_rect(Rect2(o_ + Vector2(20, 452), Vector2(840, 6)), Color("4a8a3a"))
		for q: Array in gnomes:
			if q[2]:
				var p := o_ + at(q) + Vector2(0, sin(t * 6.0 + q[0]) * 2.0)
				var c: Color = [Color("ff5a5a"), Color("ffb84a"), Color("6ac8ff"), Color("c88aff")][q[1]]
				draw_colored_polygon(PackedVector2Array([p + Vector2(-13, -4), p + Vector2(13, -4), p + Vector2(0, -26)]), c)
				draw_circle(p + Vector2(0, 2), 9, Color("f0d0b8"))
				draw_colored_polygon(PackedVector2Array([p + Vector2(-9, 4), p + Vector2(9, 4), p + Vector2(0, 19)]), Color("f4f0e8"))
		if ship >= 0.0:
			var p := o_ + Vector2(40.0 + ship, 78 + sin(t * 5.0) * 3.0)
			draw_circle(p + Vector2(0, -5), 10, Color("8affc8"))
			draw_colored_polygon(PackedVector2Array([p + Vector2(-28, 2), p + Vector2(-13, -6), p + Vector2(13, -6), p + Vector2(28, 2), p + Vector2(13, 9), p + Vector2(-13, 9)]), Color("c8ccd8"))
			for i in 3: draw_circle(p + Vector2((i - 1) * 13, 3), 3, Color("ffd86a") if int(t * 8.0 + i) % 3 else Color("ff5a5a"))
		for s: Vector2 in shots:
			draw_rect(Rect2(o_ + s - Vector2(2, 8), Vector2(4, 16)), Color("8affc8"))
		for h: Vector2 in hats:
			var p := o_ + h
			draw_colored_polygon(PackedVector2Array([p + Vector2(-8, -6), p + Vector2(8, -6), p + Vector2(0, 10)]), Color("ff7a5a"))
		if flash <= 0.0 or int(t * 12.0) % 2 == 0:
			var p := o_ + Vector2(x, 434)
			draw_arc(p, 24, PI * 0.1, PI * 0.9, 14, Color("8affc8"), 6)
			draw_line(p + Vector2(0, 22), p + Vector2(0, -8), Color("8affc8"), 4)
			draw_circle(p + Vector2(0, -10), 5, Color("ffd86a"))
		text(o_ + Vector2(330, 40), "YOU %06d" % points, 26, UI.AMBER, Kit.pc)
		text(o_ + Vector2(530, 40), "MOM 9999990", 26, Color("ff8ad0"), Kit.pc)
		for i in lives:
			draw_circle(o_ + Vector2(790 + i * 24, 32), 8, Color("ff5a5a"))
		if ended and lives <= 0:
			middle(o_ + Vector2(440, 280), "THE LAWN IS THEIRS.", 54, UI.AMBER, Kit.title)


# ================================================================ the claw
class Claw extends Mini:
	## Line it up, drop it, and hope. The claw swings, and it has the grip of a tired uncle.
	## One he hasn't got by the middle slips on the way, and lies where it fell: nearer the chute than it was. So a try is hardly ever for nothing.
	const CHUTE := 95.0
	const FLOOR := 398.0
	var x := 120.0
	var y := 0.0
	var state := 0 # moving, dropping, lifting, carrying
	var toys: Array = [] # [where, a cow or not, which of the jokes]
	var held := -1
	var goes := 5
	var said := ""
	var got := false
	var swing := 0.0 # how far off to the side the claw hangs
	var push := 0.0
	var last := 0.0 # how fast he was moving it
	var drop := 0.0 # where it was hanging when he let it go
	var slips := -1.0 # where he loses it, on the way over
	var fall: Array = [] # one on its way down: [which, how high, how fast]
	var clock := 0.0 # what's left of the token
	const JOKES := ["A SOCK. IT'S A SOCK.", "A SMALLER CLAW MACHINE.", "A COMB.", "A POTATO. WITH EYES. GLUED ON.", "SOMEBODY'S CAR KEYS.", "ANOTHER CLAW. IT'S WAVING.", "A COW! ...NO. A DOG IN A COW.", "A TOKEN. FOR A DIFFERENT ARCADE.", "IT'S ME. IT'S A TINY ME.", "A NOTE. \"NICE TRY.\""]

	func matters() -> int: return 1

	func token() -> float: return Settings.by(16.0, 11.0)

	func begin() -> void:
		clock = token()
		var cow := randi_range(2, 7) # never the first thing he meets, and never side by side
		var other := (cow + randi_range(2, 4)) % 8
		if other < 2: other = cow - 2 if cow > 3 else cow + 2
		var what := range(JOKES.size())
		what.shuffle()
		for i in 8:
			toys.append([250.0 + i * 72.0 + randf_range(-10, 10), i == cow or i == other, what[i]])

	## Where the claw really is.
	func tip() -> float: return x + swing

	func step(dt: float) -> void:
		if ended:
			return
		var was := x
		match state:
			0:
				if fall.is_empty():
					x = clampf(x + Controls.stick().x * dt * 300.0, 90.0, 790.0)
					clock -= dt
					if clock <= 0.0: _drop() # and it goes by itself
			1:
				y += dt * 330.0
				if y > 226.0:
					state = 2
					var best := 36.0 * Settings.by(1.3, 1.0)
					var off := 0.0
					for i in toys.size():
						if absf(toys[i][0] - drop) < best:
							best = absf(toys[i][0] - drop)
							off = best
							held = i
					slips = -1.0
					var firm := 8.0 * Settings.by(1.5, 1.0)
					if held >= 0 and off > firm: slips = lerpf(CHUTE, float(toys[held][0]), clampf((off - firm) / 20.0, 0.3, 0.9))
					Sound.play("item" if held >= 0 else "thud", -6.0)
			2:
				y -= dt * 200.0
				if y <= 0.0:
					y = 0.0
					state = 3 if held >= 0 else 0
					if held < 0: _over("NOTHING. ZIP. AIR.")
			3:
				x = move_toward(x, CHUTE, dt * 260.0)
				if slips > 0.0 and x <= slips:
					fall = [held, 160.0, 0.0]
					toys[held][0] = x
					held = -1
					state = 0
					Sound.play("bonk")
				elif x <= CHUTE + 1.0: _won(held)
		if not fall.is_empty():
			fall[2] += dt * 900.0
			fall[1] += fall[2] * dt
			if fall[1] >= FLOOR:
				var i: int = fall[0]
				fall = []
				if toys[i][0] < 160.0: _won(i) # it fell in by itself
				else: _over("IT SLIPPED. BUT IT'S CLOSER.")
		# it swings after him, and a bit less each time
		var pull := 0.0 if dt <= 0.0 else (x - was) / dt
		if state == 0 or state == 3:
			push += -(pull - last) * 0.55 - (swing * 34.0 + push * 1.7) * dt
			swing = clampf(swing + push * dt, -46.0, 46.0)
		last = pull

	func _drop() -> void:
		state = 1
		said = ""
		drop = tip()

	## One go's gone.
	func _over(words: String) -> void:
		said = words
		goes -= 1
		clock = token()
		if goes <= 0: end(1.0 if got else 0.0, 1.4)

	func _won(i: int) -> void:
		got = toys[i][1]
		var words: String = "A COW! A PLUSH COW!" if got else JOKES[int(toys[i][2])]
		Sound.play("win" if got else "bonk")
		poof(area.position + Vector2(CHUTE, 400), "", UI.GREEN if got else UI.AMBER, 12, "star")
		toys.remove_at(i)
		held = -1
		state = 0
		push = 0.0
		if got: goes = 1
		_over(words)

	func _input(e: InputEvent) -> void:
		if ended or not pressed(e):
			return
		get_viewport().set_input_as_handled()
		if state == 0 and fall.is_empty() and t > 0.3: _drop()

	var inside: Scenery

	func _inside() -> void: # everything's lying on more of the same
		inside = Scenery.new(self, Vector2(800, 410), 330, {"dim": 0.55})
		inside.wall(Color("8a4a92"), 4).ground(Color("b85aa0"), 4)
		for i in 110: inside.m.ball(inside.floor_at(124 + absf(fmod(sin(i * 12.99) * 4375.5, 1.0)) * 680, 352 + absf(fmod(sin(i * 78.23) * 2741.3, 1.0)) * 55) + Vector3(0, 0.02, 0), Vector3(0.17, 0.13, 0.17), [Color("e87ac0"), Color("7ac8e8"), Color("f0d05a"), Color("a88ae8")][i % 4])
		inside.m.box(inside.wall_at(400, 8, 0.2), Vector3(10.8, 0.24, 0.4), Color("c0c4cc"))
		inside.m.box(inside.floor_at(54, 400) + Vector3(0, 0.62, 0), Vector3(1.46, 1.24, 0.5), Color("2a1630")).box(inside.floor_at(54, 400) + Vector3(0, 1.24, 0), Vector3(1.6, 0.08, 0.6), Color("d87ac0"))
		inside.m.box(inside.floor_at(108, 400) + Vector3(0, 0.64, 0), Vector3(0.1, 1.34, 0.6), Color("d87ac0"))
		for x: float in [6.0, 794.0]: inside.m.box(inside.wall_at(x, 200, 0.3), Vector3(0.12, 6.0, 0.5), Color("5ac8d8"), 0, 0.5)

	func _draw() -> void:
		frame("GRABDUCTION", "%s moves the claw. It swings. %s drops it. Get a cow." % [Controls.key("move"), Controls.key("use")])
		var o_ := area.position
		if inside == null: _inside()
		inside.show(self, o_ + Vector2(40, 60))
		for i in 34: # it's space, in there
			draw_circle(o_ + Vector2(60 + fmod(i * 97.0, 764.0), 96 + fmod(i * 61.0, 250.0)), 1.5 + i % 3 * 0.6, Color(1, 0.9, 1, 0.25 + 0.2 * sin(t * 2.0 + i)))
		middle(o_ + Vector2(95, 454), "PRIZES", 18, Color("ffe88a"), Kit.bold)
		for i in goes: # the tokens he's got left
			draw_circle(o_ + Vector2(822 - i * 28, 98), 11, Color("e0b040"))
			draw_circle(o_ + Vector2(822 - i * 28, 98), 7, Color("f8d878"))
		if state == 0 and not ended: bar(o_ + Vector2(56, 88), 150, clampf(clock / token(), 0.0, 1.0), UI.GREEN if clock > 3.0 else Color("ff6a5a"))
		var hang := o_ + Vector2(x, 70)
		var c := o_ + Vector2(tip(), 128 + y) if state != 1 else o_ + Vector2(drop, 128 + y)
		for i in toys.size():
			var p := o_ + Vector2(toys[i][0], FLOOR)
			if i == held: p = c + Vector2(0, 36)
			elif not fall.is_empty() and fall[0] == i: p.y = o_.y + fall[1]
			toy(p, toys[i][1], toys[i][2])
		draw_rect(Rect2(hang + Vector2(-24, -8), Vector2(48, 16)), Color("6a7076"))
		draw_line(hang, c, Color("c8ccd0"), 5)
		draw_circle(c, 13, Color("c8ccd0"))
		var wide := 16.0 if held >= 0 else 27.0
		for k: float in [-1.0, 1.0]:
			draw_polyline(PackedVector2Array([c, c + Vector2(k * (wide + 10), 24), c + Vector2(k * wide * 0.6, 48)]), Color("c8ccd0"), 6)
		if said != "": shout(o_ + Vector2(440, 250), said, 38, UI.AMBER, Kit.title)

	## What's lying in there. It's all something.
	func toy(p: Vector2, cow: bool, i: int) -> void:
		if cow or i == 6:
			if i == 6 and not cow: # there's a nose in it that's no cow's
				for k: float in [-1.0, 1.0]: draw_circle(p + Vector2(k * 21, -10), 9, Color("a87444"))
			else:
				for k: float in [-1.0, 1.0]:
					draw_colored_polygon(PackedVector2Array([p + Vector2(k * 10, -20), p + Vector2(k * 20, -34), p + Vector2(k * 20, -16)]), Color("e0d0a0"))
					draw_circle(p + Vector2(k * 26, -9), 7, Color("2a2628"))
			draw_circle(p, 25, Color("f4f0e8"))
			draw_circle(p + Vector2(-11, -9), 9, Color("2a2628"))
			draw_circle(p + Vector2(0, 11), 12, Color("e8a0b0") if cow else Color("a87444"))
			for k: float in [-1.0, 1.0]:
				if cow: draw_circle(p + Vector2(k * 4, 11), 2, Color("8a4a5a"))
				draw_circle(p + Vector2(k * 9, -7), 5, Color.WHITE)
				draw_circle(p + Vector2(k * 9, -7), 2.5, Color.BLACK)
			if not cow: draw_circle(p + Vector2(0, 6), 5, Color("201810"))
			return
		match i:
			0:
				draw_line(p + Vector2(-6, -22), p + Vector2(-6, 10), Color("e8e4d8"), 20)
				draw_line(p + Vector2(-6, 12), p + Vector2(16, 14), Color("e8e4d8"), 18)
				for k in 2: draw_line(p + Vector2(-16, -18 + k * 8), p + Vector2(4, -18 + k * 8), Color("d84a4a"), 4)
			1, 5:
				if i == 1:
					draw_rect(Rect2(p + Vector2(-19, -28), Vector2(38, 52)), Color("4a8ac8"))
					draw_rect(Rect2(p + Vector2(-14, -20), Vector2(28, 22)), Color("1a1020"))
				var g := p + Vector2(0, -16 if i == 1 else -8)
				var k := 0.32 if i == 1 else 1.0
				draw_line(g, g + Vector2(0, -16 * k), Color("c8ccd0"), 5 * k)
				draw_circle(g, 12 * k, Color("c8ccd0"))
				for z: float in [-1.0, 1.0]: draw_polyline(PackedVector2Array([g, g + Vector2(z * 24, 12 if z < 0 else -8 + sin(t * 6.0) * 6.0) * k, g + Vector2(z * 14, 28 if z < 0 else -26) * k]), Color("c8ccd0"), 6 * k)
			2:
				draw_rect(Rect2(p + Vector2(-26, 0), Vector2(52, 11)), Color("d88ac0"))
				for q in 9: draw_rect(Rect2(p + Vector2(-26 + q * 6, 10), Vector2(3, 13)), Color("d88ac0"))
			3:
				draw_circle(p + Vector2(-8, 2), 19, Color("b08a58"))
				draw_circle(p + Vector2(9, 5), 17, Color("b08a58"))
				for k: float in [-8.0, 8.0]:
					draw_circle(p + Vector2(k, -4), 8, Color.WHITE)
					draw_circle(p + Vector2(k + 2, -1), 3.5, Color.BLACK)
			4:
				draw_arc(p + Vector2(0, -8), 12, 0, TAU, 20, Color("d8b048"), 4)
				draw_line(p + Vector2(4, 2), p + Vector2(15, 22), Color("c8ccd0"), 6)
				draw_line(p + Vector2(-4, 2), p + Vector2(-15, 22), Color("b8a068"), 6)
				draw_rect(Rect2(p + Vector2(-26, 8), Vector2(16, 15)), Color("2a2a30"))
			7:
				draw_circle(p + Vector2(0, 4), 19, Color("4a9a8a"))
				draw_arc(p + Vector2(0, 4), 14, 0, TAU, 22, Color("a8e8d8"), 3)
				middle(p + Vector2(0, 12), "?", 22, Color("e8fff8"), Kit.bold)
			8:
				draw_colored_polygon(PackedVector2Array([p + Vector2(-10, -4), p + Vector2(10, -4), p + Vector2(18, 24), p + Vector2(-18, 24)]), Color("26262c"))
				draw_circle(p + Vector2(0, -8), 13, Color("ecc4aa"))
				draw_arc(p + Vector2(0, -6), 11, 0.2, PI - 0.2, 12, Color("6a4a32"), 5)
				for k: float in [-1.0, 1.0]:
					draw_circle(p + Vector2(k * 5, -9), 4.5, Color.WHITE)
					draw_circle(p + Vector2(k * 5, -9), 2, Color.BLACK)
				draw_rect(Rect2(p + Vector2(-19, -20), Vector2(38, 4)), Color("121216"))
				draw_rect(Rect2(p + Vector2(-11, -33), Vector2(22, 14)), Color("121216"))
			_:
				draw_rect(Rect2(p + Vector2(-22, -10), Vector2(44, 34)), Color("f4eed8"))
				for q in 3: draw_line(p + Vector2(-15, -2 + q * 8), p + Vector2(15 - q * 5, -2 + q * 8), Color("8a8a98"), 2.5)

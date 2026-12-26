class_name OddGames
extends RefCounted
## The odd jobs themselves: a couch, a bag, and a wall. (odd.gd)


class Couch extends Mini:
	## Two people and a couch. He walks one end, and the other end follows. Changing ends is most of the trick.
	const C := 0.55 # a square of the plan
	const LONG := 1.5 # from hand to hand
	const HALF := Vector2(1.05, 0.40)
	const FAT := {"plant": 0.28, "vase": 0.24, "cat": 0.3, "table": 0.55, "lamp": 0.22}
	const FAST := 1.75
	## rooms (x, y, wide, deep), what's in the way, where it starts and which way round, and where it's going
	const PLANS := {
		"straight": {"rooms": [[1, 5, 14, 4], [15, 4, 3, 3], [15, 6, 6, 2], [18, 2, 11, 11], [15, 5, 3, 3]], "in": [], "from": [3.4, 7.0, 0.0], "to": [23, 4, 5, 7], "par": 26.0},
		"ell": {"rooms": [[1, 2, 17, 3], [15, 2, 3, 11], [15, 10, 14, 3], [23, 4, 6, 9]], "in": [["plant", 16.5, 12.4]], "from": [3.0, 3.5, 0.0], "to": [24, 5, 4, 6], "par": 32.0},
		"ess": {"rooms": [[1, 1, 9, 4], [8, 1, 3, 8], [8, 6, 13, 3], [18, 6, 3, 8], [18, 10, 11, 4]], "in": [["vase", 9.0, 8.5]], "from": [3.0, 3.0, 0.0], "to": [24, 10, 5, 4], "par": 34.0},
		"stairs": {"rooms": [[1, 10, 8, 4], [6, 7, 6, 4], [9, 4, 6, 5], [12, 1, 8, 5], [17, 1, 3, 9], [17, 7, 12, 3], [23, 4, 6, 10]], "in": [["cat", 18.5, 9.0]], "from": [3.8, 12.0, 0.0], "to": [24, 9, 5, 5], "par": 38.0},
		"doors": {"rooms": [[1, 1, 8, 13], [9, 2, 1, 3], [10, 1, 8, 13], [18, 10, 1, 3], [19, 1, 10, 13]], "in": [["table", 13.8, 7.5], ["lamp", 11.0, 13.0]], "from": [3.5, 11.0, 90.0], "to": [24, 1, 5, 5], "par": 40.0},
		"museum": {"rooms": [[1, 1, 28, 13]], "in": [["vase", 7, 3], ["vase", 7, 7], ["vase", 7, 11.5], ["vase", 12, 5], ["vase", 12, 9.5], ["vase", 17, 3], ["vase", 17, 7.2], ["vase", 17, 11.5], ["vase", 22, 5], ["vase", 22, 9.5]], "from": [3.0, 7.5, 90.0], "to": [25, 5, 4, 5], "par": 34.0},
		"u": {"rooms": [[1, 1, 3, 13], [1, 11, 14, 3], [12, 3, 3, 11], [12, 3, 10, 3], [19, 3, 3, 11], [19, 11, 10, 3], [25, 5, 4, 9]], "in": [], "from": [2.5, 3.2, 90.0], "to": [25, 5, 4, 4], "par": 50.0},
		"bath": {"rooms": [[1, 5, 10, 5], [8, 1, 3, 9], [8, 1, 14, 3], [19, 1, 3, 13], [13, 11, 9, 3], [12, 6, 5, 8]], "in": [["plant", 21.3, 13.2]], "from": [3.4, 7.5, 0.0], "to": [12, 6, 5, 4], "par": 46.0}}
	const OW := ["My FINGERS!", "That wall wasn't there a second ago.", "It's fine. That's a design FEATURE now.", "PIVOT!", "Left! My left! YOUR left! The couch's left!", "It went IN like this. It has to come out like this.", "Was that the couch, or my knee?"]
	var plan := {}
	var free: Array = []
	var corners: Array = [] # where a wall sticks out
	var a := Vector2.ZERO # his end
	var b := Vector2.ZERO # theirs
	var mine := true
	var knocks := 0
	var broke: Array = []
	var clear := 1.0 # how long since it last touched anything
	var said := ""
	var said_t := 0.0
	var clock := 0.0
	var view: SubViewport
	var couch: Node3D
	var men: Array = []
	var bits: Dictionary = {}
	var _way: Array = []
	var _i := 0

	func begin() -> void:
		plan = PLANS[o.plan]
		for y in 15:
			var row: Array = []
			for x in 30: row.append(plan.rooms.any(func(r: Array) -> bool: return x >= r[0] and x < r[0] + r[2] and y >= r[1] and y < r[1] + r[3]))
			free.append(row)
		for y in range(1, 15): for x in range(1, 30): if int(free[y][x]) + int(free[y - 1][x]) + int(free[y][x - 1]) + int(free[y - 1][x - 1]) == 3: corners.append(Vector2(x, y) * C)
		var at := Vector2(plan.from[0], plan.from[1]) * C
		var along := Vector2.from_angle(deg_to_rad(plan.from[2]))
		a = at + along * LONG / 2.0
		b = at - along * LONG / 2.0
		_build()

	func _build() -> void:
		view = SubViewport.new()
		view.size = Vector2i(424, 212)
		view.own_world_3d = true
		view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		add_child(view)
		var cam := Camera3D.new()
		cam.projection = Camera3D.PROJECTION_ORTHOGONAL
		cam.size = 8.35
		view.add_child(cam)
		cam.look_at_from_position(Vector3(0, 1018.0, 7.0), Vector3(0, 1000.2, 0.0))
		var we := WorldEnvironment.new()
		we.environment = Environment.new()
		we.environment.background_mode = Environment.BG_COLOR
		we.environment.background_color = Color("121416")
		we.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		we.environment.ambient_light_color = Color("a0a0b0")
		we.environment.ambient_light_energy = 0.6
		view.add_child(we)
		var sun := DirectionalLight3D.new()
		sun.rotation_degrees = Vector3(-58, 38, 0)
		sun.light_color = Color("fff0d8")
		sun.light_energy = 1.15
		sun.shadow_enabled = true
		view.add_child(sun)
		_put(Kit.prop("od_rooms", {"plan": o.plan}), Vector2.ZERO)
		for q: Array in plan["in"]:
			var n := Kit.prop("od_" + q[0], {"c": "c84a5a"} if q[0] == "vase" else {})
			_put(n, Vector2(q[1], q[2]) * C)
			bits[plan["in"].find(q)] = n
		couch = Kit.prop("od_couch", {"c": o.get("c", "7a5a8a")})
		_put(couch, Vector2.ZERO)
		for who: String in ["Norb", o.who]:
			var l: Dictionary = Game.norb_look() if who == "Norb" else Cast.look(who)
			var m := Person.make(who, l)
			m.pose = "hold"
			view.add_child(m)
			men.append(m)
		_place()

	func _put(n: Node3D, p: Vector2) -> void:
		n.position = Vector3(p.x - 15 * C, 1000.0, p.y - 7.5 * C)
		view.add_child(n)

	func _place() -> void:
		var mid := (a + b) / 2.0
		var turn := -(a - b).angle()
		couch.position = Vector3(mid.x - 15 * C, 1000.42 + sin(t * 9.0) * 0.012, mid.y - 7.5 * C)
		couch.rotation.y = turn
		for i in 2:
			var end_: Vector2 = [a, b][i]
			var out := (end_ - mid).normalized()
			men[i].position = Vector3(end_.x + out.x * 0.26 - 15 * C, 1000.0, end_.y + out.y * 0.26 - 7.5 * C)
			men[i].rotation.y = atan2(-out.x, -out.y)

	## Whether a couch lying from q to p would be in a wall, or in something of somebody's. -1 is a wall, 0 is nothing.
	func hits(p: Vector2, q: Vector2) -> int:
		var mid := (p + q) / 2.0
		var x := (p - q).normalized()
		var y := x.orthogonal()
		for i in 9:
			for s: float in [-1.0, 1.0]:
				var at := (mid + x * HALF.x * (i - 4) / 4.0 + y * HALF.y * s) / C
				if at.x < 0 or at.y < 0 or at.x >= 30 or at.y >= 15 or not free[int(at.y)][int(at.x)]: return -1
		for k: Vector2 in corners: # the corner of a wall can get in between those
			var d := k - mid
			if absf(d.dot(x)) < HALF.x and absf(d.dot(y)) < HALF.y: return -1
		for i: int in bits:
			var d := Vector2(plan["in"][i][1], plan["in"][i][2]) * C - mid
			var l := Vector2(maxf(absf(d.dot(x)) - HALF.x, 0.0), maxf(absf(d.dot(y)) - HALF.y, 0.0))
			if l.length() < FAT[plan["in"][i][0]] and i not in broke: return i + 1
		return 0

	func home() -> bool:
		var r := Rect2(Vector2(plan.to[0], plan.to[1]) * C, Vector2(plan.to[2], plan.to[3]) * C)
		return r.has_point(a) and r.has_point(b)

	func auto() -> void: # it's been measured. It fits. He doesn't have to prove it to a robot
		var r := Vector2(plan.to[0] + plan.to[2] / 2.0, plan.to[1] + plan.to[3] / 2.0) * C
		a = r + Vector2(0, LONG / 2.0)
		b = r - Vector2(0, LONG / 2.0)

	func shove(d: Vector2) -> void:
		var p := (a if mine else b) + d
		var q := b if mine else a
		q = p - (p - q).normalized() * LONG
		var hit := hits(p, q)
		if hit != 0:
			for one: Vector2 in [Vector2(d.x, 0), Vector2(0, d.y)]: # along the wall, then
				if one.length() < d.length() * 0.3: continue
				var p2 := (a if mine else b) + one * 0.8
				var q2 := p2 - (p2 - (b if mine else a)).normalized() * LONG
				if hits(p2, q2) == 0:
					_lay(p2, q2)
					break
			if clear > Settings.by(0.7, 0.45) and d.length() > 0.004: _knock(hit)
			clear = 0.0
			return
		_lay(p, q)

	func _lay(p: Vector2, q: Vector2) -> void:
		a = p if mine else q
		b = q if mine else p

	func _knock(hit: int) -> void:
		knocks += 1
		said = Fresh.of(OW)
		if hit > 0:
			var what: String = plan["in"][hit - 1][0]
			if what == "vase":
				broke.append(hit - 1)
				bits[hit - 1].hide()
				knocks += 1
				said = Fresh.of(["That was a vase. It's a PUZZLE now.", "It was like that. It was like that when we GOT here.", "That one was the ugly one. I'm nearly sure."])
				Sound.play("slam", -4.0)
			elif what == "cat": said = "The cat isn't moving. The cat's NEVER going to move."
		said_t = 3.0
		Sound.play("thud", -4.0)

	func step(dt: float) -> void:
		if ended: return
		clock += dt
		said_t -= dt
		clear += dt
		var s := Controls.stick()
		if s.length() > 0.1: shove(s.limit_length(1.0) * FAST * dt)
		for m: Person in men: m.speed = 1.4 if s.length() > 0.1 else 0.0
		_place()
		if home():
			var n := knocks / (2 if Settings.easy else 1)
			var late := clock > float(plan.par) * Settings.by(2.0, 1.25)
			said = "It's in. It's straight. Nobody touch it."
			said_t = 9.0
			Sound.play("good")
			end(3.0 if n <= 2 and not late else 2.0 if n <= 5 else 1.0, 0.1 if robot else 2.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		if Mini.pressed(e):
			mine = not mine
			Sound.play("clunk", -8.0)
		elif e.is_action_pressed("g_back"):
			said = "I can't put it down here. I'd have to live here."
			said_t = 2.5
			return # and on to the pause menu, which has the way out
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("THE COUCH", "%s: walk your end          %s: change ends" % [Controls.key("move"), Controls.key("use")])
		var p := area.position
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		draw_texture_rect(view.get_texture(), Rect2(p + Vector2(16, 54), Vector2(848, 424)), false)
		var cam := view.get_camera_3d()
		var at: Vector2 = p + Vector2(16, 54) + cam.unproject_position(men[0 if mine else 1].position + Vector3(0, 2.0, 0)) * 2.0
		draw_colored_polygon(PackedVector2Array([at + Vector2(-9, -12), at + Vector2(9, -12), at]), UI.GREEN)
		var late := clock > float(plan.par) * Settings.by(2.0, 1.25)
		text(p + Vector2(420, 38), "Knocks: %d" % knocks, 21, UI.TEXT if knocks <= (5 if Settings.easy else 2) else UI.AMBER)
		text(p + Vector2(580, 38), "%d:%02d" % [int(clock) / 60, int(clock) % 60], 21, UI.TEXT if not late else UI.AMBER)
		text(p + Vector2(660, 38), ("You've got it" if mine else "%s has it" % (o.who as String).get_slice(" ", (o.who as String).count(" "))), 21, UI.GREEN)
		if said_t > 0.0:
			var w := Kit.hand.get_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x
			draw_rect(Rect2(p + Vector2(440 - w / 2 - 14, 440), Vector2(w + 28, 34)), Color(0, 0, 0, 0.72))
			middle(p + Vector2(440, 465), said, 24, UI.TEXT, Kit.hand)


class Bag extends Mini:
	## One paper bag. Everything comes down the belt, and it all has to go in. Eggs go on TOP.
	const W := 5
	const H := 8
	## how wide, how tall, how heavy (3 is enough to flatten somebody's eggs), will it squash, what it says on it
	const THINGS := {
		"eggs": [2, 1, 1, true, "Eggs"], "bread": [3, 1, 1, true, "Bread"], "chips": [2, 2, 1, true, "Chips"], "bulb": [1, 1, 1, true, "A light bulb"], "cake": [2, 2, 1, true, "Cake"], "peach": [1, 1, 1, true, "A peach"],
		"milk": [1, 2, 3, false, "Milk"], "can": [1, 1, 3, false, "Beans"], "melon": [2, 2, 3, false, "A melon"], "turkey": [3, 2, 3, false, "A turkey"], "litter": [2, 3, 3, false, "Cat litter"], "soda": [1, 2, 3, false, "Mountain Fizz"],
		"cereal": [2, 3, 1, false, "Cereal"], "roll": [2, 2, 1, false, "Toilet paper"], "pizza": [3, 1, 2, false, "A pizza, flat"], "stick": [4, 1, 1, false, "A long bread"], "jar": [1, 1, 2, false, "Pickles"], "noodle": [2, 1, 1, false, "Noodles"]}
	var line: Array = []
	var n := 0
	var x := 1
	var up := false # on its end
	var cells: Dictionary = {} # Vector2i: which thing it is, by its number
	var placed: Array = [] # [kind, node, squashed, cells]
	var faults := 0
	var bags := 1
	var clock := 0.0
	var drop := 0.0 # how far it's still got to fall
	var said := ""
	var said_t := 0.0
	var view: SubViewport
	var held: Node3D
	var queue: Array = []
	var falling: Node3D

	func begin() -> void:
		line = o.list.duplicate()
		if not o.has("still"): line.shuffle()
		for i in line.size(): # never something that squashes first thing. That's just mean
			if not THINGS[line[i]][3]:
				var f: String = line[0]
				line[0] = line[i]
				line[i] = f
				break
		_build()
		_next(0)
		if o.has("show"): for i in line.size() - 4: auto() # for the pictures

	func _build() -> void:
		view = SubViewport.new()
		view.size = Vector2i(424, 212)
		view.own_world_3d = true
		view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		add_child(view)
		var cam := Camera3D.new()
		cam.projection = Camera3D.PROJECTION_ORTHOGONAL
		cam.size = 11.4
		view.add_child(cam)
		cam.look_at_from_position(Vector3(5.6, 1007.4, 20), Vector3(5.6, 1005.0, 0))
		var we := WorldEnvironment.new()
		we.environment = Environment.new()
		we.environment.background_mode = Environment.BG_COLOR
		we.environment.background_color = Color("2a3a38")
		we.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		we.environment.ambient_light_color = Color("b0b8b8")
		we.environment.ambient_light_energy = 0.62
		view.add_child(we)
		var sun := DirectionalLight3D.new()
		sun.rotation_degrees = Vector3(-42, 28, 0)
		sun.light_color = Color("fff4e0")
		sun.light_energy = 1.05
		sun.shadow_enabled = true
		view.add_child(sun)
		var shop := Kit.prop("od_till", {})
		shop.position = Vector3(0, 1000, 0)
		view.add_child(shop)

	func size_of(k: String, on_end: bool) -> Vector2i:
		return Vector2i(THINGS[k][1], THINGS[k][0]) if on_end else Vector2i(THINGS[k][0], THINGS[k][1])

	func _thing(k: String) -> Node3D:
		var m := Kit.prop("od_item", {"k": k})
		view.add_child(m)
		return m

	func _sit(m: Node3D, k: String, on_end: bool, c: Vector2, z := 0.0) -> void: # c is its bottom left square
		var s := size_of(k, on_end)
		m.position = Vector3(c.x + s.x / 2.0, 1000.35 + c.y + s.y / 2.0, z)
		m.rotation.z = PI / 2 if on_end else 0.0

	func _next(i: int) -> void:
		n = i
		clock = 0.0
		up = false
		if held:
			held.queue_free()
			held = null
		for m: Node3D in queue: m.queue_free()
		queue.clear()
		if n >= line.size(): return
		held = _thing(line[n])
		x = clampi(x, 0, W - size_of(line[n], up).x)
		for j in range(1, 4):
			if n + j < line.size():
				var m := _thing(line[n + j])
				_sit(m, line[n + j], false, Vector2(6.4 + (j - 1) * 3.3 + (3.0 - THINGS[line[n + j]][0]) / 2.0, 2.05))
				queue.append(m)

	## How far down it goes, or -1 if it doesn't fit in this bag.
	func rest_at(k: String, on_end: bool, c: int) -> int:
		var s := size_of(k, on_end)
		var y := H
		while y > 0 and _free(c, y - 1, s): y -= 1
		return y if y + s.y <= H else -1

	func _free(c: int, y: int, s: Vector2i) -> bool:
		for i in s.x:
			for j in s.y:
				if cells.has(Vector2i(c + i, y + j)): return false
		return true

	## What's right under it, there.
	func under(k: String, on_end: bool, c: int, y: int) -> Array:
		var out: Array = []
		for i in size_of(k, on_end).x:
			var u: int = cells.get(Vector2i(c + i, y - 1), -1)
			if u >= 0 and u not in out: out.append(u)
		return out

	func let_go() -> void:
		var k: String = line[n]
		var y := rest_at(k, up, x)
		if y < 0:
			var any := false
			for c in W:
				for e in 2: if c + size_of(k, e == 1).x <= W and rest_at(k, e == 1, c) >= 0: any = true
			if any and clock < _long():
				said = "Not there. It'd fall on my foot."
				said_t = 2.0
				Sound.play("bonk", -8.0)
				return
			_new_bag()
			y = rest_at(k, up, x)
		for u: int in under(k, up, x, y):
			if THINGS[placed[u][0]][3] and not placed[u][2] and THINGS[k][2] >= 3:
				placed[u][2] = true
				placed[u][1].scale.y = 0.55 if absf(placed[u][1].rotation.z) < 0.1 else 1.0
				placed[u][1].scale.x = 0.55 if absf(placed[u][1].rotation.z) > 0.1 else 1.0
				faults += 1
				said = {"eggs": "I've made an omelet. In a bag.", "bulb": "That was a light bulb. It's had its last idea.", "cake": "The cake's still a cake. It's just a FLAT cake.", "bread": "It's a pita now. That's an UPGRADE."}.get(placed[u][0], "It's fine. It's PRE-crushed.")
				said_t = 3.0
				Sound.play("munch")
		var s := size_of(k, up)
		for i in s.x:
			for j in s.y: cells[Vector2i(x + i, y + j)] = placed.size()
		var m := _thing(k)
		_sit(m, k, up, Vector2(x, y))
		placed.append([k, m, false])
		if falling and drop > 0.0: falling.position.y -= drop # the last one's still on its way
		falling = m
		drop = H + 0.6 - y
		m.position.y += drop
		Sound.play("thump", -8.0)
		_next(n + 1)
		if n >= line.size():
			var f := faults + (bags - 1)
			said = "One bag. ONE. They'll talk about this bag." if f == 0 else "It's all in. Carry it by the bottom. Don't ask."
			said_t = 9.0
			Sound.play("good" if f < 2 else "clunk")
			end(3.0 if f == 0 else 2.0 if f == 1 else 1.0 if f <= 3 else 0.0, 0.1 if robot else 2.4)

	func _new_bag() -> void:
		bags += 1
		for q: Array in placed: q[1].queue_free()
		placed.clear()
		cells.clear()
		falling = null
		said = "It's full. I'll need ANOTHER bag. They charge me for those."
		said_t = 3.0
		Sound.play("paper")

	func _long() -> float:
		return Settings.by(20.0, 9.0)

	func auto() -> void:
		if n >= line.size() or ended: return
		var k: String = line[n]
		var best := [999.0, 0, false]
		for e in 2:
			for c in W - size_of(k, e == 1).x + 1:
				var y := rest_at(k, e == 1, c)
				if y < 0: continue
				var s := size_of(k, e == 1)
				var bad := float(y + s.y) + randf() * 0.3
				for i in s.x:
					for j in y: if not cells.has(Vector2i(c + i, j)): bad += 1.6
				for u: int in under(k, e == 1, c, y): if THINGS[placed[u][0]][3] and THINGS[k][2] >= 3: bad += 12.0
				if bad < best[0]: best = [bad, c, e == 1]
		x = best[1]
		up = best[2]
		let_go()

	func step(dt: float) -> void:
		said_t -= dt
		if falling and drop > 0.0:
			var d := minf(drop, dt * 26.0)
			drop -= d
			falling.position.y -= d
		if ended or n >= line.size(): return
		clock += dt
		_sit(held, line[n], up, Vector2(x, H + 0.7 + sin(t * 4.0) * 0.08))
		if clock >= _long(): let_go()

	func rolls() -> Array: return ["left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3 or n >= line.size(): return
		var s := size_of(line[n], up)
		if e.is_action_pressed("g_left"): x = maxi(0, x - 1)
		elif e.is_action_pressed("g_right"): x = mini(W - s.x, x + 1)
		elif e.is_action_pressed("g_up") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_RIGHT:
			up = not up
			x = mini(x, W - size_of(line[n], up).x)
			Sound.play("tick", -8.0)
		elif e is InputEventMouseMotion:
			var wide := 848.0 / 22.8
			x = clampi(int(floorf((mouse_at(e).x - area.position.x - 16.0) / wide - 5.8 - (s.x - 1) / 2.0)), 0, W - s.x)
			return
		elif Mini.pressed(e) or e.is_action_pressed("g_down"): let_go()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("ONE BAG", "left, right: over it     up: stand it on its end     %s: in it goes" % Controls.key("use"))
		var p := area.position
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		draw_texture_rect(view.get_texture(), Rect2(p + Vector2(16, 54), Vector2(848, 424)), false)
		text(p + Vector2(300, 38), "%d to go" % (line.size() - n), 21, UI.TEXT)
		text(p + Vector2(430, 38), "Squashed: %d" % faults, 21, UI.TEXT if faults == 0 else UI.AMBER)
		text(p + Vector2(600, 38), "Bags: %d" % bags, 21, UI.TEXT if bags == 1 else UI.AMBER)
		if n < line.size() and not ended:
			bar(p + Vector2(700, 24), 160.0, 1.0 - clock / _long(), UI.GREEN if clock < _long() * 0.6 else UI.AMBER)
			var q: Array = THINGS[line[n]]
			text(p + Vector2(440, 96), q[4], 27, UI.TEXT, Kit.bold)
			text(p + Vector2(440, 124), "It'll squash. Nothing heavy on top." if q[3] else "It's heavy." if q[2] >= 3 else "It doesn't mind where it goes.", 20, Color("ffb09a") if q[3] else UI.AMBER if q[2] >= 3 else UI.DIM)
		if said_t > 0.0:
			var w := Kit.hand.get_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x
			draw_rect(Rect2(p + Vector2(640 - w / 2 - 14, 190), Vector2(w + 28, 34)), Color(0, 0, 0, 0.72))
			middle(p + Vector2(640, 215), said, 24, UI.TEXT, Kit.hand)


class Wash extends Mini:
	## Sixty years of dirt, one tank of water. There's always something under it.
	const W := 212
	const H := 100
	const PX := 4.0
	const R := 9
	const WINDOW := {"dot": Vector2(140, 44), "wanda": Vector2(12, 8), "quill": Vector2(172, 12), "dale": Vector2(172, 8), "carl": Vector2(10, 42), "gary": Vector2(8, 8), "gus": Vector2(104, 6), "mom": Vector2(108, 10)} # whoever painted it went round it
	var muck: Image
	var tough: Image
	var tex: ImageTexture
	var paint: SubViewport
	var at := Vector2(106, 50)
	var all := 1.0
	var gone := 0.0
	var tank := 1.0
	var on := false
	var home := Rect2() # somebody's window. It's open
	var cross := 0.0
	var wet := 0.0
	var said := ""
	var said_t := 0.0
	var drops: Array = []
	var _go := Vector2.ZERO

	func begin() -> void:
		var rng := RandomNumberGenerator.new()
		rng.seed = hash(o.wall)
		var thick := FastNoiseLite.new()
		thick.seed = rng.randi()
		thick.frequency = 0.03
		var fine := FastNoiseLite.new()
		fine.seed = rng.randi()
		fine.frequency = 0.16
		home = Rect2(WINDOW[o.wall], Vector2(26, 24))
		muck = Image.create(W, H, false, Image.FORMAT_RGBA8)
		tough = Image.create(W, H, false, Image.FORMAT_RF)
		for y in H:
			for x in W:
				if home.has_point(Vector2(x, y)): continue
				var n := thick.get_noise_2d(x, y)
				var f := fine.get_noise_2d(x, y)
				var moss := n > 0.16
				var c := Color("4a5a30").lerp(Color("2e4224"), clampf(f + 0.5, 0, 1)) if moss else Color("4c4238").lerp(Color("2c2622"), clampf(f + 0.5, 0, 1))
				c.a = 0.97
				muck.set_pixel(x, y, c)
				tough.set_pixel(x, y, Color(2.1 if moss else 1.0, 0, 0))
				all += 1.0
		if o.has("show"): muck.fill(Color(0, 0, 0, 0)) # for the pictures
		tex = ImageTexture.create_from_image(muck)

	func spray(dt: float) -> void:
		var c := Vector2i(at)
		var hit := false
		for y in range(maxi(0, c.y - R), mini(H, c.y + R + 1)):
			for x in range(maxi(0, c.x - R), mini(W, c.x + R + 1)):
				var d := Vector2(x - c.x, y - c.y).length()
				if d > R: continue
				if home.has_point(Vector2(x, y)):
					hit = true
					continue
				var q := muck.get_pixel(x, y)
				if q.a <= 0.0: continue
				q.a -= dt * (5.4 - d * 0.32) / tough.get_pixel(x, y).r
				if q.a < 0.12:
					q.a = 0.0
					gone += 1.0
				muck.set_pixel(x, y, q)
		if hit: cross += dt
		if hit and cross > 0.35 and wet <= 0.0:
			wet = 2.6
			cross = 0.0
			tank = maxf(0.0, tank - 0.06)
			said = Fresh.of(["HEY! I'm having a bath in here! ...Oh.", "I'd just hung that washing.", "Is it raining? It's raining sideways.", "My SOUP! ...There's more of it now."])
			said_t = 3.0
			Sound.play("splash")

	func auto() -> void: # up and down, like a man with a plan
		on = true
		if _go == Vector2.ZERO: _go = Vector2(1, 0); at = Vector2(4, 8)
		for i in 12:
			var next_ := at + Vector2(_go.x * 4.0, 0)
			if next_.x > W - 4 or next_.x < 4:
				_go.x = -_go.x
				at.y += 13.0
				if at.y > H: at.y = 8.0
			elif home.grow(R).has_point(next_): at = next_ + Vector2(_go.x * 3.0, 0)
			else:
				at = next_
				spray(0.11)
				tank = maxf(0.0, tank - 0.0009)

	func step(dt: float) -> void:
		said_t -= dt
		wet -= dt
		if ended: return
		dt = minf(dt, 0.05)
		if not robot:
			at = (at + Controls.stick() * dt * 62.0).clamp(Vector2.ZERO, Vector2(W - 1, H - 1))
			on = Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		if on and tank > 0.0 and t > 0.4:
			if not robot: spray(dt)
			tank = maxf(0.0, tank - dt / Settings.by(80.0, 52.0))
			if fmod(t, 0.5) < dt: Sound.play("rain", -22.0)
			for i in 3: drops.append([at * PX, Vector2(randf_range(-90, 90), randf_range(-130, 20)), 0.4])
		tex.update(muck)
		for d: Array in drops.duplicate():
			d[0] += d[1] * dt
			d[1].y += 420.0 * dt
			d[2] -= dt
			if d[2] <= 0.0: drops.erase(d)
		var k := gone / all
		if k > 0.975 or tank <= 0.0:
			said = o.get("found", "") if k > 0.6 else "That's the water. That's ALL the water. It's... cleaner."
			said_t = 9.0
			if k > 0.6: # the last of it runs off by itself
				muck.fill(Color(0, 0, 0, 0))
				tex.update(muck)
			Sound.play("good" if k > 0.6 else "clunk")
			end(3.0 if k > 0.93 else 2.0 if k > 0.8 else 1.0 if k > 0.6 else 0.0, 0.1 if robot else 4.5)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		if e is InputEventMouseMotion: at = ((mouse_at(e) - area.position - Vector2(16, 60)) / PX).clamp(Vector2.ZERO, Vector2(W - 1, H - 1))
		elif Mini.pressed(e): pass
		else: return
		get_viewport().set_input_as_handled()

	var wall_: Scenery
	var lit: Scenery
	var dark: Scenery
	var gun: Scenery

	func _wall() -> void:
		wall_ = Scenery.new(self, Vector2(W, H) * PX, H * PX, {"tilt": 0.0})
		wall_.m.box(wall_.wall_at(W * PX / 2.0, H * PX / 2.0, -0.05), Vector3(11.6, 5.6, 0.1), Color("b89a80"), 2)
		for i in 2:
			var b := Kit.Mesher.new().box(Vector3(0, 0.64, 0), Vector3(1.387, 1.28, 0.1), Color("e8e0d0")).box(Vector3(0, 0.64, 0.02), Vector3(1.2, 1.09, 0.1), Color("ffd890") if i == 0 else Color("a8c8e8"), 0, 0.4 if i == 0 else 0.1)
			for x: float in [-1.0, 1.0]: for k in 3: b.bar(Vector3(x * (0.54 - k * 0.11), 1.16, 0.1), Vector3(x * (0.56 - k * 0.03), 0.14, 0.1), 0.07, Color("c86a6a").lightened(k * 0.05), 15)
			b.box(Vector3(0, 0.02, 0.12), Vector3(1.5, 0.08, 0.24), Color("d8d0c0"))
			var one_ := Scenery.alone(self, Kit.show(b.done()), Vector2(150, 120), {"tilt": 0.0})
			if i == 0: lit = one_
			else: dark = one_
		gun = Scenery.alone(self, Kit.show(Kit.Mesher.new().at(Vector3(0, 0.45, 0), Vector3.ZERO).bar(Vector3(0, -0.1, 0), Vector3(0, 0.42, 0), 0.1, Color("e8c040")).bar(Vector3(0, 0.42, 0), Vector3(0, 0.7, 0), 0.05, Color("3a3a40")).ball(Vector3(0.08, 0.16, 0.08), Vector3(0.19, 0.16, 0.16), Color("ecc4aa")).bar(Vector3(0.14, 0.08, 0), Vector3(0.44, -0.5, 0), 0.17, Color("2b2a30"), 15, 0, 10, 0.2).done()), Vector2(130, 100), {"tilt": 0.0})

	func _draw() -> void:
		frame("A WALL", "%s: where          hold %s: SPRAY" % [Controls.key("move"), Controls.key("use")])
		var p := area.position + Vector2(16, 60)
		var r := Rect2(p, Vector2(W, H) * PX)
		if wall_ == null: _wall()
		wall_.show(self, p)
		draw_set_transform(p)
		OddWalls.draw(self, o.wall)
		draw_set_transform(Vector2.ZERO)
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		draw_texture_rect(tex, r, false)
		var h := Rect2(p + home.position * PX, home.size * PX) # it's lit, it's got curtains, and somebody's in
		(lit if wet <= 0.0 else dark).stand(self, Vector2(h.get_center().x, h.end.y + 10))
		if wet > 0.0: Dolls.bust(self, {"dot": "Dot", "wanda": "Wanda", "quill": "Ms. Quill", "dale": "Dale", "carl": "Carl", "gary": "Gary", "gus": "Gus", "mom": "Mom"}.get(o.wall, "Dot"), h.get_center() + Vector2(0, 8), 17.0, {"lids": 0.4, "gape": 0.9, "clip": h.grow(-7)})
		for d: Array in drops: draw_circle(p + d[0], 2.6, Color(0.85, 0.95, 1.0, 0.8))
		var c := p + at * PX
		if not ended:
			var from := p + Vector2(clampf(at.x * PX * 0.6 + 170, 60, 790), 356)
			if on and tank > 0.0: for i in 5: draw_line(from + from.direction_to(c) * 24.0, c + Vector2((i - 2) * 11, sin(t * 40.0 + i) * 6), Color(0.85, 0.95, 1.0, 0.35), 3.0)
			draw_arc(c, R * PX, 0, TAU, 28, Color(1, 1, 1, 0.75 if on else 0.4), 2.0)
			gun.turned(self, from, (c - from).angle() + PI / 2.0, Vector2(0, 60), r)
		text(area.position + Vector2(300, 38), "Clean: %d%%" % mini(100, int(gone / all * 100.0 + 0.5)), 21, UI.TEXT)
		text(area.position + Vector2(470, 38), "WATER", 18, UI.DIM)
		bar(area.position + Vector2(536, 24), 320.0, tank, Color("6ab8e8") if tank > 0.25 else UI.AMBER)
		if said_t > 0.0 and said != "":
			var w := minf(780.0, Kit.hand.get_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x)
			draw_rect(Rect2(Vector2(area.get_center().x - w / 2 - 14, r.end.y - 50), Vector2(w + 28, 38)), Color(0, 0, 0, 0.78))
			middle(Vector2(area.get_center().x, r.end.y - 23), said, 24, UI.TEXT, Kit.hand)

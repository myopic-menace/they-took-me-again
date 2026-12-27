class_name ConGames
## The small games at ConCon (concon.gd): the line, the tote, the comment, the nachos, the quiz, the costume and the runway.

const SKIN := Color("ecc4aa")
const COAT := Color("2b2a30")
const HAIR := Color("6a4a2c")
const RED := Color("ff6a5a")

## Names for the board in the lobby, and what each one is for.
const LIST := [
	["line", "The Line", "Don't lose your place. Don't make a friend."],
	["tote", "The Tote", "It's free. It's all free."],
	["comment", "More Of A Comment", "Three hundred people. One microphone. No question."],
	["nachos", "The Aisle", "One tray of nachos. Eight lanes of wings."],
	["quiz", "The Quasar Quiz", "Eleven episodes. I've seen all twelve."],
	["costume", "The Costume", "Three judges, one roll of tape."],
	["runway", "The Runway", "Pose like nobody's judging. They're judging."],
]


static func play(which: String, o := {}) -> Mini:
	return {"line": Line, "tote": Tote, "comment": Comment, "nachos": Aisle, "quiz": Quiz, "costume": Costume, "runway": Runway}[which].new(o)


## A number, by how hard he likes it. The harder levels are worked out from these two.
static func by(gentle: float, regular: float) -> float:
	return Settings.call("by", gentle, regular) if Settings.has_method("by") else gentle if Settings.easy else regular


## Somebody in a crowd, by their colors. `hat` is "", "fedora", "wings", "cone", "horns", "helmet" or "curlers". Somebody he knows goes by name: Dolls.draw.
static func body(m: Mini, at: Vector2, k: float, top: Color, skin: Color, hair: Color, hat := "", face := 1.0) -> void:
	if hat == "wings":
		m.draw_set_transform(at, 0.0, Vector2(k, k))
		for z: float in [-1.0, 1.0]: # folded a bit, there are people next to them
			var w := PackedVector2Array([Vector2(z * 12, -80), Vector2(z * 40, -118), Vector2(z * 47, -78), Vector2(z * 36, -58), Vector2(z * 38, -34), Vector2(z * 12, -44)])
			m.draw_colored_polygon(w, Color("9aa6dc"))
			for q in w.slice(1): m.draw_line(w[0].lerp(w[5], 0.4), q, Color("d8dcf0"), 2.0)
			m.draw_polyline(w + w.slice(0, 1), Color("4a5290"), 2.5)
		m.draw_set_transform(Vector2.ZERO)
	var look := Dolls.stranger(top, skin, hair, {"fedora": "fedora", "cone": "cone", "horns": "viking", "helmet": "bowl"}.get(hat, ""))
	if hat == "curlers": look = Cast.look("Mom") # she's the only one who'd go out in them
	Dolls.draw(m, look, at, k, {"face": signf(face)})


## Him, from the side, with his ponytail.
static func norb(m: Mini, at: Vector2, k: float, face := 1.0, hat := true, turn := 0.0) -> void:
	Dolls.draw(m, Dolls.him() if hat else Dolls.him().merged({"hat": ""}, true), at, k, {"face": signf(face), "tip": turn})


static func bubble(m: Mini, at: Vector2, w: String, c: Color, px := 21) -> void:
	var wide := Kit.bold.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x + 26
	var x := clampf(at.x - wide / 2, m.area.position.x + 8, m.area.end.x - wide - 8)
	var r := Rect2(x, at.y - px - 4, wide, px + 15)
	m.draw_rect(r, Color(0.04, 0.04, 0.05, 0.92))
	m.draw_rect(r, c, false, 2)
	m.text(Vector2(x + 13, at.y + 1), w, px, UI.TEXT, Kit.bold)


# ================================================================ the line

class Line extends Mini:
	## Step up when there's a gap, and not before. Stop anybody who's cutting in. Not everybody is.
	const CUTTERS := [["Oh, is this the line?", "I'm just looking at the sign."], ["My friend's up there. Somewhere.", "You look like somebody's friend."], ["I'm only small.", "I was here in spirit."], ["Is that a UFO?", "Made you look."]]
	const STAFF := ["Staff. Coming through.", "Water? No? Okay.", "Watch the cable.", "Lost child. He's thirty."]
	const BEHIND := ["How long have YOU been here?", "What's it a line for?", "I've named my spot.", "Is that the front? No. That's a different front.", "I met my wife in this line.", "Somebody up there's got a tent."]
	const TOPS := ["a8492e", "3f6a8f", "6a8a4a", "8a5a9a", "c8963a", "4a4a5a", "b85a7a", "3f8f8a"]
	const HATS := ["", "horns", "", "wings", "cone", "", "helmet", ""]
	var place := 24
	var from := 24
	var gap := 0.0 # how far ahead the next back is, in people
	var next := 1.2
	var late := 0.0
	var slips := 0
	var bumps := 0
	var who := 0 # 0 nobody, 1 somebody cutting in, 2 somebody who works here
	var come := 0.0
	var soon := 4.0
	var line := 0
	var said := ""
	var said_t := 0.0
	var said_c := UI.GREEN
	var walk := 0.0

	func matters() -> int: return 1

	func begin() -> void:
		from = int(o.get("place", ConGames.by(16, 20)))
		place = from

	func auto() -> void:
		place = 0
		end(1.0)

	func tell(w: String, c: Color) -> void:
		said = w
		said_t = 1.7
		said_c = c

	func quick() -> float: return ConGames.by(2.5, 1.75)

	func back(why: String) -> void:
		place += 1
		slips += 1
		Sound.play("bad", -4.0)
		tell(why, RED)
		if slips >= 12 and not ended: # everybody's very kind about it
			tell("They've passed me to the front. Over their heads. Like a sandwich.", UI.AMBER)
			end(0.15, 2.0)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		said_t = maxf(0.0, said_t - dt)
		walk = maxf(0.0, walk - dt * 3.0)
		next -= dt
		if next <= 0.0 and gap < 1.6:
			gap += 1.0
			next = randf_range(0.8, 2.6)
			Sound.play("step", -14.0)
		if gap >= 1.0:
			late += dt
			if late > quick() * 1.5:
				late = 0.0
				gap -= 1.0
				back("Somebody's filled the gap. With themselves.")
		else: late = 0.0
		if who == 0:
			soon -= dt
			if soon <= 0.0:
				who = 1 if randf() < 0.64 else 2
				line = randi() % (CUTTERS.size() if who == 1 else STAFF.size())
				come = 0.0
		else:
			come += dt / quick()
			if come >= 1.0:
				if who == 1: back("He's in. He got in. He's in FRONT of me.")
				away()
		if place <= 0:
			Sound.play("win")
			end(clampf(1.0 - slips * 0.12 - bumps * 0.05, 0.2, 1.0), 0.7)

	func away() -> void:
		who = 0
		soon = randf_range(1.6, 4.2) * ConGames.by(1.3, 1.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or (e is InputEventKey and e.echo): return
		if e.is_action_pressed("g_right"):
			get_viewport().set_input_as_handled()
			if gap >= 1.0:
				gap -= 1.0
				late = 0.0
				place -= 1
				walk = 1.0
				Sound.play("step", -6.0)
			else:
				bumps += 1
				Sound.play("squeak", -6.0)
				tell(["That's his back. I've touched his back.", "Sorry. SORRY. I thought you'd moved.", "I'm breathing on him. He knows."][bumps % 3], UI.AMBER)
				if bumps % 4 == 0: back("\"You go behind me now.\" I'm behind him now.")
		elif pressed(e):
			get_viewport().set_input_as_handled()
			if who == 1:
				Sound.play("good", -4.0)
				tell(["The line starts BACK THERE.", "Excuse me. There's a system.", "I've been here since FIVE, sir.", "Do you see this spot? It's got my NAME on it."][line], UI.GREEN)
				away()
			elif who == 2:
				tell("That was a volunteer. I shouted at a volunteer.", RED)
				back("She's put me back one. That's fair.")
				away()

	var hall: Scenery
	var was := -1.0

	func _hall() -> void: # all of it, however long the line is. He goes by it to the left
		hall = Scenery.new(self, Vector2(876, 410), 274, {"sky": Looker.sky(Color("a8c8dc"))})
		var long := (from + 2) * 74.0 + 900.0
		var mid := 876.0 - long / 2.0
		hall.m.box(hall.floor_at(mid, 274) + Vector3(0, 1.7, -0.3), Vector3(long / 75.0, 3.4, 0.6), Color("a8b4bc"), 13).box(hall.floor_at(mid, 274) + Vector3(0, 3.42, -0.25), Vector3(long / 75.0, 0.16, 0.8), Looker.ground(Color("5a6874"), 0.9))
		hall.m.box(hall.floor_at(mid, 330) + Vector3(0, -0.04, 0), Vector3(long / 75.0, 0.1, 12), Looker.ground(Color("a09c92"), 0.5), 13)
		for i in int(long / 150.0):
			var x := 800.0 - i * 150.0
			if x < 520.0 and x > 330.0: continue
			hall.m.box(hall.wall_at(x, 150, 0.02), Vector3(1.2, 1.3, 0.06), Color("e8e4da")).box(hall.wall_at(x, 150, 0.04), Vector3(1.08, 1.18, 0.06), [Color("4a6a8a"), Color("7a4a8a"), Color("4a6a8a"), Color("a85a3a")][i % 4], 0, 0.05)
			if i % 4 == 1: hall.m.ball(hall.wall_at(x, 150, 0.08), Vector3(0.3, 0.38, 0.04), Color("8ad8a0")).ball(hall.wall_at(x - 9, 147, 0.12), Vector3(0.08, 0.12, 0.03), Color("16161a")).ball(hall.wall_at(x + 9, 147, 0.12), Vector3(0.08, 0.12, 0.03), Color("16161a"))
			elif i % 4 == 3: hall.m.bar(hall.wall_at(x - 20, 180, 0.1), hall.wall_at(x + 12, 126, 0.1), 0.09, Color("e8e4da"), 0, 0, 9, 0.02).ball(hall.wall_at(x + 24, 122, 0.08), Vector3(0.09, 0.09, 0.03), Color("ffe08a"), 0, 0.5)
			else: hall.m.box(hall.wall_at(x, 150, 0.07), Vector3(0.05, 1.18, 0.04), Color("e8e4da"))
		for i in int(long / 148.0) + 1: # and the rope
			var x := 860.0 - i * 148.0
			hall.m.cyl(hall.floor_at(x, 300), 0.14, 0.14, 0.05, Color("c8a040")).bar(hall.floor_at(x, 300), hall.floor_at(x, 300) + Vector3(0, 0.86, 0), 0.03, Color("c8a040")).ball(hall.floor_at(x, 300) + Vector3(0, 0.9, 0), Vector3.ONE * 0.06, Color("c8a040"))
			for k in 6:
				var u := k / 6.0
				var v := (k + 1) / 6.0
				hall.m.bar(hall.floor_at(x - 148.0 * u, 300) + Vector3(0, 0.82 - sin(u * PI) * 0.24, 0), hall.floor_at(x - 148.0 * v, 300) + Vector3(0, 0.82 - sin(v * PI) * 0.24, 0), 0.035, Color("a83a42"))
		hall.panel(Rect2(366, 58, 162, 216), Color("3a2a4a"), 0, 0.12).panel(Rect2(378, 70, 138, 204), Color("ffe8a8"), 0, 0.16, 0.7).panel(Rect2(442, 70, 8, 204), Color("3a2a4a"), 0, 0.2)
		hall.panel(Rect2(356, 24, 182, 32), Color("7a4a9a"), 0, 0.3)

	func _draw() -> void:
		frame("THE LINE", "%s right: step up, when there's room.   %s: send line cutters back. Yellow lanyards work here." % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		if hall == null: _hall()
		var on := (place + gap) * 74.0 # how far along the side of the building he's got
		if absf(on - was) > 0.2:
			was = on
			hall.near(Vector2(438.0 - on, 205.0), 1.0)
		hall.show(self, a + Vector2(2, 60))
		var me := a + Vector2(300, 440)
		for i in range(5, 0, -1): # the ones behind
			var q := me - Vector2(i * 74, 0)
			if q.x > a.x + 30: _one(q, place + i, 0.0)
		for i in range(1, mini(place, 8)):
			var q := me + Vector2((i + gap - walk * 0.0) * 74, 0)
			if q.x < area.end.x - 34: _one(q, place - i, 0.4)
		ConGames.norb(self, me - Vector2(walk * 60, absf(sin(walk * PI * 2)) * 5), 1.0)
		if gap >= 1.0 and not ended:
			var hurry := late / (quick() * 1.5)
			draw_rect(Rect2(me + Vector2(40, 4), Vector2(74 * minf(gap, 1.6), 8)), UI.GREEN.lerp(RED, hurry))
			shout(me + Vector2(84, -30), "GAP!", 24, UI.GREEN.lerp(RED, hurry), Kit.bold)
		if who > 0:
			var q := me + Vector2(lerpf(230, 66, come), lerpf(-120, 6, come))
			ConGames.body(self, q, 0.92, Color("5a6a9a") if who == 1 else Color("e8e4da"), Color("d8a888"), Color("5a3a24"), "", -1.0)
			if who == 2: draw_polyline(PackedVector2Array([q + Vector2(-13, -80), q + Vector2(0, -48), q + Vector2(13, -80)]), Color("ffd83a"), 5); draw_rect(Rect2(q + Vector2(-9, -50), Vector2(18, 13)), Color("ffd83a"))
			ConGames.bubble(self, q + Vector2(30, -168), CUTTERS[line][0] if who == 1 else STAFF[line], Color("ffd83a") if who == 2 else UI.AMBER)
		elif int(t / 4.0) % 2 == 0 and place > 3: ConGames.bubble(self, me + Vector2(-150, -166), BEHIND[int(t / 8.0) % BEHIND.size()], UI.LINE, 18)
		if said_t > 0.0: middle(a + Vector2(440, 494), said, 23, said_c, Kit.bold)
		text(a + Vector2(620, 40), "People in front: %d" % maxi(0, place), 24, UI.AMBER, Kit.bold)

	func _one(q: Vector2, n: int, _k: float) -> void:
		var i := absi(n * 7 + 3)
		ConGames.body(self, q + Vector2(0, sin(t * 2.0 + n) * 2.0), 0.95 + (i % 3) * 0.05, Color(TOPS[i % 8]), [Color("e8b898"), Color("a87250"), Color("7a5038"), Color("e4bca4")][i % 4], [Color("3a2a1c"), Color("c8a050"), Color("1e1a1c"), Color("a83a3a")][(i / 2) % 4], HATS[i % 8])


# ================================================================ the tote

class Tote extends Mini:
	## Everything's free, and the bag's this big. Whatever's cut up to fill it does fill it, so it can always be done.
	const W := 6
	const H := 6
	const NAMES := {2: ["Half a pen", "A sticker of a sticker", "One sock, \"PROMO\""], 3: ["Lanyard for your lanyard", "Foam finger (index)", "A coupon for a coupon"], 4: ["Rolled up poster", "\"Issue Zero\"", "Water bottle, no lid", "Stress cube"], 5: ["Inflatable sword", "Cardboard spaceship", "Calendar, last year's", "A second tote bag"], 6: ["The collector's box", "A box for the box", "Somebody's art. It's of me."]}
	const COLS := ["d8584a", "4a90c8", "e8b03a", "5aa86a", "a86ac0", "e88a4a", "4ab0a8", "c86a90", "8a8a5a", "6a7ad8"]
	var bits: Array = [] # {cells, name, at (or null), c}
	var hand := 0
	var cur := Vector2i(2, 2)
	var left := 90.0
	var all := 90.0
	var said := ""
	var said_t := 0.0
	var move := 0.0

	func matters() -> int: return 1

	func begin() -> void:
		all = ConGames.by(150, 105)
		left = all
		while bits.is_empty() or bits.size() > 9: # there's room for that many on the table
			bits = []
			_cut()

	func _cut() -> void:
		var free := {}
		for y in H:
			for x in W: free[Vector2i(x, y)] = true
		var sets: Array = []
		while not free.is_empty():
			var c: Vector2i = free.keys()[0]
			for k: Vector2i in free: # begin in the tightest corner, so there are fewer crumbs
				if _near(k, free).size() < _near(c, free).size(): c = k
			var got: Array = [c]
			free.erase(c)
			var want := randi_range(4, 6)
			while got.size() < want:
				var edge: Array = []
				for q: Vector2i in got: edge += _near(q, free)
				if edge.is_empty(): break
				var e: Vector2i = edge.pick_random()
				got.append(e)
				free.erase(e)
			if got.size() < 3 and not sets.is_empty(): # a crumb goes to a neighbor that has room
				var home := -1
				for i in sets.size():
					if sets[i].size() + got.size() <= 6 and sets[i].any(func(q: Vector2i) -> bool: return got.any(func(r: Vector2i) -> bool: return absi(q.x - r.x) + absi(q.y - r.y) == 1)): home = i
				if home >= 0:
					sets[home] += got
					continue
			sets.append(got)
		sets.shuffle()
		var used := {}
		for s: Array in sets:
			var l: Array = NAMES[clampi(s.size(), 2, 6)]
			var n := int(used.get(s.size(), randi() % l.size()))
			used[s.size()] = n + 1
			var b := {"cells": _tidy(s), "name": l[n % l.size()], "at": null, "c": Color(COLS[bits.size() % COLS.size()])}
			for i in randi() % 4: b.cells = _turned(b.cells)
			bits.append(b)

	func _near(c: Vector2i, free: Dictionary) -> Array:
		return [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)].map(func(d: Vector2i) -> Vector2i: return c + d).filter(func(q: Vector2i) -> bool: return free.has(q))

	func _tidy(s: Array) -> Array:
		var lo := Vector2i(99, 99)
		for q: Vector2i in s: lo = lo.min(q)
		return s.map(func(q: Vector2i) -> Vector2i: return q - lo)

	func _turned(s: Array) -> Array: return _tidy(s.map(func(q: Vector2i) -> Vector2i: return Vector2i(-q.y, q.x)))

	func _at(c: Vector2i) -> int:
		for i in bits.size():
			if bits[i].at != null and bits[i].cells.any(func(q: Vector2i) -> bool: return q + bits[i].at == c): return i
		return -1

	func fits() -> bool:
		if hand < 0: return false
		return bits[hand].cells.all(func(q: Vector2i) -> bool: return Rect2i(0, 0, W, H).has_point(q + cur) and _at(q + cur) < 0)

	func full() -> int:
		var n := 0
		for b: Dictionary in bits:
			if b.at != null: n += b.cells.size()
		return n

	func auto() -> void: end(1.0)

	func helped() -> void:
		all += 45.0
		left += 45.0

	func step(dt: float) -> void:
		if ended or t < 0.6: return
		said_t = maxf(0.0, said_t - dt)
		left -= dt
		if left < 10.0 and int(left) != int(left + dt): Sound.play("tick", -4.0)
		move -= dt
		var s := Controls.stick()
		if s.length() < 0.4: move = 0.0
		elif move <= 0.0:
			move = 0.16
			shift(Vector2i(roundi(s.x), 0) if absf(s.x) > absf(s.y) else Vector2i(0, roundi(s.y)))
		if left <= 0.0:
			var k := full() / float(W * H)
			Sound.play("ring")
			end(clampf(k * k, 0.1, 0.95), 0.9)

	func shift(d: Vector2i) -> void:
		var far := Vector2i(W - 1, H - 1)
		if hand >= 0:
			for q: Vector2i in bits[hand].cells: far = far.min(Vector2i(W - 1, H - 1) - q)
		cur = (cur + d).clamp(Vector2i.ZERO, far)

	func cycle(way: int) -> void:
		var out: Array = range(bits.size()).filter(func(i: int) -> bool: return bits[i].at == null)
		if out.is_empty(): return
		hand = out[posmod(out.find(hand) + way, out.size())] if hand in out else out[0]
		shift(Vector2i.ZERO)
		Sound.play("tick", -10.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or (e is InputEventKey and e.echo): return
		if e is InputEventMouseMotion:
			cur = Vector2i(((mouse_at(e) - grid().position) / 62.0).floor())
			shift(Vector2i.ZERO)
			return
		if e is InputEventMouseButton and e.pressed:
			if e.button_index == MOUSE_BUTTON_RIGHT: _spin()
			elif e.button_index == MOUSE_BUTTON_WHEEL_DOWN: cycle(1)
			elif e.button_index == MOUSE_BUTTON_WHEEL_UP: cycle(-1)
			elif e.button_index == MOUSE_BUTTON_LEFT:
				for i in bits.size():
					if bits[i].at == null and slot(i).has_point(mouse_at(e)):
						hand = i
						Sound.play("pick", -8.0)
						return
				if grid().has_point(mouse_at(e)): _use()
			return
		if e.is_action_pressed("g_next"): cycle(1)
		elif e.is_action_pressed("g_prev"): cycle(-1)
		elif e.is_action_pressed("g_lecture"): _spin()
		elif e.is_action_pressed("g_use"): _use()
		else: return
		get_viewport().set_input_as_handled()

	func _spin() -> void:
		if hand < 0: return
		bits[hand].cells = _turned(bits[hand].cells)
		shift(Vector2i.ZERO)
		Sound.play("whoosh", -12.0)

	func _use() -> void:
		if hand >= 0 and fits():
			bits[hand].at = cur
			Sound.play("thump", -4.0)
			said = Fresh.of(["It's in.", "That's coming home with me.", "I don't know what it is. It's mine.", "They were just HANDING it out.", "Free."])
			said_t = 1.4
			hand = -1
			if full() == W * H:
				Sound.play("win")
				said = "NOTHING'S getting out of there."
				said_t = 9.0
				end(1.0, 1.1)
				return
			cycle(1)
			return
		var i := _at(cur)
		if hand >= 0 and i < 0:
			for q: Vector2i in bits[hand].cells:
				if i < 0: i = _at(q + cur)
		if i >= 0: # take that one out again
			bits[i].at = null
			hand = i
			shift(Vector2i.ZERO)
			Sound.play("rustle", -4.0)
		else: Sound.play("bonk", -8.0)

	func grid() -> Rect2: return Rect2(area.position + Vector2(56, 86), Vector2(W, H) * 62.0)

	func slot(i: int) -> Rect2: return Rect2(area.position + Vector2(478 + (i % 3) * 128, 76 + (i / 3) * 104), Vector2(120, 97))

	func _draw() -> void:
		frame("THE TOTE", "%s moves   %s puts it in, or takes one out   %s turns it   %s/%s next one" % [Controls.key("move"), Controls.key("use"), Controls.key("lecture"), Controls.key("prev"), Controls.key("next")])
		var g := grid()
		draw_arc(Vector2(g.get_center().x, g.position.y + 6), 58, PI, TAU, 26, Color("b8a888"), 13)
		draw_rect(g.grow(14), Color("d8c8a4"))
		draw_rect(g.grow(4), Color("8a7a5c"))
		for y in H:
			for x in W: draw_rect(Rect2(g.position + Vector2(x, y) * 62.0 + Vector2(1.5, 1.5), Vector2(59, 59)), Color("4a4234"))
		for b: Dictionary in bits:
			if b.at != null: _bit(b, g.position + Vector2(b.at) * 62.0, 62.0, 1.0)
		if hand >= 0:
			_bit(bits[hand], g.position + Vector2(cur) * 62.0 + Vector2(-3, -5), 62.0, 0.85 if fits() else 0.45)
			for q: Vector2i in bits[hand].cells: draw_rect(Rect2(g.position + Vector2(cur + q) * 62.0 + Vector2(2, 2), Vector2(58, 58)), UI.GREEN if fits() else RED, false, 3)
		else: draw_rect(Rect2(g.position + Vector2(cur) * 62.0, Vector2(62, 62)), UI.GREEN, false, 3)
		for i in bits.size():
			var r := slot(i)
			draw_rect(r, Color(0.54, 1.0, 0.78, 0.14) if i == hand else Color(1, 1, 1, 0.04))
			draw_rect(r, UI.GREEN if i == hand else UI.LINE, false, 1.5)
			if bits[i].at == null:
				var far := Vector2i.ZERO
				for q: Vector2i in bits[i].cells: far = far.max(q + Vector2i.ONE)
				var k := minf(17.0, minf(110.0 / far.x, 88.0 / far.y))
				_bit(bits[i], r.get_center() - Vector2(far) * k / 2, k, 1.0)
			else: middle(r.get_center() + Vector2(0, 7), "in", 19, UI.DIM)
		if hand >= 0: text(area.position + Vector2(478, 420), bits[hand].name, 22, bits[hand].c.lightened(0.3), Kit.bold)
		bar(area.position + Vector2(478, 442), 376, left / all, UI.AMBER if left > 12.0 else RED)
		text(area.position + Vector2(478, 482), said if said_t > 0.0 else "They're closing the table.", 20, UI.TEXT if said_t > 0.0 else UI.DIM)
		text(area.position + Vector2(740, 40), "%d of %d" % [full(), W * H], 24, UI.AMBER, Kit.bold)

	func _bit(b: Dictionary, at: Vector2, k: float, a: float) -> void:
		var c: Color = b.c
		for q: Vector2i in b.cells: draw_rect(Rect2(at + Vector2(q) * k, Vector2(k, k)), Color(c.darkened(0.25), a))
		for q: Vector2i in b.cells: # joined up where they touch
			var r := Rect2(at + Vector2(q) * k + Vector2(2, 2), Vector2(k - 4, k - 4))
			if q + Vector2i(1, 0) in b.cells: r.size.x += 4
			if q + Vector2i(0, 1) in b.cells: r.size.y += 4
			draw_rect(r, Color(c, a))
			if k > 30.0: draw_circle(r.position + Vector2(9, 9), 3.5, Color(1, 1, 1, 0.35 * a))


# ================================================================ more of a comment

class Comment extends Mini:
	## Hold to talk. Let go before she looks up. Leave it too long and somebody else will have a question.
	const SPEECH := "Hi, yes, thank you. Big fan. First time, long time. So this isn't so much a question, it's more of a comment. I've actually written something. In episode four, at eleven minutes and six seconds, the Captain opens a door with his LEFT hand. But he lost the left hand in episode three. So either the show has made a mistake, or, and hear me out, he has a second, smaller hand that he doesn't talk about. I've drawn it. I've got copies. I'll wait while they go around. Now, part two."
	const LOOKS := ["Is there a question?", "Mm hm.", "There's a line behind you, sir.", "Shh. No. Sorry. Habit."]
	const OTHERS := ["Somebody behind me is INHALING.", "A man's got his hand up. A man with a folder.", "They're reaching for the mic!"]
	var n := 0.0
	var eye := 0.0 # nothing is down, one is looking right at him
	var state := 0 # down, about to, looking
	var clock := 2.4
	var hush_ := 0.0
	var strikes := 0
	var held := false
	var look := 0
	var flash := 0.0
	var fake := false

	func matters() -> int: return 1

	func most() -> int: return int(ConGames.by(4, 3))

	func auto() -> void:
		n = SPEECH.length()
		end(1.0)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		flash = maxf(0.0, flash - dt)
		held = Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		clock -= dt
		eye = move_toward(eye, [0.0, 0.5, 1.0][state], dt * 7.0)
		if clock <= 0.0:
			match state:
				0:
					state = 1
					fake = randf() < ConGames.by(0.02, 0.2)
					clock = ConGames.by(0.8, 0.52) * randf_range(0.9, 1.25)
					Sound.play("rustle", -8.0)
				1:
					state = 0 if fake else 2
					clock = randf_range(0.8, 1.7) if fake else randf_range(0.9, 1.6)
					look = (look + 1) % LOOKS.size()
				2:
					state = 0
					clock = randf_range(1.1, 3.0) * ConGames.by(1.2, 1.0)
		if held and flash <= 0.0:
			hush_ = 0.0
			var was := int(n)
			n = minf(SPEECH.length(), n + dt * 24.0)
			if int(n) > was and int(n) % 3 == 0: Sound.play("key", -16.0, randf_range(0.6, 0.75))
			if state == 2 and clock < 1.6 - 0.0 and eye > 0.9:
				strikes += 1
				flash = 1.2
				Sound.play("bad")
				state = 0
				clock = 1.6
				if strikes >= most():
					end(clampf(n / SPEECH.length() * 0.7, 0.15, 0.7), 1.2)
					return
		else:
			hush_ += dt
			if hush_ > ConGames.by(4.2, 3.1):
				hush_ = 0.6
				strikes += 1
				flash = 1.2
				Sound.play("bad")
				if strikes >= most(): end(clampf(n / SPEECH.length() * 0.7, 0.15, 0.7), 1.2)
		if n >= SPEECH.length() and not ended:
			Sound.play("win")
			end(1.0 - strikes * 0.15, 1.0)

	var stage_: Scenery
	var table: Scenery # with a cloth on it, and it's in front of them

	func _stage() -> void:
		stage_ = Scenery.new(self, Vector2(876, 340), 180, {"dim": 0.6})
		stage_.wall(Color("5a4a6e")).ground(Color("9a6c48"), 1)
		for i in 30: stage_.m.cyl(stage_.wall_at(i * 30.5, 186, 0.12 + 0.1 * (i % 2)), 0.24, 0.2, 2.9, Color("6e5a88").darkened(0.12 if i % 2 else 0.0), 15, 0, 8)
		stage_.m.box(stage_.floor_at(438, 300) + Vector3(0, 0.1, 0), Vector3(12, 0.5, 5.0), Color("5a4e66"), 4) # and it's dark down here
		table = Scenery.new(self, Vector2(420, 110), 30, {"clear": true, "dim": 0.8})
		table.m.box(table.floor_at(210, 26) + Vector3(0, -0.04, 0), Vector3(5.2, 0.08, 0.6), Color("34487e"), 15)
		for i in 26: table.m.cyl(table.floor_at(18 + i * 15.4, 34) + Vector3(0, -1.12, 0), 0.13, 0.11, 1.1, Color("2a3a6a").lightened(0.03 * (i % 2)), 15, 0, 7)
		for x: float in [70.0, 350.0]: table.m.cyl(table.floor_at(x, 26), 0.05, 0.06, 0.16, Color("c8dce8")) # a glass of water each

	func _draw() -> void:
		frame("MORE OF A COMMENT", "Hold %s to talk. Let go before she looks up." % Controls.key("use"))
		var a := area.position
		if stage_ == null: _stage()
		stage_.show(self, a + Vector2(2, 58))
		_quill(a + Vector2(440, 214))
		for q: Array in [[300, "Rex"], [580, "Vic"]]: # the panel, wishing it was over
			var look: Dictionary = Cast.look("Rex Verity") if q[1] == "Rex" else Dolls.stranger(Color("6a7a5a"), Color("e0b090"), Color("c8c4bc"))
			Dolls.bust(self, look, a + Vector2(q[0], 150), 27.0, {"face": 0.5 if q[0] < 400 else -0.5, "clip": Rect2(a + Vector2(2, 58), Vector2(876, 156))})
		table.show(self, a + Vector2(230, 194))
		middle(a + Vector2(440, 266), "QUASAR: THE LOST EPISODE", 24, Color("ffe08a"), Kit.bold)
		for i in 12: # the backs of heads
			var x := 44.0 + i * 72.0
			if absf(x - 440) > 60: draw_circle(a + Vector2(x, 338 + (i % 3) * 6), 24, Color("100d14")); draw_rect(Rect2(a + Vector2(x - 34, 352 + (i % 3) * 6), Vector2(68, 20)), Color("100d14"))
		ConGames.norb(self, a + Vector2(440, 398), 0.9)
		draw_line(a + Vector2(476, 392), a + Vector2(466, 306), Color("a8a8b0"), 5); draw_circle(a + Vector2(466, 304), 9, Color("3a3a42"))
		var box := Rect2(a + Vector2(30, 372), Vector2(820, 96))
		draw_rect(box, Color(0.05, 0.05, 0.06, 0.95)); draw_rect(box, UI.GREEN if held else UI.LINE, false, 2)
		var words := SPEECH.left(int(n))
		draw_multiline_string(Kit.ui, box.position + Vector2(14, 28), words.right(190) if words.length() > 190 else words, HORIZONTAL_ALIGNMENT_LEFT, 790, 22, 3, UI.TEXT)
		bar(a + Vector2(30, 474), 380, n / SPEECH.length(), UI.GREEN)
		text(a + Vector2(420, 489), "the comment", 18, UI.DIM)
		for i in most(): draw_circle(a + Vector2(850 - i * 28, 32), 9, RED if i < strikes else Color("2a2e30"))
		text(a + Vector2(590, 40), "her patience", 19, UI.DIM)
		if flash > 0.0: ConGames.bubble(self, a + Vector2(440, 96), LOOKS[look] if held or state != 0 else OTHERS[strikes % 3], RED, 26)
		elif hush_ > 1.4: ConGames.bubble(self, a + Vector2(440, 356), OTHERS[int(t / 5.0) % 3], UI.AMBER, 20)

	func _quill(at: Vector2) -> void:
		var up := eye * 16.0
		var h := at + Vector2(0, -78 - up * 0.5)
		Dolls.bust(self, "Ms. Quill", h + Vector2(0, 8), 29.0, {"lids": eye, "nod": 0.55 * (1.0 - eye), "clip": Rect2(at + Vector2(-90, -200), Vector2(180, 200))})
		if state == 1: middle(h + Vector2(66, -10), "?", 34, UI.AMBER, Kit.title)
		if state == 2: middle(h + Vector2(66, -10), "!", 44, RED, Kit.title)


# ================================================================ the aisle

class Aisle extends Mini:
	## Across the hall, with nachos. Nobody here can see their own wings.
	const ROWS := 8
	const WHAT := [["wings", 128.0], ["stroller", 74.0], ["conga", 236.0], ["knight", 92.0], ["photo", 150.0], ["dino", 104.0]]
	var x := 440.0
	var y := 0.0 # in rows: nothing is the counter, ROWS + 1 is his seat
	var chips := 5
	var went: Array = [] # {row, x, v, kind, w, stop}
	var hurt := 0.0
	var trays := 1
	var said := ""
	var said_t := 0.0
	var falls: Array = []

	func matters() -> int: return 1

	func begin() -> void:
		for r in ROWS:
			if r == 4: continue # a bit of carpet to stand on
			var v := randf_range(74, 150) * (1.0 if r % 2 else -1.0) * ConGames.by(0.72, 1.0)
			var kind: Array = WHAT[(r * 5 + randi() % 2) % WHAT.size()]
			var at := randf() * 200.0
			while at < 960.0 - kind[1] * 0.4:
				went.append({"row": r + 1, "x": at, "v": v, "kind": kind[0], "w": kind[1], "stop": 0.0})
				at += kind[1] + randf_range(130, 230) * ConGames.by(1.25, 1.0)

	func auto() -> void: end(1.0)

	func helped() -> void: for q: Dictionary in went: q.v *= 0.72

	func step(dt: float) -> void:
		if ended or t < 0.7: return
		hurt = maxf(0.0, hurt - dt)
		said_t = maxf(0.0, said_t - dt)
		for f: Array in falls:
			f[0] += f[1] * dt
			f[1].y += 700 * dt
		falls = falls.filter(func(f: Array) -> bool: return f[0].y < 560)
		var s := Controls.stick()
		if hurt < 0.6:
			x = clampf(x + s.x * 210.0 * dt, 30, 850)
			y = clampf(y - s.y * 3.7 * dt, 0.0, ROWS + 1.0)
		for w: Dictionary in went:
			if w.kind == "photo": # everybody stop. Everybody go.
				w.stop = fmod(t * 0.55 + w.row, 2.0)
				if w.stop < 0.7: continue
			w.x += w.v * dt
			if w.v > 0 and w.x > 900 + w.w: w.x -= 960 + w.w * 2
			if w.v < 0 and w.x < -w.w - 20: w.x += 960 + w.w * 2
			if hurt <= 0.0 and absf(w.row - y) < 0.62 and absf(w.x - x) < w.w * 0.5 + 13:
				_spill(w.kind)
				break
		if y >= ROWS + 0.75:
			Sound.play("win")
			end(clampf(chips / 5.0 - (trays - 1) * 0.3, 0.15, 1.0), 0.8)

	func _spill(kind: String) -> void:
		chips -= 1
		hurt = 1.5
		Sound.play("bonk")
		Sound.play("munch", -8.0)
		for i in 5: falls.append([Vector2(x, _y(y) - 40), Vector2(randf_range(-120, 120), randf_range(-240, -90))])
		said = {"wings": "She doesn't know. She doesn't KNOW she's got wings!", "stroller": "There's no baby in it. It's a dog. In a cape.", "conga": "I was in it. For a second, I was IN it.", "knight": "Real metal. REAL metal.", "photo": "I'm in the photo. I'm in it forever.", "dino": "He's inflatable! He's got no SIDES!"}[kind]
		said_t = 2.0
		y = maxf(0.0, y - 1.0) if y > 5.4 or y < 4.4 else y
		if chips <= 0 and trays >= 3:
			said = "Somebody's walked me across. By the hand. I've still got the tray."
			said_t = 3.0
			end(0.15, 2.2)
		elif chips <= 0:
			trays += 1
			chips = 5
			y = 0.0
			x = 440.0
			said = "That's the floor's now. One more tray, please."
			Sound.play("bad")

	func _y(r: float) -> float: return 462.0 - r * 43.0

	var floor_: Scenery
	var bits := {}

	func tray_(n: int) -> Scenery:
		var key := "tray %d" % n
		if not bits.has(key):
			var b := Kit.Mesher.new().soft(Vector3(0, 0.08, 0), Vector3(0.96, 0.16, 0.5), 0.05, Color("e8e0d0")).ball(Vector3(0.24, 0.17, 0.06), Vector3(0.17, 0.07, 0.15), Color("f0a030"), 0, 0.1)
			for i in n: b.at(Vector3(-0.36 + i * 0.16, 0.28, (i % 2) * 0.12), Vector3(74, 0, i * 25 - 40)).cyl(Vector3(0, -0.02, 0), 0.22, 0.22, 0.045, Color("ffc03a"), 12, 0.05, 3).at()
			bits[key] = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 70), {"tilt": 24.0})
		return bits[key]

	func _floor() -> void: # it goes up from the counter, to where he's sitting
		floor_ = Scenery.new(self, Vector2(876, 434), 0, {"tilt": 60.0, "dim": 0.85})
		var s_ := sin(deg_to_rad(60.0))
		for r in ROWS + 2:
			var c := Color("7a5a8c") if r == 0 or r == 5 or r == ROWS + 1 else Color("6a6a74") if r % 2 else Color("60606a")
			floor_.m.box(floor_.floor_at(438, _y(r) - 5.5 - 44) + Vector3(0, -0.02, 0), Vector3(12, 0.06, 43.0 / 75.0 / s_), c, 4 if r in [0, 5, ROWS + 1] else 13)
		for r in [2, 4, 7]: for i in 12: floor_.m.box(floor_.floor_at(40 + i * 74, _y(r) + 16 - 44) + Vector3(0, 0.015, 0), Vector3(0.4, 0.01, 0.05), Color("d8c060"))
		for i in 9: # the seats
			var at := floor_.floor_at(50 + i * 98, _y(ROWS + 1) - 8 - 44)
			var c := Color("a89ac0") if i != 4 else UI.GREEN.darkened(0.3)
			floor_.m.soft(at + Vector3(0, 0.12, 0.06), Vector3(0.8, 0.2, 0.4), 0.05, c, 15).soft(at + Vector3(0, 0.3, -0.2), Vector3(0.8, 0.5, 0.12), 0.05, c, 15)
		for x: float in [160.0, 720.0]:
			floor_.m.box(floor_.floor_at(x, _y(0) - 6 - 44) + Vector3(0, 0.2, 0), Vector3(3.0, 0.4, 0.44), Color("b8402e"), 1).box(floor_.floor_at(x, _y(0) - 6 - 44) + Vector3(0, 0.42, 0), Vector3(3.1, 0.05, 0.52), Color("e8e0d0"))
			for i in 4: floor_.m.soft(floor_.floor_at(x + 30 + (i - 1) * 34, _y(0) - 6 - 44) + Vector3(0, 0.5, 0), Vector3(0.3, 0.1, 0.24), 0.03, Color("ffc03a"))
		var b := Kit.Mesher.new().soft(Vector3(0, 0.34, 0), Vector3(0.66, 0.24, 0.4), 0.06, Color("3a6a9a"), 15)
		for i in 6: b.bar(Vector3(cos(i * 0.42) * 0.3, 0.42 + sin(i * 0.42) * 0.3, 0), Vector3(cos((i + 1) * 0.42) * 0.3, 0.42 + sin((i + 1) * 0.42) * 0.3, 0), 0.17, Color("4a7aac"), 15)
		for x: float in [-0.24, 0.24]: b.at(Vector3(x, 0.09, 0.18), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.09, 0.09, 0.05, Color("1c1c20"), 0, 0, 12).at()
		bits.pram = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 80), {"tilt": 20.0})
		var g := Color("5a9a4a")
		b = Kit.Mesher.new().ball(Vector3(0, 0.36, 0), Vector3(0.36, 0.34, 0.26), g).ball(Vector3(0.2, 0.74, 0), Vector3(0.22, 0.17, 0.18), g).soft(Vector3(0.38, 0.7, 0), Vector3(0.24, 0.16, 0.24), 0.05, g).bar(Vector3(0.06, 0.5, 0), Vector3(0.16, 0.72, 0), 0.17, g).bar(Vector3(-0.2, 0.34, 0), Vector3(-0.72, 0.12, 0), 0.22, g, 0, 0, 10, 0.03).ball(Vector3(0.02, 0.32, 0.12), Vector3(0.24, 0.26, 0.18), Color("c8d88a"))
		for x: float in [-0.12, 0.14]: b.bar(Vector3(x, 0.2, 0.08), Vector3(x + 0.03, 0.02, 0.1), 0.08, g).ball(Vector3(x + 0.08, 0.03, 0.12), Vector3(0.11, 0.05, 0.08), g)
		b.ball(Vector3(0.24, 0.82, 0.16), Vector3.ONE * 0.05, Color.WHITE).ball(Vector3(0.26, 0.82, 0.2), Vector3.ONE * 0.026, Color.BLACK).bar(Vector3(0.26, 0.42, 0.16), Vector3(0.4, 0.44, 0.2), 0.04, g)
		for i in 5: b.at(Vector3(-0.42 + i * 0.13, 0.42 + i * 0.09, 0), Vector3(0, 0, 40 - i * 10)).cyl(Vector3.ZERO, 0.08, 0.0, 0.15, Color("e8b03a"), 0, 0, 4).at()
		bits.dino = Scenery.alone(self, Kit.show(b.done()), Vector2(140, 90))

	func _draw() -> void:
		frame("THE AISLE", "%s: get the nachos to your seat. Nobody's going to stop." % Controls.key("move"))
		var a := area.position
		if floor_ == null: _floor()
		floor_.show(self, a + Vector2(2, 44))
		middle(a + Vector2(442, _y(ROWS + 1) - 4), "MINE", 15 if Settings.large else 18, Color("0e2018"), Kit.bold)
		text(a + Vector2(58, _y(0) - 19), "NACHOS", 17 if Settings.large else 21, Color("a02a1c"), Kit.bold)
		for r in range(ROWS + 1, -1, -1):
			for w: Dictionary in went:
				if w.row == r: _who(a + Vector2(w.x, _y(r) + 12), w)
			if roundi(y) == r and (hurt < 0.1 or fmod(hurt, 0.2) < 0.12):
				var p := a + Vector2(x, _y(y) + 13)
				ConGames.norb(self, p, 0.42)
				draw_set_transform(p + Vector2(0, -34), 0.0, Vector2.ONE * 0.44)
				tray_(chips).stand(self, Vector2.ZERO)
				draw_set_transform(Vector2.ZERO)
		for f: Array in falls: draw_circle(a + f[0], 5, Color("ffc03a"))
		for i in 5: draw_colored_polygon(PackedVector2Array([a + Vector2(690 + i * 32, 44), a + Vector2(702 + i * 32, 20), a + Vector2(714 + i * 32, 44)]), Color("ffc03a") if i < chips else Color("2a2e30"))
		if said_t > 0.0: ConGames.bubble(self, a + Vector2(440, 84), said, UI.AMBER, 22)

	func _who(p: Vector2, w: Dictionary) -> void:
		var f := signf(w.v)
		if p.x < area.position.x + w.w * 0.5 or p.x > area.end.x - w.w * 0.5: return
		match w.kind:
			"wings":
				for z: float in [-1.0, 1.0]: draw_colored_polygon(PackedVector2Array([p + Vector2(z * 4, -34), p + Vector2(z * 60, -56), p + Vector2(z * 64, -26), p + Vector2(z * 30, -14)]), Color("e8ecff"))
				ConGames.body(self, p, 0.4, Color("8a5ac0"), SKIN, Color("e8c850"), "", f)
			"stroller":
				bits.pram.stand(self, p + Vector2(0, 2))
				ConGames.body(self, p - Vector2(f * 34, 0), 0.4, Color("c8963a"), Color("a87250"), Color("2a1e1a"), "", f)
			"conga":
				for i in 6: ConGames.body(self, p + Vector2((i - 2.5) * 38, -absf(sin(t * 6.0 + i)) * 6), 0.4, Color(Line.TOPS[i]), Color("e0b090"), Color("5a3a24"), Line.HATS[(i * 3 + 1) % 8] if i % 2 else "horns", f)
			"knight":
				Dolls.draw(self, "A Knight", p, 0.4, {"face": f}); draw_line(p + Vector2(f * 14, -26), p + Vector2(f * 52, -44), Color("d8dce0"), 6)
			"photo":
				ConGames.body(self, p + Vector2(-48, 0), 0.4, Color("3a3a42"), Color("c88a68"), Color("2a2420"), "", 1.0)
				ConGames.body(self, p + Vector2(48, 0), 0.42, Color("d85a4a"), SKIN, Color("e86aa0"), "helmet", -1.0)
				if w.stop < 0.7: draw_circle(p + Vector2(-30, -42), 14 * (0.7 - w.stop) / 0.7 + 3, Color(1, 1, 1, 0.85))
			"dino":
				draw_set_transform(p, sin(t * 9.0) * 0.08, Vector2(f, 1.0))
				bits.dino.stand(self, Vector2.ZERO)
				draw_set_transform(Vector2.ZERO)


# ================================================================ the quiz

class Quiz extends Mini:
	## Buzz in, then know it. What he's read on the exhibits rules out half the answers.
	const ALL := [
		["ship", "What was the name of Captain Quasar's ship?", ["The Adequate", "The Invincible", "The Infinity", "The Susan"]],
		["words", "What did the Captain say at the end of every episode?", ["\"Not on MY shift.\"", "\"To the stars!\"", "\"Is it lunch?\"", "\"Cut.\""]],
		["robot", "Who was the Captain's loyal robot?", ["Lieutenant Colander", "Sergeant Blender", "Robo-Dan", "The Kettle"]],
		["count", "How many episodes were shown before the show was canceled?", ["Eleven", "Twelve", "Two hundred", "All of them"]],
		["villain", "Who ruled the Evil Galaxy, on weekdays?", ["Emperor Doug", "Lord Vex", "The Dark Regent", "Baron Ouch"]],
		["hand", "How did the Captain lose his left hand?", ["In a door", "In a duel", "In a bet", "He never said"]],
		["gravy", "Which product was in every scene, for legal reasons?", ["Gravy", "Cigars", "Carpet", "Soup"]],
		["tune", "The theme tune was played on which instrument?", ["The kazoo", "The organ", "The theremin", "A door"]],
		["set", "Where was the Planet of Glass filmed?", ["Behind a carpet warehouse", "In Iceland", "On the Moon", "In a real volcano"]],
		["cape", "Why was the cape pink from episode two on?", ["Somebody washed it", "It was a disguise", "Budget", "It was love"]],
		["crate", "What was in the crate on the bridge?", ["The other crate", "Doug", "The hand", "Nothing"]],
		["dog", "Who played the Beast of Rigel?", ["The director's dog", "A bear", "Two men called Phil", "Itself"]],
	]
	var deck: Array = []
	var n := 0
	var shown := 0.0
	var state := 0 # reading, answering, told
	var opts: Array = []
	var gone := {} # answers he knows are wrong
	var pick := 0
	var clock := 0.0
	var buzz := 9.0 # when the other one will
	var mine := 0
	var his := 0
	var said := ""
	var good := false
	var goal := 5

	func matters() -> int: return 1

	func begin() -> void:
		deck = ALL.duplicate()
		deck.shuffle()
		goal = int(o.get("goal", 5))
		_ask()

	func auto() -> void:
		mine = goal
		end(1.0)

	func q() -> Array: return deck[n % deck.size()]

	func _ask() -> void:
		shown = 0.0
		state = 0
		opts = q()[2].duplicate()
		opts.shuffle()
		pick = 0
		gone = {}
		if q()[0] in o.get("known", []): # he's read about it
			var bad: Array = range(4).filter(func(i: int) -> bool: return opts[i] != q()[2][0])
			bad.shuffle()
			gone = {bad[0]: true, bad[1]: true}
			while gone.has(pick): pick += 1
		buzz = q()[1].length() * randf_range(0.8, 1.2) * ConGames.by(1.5, 1.08) + ConGames.by(60, 34)

	func step(dt: float) -> void:
		if ended or t < 0.9: return
		if state == 0:
			var was := int(shown)
			shown += dt * 25.0
			if int(shown) > was and shown < q()[1].length() and was % 2 == 0: Sound.play("key", -18.0)
			if shown >= buzz:
				state = 2
				Sound.play("ring", -6.0, 0.8)
				var knows := randf() < ConGames.by(0.6, 0.76)
				good = false
				if knows: his += 1; said = ["Trent: \"%s.\" Obviously." % q()[2][0], "Trent: \"%s.\" He didn't even look up." % q()[2][0]][n % 2]
				else: mine += 1; good = true; said = "Trent: \"Spock.\" ...It wasn't Spock. That's MY point."
				clock = 2.3
		elif state == 1:
			clock -= dt
			if clock <= 0.0: _answer(-1)
		else:
			clock -= dt
			if clock <= 0.0:
				if mine >= goal or his >= goal:
					Sound.play("win" if mine >= goal else "bad")
					end(clampf(0.6 + (mine - his) * 0.08, 0.6, 1.0) if mine >= goal else clampf(mine / float(goal) * 0.55, 0.1, 0.5), 0.5)
				else:
					n += 1
					_ask()

	func _answer(i: int) -> void:
		state = 2
		clock = 2.2
		good = i >= 0 and opts[i] == q()[2][0]
		if good:
			mine += 1
			said = ["CORRECT. Obviously.", "I've got that on a mug.", "I knew that before I was born.", "Next. NEXT.", "Ask me a HARD one.", "It's on page six. It's ALWAYS page six.", "I've argued with the man who wrote that."][n % 7]
			Sound.play("good")
		else:
			his += 1
			said = "%s It was \"%s\"." % ["Too slow." if i < 0 else "No.", q()[2][0]]
			Sound.play("bad")

	func rolls() -> Array: return ["up", "down"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.9 or (e is InputEventKey and e.echo): return
		if state == 0 and pressed(e) and shown > 6.0:
			get_viewport().set_input_as_handled()
			state = 1
			clock = ConGames.by(9.0, 6.0)
			Sound.play("ding")
			return
		if state != 1: return
		if e is InputEventMouseMotion:
			for i in 4:
				if box(i).has_point(mouse_at(e)) and not gone.has(i): pick = i
			return
		if e.is_action_pressed("g_down"): _go(1)
		elif e.is_action_pressed("g_up"): _go(-1)
		elif pressed(e):
			if e is InputEventMouseButton and not box(pick).has_point(mouse_at(e)): return
			_answer(pick)
		else: return
		get_viewport().set_input_as_handled()

	func _go(d: int) -> void:
		Sound.play("tick", -10.0)
		pick = posmod(pick + d, 4)
		while gone.has(pick): pick = posmod(pick + d, 4)

	func box(i: int) -> Rect2: return Rect2(area.position + Vector2(190, 236 + i * 54), Vector2(500, 47))

	var stage: Scenery
	var stand_: Scenery

	func _stage() -> void:
		stage = Scenery.new(self, Vector2(876, 420), 330, {"dim": 0.62})
		stage.wall(Color("3a2a5a"), 15).ground(Color("6a4a3a"), 1)
		for i in 30: stage.m.cyl(stage.wall_at(15 + i * 29.2, 340, 0.05), 0.21, 0.21, 5.2, Color("52367a") if i % 2 else Color("462e6a"), 15, 0, 10)
		stage.panel(Rect2(52, 6, 772, 152), Color("c8a040"), 0, 0.4)
		for i in 26: for y: float in [12.0, 152.0]: stage.m.ball(stage.wall_at(64 + i * 30, y, 0.46), Vector3.ONE * 0.07, Color("fff0b0"), 0, 1.2 if i % 2 else 0.2)
		for q: Array in [[230, 210, 0.3], [640, 250, 0.22], [580, 200, 0.16]]: # planets, on strings
			stage.m.bar(stage.wall_at(q[0], 0, 0.3), stage.wall_at(q[0], q[1], 0.3), 0.01, Color("a8a0b8")).ball(stage.wall_at(q[0], q[1], 0.3), Vector3.ONE * float(q[2]), Color("d8a060") if q[2] > 0.25 else Color("6aa8c8"), 12)
		var b := Kit.Mesher.new().soft(Vector3(0, 0.42, 0), Vector3(1.24, 0.84, 0.5), 0.05, Color("4a5a9a")).box(Vector3(0, 0.88, 0), Vector3(1.36, 0.08, 0.6), Color("c8a040")).box(Vector3(0, 0.44, 0.26), Vector3(0.94, 0.5, 0.02), Color("2a3468"))
		b.cyl(Vector3(0, 0.92, 0.1), 0.14, 0.12, 0.08, Color("e8483a"), 0, 0.3)
		stand_ = Scenery.alone(self, Kit.show(b.done()), Vector2(150, 110))

	func _draw() -> void:
		frame("THE QUASAR QUIZ", ["%s to buzz in. Before he does." % Controls.key("use"), "%s chooses, %s answers. QUICKLY." % [Controls.key("move"), Controls.key("use")], ""][state])
		var a := area.position
		var r := Rect2(a + Vector2(70, 76), Vector2(740, 128))
		if stage == null: _stage()
		stage.show(self, a + Vector2(2, 58))
		draw_rect(r, Color("1c2c6a")); draw_rect(r, Color("ffe08a"), false, 3)
		draw_multiline_string(Kit.bold, r.position + Vector2(24, 50), q()[1].left(int(shown)) if state == 0 else q()[1], HORIZONTAL_ALIGNMENT_LEFT, 692, 29, 3, Color.WHITE)
		if q()[0] in o.get("known", []): text(a + Vector2(94, 193), "I read this. It's on one of the exhibits.", 19, UI.GREEN, Kit.hand)
		for i in 4:
			if state == 0: continue
			var b := box(i)
			var on := i == pick and state == 1
			var c := Color(0.54, 1.0, 0.78, 0.2) if on else Color(1, 1, 1, 0.05)
			if state == 2 and opts[i] == q()[2][0]: c = Color(0.3, 0.8, 0.5, 0.6)
			draw_rect(b, Color(0.05, 0.05, 0.07, 0.86)); draw_rect(b, c); draw_rect(b, UI.GREEN if on else UI.LINE, false, 1.5)
			text(b.position + Vector2(18, 32), opts[i], 24, UI.TEXT if not gone.has(i) else Color("4a4a48"), Kit.bold)
			if gone.has(i): draw_line(b.position + Vector2(14, 24), b.position + Vector2(24 + Kit.bold.get_string_size(opts[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x, 24), Color("6a6a66"), 2)
		if state == 1: bar(a + Vector2(190, 212), 500, clock / ConGames.by(9.0, 6.0), UI.AMBER)
		if state == 2 and said != "": shout(a + Vector2(440, 474), said, 23, UI.GREEN if good else RED, Kit.bold)
		ConGames.norb(self, a + Vector2(96, 470), 1.05)
		ConGames.body(self, a + Vector2(786, 470), 1.05, Color("3a2f3a"), Color("e4bca4"), Color("3a2a1c"), "fedora", -1.0)
		for x: float in [96.0, 786.0]: stand_.stand(self, a + Vector2(x, 478))
		for i in goal:
			draw_circle(a + Vector2((370 if Settings.large else 330) + i * 20 - goal * 10, 32), 7, UI.GREEN if i < mine else Color("2a2e30"))
			draw_circle(a + Vector2(790 - i * 20, 32), 7, RED if i < his else Color("2a2e30"))
		middle(a + Vector2(96, 316), "NORM", 20, UI.GREEN, Kit.bold); middle(a + Vector2(786, 316), "TRENT", 20, RED, Kit.bold)


# ================================================================ the costume

class Costume extends Mini:
	## Four things to wear, and notes on what each of the judges likes. There's always one answer.
	const SLOTS := ["HEAD", "BODY", "HANDS", "BACK"]
	## [name, colour, what it's made of, does it make a noise]
	const THINGS := [
		[["Colander", "silver", "metal", false], ["Traffic cone", "orange", "plastic", false], ["Shoebox", "brown", "cardboard", false], ["Fern", "green", "alive", false]],
		[["Tinfoil. All of it", "silver", "metal", true], ["Safety vest", "orange", "cloth", false], ["Pizza boxes", "brown", "cardboard", false], ["Mom's other robe", "green", "cloth", false]],
		[["Flashlight", "silver", "metal", false], ["Carrot", "orange", "alive", false], ["Wrapping paper tube", "brown", "cardboard", true], ["Pool noodle", "green", "plastic", false]],
		[["Vacuum cleaner", "silver", "metal", true], ["Cooler, with ice", "orange", "plastic", true], ["Cardboard wings", "brown", "cardboard", false], ["Curtain", "green", "cloth", false]],
	]
	const HUE := {"silver": Color("c8d0d8"), "orange": Color("f08030"), "brown": Color("a87a4a"), "green": Color("5aa860")}
	const WHO := ["Reginald", "Ms. Quill", "Some Kid"]
	var rules: Array = [] # [who, words, func(pick) -> bool]
	var pick: Array = [0, 0, 0, 0]
	var at_ := 0
	var tries := 0
	var told := false
	var said := "Three judges. I've got their notes. I found them. In their bags."

	func teach() -> Array: return ["Each judge has a note about what they like.", "Change the four parts till every note's true, then try it on.", "They only say how many you've got right."]

	func matters() -> int: return 1

	func begin() -> void:
		var all: Array = []
		for i in 256: all.append([i % 4, i / 4 % 4, i / 16 % 4, i / 64])
		var left: Array = []
		while left.size() != 1: # the notes that say the most, until there's only one thing he could be
			var want: Array = all.pick_random()
			rules = []
			left = all.duplicate()
			var bag := _all().filter(func(r: Array) -> bool: return r[1].call(want))
			bag.shuffle()
			while left.size() > 1 and rules.size() < 5 and not bag.is_empty():
				var best: Array = []
				var most := left.size()
				for r: Array in bag.slice(0, int(ConGames.by(14, 8))):
					var k := left.filter(func(p: Array) -> bool: return r[1].call(p)).size()
					if k < most: most = k; best = r
				if best.is_empty():
					bag = bag.slice(8)
					continue
				rules.append([WHO[rules.size() % 3], best[0], best[1]])
				bag.erase(best)
				left = left.filter(func(p: Array) -> bool: return best[1].call(p))
		o["best"] = left[0]

	static func of(p: Array, i: int, k: int) -> Variant: return THINGS[i][p[i]][k]

	static func many(p: Array, k: int, what: Variant) -> int:
		var n := 0
		for i in 4: n += 1 if of(p, i, k) == what else 0
		return n

	func _all() -> Array:
		var l: Array = []
		for c: String in HUE:
			l.append(["Nothing %s. It's vulgar." % c, func(p: Array) -> bool: return many(p, 1, c) == 0])
			l.append(["One thing in %s. Just the one." % c, func(p: Array) -> bool: return many(p, 1, c) == 1])
			l.append(["%s's in this year. Two of it." % c.capitalize(), func(p: Array) -> bool: return many(p, 1, c) == 2])
		for w: Array in [["cardboard", "cardboard"], ["alive", "something ALIVE"], ["cloth", "a bit of cloth"], ["plastic", "plastic"], ["metal", "metal"]]:
			l.append(["I'd want to see %s." % w[1], func(p: Array) -> bool: return many(p, 2, w[0]) >= 1])
			l.append(["No %s. I'll leave." % w[0], func(p: Array) -> bool: return many(p, 2, w[0]) == 0])
		l.append(["Exactly one noise. One.", func(p: Array) -> bool: return many(p, 3, true) == 1])
		l.append(["It should be completely quiet.", func(p: Array) -> bool: return many(p, 3, true) == 0])
		for q: Array in [[0, 2, "head", "hands"], [0, 1, "head", "body"], [2, 3, "hands", "back"], [1, 3, "body", "back"]]:
			l.append(["%s and %s, the same color." % [q[2].capitalize(), q[3]], func(p: Array) -> bool: return of(p, q[0], 1) == of(p, q[1], 1)])
			l.append(["%s and %s should clash." % [q[2].capitalize(), q[3]], func(p: Array) -> bool: return of(p, q[0], 1) != of(p, q[1], 1)])
		l.append(["Four things, four colors.", func(p: Array) -> bool: return HUE.keys().all(func(c: String) -> bool: return many(p, 1, c) == 1)])
		return l

	func right() -> int: return rules.filter(func(r: Array) -> bool: return r[2].call(pick)).size()

	func auto() -> void:
		pick = o.best.duplicate()
		end(1.0)

	func rolls() -> Array: return ["up", "down", "left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5 or (e is InputEventKey and e.echo): return
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in 5:
				if row(i).has_point(mouse_at(e)):
					at_ = i
					if i == 4: _show()
					else: _turn(-1 if mouse_at(e).x < row(i).get_center().x else 1)
			return
		if e.is_action_pressed("g_down"): at_ = (at_ + 1) % 5
		elif e.is_action_pressed("g_up"): at_ = (at_ + 4) % 5
		elif e.is_action_pressed("g_right") and at_ < 4: _turn(1)
		elif e.is_action_pressed("g_left") and at_ < 4: _turn(-1)
		elif e.is_action_pressed("g_use"):
			if at_ < 4: _turn(1)
			else: _show()
		else: return
		Sound.play("tick", -12.0)
		get_viewport().set_input_as_handled()

	func _turn(d: int) -> void:
		pick[at_] = posmod(pick[at_] + d, 4)
		told = false
		Sound.play("rustle", -10.0)

	func _show() -> void:
		tries += 1
		told = true
		var k := right()
		if k == rules.size():
			said = "That's it. That's what they want. I can't sit down."
			Sound.play("win")
			end(clampf(1.0 - (tries - 1) * 0.15, 0.5, 1.0), 1.4)
		elif tries >= int(ConGames.by(6, 4)):
			said = "It's three in the morning. It's what I'm wearing."
			Sound.play("ring")
			end(clampf(k / float(rules.size()) * 0.55, 0.15, 0.5), 1.6)
		else:
			said = "%d of %d. I'm out of tape. ...No. There's MORE tape." % [k, rules.size()]
			Sound.play("bonk", -6.0)

	func row(i: int) -> Rect2: return Rect2(area.position + Vector2(28, 74 + i * 74), Vector2(300, 64))

	var booth: Scenery

	func _draw() -> void:
		frame("THE COSTUME", "%s: pick a part, and change it.   Tries left: %d" % [Controls.key("move"), maxi(0, int(ConGames.by(6, 4)) - tries)])
		for i in 5:
			var r := row(i)
			draw_rect(r, Color(0.54, 1.0, 0.78, 0.16) if i == at_ else Color(1, 1, 1, 0.04)); draw_rect(r, UI.GREEN if i == at_ else UI.LINE, false, 1.5)
			if i == 4:
				middle(r.get_center() + Vector2(0, 9), "TRY IT ON", 26, UI.AMBER, Kit.bold)
				continue
			var th: Array = THINGS[i][pick[i]]
			text(r.position + Vector2(38, 23), SLOTS[i], 16, UI.DIM, Kit.bold)
			text(r.position + Vector2(38, 50), th[0], 23, UI.TEXT, Kit.bold)
			draw_circle(r.position + Vector2(278, 18), 8, HUE[th[1]])
			text(r.position + Vector2(12, 42), "<", 24, UI.DIM); text(r.position + Vector2(272, 52), ">", 24, UI.DIM)
		if booth == null: # behind the curtain
			booth = Scenery.new(self, Vector2(196, 360), 310, {"dim": 0.6})
			booth.wall(Color("4a4058")).ground(Color("7a6a5a"), 4)
			for i in 9: booth.m.cyl(booth.wall_at(i * 24.5, 308, 0.08 + 0.05 * (i % 2)), 0.19, 0.17, 4.6, Color("6a5888").darkened(0.12 if i % 2 else 0.0), 15, 0, 8)
		booth.show(self, area.position + Vector2(344, 74))
		dressed(self, area.position + Vector2(442, 414), 1.75, pick, "stand", t)
		var y := 74.0
		for r: Array in rules:
			var ok: bool = r[2].call(pick)
			var b := Rect2(area.position + Vector2(556, y), Vector2(300, 84 if Settings.large else 69))
			draw_rect(b, Color("efe8d2"))
			text(b.position + Vector2(12, 20), r[0], 16, Color("8a3a32"), Kit.bold)
			draw_multiline_string(Kit.hand, b.position + Vector2(12, 42 if Settings.large else 41), r[1], HORIZONTAL_ALIGNMENT_LEFT, 282, fit(Kit.hand, r[1], 19, 282, 60), 2, Color("2a2420"))
			if told or Settings.easy: draw_circle(b.position + Vector2(284, 13), 8, Color("3a9a5a") if ok else Color("c83a32"))
			y += 88.0 if Settings.large else 73.0
		middle(area.position + Vector2(300, 474), said, 19, UI.TEXT)

	## Him, in all of it.
	static func dressed(m: Mini, at: Vector2, k: float, p: Array, pose: String, time: float) -> void:
		var lift := {"up": Vector2(0, -12), "down": Vector2(0, 14), "left": Vector2(-14, 0), "right": Vector2(14, 0)}.get(pose, Vector2(0, sin(time * 2.0) * 1.5)) as Vector2
		var tip := {"left": -0.18, "right": 0.18}.get(pose, 0.0) as float
		m.draw_set_transform(at + lift * k * 0.5, tip, Vector2(k, k))
		match int(p[3]):
			0: m.draw_rect(Rect2(-42, -84, 22, 52), HUE.silver); m.draw_circle(Vector2(-31, -90), 12, HUE.silver.darkened(0.2)); m.draw_arc(Vector2(-20, -58), 34, -2.4, 0.7, 14, Color("4a4a52"), 6)
			1: m.draw_rect(Rect2(-46, -88, 92, 48), HUE.orange); m.draw_rect(Rect2(-46, -94, 92, 12), Color("f4f0e4"))
			2:
				for z: float in [-1.0, 1.0]: m.draw_colored_polygon(PackedVector2Array([Vector2(z * 14, -74), Vector2(z * 62, -112), Vector2(z * 68, -62), Vector2(z * 48, -34), Vector2(z * 16, -42)]), HUE.brown)
			3: m.draw_colored_polygon(PackedVector2Array([Vector2(-26, -88), Vector2(26, -88), Vector2(48, -4), Vector2(-48, -4)]), HUE.green.darkened(0.12))
		var c: Color = HUE[THINGS[1][p[1]][1]]
		var arms := {"up": [Vector2(-38, -140), Vector2(38, -140)], "down": [Vector2(-34, -34), Vector2(34, -34)], "left": [Vector2(-66, -86), Vector2(-14, -112)], "right": [Vector2(14, -112), Vector2(66, -86)]}.get(pose, [Vector2(-37, -46), Vector2(38, -60)]) as Array
		Dolls.draw(m, {"skin": SKIN.to_html(false), "hair": HAIR.to_html(false), "beard": "full", "hair_style": "long", "glasses": "2a2a2a", "top": c.to_html(false), "legs": c.darkened(0.12).to_html(false), "shoes": "e8e4d8", "belly": 0.35}, Vector2.ZERO, 1.0, {"walk": 0.0, "left": arms[0], "right": arms[1]})
		match int(p[1]):
			0:
				for i in 6: m.draw_line(Vector2(-26 + i * 9, -86 + (i % 2) * 8), Vector2(-20 + i * 8, -34 - (i % 3) * 7), Color("f4f8ff"), 2)
			1:
				for y: float in [-74.0, -48.0]: m.draw_rect(Rect2(-29, y, 58, 7), Color("f0f0a0"))
			2: m.draw_rect(Rect2(-22, -84, 44, 24), c.lightened(0.2)); m.draw_rect(Rect2(-25, -56, 50, 24), c.lightened(0.12)); m.draw_circle(Vector2(0, -72), 9, Color("c83a32"))
			3: m.draw_line(Vector2(0, -90), Vector2(0, -28), c.darkened(0.3), 3); m.draw_rect(Rect2(-29, -58, 58, 7), c.darkened(0.25))
		var h: Vector2 = arms[1]
		match int(p[2]):
			0: m.draw_line(h, h + Vector2(16, -8), HUE.silver, 8); m.draw_colored_polygon(PackedVector2Array([h + Vector2(16, -13), h + Vector2(54, -40), h + Vector2(58, 0), h + Vector2(20, -3)]), Color(1, 1, 0.7, 0.35))
			1: m.draw_colored_polygon(PackedVector2Array([h + Vector2(-4, 8), h + Vector2(8, -34), h + Vector2(13, 5)]), HUE.orange); m.draw_line(h + Vector2(8, 6), h + Vector2(5, 18), HUE.green, 5)
			2: m.draw_line(h + Vector2(-3, 14), h + Vector2(14, -56), HUE.brown, 10)
			3: m.draw_line(h + Vector2(-4, 14), h + Vector2(18, -66), HUE.green, 11)
		m.draw_set_transform(at + lift * k * 0.5 + Vector2(0, -7 * k).rotated(tip), tip, Vector2(k, k))
		match int(p[0]):
			0:
				m.draw_colored_polygon(PackedVector2Array([Vector2(-27, -122), Vector2(-20, -146), Vector2(20, -146), Vector2(27, -122)]), HUE.silver)
				for i in 5: m.draw_circle(Vector2(-14 + i * 7, -133), 2, Color("5a626a"))
			1: m.draw_rect(Rect2(-28, -126, 56, 6), HUE.orange); m.draw_colored_polygon(PackedVector2Array([Vector2(-18, -126), Vector2(-3, -176), Vector2(3, -176), Vector2(18, -126)]), HUE.orange); m.draw_rect(Rect2(-12, -148, 24, 8), Color("f4f0e4"))
			2: m.draw_rect(Rect2(-27, -148, 54, 27), HUE.brown); m.draw_rect(Rect2(-30, -152, 60, 9), HUE.brown.lightened(0.15))
			3:
				m.draw_rect(Rect2(-15, -138, 30, 18), Color("b8603a"))
				for i in 7: m.draw_line(Vector2(0, -136), Vector2(-39 + i * 13, -164 + absf(i - 3) * 7), HUE.green, 5)
		m.draw_set_transform(Vector2.ZERO)


# ================================================================ the runway

class Runway extends Mini:
	## Arrows come up the runway. Hit the pose as each one gets to the light.
	const DIRS := ["left", "down", "up", "right"]
	const YES := ["FIERCE.", "He's FEELING it.", "Is that a carrot?", "They're on their feet.", "Work it, Norm."]
	const NO := ["He's fallen over.", "Was that a pose?", "Somebody help him.", "Tape failure."]
	var notes: Array = [] # [when, which, done]
	var clock := -2.2
	var hits := 0.0
	var run := 0
	var best := 0
	var said := ""
	var said_t := 0.0
	var pose := "stand"
	var pose_t := 0.0
	var crowd := 0.35

	func matters() -> int: return 1

	func beat() -> float: return ConGames.by(0.72, 0.56)

	func begin() -> void:
		var at := 0.0
		var last := -1
		for i in int(ConGames.by(26, 36)):
			var w := randi() % 4
			if w == last and randf() < 0.6: w = (w + 1 + randi() % 3) % 4
			last = w
			notes.append([at * beat(), w, 0])
			var hurry := i / 40.0
			at += 0.5 if not Settings.easy and i > 8 and randf() < 0.16 + hurry * 0.22 else (2.0 if randf() < 0.14 else 1.0)

	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		if ended or t < 0.6: return
		var was := clock
		clock += dt
		if floorf(was / beat()) != floorf(clock / beat()): Sound.play("tick" if int(floorf(clock / beat())) % 4 else "thump", -8.0)
		said_t = maxf(0.0, said_t - dt)
		pose_t -= dt
		if pose_t <= 0.0: pose = "stand"
		for n: Array in notes:
			if n[2] == 0 and clock - n[0] > slack(): _miss(n)
		if clock > notes[-1][0] + 1.0:
			var k: float = hits / notes.size()
			Sound.play("cheer" if k > 0.6 else "aliens", -4.0)
			end(clampf(k, 0.05, 1.0), 1.0)

	func slack() -> float: return ConGames.by(0.24, 0.17)

	func _miss(n: Array) -> void:
		n[2] = 2
		run = 0
		crowd = maxf(0.05, crowd - 0.07)
		said = Fresh.of(NO)
		said_t = 0.9

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or (e is InputEventKey and e.echo): return
		for i in 4:
			if not e.is_action_pressed("g_" + DIRS[i]): continue
			get_viewport().set_input_as_handled()
			pose = DIRS[i]
			pose_t = 0.4
			for n: Array in notes:
				if n[2] != 0 or absf(clock - n[0]) > slack() * 1.25: continue
				if n[1] != i:
					_miss(n)
					Sound.play("bonk", -8.0)
				else:
					n[2] = 1
					var close := absf(clock - n[0]) < slack() * 0.5
					hits += 1.0 if close else 0.75
					run += 1
					best = maxi(best, run)
					crowd = minf(1.0, crowd + 0.045)
					Sound.play("camera" if run % 6 == 0 else "pop", -8.0, 1.0 + minf(run, 12) * 0.03)
					if run % 5 == 0:
						said = YES[(run / 5 - 1) % YES.size()]
						said_t = 1.3
				return
			return

	var room: Scenery

	func _room() -> void:
		room = Scenery.new(self, Vector2(876, 420), 196, {"tilt": 26.0, "dim": 0.62})
		room.wall(Color("3a2a50"), 15).ground(Color("2a2036"), 4)
		for i in 22: room.m.cyl(room.wall_at(14 + i * 26, 210, 0.05), 0.19, 0.19, 3.2, Color("4a3466") if i % 2 else Color("402c5a"), 15, 0, 10)
		room.panel(Rect2(170, -4, 220, 200), Color("1a1424"), 0, 0.3).panel(Rect2(180, 6, 200, 190), Color("8a5ac8"), 0, 0.34, 0.25)
		var a := room.floor_at(278, 196)
		var deep := 236.0 / 75.0 / sin(deg_to_rad(26.0))
		room.m.box(a + Vector3(0, 0.12, deep / 2.0), Vector3(2.9, 0.24, deep), Color("8a68ac"), 14)
		for x: float in [-1.0, 1.0]: for i in 9: room.m.ball(a + Vector3(x * 1.4, 0.28, 0.4 + i * 0.84), Vector3.ONE * 0.085, Color("fff0b0"), 0, 1.4 if (i % 2) else 0.7)
		room.m.light(a + Vector3(0, 3.2, 3.6), Color("ffe0b0"), 2.6, 5.0)
		room.m.bar(room.wall_at(0, 14, 1.0), room.wall_at(560, 14, 1.0), 0.05, Color("5a5a66"))
		for i in 6: room.m.bar(room.wall_at(50 + i * 92, 16, 1.0), room.wall_at(56 + i * 88, 40, 1.2), 0.13, Color("2a2a32"), 0, 0, 12, 0.17)

	func _draw() -> void:
		frame("THE RUNWAY", "%s: strike the pose as it reaches the line." % Controls.key("move"))
		var a := area.position
		if room == null: _room()
		room.show(self, a + Vector2(2, 58))
		for i in 3: draw_colored_polygon(PackedVector2Array([a + Vector2(180 + i * 60, 58), a + Vector2(200 + i * 60, 58), a + Vector2(330 + sin(t + i * 2.0) * 90, 440), a + Vector2(210 + sin(t + i * 2.0) * 90, 440)]), Color(1.0, 0.85, 0.6, 0.07))
		Costume.dressed(self, a + Vector2(280, 420), 1.55, o.get("pick", [0, 0, 0, 0]), pose, t)
		for i in 8: # hands in the air, if they like it
			var at := a + Vector2(30.0 + i * 70.0, 462 - 13.0 * crowd * absf(sin(t * 7.0 + i * 1.3)))
			var up := {"left": at + Vector2(-34, -54), "right": at + Vector2(34, -54)} if crowd > 0.5 and i % 2 == int(t * 1.5) % 2 else {}
			Dolls.bust(self, Dolls.stranger(Color(Line.TOPS[i]), [SKIN, Color("a87250"), Color("7a5038")][i % 3], [Color("3a2a1c"), Color("c8a050"), Color("1e1a1c"), Color("a83a3a")][i % 4]), at, 17.0, {"turn": 180.0, "walk": 0.0, "tint": Color(0.5, 0.44, 0.6), "clip": Rect2(a + Vector2(2, 58), Vector2(560, 420))}.merged(up))
		var o_ := a + Vector2(586, 126)
		draw_rect(Rect2(a + Vector2(560, 60), Vector2(264, 416)), Color("15111c"))
		for i in 4: _arrow(o_ + Vector2(i * 70, 0), i, Color("4a4458"), pose == DIRS[i])
		for n: Array in notes:
			var y: float = (n[0] - clock) * 190.0 / beat() * 0.62
			if n[2] == 1 or y < -46 or y > 330: continue
			_arrow(o_ + Vector2(n[1] * 70, y), n[1], [Color("ff6a9a"), Color("6ac8ff"), Color("8affc8"), Color("ffc864")][n[1]] if n[2] == 0 else Color("4a2a30"), false)
		bar(a + Vector2(24, 70), 220, crowd, UI.AMBER)
		captioned(a + (Vector2(258, 86) if Settings.large else Vector2(28, 108)), "the room", 18, UI.TEXT)
		if run > 2: text(a + Vector2(400, 90), "%d in a row" % run, 24, UI.GREEN, Kit.bold)
		if said_t > 0.0: shout(a + Vector2(280, 130), said, 28, UI.TEXT, Kit.title)

	func _arrow(c: Vector2, i: int, col: Color, lit: bool) -> void:
		var ang: float = [PI, PI / 2, -PI / 2, 0.0][i]
		var pts := PackedVector2Array()
		for q: Vector2 in [Vector2(26, 0), Vector2(0, -25), Vector2(0, -10), Vector2(-24, -10), Vector2(-24, 10), Vector2(0, 10), Vector2(0, 25)]: pts.append(c + q.rotated(ang))
		draw_colored_polygon(pts, col.lightened(0.5) if lit else col)

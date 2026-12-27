class_name EverybodyGames
extends RefCounted
## SPOILERS. The small games of chapter eleven (everybody.gd): a driving lesson, a bench with six people on it, a list with gravy on
## it, and nine people to put back where they were found. They're dealt afresh each time.

const INK := Color("26222a")


static func play(which: String) -> Mini:
	match which:
		"learner": return Learner.new()
		"bench": return Bench.new()
		"gravy": return Gravy.new()
	return Beds.new()


## A face, if there's a painting of it. They're held on to, or they'd be gone before they're drawn.
static var _faces := {}
static func face(c: CanvasItem, who: String, r: Rect2) -> void:
	c.draw_rect(r, Color("3a3f4a"))
	if not _faces.has(who): _faces[who] = Art.face(who, {})
	if _faces[who] == null: return
	c.draw_texture_rect(_faces[who], r, false)


# ================================================================ a driving lesson

class Learner extends Mini:
	## Zib's driving. Norb's got the other wheel. It goes where it's pointed, a bit after it's pointed there.
	const LONG := 34.0
	const THINGS := [["cow", "COW! A cow, in the AIR!", 34.0], ["dish", "Satellite. It's one of ours. Mind the paint.", 32.0], ["geese", "GEESE. They've got right of way.", 40.0], ["sign", "It's a billboard. Who's it for?", 44.0], ["tupper", "That's a lid. That's one of Mom's lids.", 26.0]]
	var y := 200.0
	var x := 150.0
	var v := Vector2.ZERO
	var out: Array = [] # [kind, x, y, hit]
	var next := 1.0
	var bumps := 0
	var jolt := 0.0
	var said := "Zib: \"I've passed my theory! Twice! I got a different answer!\""
	var mixed := 0.0 # he's got his lefts and rights the wrong way round
	var again := 9.0
	var mouse := Vector2(-1, -1)

	func gone() -> float: return maxf(0.0, t - 1.0)

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		var s := Controls.stick()
		if s != Vector2.ZERO: mouse = Vector2(-1, -1)
		elif mouse.x >= 0.0: s = ((mouse - Vector2(x, y)) / 90.0).limit_length(1.0)
		if mixed > 0.0: s = -s
		v = v.lerp(s * Vector2(230, 300), 1.0 - exp(-dt * Settings.by(5.0, 3.2)))
		x = clampf(x + v.x * dt, 60, 560); y = clampf(y + v.y * dt, 40, 350)
		if (x == 60 or x == 560): v.x = 0.0
		if (y == 40 or y == 350): v.y = 0.0
		jolt = maxf(0.0, jolt - dt)
		mixed = maxf(0.0, mixed - dt)
		again -= dt
		if again <= 0.0 and gone() < LONG - 5.0:
			again = 11.0
			mixed = Settings.by(1.4, 2.0)
			said = "Zib: \"MY left, or your left?\""
			Sound.play("alert", -8.0)
		next -= dt
		if next <= 0.0 and gone() < LONG - 3.4:
			next = randf_range(0.75, 1.15) * Settings.by(1.5, 1.05)
			out.append([randi() % THINGS.size(), 900.0, clampf((y if randf() < 0.45 else randf_range(50, 340)), 50, 340), false])
		for q: Array in out:
			q[1] -= dt * (Settings.by(230.0, 300.0) + gone() * 3.0)
			if not q[3] and Vector2(q[1], q[2]).distance_to(Vector2(x, y)) < 26.0 + float(THINGS[q[0]][2]) * 0.72:
				q[3] = true
				bumps += 1
				jolt = 0.5
				v = Vector2(-160, (120.0 if y > float(q[2]) else -120.0))
				said = "Norb: \"%s\"" % THINGS[q[0]][1]
				Sound.play(["moo", "clunk", "honk", "thud", "pop"][q[0]], -3.0)
		out = out.filter(func(q: Array) -> bool: return q[1] > -60.0)
		if gone() > LONG:
			Sound.play("win" if bumps < 4 else "ding")
			end(clampf(1.0 - bumps * 0.11, 0.2, 1.0), 0.6)

	func _input(e: InputEvent) -> void:
		if e is InputEventMouseMotion: mouse = mouse_at(e) - area.position - Vector2(20, 60)

	var bits := {} # whatever's up there

	func _bits_() -> void:
		var u := 1.0 / 75.0
		var white := Kit.Mesher.new()
		for q: Array in [[-0.5, 0.3, 0.3], [-0.15, 0.42, 0.38], [0.25, 0.36, 0.34], [0.58, 0.28, 0.22]]: white.ball(Vector3(q[0], q[1], 0), Vector3(q[2], q[2] * 0.9, q[2]), Color.WHITE, 0, 0.2, 9, 14)
		bits.cloud = Scenery.alone(self, Kit.show(white.done()), Vector2(150, 80))
		var s := Kit.Mesher.new().ball(Vector3(0, 0.32, 0), Vector3(0.66, 0.17, 0.4), Color("b8bcc8"), 10, 0, 9, 24).cyl(Vector3(0, 0.12, 0), 0.24, 0.4, 0.1, Color("8a90a0"), 0, 0, 20).box(Vector3(-0.68, 0.36, 0.2), Vector3(0.27, 0.29, 0.04), Color.WHITE)
		var ship := Node3D.new()
		ship.add_child(Kit.show(s.done()))
		ship.add_child(Kit.label(Transform3D(Basis.IDENTITY, Vector3(-0.68, 0.36, 0.23)), "L", 0.24, Color("c8241c")))
		bits.ship = Scenery.alone(self, ship, Vector2(150, 80))
		var held := Node3D.new()
		var c := Scenery.cow(Color("f4f0e8"), Color("2a2628"))
		c.scale = Vector3.ONE * 0.52
		c.rotation_degrees.y = 72
		held.add_child(c)
		bits.cow = Scenery.alone(self, held, Vector2(150, 90))
		var d := Kit.Mesher.new().soft(Vector3(0, 0.36, 0), Vector3(0.32, 0.32, 0.3), 0.04, Color("c8a848")).ball(Vector3(0, 0.56, 0.1), Vector3(0.13, 0.07, 0.13), Color("d8dce0"))
		for x: float in [-1.0, 1.0]:
			d.box(Vector3(x * 0.42, 0.36, 0), Vector3(0.42, 0.26, 0.03), Color("3a5a9a"), 5).bar(Vector3(x * 0.14, 0.36, 0), Vector3(x * 0.24, 0.36, 0), 0.02, Color("b8bcc0"))
		bits.dish = Scenery.alone(self, Kit.show(d.done()), Vector2(130, 80))
		var bird := Node3D.new()
		var g_ := Scenery.duck(Color("b8a890"), Color("2a2628"))
		g_.scale = Vector3.ONE * 0.62
		g_.rotation_degrees.y = -78
		bird.add_child(g_)
		var wing := Kit.Mesher.new()
		for z: float in [-1.0, 1.0]: wing.at(Vector3(0.05, 0.13, z * 0.12), Vector3(z * -38, 0, 0)).soft(Vector3(0, 0, z * 0.16), Vector3(0.17, 0.03, 0.34), 0.01, Color("8a8070")).at()
		bird.add_child(Kit.show(wing.done()))
		bits.geese = Scenery.alone(self, bird, Vector2(130, 70), {"tilt": 26.0})
		var b := Kit.Mesher.new().box(Vector3(0, 0.44, 0), Vector3(1.3, 0.86, 0.06), Color("5a4630"), 1).box(Vector3(0, 0.44, 0.02), Vector3(1.2, 0.76, 0.05), Color("f4ead0"))
		var sign_ := Node3D.new()
		sign_.add_child(Kit.show(b.done()))
		sign_.add_child(Kit.label(Transform3D(Basis.IDENTITY, Vector3(0, 0.56, 0.06)), "OHIO", 0.32, Color("a8241c")))
		sign_.add_child(Kit.label(Transform3D(Basis.IDENTITY, Vector3(0, 0.27, 0.06)), "COME BACK", 0.16, INK))
		bits.sign = Scenery.alone(self, sign_, Vector2(130, 90))
		bits.tupper = Scenery.alone(self, Kit.show(Kit.Mesher.new().soft(Vector3(0, 0.36, 0), Vector3(0.66, 0.44, 0.08), 0.04, Color("8ad0c0")).soft(Vector3(0, 0.36, 0.05), Vector3(0.5, 0.3, 0.04), 0.03, Color("a8e4d4")).box(Vector3(0.36, 0.36, 0), Vector3(0.1, 0.14, 0.05), Color("8ad0c0")).done()), Vector2(130, 80))

	func _draw() -> void:
		frame("L", "%s: steer. He's got the pedals." % Controls.key("move"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 390))
		var up := gone() / LONG
		draw_rect(r, Color("7aa8c8").lerp(Color("0c0e22"), clampf(up * 1.4, 0, 1)))
		for i in 60: draw_circle(r.position + Vector2(fposmod(Looker.speck(i).x * 836.0 - gone() * (30 + i % 4 * 12), 836.0) + 2, Looker.speck(i).y * 384.0 + 3), 1.0 + (i % 3) * 0.5, Color(1, 1, 0.92, clampf(up * 2.0 - 0.3, 0, 0.9)))
		for i in 5:
			var cx := fposmod(i * 237.0 - gone() * 120.0, 1100.0) - 130.0
			var cy := 90.0 + (i * 131) % 260 + up * 300.0
			if cy > 350.0: continue
			if bits.is_empty(): _bits_()
			bits.cloud.stand(self, r.position + Vector2(cx + 34, cy + 34), r, Color(1, 1, 1, 0.75))
		for q: Array in out:
			var c := r.position + Vector2(q[1], q[2])
			if c.x < r.position.x + 46 or c.x > r.end.x - 46: continue
			_thing(int(q[0]), c, q[3])
		var me := r.position + Vector2(x, y) + (Vector2(randf_range(-5, 5), randf_range(-5, 5)) if jolt > 0.0 else Vector2.ZERO)
		var tilt := clampf(v.x / 230.0, -1, 1) * 0.16
		draw_set_transform(me, tilt)
		Dolls.bust(self, "Zib", Vector2(-13, -24), 9.0, {"face": 1.0, "clip": Rect2(-40, -70, 80, 70)})
		Dolls.bust(self, "Norb", Vector2(15, -23), 8.5, {"face": 1.0, "gape": 0.8 if jolt > 0.0 or mixed > 0.0 else -1.0, "clip": Rect2(-40, -70, 80, 70)})
		if bits.is_empty(): _bits_()
		bits.ship.stand(self, Vector2(0, 25))
		for i in 4: draw_circle(Vector2(-30 + i * 20, 8), 3, UI.AMBER if (i + int(t * 6)) % 2 else Color("6a5a3a"))
		draw_set_transform(Vector2.ZERO)
		draw_rect(Rect2(r.position + Vector2(0, 338), Vector2(840, 52)), Color(0, 0, 0, 0.72))
		text(r.position + Vector2(18, 371), said, 23, UI.AMBER if mixed > 0.0 else UI.TEXT, Kit.bold)
		if mixed > 0.0: middle(r.position + Vector2(420, 48), "HE'S GOT IT BACKWARDS", 32, UI.AMBER, Kit.title)
		text(area.position + Vector2(480, 40), "bumps: %d" % bumps, 22, UI.TEXT)
		bar(area.position + Vector2(640, 26), 210, up, UI.GREEN)

	func _thing(k: int, c: Vector2, hit: bool) -> void:
		var spin := t * (6.0 if hit else 0.7) + c.y
		var what: String = THINGS[k][0]
		if bits.is_empty(): _bits_()
		if what == "geese":
			for i in 5:
				draw_set_transform(c + Vector2(absi(i - 2) * 19 - 12, (i - 2) * 19 + sin(t * 9 + i) * 2.0), sin(t * 9 + i) * 0.12)
				bits.geese.stand(self, Vector2(0, 14))
		else:
			draw_set_transform(c, sin(spin) * 0.5 if what == "cow" else sin(spin) * 0.08 if what == "sign" else spin * 0.4 if what == "dish" else spin)
			bits[what].stand(self, Vector2(0, 30 if what == "cow" else 35))
		draw_set_transform(Vector2.ZERO)


# ================================================================ the bench

## What each of them wants. {a} and {b} are first names.
const SHORT := {"Sheriff Buckley": "Dale", "Mrs. Hendershot": "Ida", "Wanda": "Wanda", "Kiran": "Kiran", "Ms. Quill": "Ms. Quill", "Brad": "Brad", "Dot": "Dot", "Gus": "Gus"}
const ENDS := {"Sheriff Buckley": "Dale wants an end seat. He likes to see who's coming.", "Mrs. Hendershot": "Ida wants an end seat. There's a window.", "Wanda": "Wanda wants an end seat. She can't not get up.", "Kiran": "Kiran wants an end seat. There's a plug.",
	"Ms. Quill": "Ms. Quill wants an end seat. It's quieter.", "Brad": "Brad wants an end seat, so he can storm out.", "Dot": "Dot wants an end seat. She won't say why.", "Gus": "Gus wants an end seat. His boots stick out."}
const MIDDLES := {"Sheriff Buckley": "Dale doesn't want an end. There's a draft.", "Mrs. Hendershot": "Ida doesn't want an end. She'd only hear half.", "Wanda": "Wanda doesn't want an end. She likes company.", "Kiran": "Kiran doesn't want an end. People ask you things.",
	"Ms. Quill": "Ms. Quill doesn't want an end. Books roll off.", "Brad": "Brad doesn't want an end. There's a vent.", "Dot": "Dot doesn't want an end. It's too much like work.", "Gus": "Gus doesn't want an end. He nods off."}
const APART := [["Kiran", "Brad", "Not Kiran by Brad. He'll be asked to subscribe."], ["Ms. Quill", "Brad", "Not Ms. Quill by Brad. He breathes in capitals."], ["Wanda", "Dot", "Not Wanda by Dot. It's about hot dogs."], ["Ms. Quill", "Gus", "Not Ms. Quill by Gus. He reads out loud."],
	["Mrs. Hendershot", "Dot", "Not Ida by Dot. Dot's being written down."], ["Sheriff Buckley", "Brad", "Not Dale by Brad. There's a parking ticket."], ["Kiran", "Gus", "Not Kiran by Gus. It's the straw."], ["Mrs. Hendershot", "Brad", "Not Ida by Brad. She's got a cushion, and she'll use it."],
	["Sheriff Buckley", "Gus", "Not Dale by Gus. They'll both be asleep."], ["Wanda", "Ms. Quill", "Not Wanda by Ms. Quill. One's loud, one's a library."]]
const BY := [["Wanda", "Sheriff Buckley", "Wanda by Dale, please. He's got her pen."], ["Mrs. Hendershot", "Ms. Quill", "Ida by Ms. Quill. They're on the same book."], ["Kiran", "Dot", "Kiran by Dot. They don't have to talk."], ["Brad", "Wanda", "Brad by Wanda. He's frightened."],
	["Gus", "Mrs. Hendershot", "Gus by Ida. He's saved her a mint."], ["Kiran", "Ms. Quill", "Kiran by Ms. Quill. He owes her a book."], ["Gus", "Wanda", "Gus by Wanda. She does his buttons."], ["Dot", "Sheriff Buckley", "Dot by Dale. He's a good pillow."], ["Brad", "Gus", "Brad by Gus. Gus hasn't noticed he's Brad."]]


class Bench extends Mini:
	## Six people, six seats, and what they each want. Change two over at a time, till nobody's complaining.
	var who: Array = []
	var asks: Array = [] # [kind, a, b, words]
	var at_ := 0
	var room: Scenery
	var held := -1
	var goes := 0
	var done := false

	func teach() -> Array: return ["Everybody wants something. It's written under the bench.", "Swap two people at a time, till nobody's complaining."]

	func begin() -> void:
		for tries in 200:
			var l := EverybodyGames.SHORT.keys()
			l.shuffle()
			who = l.slice(0, 6)
			asks = _wants(who)
			if asks.size() < 6: continue
			asks = asks.slice(0, 6)
			var n := _ways()
			if n < 1 or n > 24: continue
			for k in 60: # and now muddle them up
				who.shuffle()
				if wrong() >= 3: break
			if wrong() >= 3: return

	## What's true of a bench that's right, a bit of everything.
	static func _wants(l: Array) -> Array:
		var out: Array = []
		var ends: Array = [["end", l[0], "", EverybodyGames.ENDS[l[0]]], ["end", l[5], "", EverybodyGames.ENDS[l[5]]]]
		var mids: Array = l.slice(1, 5).map(func(p: String) -> Array: return ["mid", p, "", EverybodyGames.MIDDLES[p]])
		var apart: Array = EverybodyGames.APART.filter(func(q: Array) -> bool: return q[0] in l and q[1] in l and absi(l.find(q[0]) - l.find(q[1])) > 1).map(func(q: Array) -> Array: return ["apart", q[0], q[1], q[2]])
		var by: Array = EverybodyGames.BY.filter(func(q: Array) -> bool: return q[0] in l and q[1] in l and absi(l.find(q[0]) - l.find(q[1])) == 1).map(func(q: Array) -> Array: return ["by", q[0], q[1], q[2]])
		for q: Array in [ends, mids, apart, by]: q.shuffle()
		out.append(ends[0])
		out.append_array(by.slice(0, 2))
		out.append_array(apart.slice(0, 5 - mini(by.size(), 2)))
		var a := randi_range(0, 2)
		var b := randi_range(3, 5)
		if out.size() < 6: out.append(["left", l[a], l[b], "%s was here before %s, so goes further left." % [EverybodyGames.SHORT[l[a]], EverybodyGames.SHORT[l[b]]]])
		if out.size() < 6: out.append(mids[0])
		out.shuffle()
		return out

	func ok(q: Array, l: Array) -> bool:
		var a := l.find(q[1])
		var b := l.find(q[2])
		match q[0]:
			"end": return a in [0, 5]
			"mid": return a not in [0, 5]
			"apart": return absi(a - b) > 1
			"by": return absi(a - b) == 1
		return a < b

	func wrong() -> int:
		return asks.filter(func(q: Array) -> bool: return not ok(q, who)).size()

	func _ways() -> int:
		var n := 0
		var todo: Array = [[[], who]]
		while not todo.is_empty():
			var q: Array = todo.pop_back()
			if q[1].is_empty():
				n += int(asks.all(func(k: Array) -> bool: return ok(k, q[0])))
				continue
			for p: String in q[1]: todo.append([q[0] + [p], (q[1] as Array).filter(func(z: String) -> bool: return z != p)])
		return n

	func auto() -> void:
		end(1.0)

	func seat(i: int) -> Rect2:
		return Rect2(area.position + Vector2(32 + i * 138, 74), Vector2(126, 156))

	func _pick() -> void:
		if held < 0:
			held = at_
			Sound.play("tick")
		elif held == at_: held = -1
		else:
			var a: String = who[held]
			who[held] = who[at_]
			who[at_] = a
			held = -1
			goes += 1
			Sound.play("squeak", -8.0)
			if wrong() == 0:
				done = true
				Sound.play("win")
				end(clampf(1.1 - goes * 0.05, 0.4, 1.0), 1.6)

	func _input(e: InputEvent) -> void:
		if ended or done: return
		if e is InputEventMouseMotion:
			for i in 6: if seat(i).has_point(mouse_at(e)): at_ = i
			return
		if e.is_action_pressed("g_left", true): at_ = posmod(at_ - 1, 6)
		elif e.is_action_pressed("g_right", true): at_ = posmod(at_ + 1, 6)
		elif pressed(e):
			if not e is InputEventMouseButton or seat(at_).has_point(mouse_at(e)): _pick()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("THE WAITING ROOM", "" if done else ("%s: pick somebody up" if held < 0 else "%s: change them over") % Controls.key("use"))
		var a := area.position
		if room == null:
			room = Scenery.new(self, Vector2(840, 204), 168)
			room.wall(Color("8a84b0"), 8).ground(Color("7a7488"), 5)
			for i in 6: room.prop("chair", seat(i).get_center().x - a.x - 20, 184, {"col": "5a7a9a"}, 180.0, 1.9)
		room.show(self, a + Vector2(20, 54))
		for i in 6:
			var r := seat(i)
			var up := Vector2(0, -8 if i == held else 0)
			draw_rect(Rect2(r.position + up, r.size), Color("5a5478") if i != at_ else Color("6a7a68"))
			EverybodyGames.face(self, who[i], Rect2(r.position + up + Vector2(9, 8), Vector2(108, 108)))
			middle(r.position + up + Vector2(63, 142), EverybodyGames.SHORT[who[i]], 21, UI.TEXT, Kit.bold)
			draw_rect(Rect2(r.position + up, r.size), UI.AMBER if i == held else UI.GREEN if i == at_ or done else UI.LINE, false, 3)
		for i in asks.size():
			var good := ok(asks[i], who)
			var y := a.y + 280 + i * 35
			draw_circle(Vector2(a.x + 60, y - 7), 10, UI.GREEN if good else Color("e0654a"))
			if good: draw_polyline(PackedVector2Array([Vector2(a.x + 55, y - 7), Vector2(a.x + 59, y - 3), Vector2(a.x + 66, y - 12)]), INK, 3)
			text(Vector2(a.x + 86, y), asks[i][3], 23, Color("a8d8b8") if good else UI.TEXT)
		if done: middle(a + Vector2(440, 516), "Nobody's complaining. NOBODY'S COMPLAINING.", 26, UI.GREEN, Kit.hand)


# ================================================================ the list

class Gravy extends Mini:
	## Mom's list, with gravy across number eleven. Rub it off with a napkin.
	const LINES := [[122.0, "1.  Eat something."], [156.0, "2.  Eat something else."], [190.0, "3.  Go to bed."]]
	const ELEVEN := ["11.  SIGN FOR THEM, HON, AND SAY YOU'RE HOME,", "OR THEY'LL THINK THERE'S NOBODY IN CHARGE.", "THERE IS. IT'S YOU. I SAID, BY THE DOOR."]
	const MARK := Rect2(116, 262, 660, 158)
	var blobs: Array = [] # [where, how big, how much is left]
	var all := 0.0
	var at := Vector2(440, 440)
	var was := Vector2(440, 440)
	var dirt := 0.0
	var clean := false

	func begin() -> void:
		for i in 11:
			for j in 4:
				blobs.append([MARK.position + Vector2(20 + i * 62 + randf_range(-9, 9), 20 + j * 40 + randf_range(-7, 7)), randf_range(44, 56), 1.0])
		all = blobs.size()

	func left() -> float: return blobs.reduce(func(n: float, b: Array) -> float: return n + b[2], 0.0) / all

	func step(dt: float) -> void:
		if ended: return
		var s := Controls.stick()
		at = (at + s * 520.0 * dt).clamp(Vector2(60, 70), Vector2(820, 460))
		var far := at.distance_to(was)
		if far > 0.5:
			for b: Array in blobs:
				if b[2] > 0.0 and at.distance_to(b[0]) < Settings.by(86.0, 70.0):
					var off := minf(b[2], far * 0.0075)
					b[2] -= off
					dirt += off
			if int(t * 5.0) != int((t - dt) * 5.0): Sound.play("paper", -20.0)
		was = at
		if left() < 0.1 and not clean:
			clean = true
			for b: Array in blobs: b[2] = 0.0
			Sound.play("ding")
			end(1.0, 3.2)

	func _input(e: InputEvent) -> void:
		if e is InputEventMouseMotion and not ended: at = (mouse_at(e) - area.position).clamp(Vector2(60, 70), Vector2(820, 460))

	func _napkin(s_: Solid, col: Color) -> void:
		s_.deep = 12.0
		for q: Array in [[Vector2(-46, -38), 0.0], [Vector2(-43, -40), 0.05], [Vector2(-47, -35), -0.04]]: # folded
			s_.draw_set_transform(Vector2.ZERO, q[1])
			s_.draw_rect(Rect2(q[0], Vector2(90, 74)), col.darkened(0.05 * absf(q[1]) * 20.0))
			s_._n += 3
		s_.draw_set_transform(Vector2.ZERO, -0.04)
		s_.deep = 2.0
		for i in 3: s_.draw_rect(Rect2(-36 + i * 30, -34, 4, 72), col.lerp(Color("d87a6a"), 0.7))

	func _draw() -> void:
		frame("NUMBER ELEVEN", "" if clean else "%s: rub it with the napkin" % Controls.key("move"))
		var a := area.position
		Solid.table(self, Rect2(a + Vector2(20, 54), Vector2(840, 442)), Color("8a6446"))
		Solid.sheet(self, Rect2(a + Vector2(90, 62), Vector2(710, 426)), Color("fff6dc"))
		for i in 11: draw_line(a + Vector2(90, 128 + i * 34), a + Vector2(800, 128 + i * 34), Color("b8cce0", 0.7), 1.5)
		draw_line(a + Vector2(108, 62), a + Vector2(108, 488), Color("e0a0a0"), 1.5)
		text(a + Vector2(124, 92), "ELEVEN THINGS", 24, Color("8a3a2a"), Kit.bold)
		for q: Array in LINES: text(a + Vector2(124, q[0]), q[1], 25, INK, Kit.hand)
		text(a + Vector2(124, 226), "4 to 10.  Lights, trash, coat. The usual, hon.", 25, Color("8a8478"), Kit.hand)
		for i in 3: text(a + Vector2(124, 298 + i * 46), ELEVEN[i], 25, INK if not clean or i < 2 else Color("a8341c"), Kit.hand)
		for b: Array in blobs:
			if b[2] <= 0.0: continue
			draw_circle(a + b[0], float(b[1]) * (0.35 + 0.65 * float(b[2])), Color("6a4020", minf(1.0, 0.2 + float(b[2]) * 1.6)))
		for b: Array in blobs:
			if b[2] > 0.5: draw_circle(a + b[0] + Vector2(-8, -9), 7, Color("9a6a3a", 0.55))
		if clean: return
		var wet := snappedf(clampf(dirt / all, 0.0, 0.8), 0.1)
		draw_rect(Rect2(a + at + Vector2(-42, -28), Vector2(92, 72)), Color(0, 0, 0, 0.22))
		Solid.turned(self, "napkin %.1f" % wet, a + at, sin(t * 3.0) * 0.08, 1.0, _napkin.bind(Color("f4f0ea").lerp(Color("a8784a"), wet)), Rect2(a + Vector2(20, 54), Vector2(840, 442)), {"size": Vector2(150, 130), "low": 55.0, "pitch": 16.0, "yaw": -8.0})
		draw_set_transform(Vector2.ZERO)


# ================================================================ putting them back

## Where they were, and what they say in their sleep: from no help at all to nearly their name.
const BEDS := {
	"Sheriff Buckley": ["The Sheriff's office", ["...mmf. Quiet night.", "...sign here, and here...", "...got to get the hat straight...", "...it's only for the prisoners...", "...it's gas... it's only gas..."]],
	"Mrs. Hendershot": ["Next door, by the window", ["...I'm not asleep, dear...", "...eleven oh four...", "...all quiet... goodnight, street...", "...who's that at number nine... write it down...", "...mind the gnomes..."]],
	"Wanda": ["Behind the diner counter", ["...be right with you...", "...anybody want a refill...", "...I'm sitting, sugar... I'm sitting...", "...order up...", "...table four... that's your booth, hon..."]],
	"Kiran": ["The back of Circuit Barn", ["...have you tried turning it off...", "...no refunds...", "...it needs the other cable...", "...the pigeon's battery's low...", "...eleven dollars... ten, and the jar..."]],
	"Ms. Quill": ["The library, behind the desk", ["...shh...", "...it's alphabetical...", "...that's a dollar ten...", "...one, two, three, four... from the drums...", "...it's overdue... it's all overdue..."]],
	"Dot": ["The Gulp 'n' Go", ["...yeah...", "...pump four...", "...mmmm... lower... yeah...", "...it's not my break... it's always my break...", "...you want a bag for that..."]],
	"Gus": ["The barn", ["...five stars...", "...she's lookin' at me...", "...bit of rain'd be nice...", "...forty five... forty six...", "...moo... no, you moo..."]],
	"Brad": ["A car with a ring light in it", ["...it's fake...", "...what's up, everybody...", "...hit the bell...", "...it's not mine... I'm only holding it...", "...forty thousand and one..."]],
	"Regular Steve": ["A house with too many lamps", ["...I AM ASLEEP... AS HUMANS ARE...", "...ZED... ZED... ZED...", "...HOW ABOUT THAT WEATHER...", "...GOODNIGHT, TALL ONE... GOODNIGHT, SMALL ONE...", "...IT IS NOT A WIG..."]],
}


class Beds extends Mini:
	## Nine people under nine blankets, talking in their sleep. Put each one back where they came from, before six.
	var todo: Array = []
	var left: Array = [] # the places
	var n := 0
	var at_ := 0
	var clock := 0.0 # minutes gone, out of sixty
	var heard := 1
	var next := 0.0
	var lines: Array = []
	var said := ""
	var wait := 0.0
	var slips := 0
	var full := {} # whoever's home

	func teach() -> Array: return ["They're all asleep, and they talk.", "Listen, and work out who it is and where they live.", "Then put them back there."]

	func begin() -> void:
		todo = EverybodyGames.BEDS.keys()
		todo.shuffle()
		left = EverybodyGames.BEDS.keys()
		left.shuffle()
		_deal()

	func _deal() -> void:
		var l: Array = EverybodyGames.BEDS[todo[n]][1]
		var early := l.slice(0, 2)
		early.shuffle()
		var late := l.slice(2)
		late.shuffle()
		lines = [early[0], late[0], late[1]]
		heard = 1
		next = 0.0
		said = ""
		Sound.play("sleep", -8.0)

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if ended: return
		if wait > 0.0:
			wait -= dt
			if wait <= 0.0:
				n += 1
				if n >= todo.size():
					n = todo.size() - 1
					Sound.play("win")
					end(clampf(1.12 - clock / 60.0 * 0.7 - slips * 0.04, 0.3, 1.0), 0.4)
				else: _deal()
			return
		clock = minf(59.0, clock + dt * Settings.by(0.4, 0.62))
		next += dt
		if next > 2.6 and heard < 3:
			next = 0.0
			heard += 1
			Sound.play("sleep", -12.0)

	func cell(i: int) -> Rect2:
		return Rect2(area.position + Vector2(24 + (i % 3) * 280, 252 + (i / 3) * 76), Vector2(272, 68))

	func _put_down() -> void:
		var there: String = left[at_]
		if full.has(there): return
		if there == todo[n]:
			full[there] = true
			said = ["Night night.", "Tucked in.", "Never felt a thing.", "I found the slippers and everything.", "Blanket. Pillow. DONE."][n % 5]
			Sound.play("good", -5.0)
			wait = 0.9
		else:
			slips += 1
			clock = minf(59.0, clock + 3.0)
			heard = 3
			said = ["That isn't MY pillow... zzz.", "...wrong house, dear... zzz.", "They sat up. They looked at me. They lay back down.", "No. The dog didn't know them."][slips % 4]
			Sound.play("bonk", -5.0)

	func _input(e: InputEvent) -> void:
		if ended or wait > 0.0: return
		if e is InputEventMouseMotion:
			for i in 9: if cell(i).has_point(mouse_at(e)): at_ = i
			return
		if e.is_action_pressed("g_left", true): at_ = at_ / 3 * 3 + posmod(at_ % 3 - 1, 3)
		elif e.is_action_pressed("g_right", true): at_ = at_ / 3 * 3 + (at_ + 1) % 3
		elif e.is_action_pressed("g_up", true): at_ = posmod(at_ - 3, 9)
		elif e.is_action_pressed("g_down", true): at_ = (at_ + 3) % 9
		elif pressed(e):
			if not e is InputEventMouseButton or cell(at_).has_point(mouse_at(e)): _put_down()
		else: return
		get_viewport().set_input_as_handled()

	var yard: Scenery
	var cart: Scenery
	var of_ := -1

	func _cart(col: Color) -> Node3D:
		var m := Kit.Mesher.new()
		var wire := Color("aab0b4")
		for x: float in [-0.8, 0.8]: for z: float in [-0.3, 0.3]: m.at(Vector3(x, 0.1, z), Vector3(90, 0, 0)).cyl(Vector3(0, -0.04, 0), 0.1, 0.1, 0.08, Color("20242a"), 0, 0, 12).at().bar(Vector3(x, 0.2, z), Vector3(x * 1.1, 0.3, z), 0.025, wire)
		for y in 4: for z: float in [-0.4, 0.4]: m.bar(Vector3(-1.05 - y * 0.03, 0.3 + y * 0.13, z), Vector3(1.05 + y * 0.03, 0.3 + y * 0.13, z), 0.018, wire)
		for i in 15: m.bar(Vector3(-1.05 + i * 0.15, 0.3, 0.41), Vector3(-1.1 + i * 0.157, 0.69, 0.42), 0.014, wire)
		m.box(Vector3(0, 0.31, 0), Vector3(2.1, 0.03, 0.8), wire.darkened(0.3)).bar(Vector3(-1.14, 0.7, 0.4), Vector3(-1.3, 0.94, 0.4), 0.025, wire).bar(Vector3(-1.3, 0.94, -0.4), Vector3(-1.3, 0.94, 0.42), 0.04, Color("c83a34"))
		m.ball(Vector3(-0.1, 0.62, 0), Vector3(0.94, 0.52, 0.38), col, 16, 0, 9, 20).ball(Vector3(0.76, 0.76, 0), Vector3(0.32, 0.36, 0.34), col, 16).ball(Vector3(-0.78, 0.72, 0), Vector3(0.24, 0.32, 0.3), col, 16)
		return Kit.show(m.done())

	func _draw() -> void:
		frame("WHO'S THIS?", "%s: choose where they go.  %s: put them back." % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		var r := Rect2(a + Vector2(20, 58), Vector2(840, 184))
		if yard == null:
			yard = Scenery.new(self, r.size, 120, {"night": true, "sky": Color("2c3048"), "tilt": 16.0})
			yard.homes(2, true)
			yard.m.box(yard.floor_at(420, 164) + Vector3(0, 0.02, 0), Vector3(12, 0.05, 2.0), Color("5a5c68"), 7)
			yard.prop("lamppost", 30, 138, {}, 0.0, 0.62)
			yard.m.light(yard.floor_at(60, 160) + Vector3(0, 1.4, 0), Color("ffd890"), 2.0, 3.4)
		yard.show(self, r.position)
		draw_rect(Rect2(r.position + Vector2(248, 8), Vector2(582, 170)), Color(0.05, 0.05, 0.08, 0.8))
		# somebody in a shopping cart, under a blanket
		var b := r.position + Vector2(130, 118 + sin(t * 1.7) * 2.0)
		if of_ != n:
			of_ = n
			if cart: cart.view.queue_free()
			cart = Scenery.alone(self, _cart(Color.from_hsv(fmod(n * 0.37 + 0.1, 1.0), 0.45, 0.75)), Vector2(220, 150))
		cart.stand(self, b + Vector2(0, 53))
		draw_string(Kit.bold, b + Vector2(66, -38 - fmod(t, 1.6) * 12.0), "z", HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("cfe0ff"))
		for i in heard:
			var px := 24
			while px > 17 and Kit.hand.get_string_size(lines[i], HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > (370.0 if i == 0 else 566.0): px -= 1 # it stays in the box, and off the clock
			text(r.position + Vector2(256, 42 + i * 36), lines[i], px, Color("fff2d0") if i == heard - 1 else Color("c8c4d8"), Kit.hand)
		if said != "": text(r.position + Vector2(256, 168), said, 23, UI.GREEN if wait > 0.0 else UI.AMBER, Kit.bold)
		text(r.position + Vector2(640, 44), "5:%02d" % int(clock), 34, UI.AMBER, Kit.title)
		text(r.position + Vector2(770, 40), "%d of 9" % (n + 1), 20, UI.TEXT)
		for i in 9:
			var c := cell(i)
			var home := full.has(left[i])
			draw_rect(c, Color("22302a") if home else Color("39434e") if i == at_ else Color("1e2226"))
			draw_rect(c, UI.AMBER if i == at_ else UI.LINE, false, 3.0 if i == at_ else 1.0)
			if home: EverybodyGames.face(self, left[i], Rect2(c.position + Vector2(8, 6), Vector2(56, 56)))
			var place: String = EverybodyGames.BEDS[left[i]][0]
			var x := 72.0 if home else 14.0
			var wide := 258.0 - x
			var one := Kit.bold.get_string_size(place, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x <= wide
			draw_multiline_string(Kit.bold, c.position + Vector2(x, 41 if one else 28), place, HORIZONTAL_ALIGNMENT_LEFT, wide, 20, 2, Color("9ac8a8") if home else UI.TEXT)

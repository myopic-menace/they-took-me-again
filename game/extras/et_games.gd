class_name EtGames
extends RefCounted
## The small games of eats.gd: Chalky's pool tables, popcorn at The Bijou-ish, and the names on the cups.


# ================================================================ a table to clear
class Pool extends Mini:
	## Everything but the eight has to go down, in so many shots. The table's 700 by 350, and a ball's 13 across the middle.
	## [what it's called, where the cue ball is, [[x, y, which ball]], how many shots, what Chalky says when it's clear]
	const RACKS := [
		["the Handshake", Vector2(300, 200), [[610, 60, 1]], 1, "There you go. Table, meet String. String, table."],
		["the Neighbors", Vector2(350, 230), [[60, 60, 2], [640, 60, 3]], 2, "Never spoke to each other in their lives, those two. Now look. Same place."],
		["the Conga Line", Vector2(180, 240), [[420, 150, 4], [500, 105, 5], [580, 62, 6]], 3, "They always go in one after the other. It's the music."],
		["the Hallway", Vector2(200, 175), [[420, 60, 7], [420, 175, 8], [640, 290, 1]], 2, "You walked right around him. Most people say hello to the eight."],
		["the Bounce", Vector2(150, 90), [[330, 90, 8], [331, 60, 8], [331, 120, 8], [640, 90, 2]], 1, "Off the wall! Nobody ASKED for that. I love it."],
		["Two Birds", Vector2(497, 209), [[361, 35, 3], [423, 209, 5]], 1, "Both of them. In one. I'm going to have to tell Brenda."],
		["the Jury", Vector2(350, 175), [[200, 80, 1], [500, 80, 2], [200, 270, 3], [500, 270, 4]], 4, "All four, and they never agreed on anything before."],
		["Behind the Eight", Vector2(90, 175), [[135, 175, 8], [610, 230, 9], [350, 60, 6]], 3, "That one's got my name on it. Well. The building's name. That's the hardest table I know."]]
	## A way to clear each of them, for the tests: [[which way, how hard], ...]
	const KNOWN := [[[5.8687, 0.4]], [[3.6434, 0.4], [6.2265, 1.0]], [[5.4642, 1.0], [0.1789, 0.3], [3.2463, 0.5]], [[5.8425, 1.0]], [[0.8421, 0.6]], [[3.3292, 1.0]], [[0.5978, 0.7], [2.6079, 1.0], [5.3958, 0.6], [0.5672, 1.0]], [[0.4407, 0.5], [0.3578, 0.4]]]
	const R := 13.0
	const STEP := 1.0 / 240.0
	const HARD := 1150.0
	const POCKETS := [Vector2(-3, -3), Vector2(350, -9), Vector2(703, -3), Vector2(-3, 353), Vector2(350, 359), Vector2(703, 353)]
	const COLORS := ["f4f0e4", "f0c030", "3a6ad8", "d83a34", "7a4ab0", "f08030", "2a9a5a", "8a2a34", "18181c", "f0c030"]
	var rack: Array = []
	var balls: Array = [] # [where, how fast, which, down]
	var rolling := false
	var aim := 0.0
	var power := 0.55
	var shots := 0
	var scratched := false
	var lost := false # the eight went down
	var said := ""
	var wait := 0.0
	var _spin := 0.0
	var _left := 0.0

	func set_up() -> void:
		rack = RACKS[int(o.get("rack", 0))]
		balls = [[rack[1], Vector2.ZERO, 0, false]]
		for q: Array in rack[2]: balls.append([Vector2(q[0], q[1]), Vector2.ZERO, q[2], false])
		shots = rack[3]
		scratched = false
		lost = false
		aim = (balls[1][0] - balls[0][0]).angle() + 0.12

	func begin() -> void: set_up()
	func to_go() -> int: return balls.filter(func(b: Array) -> bool: return b[2] not in [0, 8] and not b[3]).size()
	func cleared() -> bool: return to_go() == 0 and not lost and not scratched

	func hit(way: float, hard: float) -> void:
		balls[0][1] = Vector2.from_angle(way) * HARD * hard
		scratched = false
		shots -= 1
		rolling = true

	## One step of all of them. Always the same length, so that the same shot always does the same thing.
	func roll() -> void:
		var going := false
		for b: Array in balls:
			if b[3] or b[1] == Vector2.ZERO: continue
			var v: Vector2 = b[1]
			var fast := v.length() - (95.0 + v.length() * 0.28) * STEP
			if fast <= 4.0:
				b[1] = Vector2.ZERO
				continue
			going = true
			v = v.normalized() * fast
			b[0] += v * STEP
			var at: Vector2 = b[0]
			var mouth := at.x < 34 or at.x > 666 or absf(at.x - 350) < 21 # nothing to bounce off there
			for i in POCKETS.size():
				if at.distance_to(POCKETS[i]) < (30.0 if i % 3 != 1 else 27.0):
					b[3] = true
					v = Vector2.ZERO
					_down(b)
					break
			if not b[3]:
				if (at.x < R and v.x < 0 or at.x > 700 - R and v.x > 0) and at.y > 24 and at.y < 326:
					v.x = -v.x * 0.8
					_knock(absf(v.x), "tick")
				if (at.y < R and v.y < 0 or at.y > 350 - R and v.y > 0) and not mouth:
					v.y = -v.y * 0.8
					_knock(absf(v.y), "tick")
				if at.x < -20 or at.x > 720 or at.y < -20 or at.y > 370: # it can't leave
					b[0] = at.clamp(Vector2(R, R), Vector2(700 - R, 350 - R))
					v = -v * 0.5
			b[1] = v
		for i in balls.size():
			if balls[i][3]: continue
			for j in range(i + 1, balls.size()):
				if balls[j][3]: continue
				var d: Vector2 = balls[j][0] - balls[i][0]
				var far := d.length()
				if far >= R * 2 or far < 0.01: continue
				var n := d / far
				var push := (R * 2 - far) / 2
				balls[i][0] -= n * push
				balls[j][0] += n * push
				var k: float = (balls[i][1] - balls[j][1]).dot(n)
				if k <= 0: continue
				k *= 0.97
				balls[i][1] -= n * k
				balls[j][1] += n * k
				going = true
				_knock(k, "pick")
		rolling = going

	func _knock(k: float, what: String) -> void: if is_inside_tree() and k > 25.0: Sound.play(what, clampf(-26.0 + k * 0.03, -24.0, -2.0), 1.2 if what == "pick" else 0.6)

	func _down(b: Array) -> void:
		if b[2] == 0: scratched = true
		if b[2] == 8: lost = true
		if is_inside_tree(): Sound.play("clunk", -5.0)

	## They've all stopped. A cue ball that went down goes back where it started, or as near as there's room for.
	func settle() -> void:
		if not scratched or shots <= 0: return
		var at: Vector2 = rack[1]
		while balls.any(func(b: Array) -> bool: return b[2] != 0 and not b[3] and b[0].distance_to(at) < R * 2 + 1): at.y = fposmod(at.y + 9.0 - R, 350 - R * 2) + R
		balls[0] = [at, Vector2.ZERO, 0, false]

	func auto() -> void:
		if o.has("out"): o.out.merge({"won": true, "shot": true}, true)
		end()

	func step(dt: float) -> void:
		if ended: return
		if wait > 0.0:
			wait -= dt
			if wait <= 0.0: end(1.0 if o.out.won else 0.0)
			return
		if rolling:
			_left += minf(dt, 0.05)
			while _left > STEP and rolling:
				_left -= STEP
				roll()
			if rolling: return
			settle()
			if cleared():
				o.out.won = true
				said = "CLEAR!"
				Sound.play("win")
				wait = 1.6
			elif lost or shots <= 0:
				said = "The eight went down. It takes the table WITH it." if lost else "The white one went in. It does that." if scratched else "Out of shots. %d still up." % to_go()
				Sound.play("bad", -6.0)
				wait = 2.4
			elif scratched: said = "The white one went in. Chalky puts it back. He doesn't say anything."
			return
		var s := Controls.stick()
		_spin = move_toward(_spin, s.x, dt * (0.9 if absf(s.x) > 0.1 else 9.0)) if signf(_spin) == signf(s.x) or s.x == 0.0 or _spin == 0.0 else 0.0
		aim += _spin * absf(_spin) * dt * 2.2 + s.x * dt * 0.05
		power = clampf(power - s.y * dt * 0.55, 0.12, 1.0)

	func table() -> Vector2: return area.position + Vector2(90, 85)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2 or rolling or wait > 0.0: return
		if e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			end(0.0)
		elif e is InputEventMouseMotion:
			if e.relative.length() > 0.0: aim = (mouse_at(e) - table() - balls[0][0]).angle()
		elif e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]: power = clampf(power + (0.05 if e.button_index == MOUSE_BUTTON_WHEEL_UP else -0.05), 0.12, 1.0)
		elif pressed(e):
			get_viewport().set_input_as_handled()
			o.out["shot"] = true
			said = ""
			_left = 0.0
			_spin = 0.0
			Sound.play("pop", -4.0)
			hit(aim, power)

	## Where the white one gets to first: [where it'll be, the ball it meets, or -1 for the side].
	func ahead() -> Array:
		var a: Vector2 = balls[0][0]
		var way := Vector2.from_angle(aim)
		var best := 9999.0
		var which := -1
		for i in range(1, balls.size()):
			if balls[i][3]: continue
			var d: Vector2 = balls[i][0] - a
			var along := d.dot(way)
			var off := absf(d.cross(way))
			if along <= 0 or off >= R * 2: continue
			var k := along - sqrt(4 * R * R - off * off)
			if k < best:
				best = k
				which = i
		if which < 0:
			for q: Array in [[way.x, a.x, 700.0], [way.y, a.y, 350.0]]:
				if q[0] > 0.0001: best = minf(best, (q[2] - R - q[1]) / q[0])
				elif q[0] < -0.0001: best = minf(best, (R - q[1]) / q[0])
		return [a + way * maxf(best, 0.0), which]

	var room: Scenery
	var cue: Scenery
	var ones: Array = [] # the balls, four times as big

	func _room() -> void:
		room = Scenery.new(self, Vector2(876, 422), 0, {"tilt": 80.0, "dim": 0.95})
		room.ground(Color("4a3040"), 4, 2.0)
		var k := 1.0 / 75.0 / sin(deg_to_rad(80.0))
		var mid := room.floor_at(438, 212)
		room.m.box(mid + Vector3(0, 0.1, 0), Vector3(700.0 / 75.0, 0.2, 350.0 * k), Color("2a7a5a"), 15)
		for z: float in [-1.0, 1.0]:
			room.m.box(mid + Vector3(0, 0.2, z * 200.0 * k), Vector3(764.0 / 75.0, 0.44, 30.0 * k), Color("6a3e24"), 1).box(mid + Vector3(z * 367.0 / 75.0, 0.2, 0), Vector3(30.0 / 75.0, 0.44, 430.0 * k), Color("6a3e24"), 1)
			for x: float in [-1.0, 1.0]: room.m.soft(mid + Vector3(x * 176.0 / 75.0, 0.18, z * 181.0 * k), Vector3(300.0 / 75.0, 0.3, 14.0 * k), 0.04, Color("1e5a44"))
			room.m.soft(mid + Vector3(z * 356.0 / 75.0, 0.18, 0), Vector3(14.0 / 75.0, 0.3, 312.0 * k), 0.04, Color("1e5a44"))
			for i in 6: room.m.ball(mid + Vector3((i - 2.5) * 116.0 / 75.0, 0.43, z * 200.0 * k), Vector3(0.05, 0.02, 0.05), Color("e8d8b0"))
		for i in POCKETS.size(): room.m.cyl(room.floor_at(POCKETS[i].x + 88, POCKETS[i].y + 41) + Vector3(0, 0.03, 0), 0.42 if i % 3 != 1 else 0.36, 0.42 if i % 3 != 1 else 0.36, 0.42, Color("c8a050"), 0, 0, 24).cyl(room.floor_at(POCKETS[i].x + 88, POCKETS[i].y + 41) + Vector3(0, 0.05, 0), 0.35 if i % 3 != 1 else 0.3, 0.35 if i % 3 != 1 else 0.3, 0.42, Color("0a0a0c"), 0, 0, 24)
		cue = Scenery.alone(self, Kit.show(Kit.Mesher.new().bar(Vector3(-1.4, 0.2, 0), Vector3(-0.4, 0.2, 0), 0.07, Color("4a2418"), 1, 0, 10, 0.055).bar(Vector3(-0.4, 0.2, 0), Vector3(1.38, 0.2, 0), 0.055, Color("d8a860"), 1, 0, 10, 0.035).bar(Vector3(1.38, 0.2, 0), Vector3(1.46, 0.2, 0), 0.038, Color("8ac0f0")).done()), Vector2(230, 70), {"tilt": 0.0})
		for i in COLORS.size():
			var b := Kit.Mesher.new().ball(Vector3(0, 0.7333, 0), Vector3.ONE * 0.6933, Color(COLORS[i]) if i < 9 else Color("f4f0e4"), 0, 0.06, 14, 24)
			if i == 9: for j in 7: b.at(Vector3(0, 0.7333, 0), Vector3.ZERO).cyl(Vector3(0, -0.24 + j * 0.07, 0), sqrt(0.4807 - pow(-0.24 + j * 0.07, 2)) + 0.012, sqrt(0.4807 - pow(-0.17 + j * 0.07, 2)) + 0.012, 0.07, Color(COLORS[9]), 0, 0.06, 26).at()
			var all := Node3D.new()
			if i > 0:
				b.at(Vector3(0, 0.7333, 0.66), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.34, 0.32, 0.05, Color.WHITE, 0, 0.1, 20).at()
				all.add_child(Kit.label(Transform3D(Basis.IDENTITY, Vector3(0, 0.7333, 0.75)), str(i), 0.5, Color("18181c")))
			all.add_child(Kit.show(b.done()))
			ones.append(Scenery.alone(self, all, Vector2(130, 130), {"tilt": 0.0}))

	func _draw() -> void:
		if rack.is_empty(): return
		frame((rack[0] as String).to_upper(), "%s: turn. %s: how hard. %s: hit it. %s: put it down" % ["Left, right", "Up, down", Controls.key("use"), Controls.key("back")])
		var a := table()
		if room == null: _room()
		room.show(self, area.position + Vector2(2, 48))
		if not rolling and wait <= 0.0:
			var q := ahead()
			var way := Vector2.from_angle(aim)
			draw_dashed_line(a + balls[0][0] + way * R, a + q[0], Color(1, 1, 1, 0.55), 2.0, 9.0)
			draw_arc(a + q[0], R, 0, TAU, 24, Color(1, 1, 1, 0.7), 1.5)
			var far := Settings.by(170.0, 60.0)
			if q[1] > 0:
				var n: Vector2 = (balls[q[1]][0] - q[0]).normalized()
				draw_line(a + balls[q[1]][0] + n * R, a + balls[q[1]][0] + n * (R + far), Color(1, 0.92, 0.5, 0.75), 2.0)
			else: # off the side
				var n := Vector2(-way.x if q[0].x < R + 1 or q[0].x > 699 - R else way.x, -way.y if q[0].y < R + 1 or q[0].y > 349 - R else way.y)
				draw_line(a + q[0], a + q[0] + n * far, Color(1, 1, 1, 0.3), 2.0)
			var back: Vector2 = a + balls[0][0] - way * (R + 8 + power * 46)
			draw_set_transform(back, aim)
			cue.stand(self, Vector2(-110, 25))
			draw_set_transform(Vector2.ZERO)
		for b: Array in balls:
			if b[3]: continue
			var at: Vector2 = a + b[0]
			draw_circle(at + Vector2(3, 4), R, Color(0, 0, 0, 0.3))
			draw_set_transform(at, 0.0, Vector2.ONE * R / 52.0)
			(ones[b[2]] as Scenery).stand(self, Vector2(0, 55))
			draw_set_transform(Vector2.ZERO)
		text(area.position + Vector2(90, 491), "Shots: %d" % shots, 21, UI.AMBER, Kit.bold)
		middle(area.position + Vector2(470, 491), "Don't sink the eight" if balls.any(func(b: Array) -> bool: return b[2] == 8) else "Sink them all", 19, UI.DIM)
		bar(area.position + Vector2(650, 478), 140, power, Color("f0a040"))
		if said != "" and not rolling: shout(a + Vector2(350, 182), said, 30 if wait > 0.0 and o.out.get("won", false) else 24, UI.TEXT, Kit.hand)


# ================================================================ popcorn, and Row C
class Hush extends Mini:
	const BAG := 11.0 # seconds of chewing in a bag
	## bits: [how long, whether it's loud, what can be heard]
	const FILMS := [
		{"name": "Two Trains, One Whistle", "says": "One leaves at noon. So does the other one. It's a problem.", "bits": [[4.0, true, "[CHUFFING]"], [2.6, false, "[a very meaningful look]"], [4.4, true, "[CHUFFING, FASTER]"], [2.0, false, "[she folds a letter]"], [2.6, true, "[WHISTLE]"], [3.4, false, "[\"...Harold?\"]"], [6.0, true, "[BOTH TRAINS AT ONCE]"], [2.8, false, "[smoke, clearing]"], [3.6, true, "[THE OTHER WHISTLE]"]],
			"end": [["Norb", "They were on different TRACKS. The entire time. Nobody'd thought to look down."], ["Norb", "They wave at each other. That's all. They just wave."], ["Norb", "I've had relationships like that. With trains."]]},
		{"name": "Revenge Of The Meatloaf", "says": "They didn't finish it. Now it's going to finish them.", "bits": [[2.4, false, "[a spoon is put down]"], [3.6, true, "[BUBBLING]"], [2.2, false, "[the oven door is... open]"], [5.4, true, "[SCREAMING. SOME MOOING]"], [3.0, false, "[\"Is it still hot?\"]"], [2.2, true, "[SPLAT]"], [1.8, false, "[nobody move]"], [6.4, true, "[SPLAT SPLAT SPLAT]"], [2.6, false, "[a small burp]"]],
			"end": [["Norb", "It was peas. It was PEAS in there. That's why they never finished it."], ["Norb", "The meatloaf's crying. It just wanted to be somebody's favorite."], ["Norb", "...There were some people in Row C crying, too. QUIETLY. I checked."]]},
		{"name": "The Slowest Gun", "says": "He's never lost a duel. He's never got to the END of one.", "bits": [[3.0, true, "[WIND]"], [3.8, false, "[squinting]"], [2.4, true, "[A SHUTTER, BANGING]"], [3.2, false, "[more squinting]"], [4.6, true, "[STAMPEDE]"], [2.0, false, "[the cows have gone]"], [4.4, true, "[STAMPEDE, COMING BACK]"], [4.2, false, "[his fingers twitch]"], [3.6, true, "[BANG. BANG. SORRY. BANG]"]],
			"end": [["Norb", "They both missed. They were both so SLOW. The town had moved."], ["Norb", "They're sharing a sandwich now. In the middle of the road."], ["Norb", "\"You're quick,\" he says. He isn't. That's what makes it kind."]]},
		{"name": "Whisper Island", "says": "Nobody on the island can speak above a whisper. There's a volcano.", "bits": [[3.4, false, "[whispering]"], [2.2, true, "[A PARROT]"], [2.4, false, "[everybody looks at the parrot]"], [3.0, true, "[WAVES]"], [3.0, false, "[whispering, about the parrot]"], [5.0, true, "[THE VOLCANO]"], [1.8, false, "[\"shh\"]"], [5.2, true, "[THE VOLCANO, ANYWAY]"], [3.2, false, "[one coconut]"]],
			"end": [["Norb", "The volcano says it's sorry. It says it in a WHISPER."], ["Norb", "And the parrot says, \"That's all right.\" It's the only one who's ever spoken UP for anybody."], ["Norb", "That's the best acting I've ever seen from a parrot. And I've seen them all."]]}]
	var film := {}
	var at_ := 0 # which bit
	var into := 0.0 # and how far into it
	var ate := 0.0
	var shh := 0
	var rude := 0.0 # how long he's been heard
	var turned := 0.0 # they're looking
	var chewing := false
	var _crunch := 0.0

	func begin() -> void: film = FILMS[int(o.get("film", 0))]
	func loud() -> bool: return film.bits[at_][1]

	## How loud it is, 0 to 1. It starts to go down a moment before it's quiet, for anybody who's listening.
	func volume() -> float:
		var q: Array = film.bits[at_]
		if not q[1]: return clampf(0.08 - into * 0.1, 0.03, 0.08)
		return clampf(into / 0.25, 0.1, 1.0) * clampf((q[0] - into) / Settings.by(1.1, 0.6), 0.12, 1.0)

	func auto() -> void:
		o.out.merge({"ate": 1.0, "shh": 0, "done": true}, true)
		end()

	func _input(e: InputEvent) -> void:
		if ended or not e.is_action_pressed("g_back"): return
		get_viewport().set_input_as_handled()
		end(0.0)

	func step(dt: float) -> void:
		if ended: return
		into += dt
		if into >= film.bits[at_][0]:
			into = 0.0
			if at_ + 1 >= film.bits.size(): return finish()
			at_ += 1
			if loud(): Sound.play(["thunder", "slam", "horn", "boom"][int(o.get("film", 0))], -14.0)
		chewing = (Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)) and ate < 1.0 and turned <= 0.0
		turned = maxf(0.0, turned - dt)
		if chewing:
			ate = minf(1.0, ate + dt / (BAG * Settings.by(0.72, 1.0)))
			_crunch -= dt
			if _crunch <= 0.0:
				_crunch = 0.2
				Sound.play("munch", -9.0 if loud() else -2.0, randf_range(0.85, 1.3))
			if ate >= 1.0: Sound.play("win", -8.0)
		if chewing and not loud():
			rude += dt
			if rude > Settings.by(0.6, 0.3):
				rude = 0.0
				shh += 1
				turned = 1.5
				Sound.play("rustle", 0.0, 1.5)
				Sound.play("bad", -14.0)
				if shh >= 3: finish()
		elif not chewing: rude = maxf(0.0, rude - dt * 0.4)

	func finish() -> void:
		o.out.merge({"ate": ate, "shh": shh, "done": true}, true)
		end(1.0 if ate >= 1.0 and shh == 0 else 0.6 if ate >= 1.0 else 0.2, 0.9)

	func _scene(r: Rect2) -> void:
		var c := r.get_center()
		var on := loud()
		var j := Vector2(sin(t * 41.0), cos(t * 37.0)) * (3.0 * volume() if on else 0.0)
		var ink := Color("22222a")
		var pale := Color("8a8a96")
		var floor_ := r.end.y - 44
		draw_rect(Rect2(r.position.x, floor_, r.size.x, 44), Color("6a6a74"))
		match int(o.get("film", 0)):
			0:
				for k in 2:
					var x := c.x + (k * 2 - 1) * (210.0 - (into * 24.0 if on else 40.0)) + j.x
					var w := 1 - k * 2
					draw_rect(Rect2(x - 62, floor_ - 58 + j.y, 124, 46), ink)
					draw_rect(Rect2(x - w * 40 - 24, floor_ - 92 + j.y, 48, 40), ink)
					draw_rect(Rect2(x + w * 40 - 9, floor_ - 84 + j.y, 18, 28), ink)
					for i in 3: draw_circle(Vector2(x - 40 + i * 40, floor_ - 10), 13, pale)
					if on: for i in 4: draw_circle(Vector2(x + w * 40 - w * i * 17, floor_ - 100 - i * 14 - fmod(t * 30, 12)), 9 + i * 4, Color(1, 1, 1, 0.5 - i * 0.1))
			1:
				draw_rect(Rect2(c.x - 200, floor_ - 34, 400, 12), ink)
				var up := 26.0 + (46.0 + sin(t * 9.0) * 9.0) * volume()
				draw_rect(Rect2(c.x - 80 + j.x, floor_ - 34 - 34, 160, 34), ink)
				for i in 7: draw_circle(Vector2(c.x - 66 + i * 22 + j.x, floor_ - 66 - up * 0.4 * (1.0 + sin(i * 2.0 + t * 4.0) * 0.35)), 20, pale)
				for x: float in [-20, 20]:
					draw_circle(Vector2(c.x + x, floor_ - 72 - up * 0.4) + j, 9, Color.WHITE)
					draw_circle(Vector2(c.x + x, floor_ - 72 - up * 0.4) + j, 4, ink)
				for k in 2: _somebody(Vector2(c.x + (k * 2 - 1) * 172, floor_), 1.0, ink, on)
			2:
				draw_circle(c + Vector2(130, -44), 26, Color("f4f4f8"))
				for k in 2:
					var x := c.x + (k * 2 - 1) * 170
					_somebody(Vector2(x, floor_ + 8), 1.25, ink, false)
					draw_rect(Rect2(x - 26, floor_ - 88, 52, 6), ink)
					draw_rect(Rect2(x - 14, floor_ - 102, 28, 16), ink)
				if on and at_ < film.bits.size() - 1: for i in 7: draw_circle(Vector2(r.position.x + 20 + fposmod(i * 90 + t * 210, r.size.x - 40), floor_ - 8 + sin(t * 14 + i) * 5), 15, pale)
				elif on: draw_line(Vector2(c.x - 140, floor_ - 50), Vector2(c.x + 140, floor_ - 74 + sin(t * 30) * 20), Color.WHITE, 3.0)
			3:
				draw_colored_polygon(PackedVector2Array([Vector2(c.x - 170, floor_), Vector2(c.x - 34, c.y - 50), Vector2(c.x + 34, c.y - 50), Vector2(c.x + 170, floor_)]), ink)
				if on: for i in 9: draw_circle(Vector2(c.x + sin(i * 2.3) * 60 * volume(), c.y - 56 - fposmod(i * 13 + t * 90, 46)), 7, Color("f0f0f4"))
				for k in 3: _somebody(Vector2(c.x - 230 + k * 46, floor_ + 10), 0.8, Color("3a3a44"), false)
				draw_line(Vector2(c.x + 220, floor_ + 10), Vector2(c.x + 236, floor_ - 90), Color("3a3a44"), 8.0)
				for i in 5: draw_line(Vector2(c.x + 236, floor_ - 90), Vector2(c.x + 236, floor_ - 90) + Vector2.from_angle(PI + i * PI / 4) * 40, Color("3a3a44"), 7.0)

	func _somebody(at: Vector2, k: float, c: Color, up: bool) -> void:
		draw_circle(at + Vector2(0, -62) * k, 12 * k, c)
		draw_rect(Rect2(at + Vector2(-11, -50) * k, Vector2(22, 50) * k), c)
		for x: float in [-1, 1]: draw_line(at + Vector2(x * 9, -46) * k, at + Vector2(x * 24, -72 if up else -22) * k, c, 6.0 * k)

	var seats: Scenery

	func _draw() -> void:
		if film.is_empty(): return
		frame((film.name as String).to_upper(), "Hold %s to eat. Let go when it's quiet. %s: leave" % [Controls.key("use"), Controls.key("back")])
		var a := area.position
		var r := Rect2(a + Vector2(130, 62), Vector2(620, 236))
		var f := 0.93 + sin(t * 23.0) * 0.02 + sin(t * 7.0) * 0.02
		draw_rect(r.grow(8), Color("08080a"))
		draw_rect(r, Color(f, f, f) * Color("c8c8d2"))
		_scene(r)
		edges(r)
		if t > 1.0 or at_ > 0: shout(Vector2(r.get_center().x, r.end.y - 14), film.bits[at_][2], 23, Color.WHITE if loud() else Color("a8c8ff"))
		var v := volume() # how loud, down both sides
		for side: float in [a.x + 66, r.end.x + 24]:
			for i in 10:
				var on := v * 10.0 > i
				draw_rect(Rect2(side, r.end.y - 22 - i * 23, 40, 17), (Color("7ad07a") if i < 7 else Color("f0b040")) if on else Color("26262c"))
		if seats == null:
			seats = Scenery.new(self, Vector2(878, 176), 20, {"sky": Color("1a1218"), "dim": 0.32})
			seats.ground(Color("5a2a34"), 4)
			for i in 9: seats.m.soft(seats.over(75 + i * 92, 74, 96), Vector3(1.06, 0.62, 0.16), 0.08, Color("a83a48"), 15)
			for i in 10: seats.m.soft(seats.over(29 + i * 92, 84, 98), Vector3(0.12, 0.4, 0.4), 0.05, Color("4a3428"))
		seats.show(self, a + Vector2(1, 312))
		for i in 9: # Row C. The words go under it
			var at := a + Vector2(76 + i * 92, 352)
			var seen := turned > 0.0 and i % 2 == shh % 2
			var top: Color = [Color("6a7a5a"), Color("8a5a5a"), Color("5a6a8a"), Color("a8885a"), Color("7a5a7a")][i % 5]
			Dolls.bust(self, Dolls.stranger(top, Color(["e0b498", "a87450", "e8c4ac", "7a5038"][i % 4]), Color(["3a2a20", "8a8078", "1c1a1c", "a85a2a"][i * 3 % 4])), at, 18.0, {"turn": 0.0 if seen else 180.0, "lids": 1.0, "slot": i, "tint": Color(0.85, 0.8, 0.88) if seen else Color(0.36, 0.3, 0.4), "clip": Rect2(at + Vector2(-46, -60), Vector2(92, 110))})
		if turned > 0.0: middle(a + Vector2(440, 336), "SHHH!", 34, UI.AMBER, Kit.bold)
		var b := a + Vector2(440, 428) # the bag
		draw_colored_polygon(PackedVector2Array([b + Vector2(-34, -24), b + Vector2(34, -24), b + Vector2(27, 52), b + Vector2(-27, 52)]), Color("f0ece0"))
		for i in 3: draw_colored_polygon(PackedVector2Array([b + Vector2(-26 + i * 21, -24), b + Vector2(-15 + i * 21, -24), b + Vector2(-13 + i * 17, 52), b + Vector2(-21 + i * 17, 52)]), Color("d83a34"))
		for i in int(ceilf((1.0 - ate) * 14)): draw_circle(b + Vector2(-28 + (i % 7) * 9.4, -28 - (i / 7) * 9 + (sin(t * 30 + i) * 2 if chewing else 0.0)), 7, Color("fff0c0"))
		text(a + Vector2(520, 434), "All gone. Now just SIT there" if ate >= 1.0 else "Popcorn", 20, UI.GREEN if ate >= 1.0 else UI.DIM)
		bar(a + Vector2(520, 452), 230, 1.0 - ate, Color("f0d080"))
		text(a + Vector2(130, 434), "Shushed", 20, UI.DIM)
		for i in 3: draw_circle(a + Vector2(142 + i * 32, 462), 11, Color("e85a4a") if i < shh else Color("3a3a42"))


# ================================================================ whose is this?
class Cups extends ShJob:
	## [what she wrote, whose it is, who else is waiting, what they say about it]
	const CUPS := [
		["FERN ANDO", "Fernando", ["Andrea", "Fernanda", "Vern"], "I had to share the last one. With \"Ando\"."],
		["PHIL UP", "Philip", ["Bill", "Lip", "Paul"], "It's a good name for a cup, I guess."],
		["KNEEL", "Neil", ["Niall", "Nell", "Kneale"], "I did kneel, the first time. I thought it was an instruction."],
		["MISS INFORMATION", "Ms. Formation", ["Miss Marsh", "Mr. Info", "Miss Ing"], "I teach marching. I'm not talking about it."],
		["DEN IS", "Dennis", ["Denise", "Dan", "Den Mother"], "Den is WHAT? I've been asking for years."],
		["CAROL (LOUD)", "Carol", ["Carl", "Karen", "Quiet Carol"], "THANK YOU! IS THIS MINE? THANK YOU!"],
		["CAROL (NOT LOUD)", "Quiet Carol", ["Carol", "Caroline", "Carl"], "(She said something. It was probably \"thank you\".)"],
		["AL. JUST AL.", "Al", ["Alan", "Albert", "Alison"], "It used to be longer. I sold the rest."],
		["ANN, NO E", "Ann", ["Anne", "Anna", "Dan"], "You'd be amazed. You'd be AMAZED."],
		["ANN, WITH EASE", "Anne", ["Ann", "Annie", "Hannah"], "She says it's a compliment."],
		["ELLIE FUNT", "Ellie Hunt", ["Kelly Lunt", "Ellie Finch", "Ella Hunter"], "Every single time. I don't even look like one."],
		["ROB, A BANK", "Rob Banks", ["Bob", "Robin", "Bankole"], "I work AT the bank. This has been a very hard day."],
		["GRAY HAM", "Graham", ["Grace", "Graeme's Mom", "Grant"], "It's the ham that hurts."],
		["TIM (SHORT)", "Tim, with a small", ["Tim, with a large", "Jim", "Kim"], "It's the CUP that's short. I'd like that noted."],
		["TIM (TALL)", "Tim, with a large", ["Tim, with a small", "Tom", "Vim"], "Did the other one say anything about me?"],
		["LEE KING", "Lee King", ["Leakey", "King Lee", "Leo"], "She got it right. It's still not good, on a cup."],
		["MIKE CHECK", "Mike Czech", ["Mick", "Mike Chuck", "Myka"], "One two. One two. Yeah, that's me."],
		["BEA. HIVE", "Bea", ["Bee Gee", "Dee", "Beatrix"], "It's the hair. I know that it's the hair."]]
	var deck: Array = []
	var people_: Array = []

	func many() -> int: return 5
	func box_(i: int) -> Rect2: return Rect2(40 + i * 204, 300, 188, 150)

	func deal() -> void:
		count = 4
		wide = 4
		said = ""
		if deck.is_empty():
			deck = CUPS.duplicate()
			deck.shuffle()
		people_ = [deck[n][1]] + deck[n][2]
		people_.shuffle()

	func choose() -> void:
		var q: Array = deck[n]
		var right: bool = people_[at_] == q[1]
		served(1 if right else 0, "\"%s\"" % q[3] if right else "They drank some. It wasn't theirs. It was %s's." % q[1], right)

	func _draw() -> void:
		if people_.is_empty(): return
		frame("WHOSE IS THIS? %d of %d" % [mini(n + 1, many()), many()], "%s: hand it over. %s: stop" % [Controls.key("use"), Controls.key("back")])
		var a := area.position
		var q: Array = deck[mini(n, deck.size() - 1)]
		till(Vector2(720, 88))
		var c := a + Vector2(200, 180) # the cup
		draw_colored_polygon(PackedVector2Array([c + Vector2(-74, -86), c + Vector2(74, -86), c + Vector2(54, 92), c + Vector2(-54, 92)]), Color("f0ece2"))
		draw_colored_polygon(PackedVector2Array([c + Vector2(-70, -48), c + Vector2(70, -48), c + Vector2(59, 50), c + Vector2(-59, 50)]), Color("b8895a"))
		draw_rect(Rect2(c + Vector2(-80, -98), Vector2(160, 16)), Color("3a2e28"))
		for i in 3: draw_arc(c + Vector2(-24 + i * 24, -118 + sin(t * 2.0 + i) * 3), 9, -1.2, 1.2, 8, Color(1, 1, 1, 0.25), 3.0)
		var px := 34
		while px > 14 and Kit.hand.get_multiline_string_size(q[0], HORIZONTAL_ALIGNMENT_CENTER, 112, px).y > 88 or Array((q[0] as String).split(" ")).any(func(w: String) -> bool: return Kit.hand.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 112): px -= 1
		var tall := Kit.hand.get_multiline_string_size(q[0], HORIZONTAL_ALIGNMENT_CENTER, 112, px).y
		draw_multiline_string(Kit.hand, c + Vector2(-56, 1 - tall / 2 + px * 0.8), q[0], HORIZONTAL_ALIGNMENT_CENTER, 112, px, -1, Color("1c1814"))
		words(Rect2(340, 110, 500, 150), said if wait > 0.0 else "Juniper's written \"%s\"%s" % [q[0], "" if (q[0] as String).right(1) in [".", "?", "!"] else "."], 28, (OK if fine else NO) if wait > 0.0 else UI.TEXT, Kit.hand)
		for i in people_.size():
			var r := box_(i)
			var b := Rect2(a + r.position, r.size)
			var tone: Color = [Color("e6bca0"), Color("a87450"), Color("7a5038"), Color("d8a484")][(i + n) % 4]
			draw_rect(b, Color("2a2622"))
			Dolls.bust(self, Dolls.stranger(Color(["6a7a5a", "8a5a5a", "5a6a8a", "c8a05a"][(i + n * 3) % 4]), tone, Color(["3a2a20", "8a8078", "1c1a1c", "a85a2a"][(i * 3 + n) % 4])), b.position + Vector2(94, 52), 24.0, {"clip": Rect2(b.position, Vector2(188, 100))})
			draw_rect(Rect2(b.position + Vector2(8, 100), Vector2(172, 38)), Color("f0ece2"))
			var s: String = people_[i]
			var k := 22
			while k > 12 and Kit.bold.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, k).x > 160: k -= 1
			draw_string(Kit.bold, b.position + Vector2(94 - Kit.bold.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, k).x / 2, 126), s, HORIZONTAL_ALIGNMENT_LEFT, -1, k, Color("1c1814"))
		ring(box_(at_))

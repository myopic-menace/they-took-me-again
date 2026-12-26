class_name DerbyGames
## The two pages of the soapbox derby (derby.gd): the race down the hill, and the bench where he puts the cart together.
## A hill is made by hill(): bits of road five metres long, each with a bend and a slope, and what's lying on it.

const BIT := 5.0 # how long one is
const HALF := 5.2 # from the middle of the road to the edge
const RED := Color("ff6a5a")
## Carts: what it's called, how fast, how well it holds, how many knocks it takes, and what he says.
const TUBS := {
	"tub": ["The bathtub", 1.0, 1.0, 3, "It's got a plug. In case of water."],
	"trolley": ["A shopping cart", 1.05, 0.9, 2, "One wheel's got its own ideas."],
	"couch": ["The couch", 0.97, 1.06, 5, "I've trained for this. I've trained for years."],
	"cabinet": ["A filing cabinet", 1.08, 0.84, 4, "I'm in the drawer marked \"R\". For \"RACING\"."],
	"trilby": ["The Giant Trilby", 1.05, 1.03, 3, "It's a hat. I'm IN it. This is the best day of my life."]}
const WHEELS := {
	"pram": ["Baby carriage wheels", 0.0, 0.0, 0, "They squeak. They squeak like a baby."],
	"mower": ["Lawn mower wheels", -0.03, 0.12, 0, "They're made for grass. I might need them for grass."],
	"skates": ["Roller skates", 0.05, -0.08, 0, "Eight wheels. That's TWO cars."],
	"office": ["Office chair wheels", 0.08, -0.17, 0, "They go sideways. They PREFER sideways."]}
const NOSES := {
	"duck": ["A rubber duck", 0.0, 0.0, 0, "The other ducks see him, and they show respect."],
	"pillow": ["A pillow", -0.01, 0.0, 2, "It's for hitting things. SOFTLY."],
	"plunger": ["A plunger", 0.02, 0.0, 0, "It's a lance. It's aerodynamic, and it's upsetting."],
	"horn": ["A megaphone", 0.0, 0.0, 0, "I can explain things further."]}
## What he explains to people at forty miles an hour. They're all true. That's what makes it so hard to steer.
const ACTUALLY := ["a duck's quack DOES echo.", "a banana's a berry. A strawberry isn't.", "Scotland's animal is the unicorn.", "an octopus has got THREE hearts.", "honey never goes off.", "wombats do cubes.", "a day on Venus is longer than its year.",
	"Oxford's older than the Aztecs.", "a group of flamingos is a flamboyance.", "sharks are older than trees.", "there's no J in the periodic table.", "a snail can have thousands of teeth.", "the dot on an i's called a tittle.", "a shrimp's heart's in its head.",
	"tomatoes are fruit. Keep it quiet.", "Saturn would float.", "polar bears have got BLACK skin.", "bubble wrap was meant to be wallpaper.", "a cloud weighs more than your house.", "carrots used to be purple.", "cows have got best friends.", "the plastic bit on a shoelace is an aglet.",
	"lobsters taste with their feet.", "your bones are wet.", "a jiffy's a real unit of time.", "sea otters hold hands.", "peanuts aren't nuts.", "hot water's got a different sound."]
## The hills: what it's called, how long, how much it bends, how steep, how much there is on it, what there's more of, the sky, the grass, and what it says.
const HILLS := [
	["Gravy Hill", 900, 0.6, 0.08, 0.7, "cone", "8ac0e8", "6a9a4a", "The gentle one. My grandmother could do it. She did."],
	["Duck Pond Road", 1050, 0.8, 0.085, 0.9, "duck", "a8d8d8", "5a9a5a", "They've got right of way. They've always HAD right of way."],
	["Cemetery Lane", 1100, 1.0, 0.09, 1.0, "hole", "3a3a5a", "3a5a4a", "It's got holes in it. Don't ask what KIND of holes."],
	["The Corkscrew", 1200, 1.6, 0.09, 0.85, "hay", "e8b088", "9a8a4a", "It goes around. And then it goes around again."],
	["Dead Man's Driveway", 1300, 1.1, 0.115, 1.15, "ramp", "c86a5a", "7a5a4a", "He's not dead. He's just very TIRED of it."]]
## What can be in the way: how wide, how much speed is left after, whether it counts as a knock.
const THINGS := {"cone": [0.5, 0.86, 0], "hole": [0.9, 0.72, 1], "hay": [1.3, 0.4, 1], "puddle": [1.5, 1.0, 0], "duck": [0.6, 0.62, 0], "ramp": [1.7, 1.0, 0], "gravy": [1.3, 1.0, 0]}


static func by(gentle: float, regular: float) -> float: return Settings.by(gentle, regular)


## What a cart's like: [speed, grip, knocks].
static func stats(c: Dictionary) -> Array:
	var a: Array = TUBS.get(c.get("tub", ""), TUBS.tub); var b: Array = WHEELS.get(c.get("wheels", ""), WHEELS.pram); var d: Array = NOSES.get(c.get("nose", ""), NOSES.duck)
	return [a[1] + b[1] + d[1], a[2] + b[2] + d[2], a[3] + b[3] + d[3]]


## A new hill, never the same one, but always the same sort. `which` is 0 to 4.
static func hill(which: int, short := 1.0) -> Dictionary:
	var h: Array = HILLS[which]
	var n := int(float(h[1]) * short / BIT)
	var road: Array = [] # [bend, slope]
	while road.size() < n + 80:
		var long := randi_range(12, 26)
		var bend: float = 0.0 if road.size() < 12 or randf() < 0.28 else randf_range(0.35, 1.0) * float(h[2]) * [-1.0, 1.0].pick_random()
		var slope: float = float(h[3]) * randf_range(0.65, 1.4)
		var was: Array = road[-1] if not road.is_empty() else [0.0, h[3]]
		for i in long: # it eases in, and it eases out
			var k := smoothstep(0.0, 0.35, float(i) / long) * (1.0 - smoothstep(0.65, 1.0, float(i) / long))
			road.append([bend * k, lerpf(was[1], slope, smoothstep(0.0, 1.0, float(i) / long))])
	var on: Array = [] # [how far, where across, what, which way it's walking]
	var at := 70.0
	while at < n * BIT - 50.0:
		var what: String = h[5] if randf() < 0.4 else ["cone", "hole", "hay", "puddle", "duck", "ramp", "gravy", "gravy"].pick_random()
		var x := randf_range(-0.8, 0.8) * HALF
		if what == "cone": # they come in rows, with a way through
			var gap := randi_range(0, 3)
			for i in 4: if i != gap and randf() < 0.8: on.append([at, (-0.75 + i * 0.5) * HALF, what, 0.0])
		elif what == "duck":
			for i in 3: on.append([at + i * 0.6, x - i * 1.1, what, 0.9 if x < 0 else -0.9])
		else: on.append([at, x, what, 0.0])
		at += randf_range(24.0, 44.0) / float(h[4])
	return {"road": road, "on": on, "long": n * BIT, "sky": Looker.sky(Color(h[6])).to_html(false), "grass": Looker.ground(Color(h[7])).to_html(false), "name": h[0], "dark": which == 2}


## A cart from behind, with him in it. q: turn, lean, feet (they're out), tuck, two (Elmer's in it as well), shake, empty.
static func cart(on: CanvasItem, at: Vector2, c: Dictionary, q := {}, big := 1.7) -> void:
	on.draw_set_transform(at, q.get("turn", 0.0), Vector2(big, big))
	var wheels: String = c.get("wheels", "pram")
	if q.get("feet", false):
		for z: float in [-1.0, 1.0]:
			on.draw_line(Vector2(z * 26, -24), Vector2(z * 48, 0), Color("ecc4aa"), 8)
			on.draw_rect(Rect2(z * 50 - 9, -3, 18, 7), Color("e8e4d8"))
	var low := 8.0 if q.get("tuck", false) else 0.0
	if q.get("two", false):
		Dolls.bust(on, "Elmer", Vector2(19, -76 + float(q.get("shake", 0.0))), 12.0, {"turn": 180.0, "clip": Rect2(-60, -140, 120, 104)})
	var x := -13.0 if q.get("two", false) else 0.0
	if not q.get("empty", false):
		Dolls.bust(on, "Norb", Vector2(x, -75 + low), 14.0, {"turn": 180.0, "bend": Vector3(0, 0, clampf(float(q.get("lean", 0.0)) * 0.03, -0.3, 0.3)), "clip": Rect2(-80, -140, 160, 104)})
	var key := "cart_%s_%s_%s" % [c.get("tub", "tub"), wheels, c.get("nose", "")]
	if not on.has_meta(key): on.set_meta(key, Scenery.alone(on, _cart(c.get("tub", "tub"), wheels, c.get("nose", "")), Vector2(160, 140), {"tilt": 14.0}))
	(on.get_meta(key) as Scenery).stand(on, Vector2(0, 3))
	on.draw_set_transform(Vector2.ZERO)


## From behind, which is how he's seen.
static func _cart(tub: String, wheels: String, nose: String) -> Node3D:
	var b := Kit.Mesher.new()
	var u := 1.0 / 75.0
	var small := wheels in ["skates", "office"]
	var r := 0.1 if small else 0.18
	var hub: Color = {"skates": Color("c8483a"), "mower": Color("e8c040"), "office": Color("5a6a7a")}.get(wheels, Color("a8b0b8"))
	for x: float in [-0.42, 0.42]: for z: float in [-0.34, 0.2]: b.at(Vector3(x, r, z), Vector3(0, 0, 90)).cyl(Vector3(0, -0.07, 0), r, r, 0.14, Color("1c1a1c"), 0, 0, 16).cyl(Vector3(0, -0.08, 0), r * 0.5, r * 0.5, 0.16, hub, 0, 0, 12).at()
	b.bar(Vector3(-0.42, r, 0.2), Vector3(0.42, r, 0.2), 0.025, Color("8a929a"))
	match tub:
		"trolley":
			for x in 8: b.bar(Vector3(-0.42 + x * 0.12, 0.64, 0.36), Vector3(-0.38 + x * 0.108, 0.24, 0.3), 0.014, Color("d8e0e8"))
			for y in 4: b.bar(Vector3(-0.42 + y * 0.012, 0.62 - y * 0.12, 0.36 - y * 0.02), Vector3(0.42 - y * 0.012, 0.62 - y * 0.12, 0.36 - y * 0.02), 0.014, Color("d8e0e8"))
			for x: float in [-0.42, 0.42]: for y in 4: b.bar(Vector3(x, 0.62 - y * 0.12, 0.36), Vector3(x, 0.62 - y * 0.12, -0.5), 0.014, Color("d8e0e8"))
			b.box(Vector3(0, 0.24, -0.08), Vector3(0.78, 0.03, 0.8), Color("a8b0b8")).bar(Vector3(-0.46, 0.67, 0.4), Vector3(0.46, 0.67, 0.4), 0.045, Color("d8483a"))
		"couch": b.soft(Vector3(0, 0.4, 0.2), Vector3(1.06, 0.46, 0.22), 0.09, Color("8a6a4a"), 15).soft(Vector3(0, 0.3, -0.1), Vector3(1.0, 0.24, 0.6), 0.06, Color("9a7a58"), 15).soft(Vector3(-0.54, 0.36, 0), Vector3(0.2, 0.4, 0.7), 0.08, Color("7a5a3c"), 15).soft(Vector3(0.54, 0.36, 0), Vector3(0.2, 0.4, 0.7), 0.08, Color("7a5a3c"), 15).bar(Vector3(0, 0.6, 0.32), Vector3(0, 0.2, 0.32), 0.012, Color("6a4a30"))
		"cabinet": b.box(Vector3(0, 0.4, 0), Vector3(0.86, 0.5, 0.7), Color("8a929a")).box(Vector3(0, 0.4, 0.36), Vector3(0.75, 0.38, 0.03), Color("a0a8b0")).box(Vector3(0, 0.46, 0.39), Vector3(0.27, 0.06, 0.05), Color("4a5058")).box(Vector3(0, 0.33, 0.38), Vector3(0.24, 0.1, 0.02), Color("f4ecd8"))
		"trilby": b.cyl(Vector3(0, 0.2, 0), 0.74, 0.76, 0.07, Color("16161a"), 15, 0, 28).cyl(Vector3(0, 0.26, 0), 0.48, 0.4, 0.42, Color("2c2c36"), 15, 0, 26).cyl(Vector3(0, 0.27, 0), 0.49, 0.475, 0.11, Color("6a2f36"), 0, 0, 26)
		"13": b.bar(Vector3(0, 0.18, 0), Vector3(0, 0.62, 0), 0.4, Color("4a7a5a"), 0, 0, 24, 0.48).at(Vector3(0, 0.4, 0.42), Vector3(82, 0, 0)).cyl(Vector3.ZERO, 0.19, 0.19, 0.05, Color("f4ecd8"), 0, 0, 20).at()
		_: b.bar(Vector3(0, 0.18, 0), Vector3(0, 0.6, 0), 0.38, Color("f0f0ec"), 0, 0, 26, 0.5).cyl(Vector3(0, 0.59, 0), 0.54, 0.54, 0.08, Color("ffffff"), 0, 0.05, 26).box(Vector3(0, 0.44, 0.45), Vector3(0.13, 0.15, 0.05), Color("c8b060"))
	match nose: # it's on the front, so it sticks up
		"duck": b.ball(Vector3(0.36, 0.76, -0.1), Vector3(0.13, 0.1, 0.13), Color("ffd84a")).ball(Vector3(0.4, 0.92, -0.12), Vector3.ONE * 0.08, Color("ffd84a"))
		"pillow": b.soft(Vector3(0.38, 0.72, -0.1), Vector3(0.38, 0.2, 0.26), 0.08, Color("dce4f0"), 15)
		"plunger": b.bar(Vector3(0.37, 0.6, -0.1), Vector3(0.4, 1.12, -0.1), 0.03, Color("c89a5a"), 1).cyl(Vector3(0.4, 1.1, -0.1), 0.07, 0.12, 0.1, Color("b83a2a"), 0, 0, 16)
		"horn": b.bar(Vector3(0.3, 0.66, -0.1), Vector3(0.36, 0.96, -0.1), 0.03, Color("e8e4dc"), 0, 0, 14, 0.18)
	var all := Node3D.new()
	all.add_child(Kit.show(b.done()))
	if tub == "13": all.add_child(Kit.label(Transform3D(Basis.IDENTITY, Vector3(0, 0.4, 0.5)), "13", 0.24, Color("2a2628")))
	return all


# ================================================================ the race

class Run extends Mini:
	## Down the hill, in a thing he's made. Up is tuck in, down is feet out. The button's for explaining something to whoever's next to him.
	## o: hill (0 to 4), cart, who (three to race: [name, how good, colour]), slow (somebody's with him, and doesn't like it).
	var h := {}
	var d := 0.0
	var v := 0.0
	var x := 0.0
	var vx := 0.0
	var air := 0.0
	var slick := 0.0
	var boost := 0.0
	var shake := 0.0
	var left := 3 # knocks
	var spun := 0.0 # sitting in the road, putting it back together
	var hits := 0
	var clock := -3.0
	var them: Array = [] # {n, d, x, v, k, c, to, nap}
	var talkt := 0.0 # till he's got something else to say
	var said := ""
	var said_t := 0.0
	var fear := 0.0
	var spd := 1.0
	var grip := 1.0
	var done := {}
	var place := 0
	var sway := 0.0
	var line := 0 # which of o.says is next

	func matters() -> int: return 1

	func begin() -> void:
		h = o.get("course", {}) if o.has("course") else DerbyGames.hill(int(o.get("hill", 0)), float(o.get("short", 1.0)))
		var q := DerbyGames.stats(o.get("cart", {}))
		spd = q[0]; grip = q[1]; left = q[2]
		if o.get("slow", false):
			h.on = h.on.filter(func(p: Array) -> bool: return p[2] in ["cone", "duck", "hole"])
			return
		var l: Array = o.get("who", [["Some Kid", 0.93, "e8c040"], ["Trent", 0.97, "8a2f36"], ["Dolores", 1.0, "c86ab0"]])
		for i in l.size(): them.append({"n": l[i][0], "d": 4.0 + i * 3.0, "x": [-3.2, 3.2, 0.0][i % 3], "v": 0.0, "k": float(l[i][1]), "c": Color(l[i][2]), "to": 0.0, "nap": 0.0})

	func auto() -> void:
		place = 1
		end(1.0)

	func bit(z: float) -> Array: return h.road[clampi(int(z / DerbyGames.BIT), 0, h.road.size() - 1)]
	func tell(w: String, secs := 1.5) -> void: said = w; said_t = secs
	func rank() -> int: return 1 + them.filter(func(q: Dictionary) -> bool: return q.d > d).size()

	func step(dt: float) -> void:
		if ended: return
		var was := clock
		clock += dt
		if clock < 0.0:
			if int(was) != int(clock) or was == -3.0: Sound.play("tick")
			return
		if was < 0.0:
			Sound.play("honk")
			v = 4.0
		drive(Controls.stick(), dt)

	func drive(s: Vector2, dt: float) -> void:
		said_t -= dt
		talkt -= dt
		shake = maxf(shake - dt * 2.5, 0.0)
		var slow: bool = o.get("slow", false)
		if spun > 0.0:
			spun -= dt
			v = 0.0
			if spun <= 0.0: v = 6.0
		else:
			var b := bit(d)
			var tuck := s.y < -0.4 and air <= 0.0
			var feet := s.y > 0.4 and air <= 0.0
			boost = maxf(boost - dt, 0.0)
			slick = maxf(slick - dt, 0.0)
			# the hill pulls, and the air pushes
			var top: float = (25.0 + (b[1] - 0.09) * 90.0) * spd * (1.1 if tuck else 1.0) * (0.45 if slow else 1.0)
			if boost > 0.0: top *= 1.22
			if absf(x) > DerbyGames.HALF: top *= 0.45 # on the grass
			if feet: v = move_toward(v, 3.5 if slow else 6.0, (12.0 if not slow else 9.0) * dt)
			else: v = move_toward(v, top, (4.4 if v < top else 7.0) * dt * (2.0 if boost > 0.0 else 1.0))
			var hold := grip * (0.68 if tuck else 1.25 if feet else 1.0) * (0.3 if slick > 0.0 else 1.0)
			if air > 0.0:
				air -= dt
				if air <= 0.0:
					Sound.play("thud")
					shake = 0.6
			else: vx = lerpf(vx, s.x * 9.0 * minf(v / 12.0, 1.0) * hold, 1.0 - exp(-dt * 8.0 * hold))
			x += (vx - b[0] * v * v * 0.0125) * dt # and the bend throws him out
			x = clampf(x, -DerbyGames.HALF * 1.7, DerbyGames.HALF * 1.7)
			if absf(x) > DerbyGames.HALF and int(t * 9.0) != int((t - dt) * 9.0): Sound.play("stepgrass", -8.0)
			d += v * dt
		sway += dt * v * 0.5
		for i in h.on.size():
			var p: Array = h.on[i]
			if p[3] != 0.0 and p[0] - d < 75.0 and p[0] > d - 3.0 and not done.has(i): p[1] = clampf(p[1] + p[3] * dt, -DerbyGames.HALF - 2.0, DerbyGames.HALF + 2.0)
			if done.has(i) or air > 0.0 or spun > 0.0 or absf(p[0] - d) > 1.6 + v * dt * 0.5: continue
			if absf(p[1] - x) < DerbyGames.THINGS[p[2]][0] + 0.62:
				done[i] = true
				_hit(p[2])
		if slow: _slow(dt)
		else: _them(dt)
		if d >= h.long: _home()
		elif not slow and them.filter(func(q: Dictionary) -> bool: return q.d > h.long + 260.0).size() == them.size(): # they're home, and they've had a sandwich
			place = 4
			end(0.2, 1.0)

	func _hit(what: String) -> void:
		match what:
			"ramp":
				air = 0.95
				Sound.play("whoosh")
				tell(Fresh.of(["I'm flying.", "This isn't in the manual.", "Hello, birds."]))
				return
			"gravy":
				boost = 1.5
				Sound.play("splash")
				tell(Fresh.of(["GRAVY!", "It's LUBRICATED.", "Go go go gravy."]))
				return
			"puddle":
				slick = 0.9
				Sound.play("splash")
				tell("I've got no grip.")
				return
		hits += 1
		v *= DerbyGames.THINGS[what][1]
		shake = 1.0
		if what == "duck":
			Sound.play("honk")
			tell(Fresh.of(["SORRY. Sorry. SORRY.", "He's fine! He's FURIOUS!", "He was in the road."]))
		elif what == "cone":
			Sound.play("bonk")
			tell(Fresh.of(["It was like that already.", "I'm wearing a cone.", "They JUMP out."]), 1.1)
		else:
			Sound.play("thud")
			tell(Fresh.of(["My teeth.", "That was load bearing.", "Is that my wheel?"]))
			left -= DerbyGames.THINGS[what][2]
			if left < 0:
				left = 1
				spun = DerbyGames.by(1.6, 2.4)
				Sound.play("slam")
				tell("It's come apart. Hang on. Hang ON.", 2.2)

	func _them(dt: float) -> void:
		for q: Dictionary in them:
			q.nap -= dt
			var b := bit(q.d)
			var top: float = (25.0 + (b[1] - 0.09) * 90.0) * q.k * DerbyGames.by(0.9, 1.0) * (1.0 - minf(absf(b[0]) * 0.075, 0.15))
			top *= 1.0 + clampf((d - q.d) / 900.0, -0.05, 0.06) # nobody's ever quite out of it
			if q.nap > 0.0: top *= 0.6
			q.v = move_toward(q.v, top, (4.2 if q.v < top else 9.0) * dt)
			var see: Array = h.on.filter(func(p: Array) -> bool: return p[0] > q.d and p[0] < q.d + 32.0 and p[2] in ["hay", "hole", "cone"] and absf(p[1] - q.x) < 2.2)
			if not see.is_empty(): q.to = clampf(see[0][1] + (2.8 if q.x > see[0][1] else -2.8), -4.4, 4.4)
			elif randf() < dt * 0.4: q.to = randf_range(-3.6, 3.6)
			q.x = move_toward(q.x, q.to, dt * 3.4)
			q.d += q.v * dt
			if absf(q.d - d) < 2.4 and absf(q.x - x) < 1.5 and air <= 0.0: # they lean on each other
				var way := signf(x - q.x) if x != q.x else 1.0
				vx += way * 5.0
				x += way * dt * 3.0
				q.to = clampf(q.x - way * 2.4, -4.4, 4.4)
				if shake < 0.2:
					Sound.play("bonk", -6.0)
					shake = 0.35

	## Somebody's holding on to him, and it had better not go over twelve.
	func _slow(dt: float) -> void:
		var says: Array = o.get("says", []) # [how far down, what]
		if line < says.size() and d >= h.long * float(says[line][0]) and said_t <= 0.0:
			tell(says[line][1], 3.6)
			line += 1
		var mph := v * 2.24
		fear = clampf(fear + ((mph - 16.0) * 0.045 if mph > 16.0 else -0.12) * dt * DerbyGames.by(0.7, 1.0) + shake * 0.16 * dt, 0.0, 1.0)
		if fear >= 1.0:
			fear = 0.35
			hits += 1
			spun = 2.2
			Sound.play("scream", -6.0)
			tell(o.get("scream", "STOP! ...Sorry. Sorry. All right. Go on."), 2.4)

	func explain() -> void:
		if talkt > 0.0 or clock < 0.0 or ended or o.get("slow", false): return
		talkt = 4.0 if o.get("cart", {}).get("nose", "") == "horn" else 6.5
		var near: Array = them.filter(func(q: Dictionary) -> bool: return absf(q.d - d) < 26.0 and q.nap <= 0.0)
		near.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return absf(a.d - d) < absf(b.d - d))
		if near.is_empty():
			tell("Actually, it's GRAVITY that... nobody's there.")
			return
		near[0].nap = 2.4
		Sound.play("ring", -6.0)
		tell("Actually, %s" % Fresh.of(DerbyGames.ACTUALLY), 2.6)

	func _home() -> void:
		place = rank() if not o.get("slow", false) else 9
		Sound.play("cheer")
		if o.get("slow", false): end(clampf(1.0 - hits * 0.12, 0.4, 1.0), 0.8)
		else: end([1.0, 0.7, 0.45, 0.25][mini(place - 1, 3)], 1.4)

	func _input(e: InputEvent) -> void:
		if ended or (e is InputEventKey and e.echo): return
		if e.is_action_pressed("g_use"):
			explain()
			get_viewport().set_input_as_handled()

	# -------------------------------- what it looks like

	var things := {} # for the side of the road, and the middle of it

	func _things() -> void:
		var leaf := Color(h.grass).darkened(0.2)
		var b := Kit.Mesher.new().bar(Vector3.ZERO, Vector3(0, 1.1, 0), 0.13, Color("5a4030"), 1, 0, 8)
		for q: Array in [[0.0, 1.5, 0.62], [-0.36, 1.3, 0.44], [0.36, 1.26, 0.46], [-0.12, 1.9, 0.44]]: b.ball(Vector3(q[0], q[1], 0), Vector3.ONE * float(q[2]), leaf.lightened(0.1 * absf(q[0])), 20, 0, 8, 12)
		things.tree = Scenery.alone(self, Kit.show(b.done()), Vector2(170, 200))
		b = Kit.Mesher.new().box(Vector3(0, 0.03, 0), Vector3(0.48, 0.05, 0.48), Color("e8602a")).cyl(Vector3(0, 0.05, 0), 0.17, 0.04, 0.5, Color("ff7a2a"), 0, 0, 14).cyl(Vector3(0, 0.22, 0), 0.128, 0.092, 0.12, Color.WHITE, 0, 0, 14)
		things.cone = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 70))
		b = Kit.Mesher.new().soft(Vector3(0, 0.34, 0), Vector3(1.3, 0.68, 0.7), 0.06, Color("d8b050"), 23)
		for x: float in [-0.32, 0.32]: b.box(Vector3(x, 0.34, 0), Vector3(0.05, 0.7, 0.72), Color("a8782a"))
		things.hay = Scenery.alone(self, Kit.show(b.done()), Vector2(140, 80))
		var bird := Scenery.duck(Color("f4f0e4"), Color("3a7a4a"))
		bird.rotation_degrees.y = 70
		bird.scale = Vector3.ONE * 1.1
		var all := Node3D.new()
		all.add_child(bird)
		things.duck = Scenery.alone(self, all, Vector2(130, 70))

	func _draw() -> void:
		var slow: bool = o.get("slow", false)
		frame(String(h.name).to_upper() if not slow else "VERY, VERY SLOWLY", "%s steers. Up tucks in, down puts your feet out.%s" % [Controls.key("move"), "" if slow else " %s explains something to whoever's nearest." % Controls.key("use")] if clock < 7.0 or slow else "")
		var a := area.position + Vector2(2, 58)
		var sky := Color(h.sky)
		var grass := Color(h.grass)
		var hor := a.y + 150.0 + sin(t * 40.0) * shake * 5.0
		draw_rect(Rect2(a, Vector2(876, hor - a.y)), sky)
		for i in 4: draw_rect(Rect2(a.x, hor - 60 + i * 15, 876, 16), sky.lerp(Color("fff0d0"), i * 0.14))
		var far: float = -bit(d)[0] * 60.0
		if things.is_empty(): _things()
		for i in 24:
			draw_set_transform(Vector2(a.x + 24 + fposmod(i * 37.0 + far - d * 0.03, 828.0), hor + 2 + (i % 3) * 2), 0.0, Vector2.ONE * (0.24 + (i % 4) * 0.03))
			things.tree.stand(self, Vector2.ZERO, Rect2(), Color(0.8, 0.88, 0.94))
		draw_set_transform(Vector2.ZERO)
		draw_rect(Rect2(a.x, hor, 876, a.y + 420 - hor), grass)
		var rows: Array = _road(a, hor)
		_sprites(rows, a)
		_cart(Vector2(area.get_center().x, a.y + 398) + Vector2(sin(sway * 3.0) * minf(v, 20.0) * 0.05, -maxf(sin(clampf(air / 0.95, 0.0, 1.0) * PI), 0.0) * 84.0 + sin(t * 37.0) * shake * 7.0))
		_glass(a)
		draw_rect(area, UI.LINE, false, 2.0)

	## Where every bit of road is on the page, near to far: [z, y, middle, scale].
	func _road(a: Vector2, hor: float) -> Array:
		var out: Array = []
		var cx := area.get_center().x
		var i0 := int(d / DerbyGames.BIT)
		var bend := 0.0
		var off := 0.0
		var up := 0.0
		var base: float = bit(d)[1]
		for i in 52:
			var z := (i0 + i) * DerbyGames.BIT - d + 3.6
			var r: Array = h.road[mini(i0 + i, h.road.size() - 1)]
			if z < 2.4: z = 2.4
			var k := 330.0 / z
			out.append([(i0 + i) * DerbyGames.BIT, minf(hor + (2.9 - up) * k, a.y + 420), cx + (off - x * 0.92) * k, k])
			bend += r[0] * 0.09
			off += bend * DerbyGames.BIT * 0.32
			up += (base - r[1]) * DerbyGames.BIT * 0.55
		var tar := Color("5a5a62") if not h.get("dark", false) else Color("3a3a48")
		for i in range(out.size() - 2, -1, -1):
			var f: Array = out[i + 1]; var n: Array = out[i]
			if f[1] >= n[1]: continue
			var odd: bool = int(n[0] / DerbyGames.BIT) / 3 % 2 == 0
			var g := Color(h.grass).darkened(0.07 if odd else 0.0)
			draw_rect(Rect2(a.x, f[1], 876, n[1] - f[1] + 1), g)
			var hw := DerbyGames.HALF
			_strip(_quad(f, n, -hw * 1.1, hw * 1.1), Color("e8e4dc") if odd else Color("c8483a"))
			_strip(_quad(f, n, -hw, hw), tar.lightened(0.05 if odd else 0.0))
			if odd: _strip(_quad(f, n, -0.12, 0.12), Color("e8d87a"))
			if absf(n[0] - h.long) < DerbyGames.BIT * 0.6: _strip(_quad(f, n, -hw, hw), Color.WHITE)
		return out

	func _strip(p: PackedVector2Array, c: Color) -> void:
		var r := Rect2(area.position + Vector2(2, 58), Vector2(876, 420))
		if p[0].x >= r.position.x and p[3].x >= r.position.x and p[1].x <= r.end.x and p[2].x <= r.end.x: draw_colored_polygon(p, c)
		else: # the nearest ones are wider than the page
			for q in Geometry2D.intersect_polygons(p, PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)])): if q.size() > 2: draw_colored_polygon(q, c)

	func _quad(f: Array, n: Array, l: float, r: float) -> PackedVector2Array:
		return PackedVector2Array([Vector2(f[2] + l * f[3], f[1]), Vector2(f[2] + r * f[3], f[1]), Vector2(n[2] + r * n[3], n[1] + 1), Vector2(n[2] + l * n[3], n[1] + 1)])

	func _at(rows: Array, z: float, across: float) -> Array: # [where, how big], or nothing
		var i := int(z / DerbyGames.BIT) - int(d / DerbyGames.BIT)
		if i < 0 or i >= rows.size() - 1 or z - d < -1.2: return []
		var f := fposmod(z, DerbyGames.BIT) / DerbyGames.BIT
		var k := 330.0 / maxf(z - d + 3.6, 2.4)
		var near: Array = rows[i]; var far: Array = rows[i + 1]
		f = clampf((near[3] - k) / maxf(near[3] - far[3], 0.001), 0.0, 1.0)
		return [Vector2(lerpf(near[2], far[2], f) + across * k, lerpf(near[1], far[1], f)), k]

	func _sprites(rows: Array, a: Vector2) -> void:
		var l: Array = []
		for i in h.on.size():
			var p: Array = h.on[i]
			if p[0] > d - 1.0 and p[0] < d + 230.0 and not (done.has(i) and p[2] in ["cone", "duck", "hay"]): l.append([p[0], p[1], p[2], null])
		for q: Dictionary in them: if q.d > d - 1.0 and q.d < d + 230.0: l.append([q.d, q.x, "cart", q])
		for i in range(int(d / 22.0), int(d / 22.0) + 10): # things along the side
			l.append([i * 22.0 + 4.0, (1.0 if i % 2 else -1.0) * (DerbyGames.HALF + 3.0 + (i * 7 % 5)), "tree" if i % 5 else "crowd", null])
		l.append([h.long, 0.0, "finish", null])
		l.sort_custom(func(m: Array, n: Array) -> bool: return m[0] > n[0])
		for q: Array in l:
			var w := _at(rows, q[0], q[1])
			if w.is_empty() or w[1] > 150.0: continue
			var at: Vector2 = w[0]
			var k: float = w[1] / 40.0
			var wide: float = {"tree": 54.0, "crowd": 62.0, "finish": 238.0, "ramp": 66.0, "puddle": 64.0, "gravy": 58.0}.get(q[2], 50.0) * k
			if at.x < a.x + wide or at.x > a.x + 876 - wide: continue
			_thing(q[2], at, k, q[3])

	func _thing(what: String, at: Vector2, k: float, q: Variant) -> void:
		draw_set_transform(at, 0.0, Vector2(k, k)) # forty to a metre
		match what:
			"cone": things.cone.stand(self, Vector2(0, 0))
			"hole":
				draw_set_transform(at, 0.0, Vector2(k, k * 0.32)); draw_circle(Vector2.ZERO, 40, Color("2a2628")); draw_circle(Vector2(0, 8), 31, Color("141214"))
			"puddle":
				draw_set_transform(at, 0.0, Vector2(k, k * 0.28)); draw_circle(Vector2(-14, 0), 46, Color("6a9ac0")); draw_circle(Vector2(24, 6), 38, Color("6a9ac0")); draw_circle(Vector2(-14, -8), 20, Color("b8d8ec"))
			"gravy":
				draw_set_transform(at, 0.0, Vector2(k, k * 0.3)); draw_circle(Vector2(-12, 0), 44, Color("8a4a1e")); draw_circle(Vector2(20, 5), 36, Color("8a4a1e")); draw_circle(Vector2(-14, -10), 16, Color("d08a4a"))
				draw_set_transform(at, 0.0, Vector2(k, k)); for i in 3: draw_polyline(PackedVector2Array([Vector2(-14, -8 - i * 13), Vector2(0, -18 - i * 13), Vector2(14, -8 - i * 13)]), Color("ffd86a"), 5)
			"hay": things.hay.stand(self, Vector2(0, 0))
			"ramp":
				draw_colored_polygon(PackedVector2Array([Vector2(-66, 0), Vector2(-54, -26), Vector2(54, -26), Vector2(66, 0)]), Color("b07a48")); draw_colored_polygon(PackedVector2Array([Vector2(-24, -4), Vector2(0, -20), Vector2(24, -4), Vector2(12, -4), Vector2(0, -12), Vector2(-12, -4)]), Color("ffe08a"))
			"duck": things.duck.stand(self, Vector2(0, -absf(sin(t * 9.0 + at.x)) * 3.0))
			"tree": things.tree.stand(self, Vector2(0, 0))
			"crowd":
				for i in 3:
					var y := -absf(sin(t * 5.0 + i * 1.7)) * 9.0
					Dolls.draw(self, Dolls.stranger([Color("c85a4a"), Color("4a8ac8"), Color("e8b840")][i], [Color("e8c4ac"), Color("8a5c40"), Color("c89070")][i], [Color("8a4a2a"), Color("26242a"), Color("5a4030")][i]), Vector2(-40 + i * 40, y), 0.66, {"pose": "cheer", "walk": 0.0})
				things.hay.stand(self, Vector2(0, 4))
			"finish":
				for z: float in [-1.0, 1.0]: draw_rect(Rect2(z * 230 - 7, -200, 14, 200), Color("e8e4dc"))
				draw_rect(Rect2(-230, -212, 460, 52), Color("c8402a")); draw_string(Kit.title, Vector2(-86, -172), "FINISH", HORIZONTAL_ALIGNMENT_LEFT, -1, 46, Color.WHITE)
			"cart":
				for z: float in [-1.0, 1.0]: draw_rect(Rect2(z * 28 - 6, -18, 12, 18), Color("1c1a1c"))
				draw_rect(Rect2(-32, -44, 64, 32), q.c); draw_rect(Rect2(-32, -44, 64, 6), q.c.lightened(0.25))
				Dolls.bust(self, q.n, Vector2(0, -76), 14.0, {"turn": 180.0, "nod": 0.5 if q.nap > 0.0 else 0.0, "clip": Rect2(-60, -140, 120, 97)})
				if q.nap > 0.0 and at.y - 160 * k > area.position.y + 60: draw_string(Kit.bold, Vector2(24, -132), "Z z", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color.WHITE)
				if k > 0.5 and clock > 1.0: # not under the counting down
					var px := maxi(17, roundi(17.0 / k)) # as big as that on the page, however far ahead they are
					var at_ := Vector2(-Kit.bold.get_string_size(q.n, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x / 2, -100)
					draw_rect(Rect2(at_.x - px * 0.35, at_.y - px * 0.95, -at_.x * 2.0 + px * 0.7, px * 1.3), Color(0.05, 0.05, 0.06, 0.7))
					draw_string(Kit.bold, at_, q.n, HORIZONTAL_ALIGNMENT_LEFT, -1, px, Color.WHITE)
		draw_set_transform(Vector2.ZERO)

	## Him, from behind.
	func _cart(at: Vector2) -> void:
		if air > 0.0:
			draw_set_transform(Vector2(at.x, area.position.y + 58 + 402), 0.0, Vector2(1, 0.25)); draw_circle(Vector2.ZERO, 62, Color(0, 0, 0, 0.35))
		var s := Controls.stick() if air <= 0.0 and not ended else Vector2.ZERO
		DerbyGames.cart(self, at, o.get("cart", {}), {"turn": clampf(vx * 0.016, -0.2, 0.2) + (sin(t * 22.0) * 0.5 if spun > 0.0 else 0.0), "lean": vx, "feet": s.y > 0.4, "tuck": s.y < -0.4, "two": o.get("slow", false), "shake": sin(t * 30.0) * fear * 2.0})

	func _glass(a: Vector2) -> void: # speed, place, knocks, and how far there is to go
		var slow: bool = o.get("slow", false)
		var mph := roundi(v * 2.24)
		draw_rect(Rect2(a + Vector2(728, 352), Vector2(142, 56)), Color(0, 0, 0, 0.55))
		draw_string(Kit.title, a + Vector2(690, 398), "%d" % mph, HORIZONTAL_ALIGNMENT_RIGHT, 118, 52, DerbyGames.RED if slow and mph > 16 else Color.WHITE)
		text(a + Vector2(816, 398), "mph", 20, Color.WHITE)
		draw_rect(Rect2(a + Vector2(120, 12), Vector2(636, 8)), Color(0, 0, 0, 0.45))
		for q: Dictionary in them: draw_circle(a + Vector2(120 + 636 * clampf(q.d / h.long, 0, 1), 16), 7, q.c)
		draw_circle(a + Vector2(120 + 636 * clampf(d / h.long, 0, 1), 16), 9, UI.AMBER)
		if slow:
			draw_rect(Rect2(a + Vector2(12, 340), Vector2(214, 66)), Color(0, 0, 0, 0.55))
			text(a + Vector2(24, 366), "Elmer's back", 22, Color.WHITE, Kit.bold)
			bar(a + Vector2(24, 380), 190, fear, DerbyGames.RED if fear > 0.6 else UI.AMBER)
		else:
			draw_rect(Rect2(a + Vector2(12, 352), Vector2(126, 56)), Color(0, 0, 0, 0.55))
			text(a + Vector2(22, 398), ["1st", "2nd", "3rd", "4th"][mini(rank() - 1, 3)] if not ended else ["1st!", "2nd", "3rd", "4th"][mini(place - 1, 3)], 52, UI.AMBER, Kit.title)
			draw_rect(Rect2(a + Vector2(18, 324), Vector2(10 + (maxi(left, 0) + 1) * 22, 24)), Color(0, 0, 0, 0.55))
			for i in maxi(left, 0) + 1: draw_circle(a + Vector2(34 + i * 22, 336), 7, UI.GREEN if left > 0 else DerbyGames.RED)
			draw_rect(Rect2(a + Vector2(780, 2), Vector2(90, 32)), Color(0, 0, 0, 0.55))
			draw_string(Kit.title, a + Vector2(766, 26), "%.1f" % maxf(clock, 0.0), HORIZONTAL_ALIGNMENT_RIGHT, 96, 26, Color.WHITE)
			if talkt > 0.0: bar(a + Vector2(150, 384), 90, 1.0 - talkt / 6.5, UI.DIM)
			else:
				draw_rect(Rect2(a + Vector2(142, 374), Vector2(134 if not Settings.large else 176, 34)), Color(0, 0, 0, 0.55))
				text(a + Vector2(150, 398), "%s: Actually..." % Controls.key("use"), 21, UI.TEXT)
		if said_t > 0.0 and clock > 1.0: ConGames.bubble(self, a + Vector2(438, 118 if air <= 0.0 else 84), said, UI.AMBER, 24)
		if clock < 0.0: shout(a + Vector2(438, 170), str(ceili(-clock)), 110, Color.WHITE, Kit.title)
		elif clock < 1.0: shout(a + Vector2(438, 170), "GO!", 110, UI.GREEN, Kit.title)
		if ended and not slow: shout(a + Vector2(438, 170), ["FIRST!", "SECOND", "THIRD", "FOURTH"][mini(place - 1, 3)], 90, UI.AMBER, Kit.title)


# ================================================================ the bench

class Bench extends Mini:
	## Three rows, and what there is for each. o: have (what he's got: [tubs], [wheels], [noses]), cart (changed when he's done).
	const ROWS := [["tub", "THE CART"], ["wheels", "THE WHEELS"], ["nose", "THE FRONT"]]
	var row := 0
	var c := {}

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func begin() -> void: c = o.cart.duplicate()
	func auto() -> void: done()

	func done() -> void:
		o.cart.merge(c, true)
		Sound.play("clunk")
		end(1.0)

	func table(i: int) -> Dictionary: return [DerbyGames.TUBS, DerbyGames.WHEELS, DerbyGames.NOSES][i]
	func line(i: int) -> Rect2: return Rect2(area.position + Vector2(20, 74 + i * 96), Vector2(470, 88))
	func go() -> Rect2: return Rect2(area.position + Vector2(20, 370), Vector2(470, 56))

	func turn(by_: int) -> void:
		if row > 2: return
		var l: Array = o.have[row]
		c[ROWS[row][0]] = l[posmod(l.find(c[ROWS[row][0]]) + by_, l.size())]
		Sound.play("tick")

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3 or (e is InputEventKey and e.echo): return
		if e is InputEventMouseMotion:
			for i in 3: if line(i).has_point(mouse_at(e)): row = i
			if go().has_point(mouse_at(e)): row = 3
			return
		if e.is_action_pressed("g_up"): row = maxi(row - 1, 0)
		elif e.is_action_pressed("g_down"): row = mini(row + 1, 3)
		elif e.is_action_pressed("g_left"): turn(-1)
		elif e.is_action_pressed("g_right"): turn(1)
		elif pressed(e):
			if e is InputEventMouseButton:
				if go().has_point(mouse_at(e)): done()
				elif row < 3 and line(row).has_point(mouse_at(e)): turn(-1 if mouse_at(e).x < line(row).get_center().x else 1)
			elif row == 3: done()
			else: row += 1
		elif e.is_action_pressed("g_back"): done() # it's how he left it
		else: return
		get_viewport().set_input_as_handled()

	var shed: Scenery

	func _draw() -> void:
		frame("THE BENCH", "%s to choose, %s when it's right. Fast ones slide. Steady ones don't." % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		for i in 3:
			var r := line(i)
			var q: Array = table(i)[c[ROWS[i][0]]]
			var on := row == i
			draw_rect(r, Color(1, 1, 1, 0.09 if on else 0.04)); draw_rect(r, UI.AMBER if on else UI.LINE, false, 3 if on else 1)
			text(r.position + Vector2(20, 26), ROWS[i][1], 16, UI.DIM, Kit.bold)
			middle(r.position + Vector2(235, 58), q[0], 30, UI.AMBER if on else UI.TEXT, Kit.hand)
			if o.have[i].size() > 1:
				text(r.position + Vector2(16, 60), "<", 34, UI.AMBER if on else UI.DIM, Kit.bold); text(r.position + Vector2(436, 60), ">", 34, UI.AMBER if on else UI.DIM, Kit.bold)
			middle(r.position + Vector2(235, 80), "%d of %d" % [o.have[i].find(c[ROWS[i][0]]) + 1, table(i).size()], 14, UI.DIM)
		var g := go()
		draw_rect(g, Color("2a7a4a") if row == 3 else Color("28422f")); draw_rect(g, UI.AMBER if row == 3 else UI.LINE, false, 4 if row == 3 else 1)
		middle(g.get_center() + Vector2(0, 10), "THAT'S THE ONE", 28, Color.WHITE, Kit.bold)
		var p := Rect2(a + Vector2(510, 74), Vector2(350, 352))
		if shed == null:
			shed = Scenery.new(self, p.size, 176, {"tilt": 20.0})
			shed.wall(Color("8a7a64"), 1, Color("5a4a3a")).ground(Color("6a6a70"), 13)
			shed.panel(Rect2(24, 20, 120, 78), Color("b8925e"), 0, 0.05).panel(Rect2(220, 20, 104, 74), Color("e8e0d0"), 0, 0.05).panel(Rect2(227, 27, 90, 60), Color("a8d0e8"), 0, 0.07, 0.3).panel(Rect2(270, 27, 4, 60), Color("e8e0d0"), 0, 0.09)
			for i in 5: shed.m.bar(shed.wall_at(40 + i * 22, 32, 0.1), shed.wall_at(40 + i * 22, 62 + (i % 3) * 10, 0.1), 0.03, [Color("c84a3a"), Color("8a9298"), Color("d8a83a"), Color("5a7a9a")][i % 4])
			shed.prop("bin", 34, 196, {}, 0.0, 0.8)
			for i in 3: shed.m.at(shed.floor_at(312, 190) + Vector3(0, 0.1 + i * 0.17, 0), Vector3.ZERO).cyl(Vector3.ZERO, 0.32, 0.32, 0.15, Color("2a2a2e"), 0, 0, 20).at()
		shed.show(self, p.position)
		draw_rect(Rect2(p.position + Vector2(0, 240), Vector2(350, 112)), Color(0.05, 0.05, 0.06, 0.75))
		DerbyGames.cart(self, p.position + Vector2(175, 218), c, {}, 1.75)
		var s := DerbyGames.stats(c)
		for i in 3:
			var y := 254.0 + i * 34
			text(p.position + Vector2(20, y + 11), ["Fast", "Steady", "Tough"][i], 21, Color.WHITE, Kit.bold)
			bar(p.position + Vector2(110, y - 2), 218, [(s[0] - 0.85) / 0.35, (s[1] - 0.55) / 0.7, s[2] / 7.0][i], [UI.AMBER, UI.GREEN, Color("8ad0f0")][i])
		middle(a + Vector2(440, 462), String(table(row if row < 3 else 0)[c[ROWS[row if row < 3 else 0][0]]][4]), 22, UI.GREEN, Kit.hand)

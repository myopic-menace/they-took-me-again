class_name WsPost
extends RefCounted
## The balloon post. SPOILERS: docs/spoilers/balloon-SPOILERS.md
## Dell and Nell have been up there since 1974, writing to people about what they've seen them do, and never had a stamp.
## So Norb takes the balloon round. It only goes up and down. The wind does the rest, and it blows a different way at every
## height, so he has to find the one that's going where he's going. Four letters a round.
##
## Extras.box("post"): rounds, best (stars), got_<id> (it's been delivered), mine (he's had his).

const FACTS := ["The first passengers in a hot air balloon were a sheep, a duck and a rooster. Nobody asked the duck.", "You can't steer a balloon. You can only AGREE with the wind.", "There's a village in the Grand Canyon that gets its mail by mule. It's never lost one letter. It's lost its temper."]
const WHO := "Weatherman Nell"
## who, whose door it is, what it's like (wall, roof), and what she wrote
const LETTERS := [
	["ida", "Mrs. Hendershot", "a8c0a0", "5a6a5a", "YOU PLANT ONE TULIP ON THE WRONG SIDE OF THE FENCE. WE THOUGHT YOU'D MISCOUNTED. YOU'VE DONE IT EVERY SPRING SINCE 1986."],
	["dale", "Sheriff Buckley", "a89a80", "5a5a5a", "YOU PARK OUTSIDE THE SCHOOL ALL NIGHT WHEN THERE'S SNOW, SO THERE'S ONE SPACE CLEAR IN THE MORNING. WE SAW. IT'S A VERY NEAT RECTANGLE."],
	["wanda", "Wanda", "b8c4c4", "a04038", "SOMEBODY LEAVES A SLICE OF PIE ON YOUR BACK STEP AND THE RACCOON TAKES IT. WE USED TO THINK IT WAS SOMEBODY ELSE."],
	["gus", "Gus", "a8443a", "6a4a34", "YOU SAY GOOD NIGHT TO EVERY COW. FROM UP HERE IT LOOKS LIKE YOU'RE COUNTING THEM. THEN YOU GO BACK AND DO ONE AGAIN."],
	["quill", "Ms. Quill", "9a6a52", "6a6660", "YOU DANCE AFTER YOU'VE LOCKED UP. ONLY AS FAR AS THE CORNER."],
	["lou", "Lonesome Lou", "7a8a9a", "4a5a6a", "YOU'RE THE ONLY STATION WE GET. DELL HAS LEARNED THE ACCORDION. HE DOESN'T HAVE ONE. HE HAS LEARNED WHERE IT WOULD BE."],
	["steve", "Regular Steve", "8a8a94", "4a4a52", "YOU MOWED THE WHOLE STREET'S GRASS ON A TUESDAY. NOBODY SAID. WE THOUGHT YOU'D LIKE TO KNOW THAT IT LOOKS LOVELY FROM ABOVE."],
	["brad", "Brad", "c8b070", "7a5a3a", "YOU CARRIED A DUCK ACROSS THE ROAD, AND THEN YOU CARRIED IT BACK. IT WAS A GOOD LONG TALK BY THE LOOK OF IT."],
	["dot", "Dot", "c8c0a8", "3a6a4a", "YOU TURN YOUR SIGN OFF AT TWO, AND THEN ON AGAIN AT FIVE PAST. WE SET OUR WATCH BY YOU. IT'S BEEN WRONG SINCE 1991. DON'T CHANGE."],
	["carl", "Carl", "8a5a6a", "5a3a4a", "EVERY NIGHT YOU PUT ONE BALL ON HOLE NINE, AND YOU WALK AWAY WITHOUT HITTING IT. IT'S VERY RESTFUL."],
	["gary", "Gary", "b8b4a0", "4a4a4e", "YOU SALUTE THE FOUNTAIN. IT CAN'T SALUTE BACK, BUT NELL HAS BEEN DOING IT FOR IT."],
	["lorraine", "Big Lorraine", "a87a5a", "5a4a3a", "YOU FLASH YOUR LIGHTS AT EVERY TRUCK, AND THEN AT US. WE'VE BEEN FLASHING BACK. IT'S A SMALL LAMP."],
	["kiran", "Kiran", "b0503a", "4a4a4e", "THERE'S A ROBOT ON YOUR ROOF WAVING AT US. WE KNOW THAT IT'S ONLY THE WIND. WE WAVE ANYWAY."],
	["pip", "Ranger Pip", "8a6a4a", "4a5a3a", "YOU TURN THE FALLS OFF AT NINE, AND THEN YOU STAND THERE AND SAY SOMETHING TO THEM. WE THINK THAT IT'S \"WELL DONE\"."],
	["mime", "The Mime", "e8e4dc", "2a2a30", "DELL UNDERSTOOD THE ONE WITH THE LADDER. HE'S BEEN TELLING ME ABOUT IT FOR SIX YEARS."],
	["mom", "Mom", "a8b4a0", "7a5a4a", "YOUR KITCHEN LIGHT'S THE LAST ONE OFF. THEN YOU PUT IT ON AGAIN, FOR ABOUT A SANDWICH. WE'VE NEVER SEEN WHO EATS IT."]]
const MEDALS := {"wf_all": ["Air Mail", "Fifty years late. Nobody's ever been so pleased to be watched.", "Deliver every letter that Dell and Nell ever wrote."]}


static func at(k: String) -> int:
	return int(Extras.box("post").get(k, 0))


static func put(k: String, n := 1) -> void:
	Extras.box("post")[k] = n


static func got() -> int:
	return LETTERS.filter(func(q: Array) -> bool: return at("got_" + q[0]) > 0).size()


static func medal(id: String) -> bool:
	return id == "wf_all" and at("mine") > 0


static func people(p: Place) -> void:
	if p.key != "ws_sky" or Workshop.at("part_balloon") == 0 or p.things.has("wf_sack"): return
	p.put("wf_sack", 9.4, 11.9, 0, {}, {"id": "wf_sack", "name": "A sack of letters", "reach": 1.7})


static func wants(id: String) -> bool:
	return id == "wf_sack" and (at("rounds") == 0 or got() == LETTERS.size() and at("mine") == 0)


static func verb(id: String) -> String:
	return "" if id != "wf_sack" else "Look in the sack" if at("rounds") == 0 else "Read the last one" if wants(id) else "Take the mail route"


static func use(s: Story, id: String) -> bool:
	if id != "wf_sack": return false
	var g := s.g
	var here := g.place.folk.has(WHO)
	if at("rounds") == 0:
		await Workshop.say(s, [["Norb", "It's letters. It's a whole SACK of letters. They're all in capitals. They've all got a name on them, and none of them's got a stamp."]] + ([[WHO, "Oh, those. We see things, and then we want to tell somebody. So I write it down."], ["Weatherman Dell", "She writes to the people we've seen."], ["Norb", "Did you ever SEND any?"], [WHO, "There's no box up here, dear."]] if here else [["Norb", "There's a note. \"WE SEE THINGS, AND THEN WE WANT TO TELL SOMEBODY. THERE'S NO BOX UP HERE. IF YOU'RE EVER GOING THAT WAY. NELL.\""]]) +
			[["Norb", "I'm IN a vehicle. I've got the mail. I've got a hat."], ["Norb", "There's a burner, and there's a rope. Up, and down. How do you make it go sideways?"], ["Weatherman Dell" if here else "Norb", "You don't. You go up or down till you find a wind that's going there anyway." if here else "There's a drawing. It doesn't GO sideways. You go up or down till you find a wind that's going there anyway."]])
	elif got() == LETTERS.size() and at("mine") == 0:
		await _mine(s, here)
		return true
	var left: Array = LETTERS.filter(func(q: Array) -> bool: return at("got_" + q[0]) == 0).map(func(q: Array) -> String: return q[0])
	var old: Array = LETTERS.filter(func(q: Array) -> bool: return at("got_" + q[0]) > 0).map(func(q: Array) -> String: return q[0])
	old.shuffle()
	var m := Round.new({"for": (left + old).slice(0, 4)})
	var stars := int(await g.play(m))
	stars = g.fair(stars)
	put("rounds", at("rounds") + 1)
	G.points += maxi(0, stars - at("best")) # once for each star
	put("best", maxi(at("best"), stars))
	g.ui.toast("The mail route: " + ("%d stars" % stars if stars != 1 else "one star") if stars > 0 else "The mail route", "%d of %d letters" % [got(), LETTERS.size()] if got() < LETTERS.size() else "The sack's empty. There's one stuck to the bottom." if at("mine") == 0 else "They've written the same ones again. They MEANT it.", UI.GREEN if stars > 1 else UI.AMBER)
	if stars == 0: g.bark("The wind had other ideas. I've got other ideas too.")
	G.save()
	return true


static func _mine(s: Story, here: bool) -> void:
	await Workshop.say(s, [["Norb", "There's one left. It's stuck to the bottom. It's..."], ["Norb", "It says \"THE MAN WITH THE COAT HANGER\"."], ["Norb", "\"WE DON'T KNOW YOUR NAME. YOU COME OUT AT 2:14, AND YOU LOOK UP, AND YOU SHOUT. IN THE RAIN AS WELL.\""], ["Norb", "\"WE'D BEEN UP HERE TWENTY YEARS. NOBODY HAD EVER LOOKED UP.\""], ["Norb", "\"WE COULDN'T HEAR WHAT YOU WERE SAYING, SO WE DECIDED IT WAS HELLO.\""],
		["Norb", "..."], ["Norb", "It was \"SHOW YOURSELVES, COWARDS\"."]] + ([[WHO, "Well. It's the same thing, really, isn't it?"], ["Norb", "..."], ["Norb", "Yeah. It is, a bit."]] if here else [["Norb", "...It's sort of the same thing."]]))
	put("mine")
	G.cred += 1
	G.nerve = 1.0
	Sound.play("win")
	s.g.ui.toast("Air Mail", "Every letter's got there. The balloon's his whenever he wants a round.", UI.GREEN)
	G.save()


static func play(w: String) -> Mini:
	if not w.begins_with("wf_round"): return null
	return Round.new({"for": ["ida", "gus", "mom", "carl"], "seed": 7, "start": 4.0 if w == "wf_round0" else 60.0})


class Round extends Mini:
	const LONG := 176.0 # all the way round the town, and back to where he began
	const BANDS := 4
	const FLOOR := 2.6
	const TOP := 14.6
	const WIDE := 29.0
	var view: SubViewport
	var cam: Camera3D
	var ship: Node3D
	var flame: Node3D
	var world: Array = [] # [node, x, is it a mast]
	var doors: Dictionary = {} # id: x
	var winds: Array = []
	var x := 0.0
	var y := 6.0
	var vx := 0.0
	var vy := 0.0
	var gas := 1.0
	var bags := 7
	var dropped: Array = [] # [node, x, y, vx, vy]
	var left: Array = []
	var score := 0
	var clock := 0.0
	var said := ""
	var said_t := 0.0
	var good := true
	var bump := 0.0
	var burning := false
	var puffs: Array = []
	var rng := RandomNumberGenerator.new()

	func teach() -> Array: return ["The wind's different at each height. Go up or down to find yours.", "Drop a letter on the mat of every house that's waiting.", "Let go a little early. It drifts."]

	func begin() -> void:
		rng.seed = int(o.get("seed", randi()))
		left = o["for"].duplicate()
		clock = Settings.by(170.0, 115.0)
		# there's one each way that's quick, and one each way that isn't, and never the same way twice running
		var fast: float = Settings.by(5.4, 6.2)
		var s: float = 1.0 if rng.randf() < 0.5 else -1.0
		winds = [s * 2.6, -s * fast, s * fast, -s * 3.2] if rng.randf() < 0.5 else [s * 3.2, -s * 2.6, s * fast, -s * fast]
		_build()
		x = o.get("start", 4.0)
		_place(0.0)

	func _build() -> void:
		view = SubViewport.new()
		view.size = Vector2i(424, 212)
		view.own_world_3d = true
		view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		add_child(view)
		cam = Camera3D.new()
		cam.projection = Camera3D.PROJECTION_ORTHOGONAL
		cam.size = WIDE / 2.0
		cam.far = 90.0
		view.add_child(cam)
		cam.look_at_from_position(Vector3(0, 1011.7, 30), Vector3(0, 1006.7, 0))
		var we := WorldEnvironment.new()
		we.environment = Environment.new()
		we.environment.background_mode = Environment.BG_COLOR
		we.environment.background_color = Color("141c34")
		we.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		we.environment.ambient_light_color = Color("7084b8")
		we.environment.ambient_light_energy = 0.62
		view.add_child(we)
		var moon := DirectionalLight3D.new()
		moon.rotation_degrees = Vector3(-40, 28, 0)
		moon.light_color = Color("c8d4ff")
		moon.light_energy = 0.9
		view.add_child(moon)
		var ids: Array = WsPost.LETTERS.map(func(q: Array) -> String: return q[0])
		for i in ids.size():
			var q: Array = WsPost.LETTERS[i]
			var at_ := 8.0 + i * 11.0
			doors[q[0]] = at_
			_add("wf_house", {"wall": q[2], "rc": q[3], "who": q[0]}, at_, 0.0)
			_add("wf_yard", {"n": i}, at_ + 5.5, 0.0)
			_add("wf_house", {"wall": "4a5468", "rc": "2c3448", "who": "", "far": 1}, at_ + 5.0, -9.0)
		for i in 22:
			_add("wf_ground", {"n": i}, i * 8.0 + 4.0, 0.0)
			_add("wf_hill", {"n": i}, i * 8.0 + 4.0, -20.0)
		ship = Kit.prop("wf_ship", {})
		view.add_child(ship)
		flame = Kit.prop("wf_flame", {})
		ship.add_child(flame)
		for i in 72: puffs.append([rng.randf() * LONG, FLOOR + (i % BANDS + rng.randf()) * 3.0, rng.randf_range(0.7, 1.4)])

	func _add(kind: String, q: Dictionary, at_: float, z: float) -> void:
		var n := Kit.prop(kind, q)
		n.position = Vector3(0, 1000.0, z)
		view.add_child(n)
		world.append([n, at_])

	func near(a: float) -> float: # the short way round, from him
		return wrapf(a - x, -LONG / 2, LONG / 2)

	func wind(h: float) -> float: # it changes over a bit at a time
		var f := clampf((h - FLOOR) / 3.0 - 0.5, 0.0, BANDS - 1.0)
		var i := int(f)
		return lerpf(winds[i], winds[mini(i + 1, BANDS - 1)], smoothstep(0.3, 0.7, f - i))

	func auto() -> void:
		# he finds the wind, and lets go a bit before
		if left.is_empty() or ended: return
		var to: float = 999.0
		for id: String in left:
			if absf(near(doors[id])) < absf(to): to = near(doors[id])
		var fall := y * 0.5
		var want := 0
		for i in BANDS: # near it, go slow and low. Far off, go fast
			if winds[i] * to > 0.0 and (winds[want] * to <= 0.0 or (absf(winds[i]) > absf(winds[want])) == (absf(to) > 14.0)): want = i
		_steer = signf(FLOOR + want * 3.0 + 1.5 - y) if absf(FLOOR + want * 3.0 + 1.5 - y) > 0.5 else 0.0
		if absf(to - vx * fall * 0.62) < 0.8 and dropped.is_empty(): drop()

	var _steer := 0.0

	func drop() -> void:
		if bags <= 0 or ended: return
		bags -= 1
		var n := Kit.prop("wf_letter", {})
		view.add_child(n)
		dropped.append([n, x, y - 0.9, vx, 0.0])
		Sound.play("whoosh", -10.0)

	func step(dt: float) -> void:
		if ended:
			_place(dt)
			return
		dt = minf(dt, 0.05)
		clock -= dt
		said_t -= dt
		bump -= dt
		var up := _steer if robot else -Controls.stick().y
		burning = up > 0.2 and gas > 0.0
		if burning: gas = maxf(0.0, gas - dt * Settings.by(0.02, 0.031))
		vy = move_toward(vy, (2.9 if burning else 0.0) + (-3.0 if up < -0.2 else 0.0) - (0.7 if gas <= 0.0 else 0.0), dt * 4.2)
		y += vy * dt
		if y > TOP - 0.2:
			y = TOP - 0.2
			vy = minf(vy, 0.0)
		if y < FLOOR:
			y = FLOOR
			vy = 2.2
			if bump <= 0.0:
				bump = 1.4
				_say("A CHIMNEY. That's how Santa does it. This isn't the time.", false)
				Sound.play("thud")
				gas = maxf(0.0, gas - 0.05)
		vx = move_toward(vx, wind(y), dt * 4.0)
		x = fposmod(x + vx * dt, LONG)
		for p: Array in puffs: p[0] = fposmod(p[0] + wind(p[1]) * dt * 1.15, LONG)
		for d: Array in dropped.duplicate():
			d[4] = move_toward(d[4], -3.1, dt * 6.0) # it's paper. It takes its time
			d[3] = move_toward(d[3], wind(d[2]) * 0.55, dt * 3.0)
			d[1] = fposmod(d[1] + d[3] * dt, LONG)
			d[2] += d[4] * dt
			if d[2] <= 0.25:
				_landed(d[1])
				d[0].queue_free()
				dropped.erase(d)
		_place(dt)
		if left.is_empty() or (bags <= 0 and dropped.is_empty()) or clock <= 0.0:
			var stars := 3.0 if score >= 7 else 2.0 if score >= 5 else 1.0 if score >= 2 else 0.0
			_say("That's the round. Neither snow, nor rain, nor... I forget the rest." if left.is_empty() else "That's all I had." if bags <= 0 else "It's getting light. You can't be a mystery in the light.", left.is_empty())
			end(stars, 0.1 if robot else 3.4)

	func _landed(at_: float) -> void:
		var best := ""
		var how := 99.0
		for id: String in doors:
			var d := absf(wrapf(doors[id] - at_, -LONG / 2, LONG / 2))
			if d < how:
				how = d
				best = id
		if best in left and how < Settings.by(4.2, 3.2):
			var q: Array = WsPost.LETTERS.filter(func(l: Array) -> bool: return l[0] == best)[0]
			left.erase(best)
			var dead := how < Settings.by(2.1, 1.5)
			score += 2 if dead else 1
			WsPost.put("got_" + best)
			_say(("ON THE MAT. " if dead else "In the flowerbed. ") + "%s: \"%s\"" % [q[1], q[4]], true)
			said_t = 9.0
			Sound.play("good")
		else:
			_say(Fresh.of(["That's a TREE'S letter now.", "It's gone on the roof. They'll get it in the spring.", "Somebody's dog has got it. He's READING it.", "That's the wrong house. They'll be so confused.", "It's in the birdbath. It was only a bill.", "It landed standing up. In the wrong yard. But standing up."]), false)
			Sound.play("bonk", -8.0)

	func _say(w: String, ok: bool) -> void:
		said = w
		good = ok
		said_t = 4.5

	func _place(dt: float) -> void:
		for w: Array in world:
			w[0].position.x = near(w[1])
			w[0].visible = absf(w[0].position.x) < WIDE * 0.75
		ship.position = Vector3(0, 1000.0 + y, 1.0)
		ship.rotation.z = lerpf(ship.rotation.z, clampf(vx * 0.025 + (sin(t * 20.0) * 0.12 if bump > 0.9 else 0.0), -0.2, 0.2), 1.0 - exp(-dt * 3.0))
		flame.visible = burning
		flame.scale = Vector3.ONE * (0.85 + sin(t * 40.0) * 0.18)
		for d: Array in dropped:
			d[0].position = Vector3(near(d[1]), 1000.0 + d[2], 1.6)
			d[0].rotation = Vector3(0.3 + sin(t * 5.0) * 0.4, 0, sin(t * 4.0) * 0.5)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		if Mini.pressed(e):
			get_viewport().set_input_as_handled()
			drop()

	func _draw() -> void:
		frame("THE MAIL ROUTE", "%s: up, down          %s: let one go" % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		var r := Rect2(a + Vector2(16, 54), Vector2(848, 424))
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		draw_texture_rect(view.get_texture(), r, false)
		var k := 848.0 / WIDE
		var to := func(wx: float, wy: float) -> Vector2: # where that is on the glass
			var p := cam.unproject_position(Vector3(near(wx), 1000.0 + wy, 1.0))
			return r.position + p * 2.0
		for p: Array in puffs: # what the wind's doing, a height at a time
			var c: Vector2 = to.call(p[0], p[1])
			if not r.grow(-20).has_point(c): continue
			var w := wind(p[1])
			var tail: float = -w * 0.34 * k * p[2] * 0.55
			draw_line(c, c + Vector2(clampf(tail, r.position.x - c.x, r.end.x - c.x), 0), Color(0.85, 0.92, 1.0, 0.26), 2.0)
			for s: float in [-1.0, 1.0]: draw_line(c, c + Vector2(-signf(w) * 6.0, s * 4.0), Color(0.85, 0.92, 1.0, 0.42), 2.0)
		for id: String in left: # who's waiting
			var d := near(doors[id])
			var q: Array = WsPost.LETTERS.filter(func(l: Array) -> bool: return l[0] == id)[0]
			var on := absf(d) < WIDE / 2 - 1.5
			var c: Vector2 = to.call(doors[id], 4.6 + sin(t * 3.0) * 0.15) if on else Vector2(r.position.x + 26 if d < 0 else r.end.x - 26, r.end.y - 34 - 27 * left.find(id))
			if on:
				draw_colored_polygon(PackedVector2Array([c + Vector2(-9, -12), c + Vector2(9, -12), c]), UI.GREEN)
				middle(c + Vector2(0, -18), q[1], 18, UI.TEXT, Kit.bold)
			else:
				var s := signf(d)
				draw_colored_polygon(PackedVector2Array([c + Vector2(0, -8), c + Vector2(0, 8), c + Vector2(s * 12, 0)]), UI.GREEN)
				var words := "%s, %d yards" % [q[1], int(absf(d) * 4)]
				var wide := Kit.ui.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x
				var from := c + Vector2(-10 - wide if d > 0 else 10, 6)
				draw_rect(Rect2(from + Vector2(-5, -18), Vector2(wide + 10, 24)), Color(0.04, 0.05, 0.09, 0.75))
				draw_string(Kit.ui, from, words, HORIZONTAL_ALIGNMENT_LEFT, -1, 17, UI.TEXT)
		if Settings.easy and dropped.is_empty() and not ended: # about where it would come down
			var fall := (y - 1.0) / 3.1 + 0.3
			draw_circle(to.call(x + lerpf(vx, wind(FLOOR), 0.45) * fall * 0.72, 0.3), 5.0, Color(1.0, 0.85, 0.4, 0.8))
		text(a + Vector2(330, 38), "GAS", 18, UI.DIM)
		bar(a + Vector2(366, 24), 130.0, gas, UI.GREEN if gas > 0.3 else Color("ff6a4a"))
		text(a + Vector2(516, 38), "Letters: %d" % bags, 20, UI.TEXT if bags > left.size() else UI.AMBER)
		text(a + Vector2(650, 38), "Light in %ds" % maxi(0, int(clock)), 20, UI.TEXT if clock > 25.0 else UI.AMBER)
		for i in 4: draw_circle(a + Vector2(794 + i * 20, 31), 6.5, UI.GREEN if i >= left.size() else Color("3a4444"))
		if said_t > 0.0 or ended:
			var h := 34.0 + 24.0 * ceilf(Kit.hand.get_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x / 760.0)
			if Settings.large: h = Kit.hand.get_multiline_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, 776, 22).y + 22.0
			draw_rect(Rect2(r.position + Vector2(20, 12), Vector2(808, h)), Color(0, 0, 0, 0.72))
			draw_multiline_string(Kit.hand, r.position + Vector2(38, 42), said, HORIZONTAL_ALIGNMENT_LEFT, 776, 22, -1, UI.TEXT if good else Color("ffb09a"))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("wf_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	m.size = Vector3.ZERO
	match kind:
		"wf_sack":
			m.size = v.call(0.7, 0.7, 0.6)
			m.soft(v.call(0, 0.3, 0), v.call(0.7, 0.62, 0.56), 0.2, Color("a89468"), 15).cyl(v.call(0, 0.56, 0), 0.24, 0.3, 0.16, Color("98845a"), 15, 0, 12)
			for i in 5: m.at(v.call(-0.14 + i * 0.07, 0.76, (i % 2) * 0.1 - 0.05), v.call(i * 9 - 20, i * 25, i * 14 - 28)).box(Vector3.ZERO, v.call(0.24, 0.16, 0.01), Color("f4ecd8")).at()
			m.say(v.call(0, 0.3, 0.285), Vector3.ZERO, "MAIL", 0.14, Color("5a3a2a"))
		"wf_letter":
			m.box(Vector3.ZERO, v.call(0.72, 0.46, 0.03), Color("fffaf0"), 0, 0.5).box(v.call(0.24, 0.12, 0.02), v.call(0.12, 0.12, 0.01), Color("d84a3a"), 0, 0.4).bar(v.call(-0.36, 0.23, 0.02), v.call(0, 0, 0.02), 0.012, Color("a89a80")).bar(v.call(0.36, 0.23, 0.02), v.call(0, 0, 0.02), 0.012, Color("a89a80"))
		"wf_ship":
			var silver := Color("c8ccd8")
			m.ball(v.call(0, 2.6, 0), v.call(1.75, 1.8, 1.75), silver, 0, 0.12, 12, 18).cyl(v.call(0, 0.55, 0), 0.5, 1.25, 0.8, silver.darkened(0.12), 0, 0.08, 18)
			m.cyl(v.call(0, 2.35, 0), 1.77, 1.77, 0.36, Color("c84a42"), 0, 0.15, 20)
			m.say(v.call(0, 3.1, 1.74), v.call(-14, 0, 0), "MAIL", 0.95, Color("3a4a6a"))
			for x: float in [-0.42, 0.42]: m.bar(v.call(x, -0.35, 0.2), v.call(x * 1.2, 0.7, 0.2), 0.03, Color("d8c8a0"))
			m.box(v.call(0, -0.62, 0), v.call(1.05, 0.62, 0.8), Color("a87a48"), 15).box(v.call(0, -0.3, 0), v.call(1.14, 0.1, 0.9), Color("7a4a2a"))
			m.ball(v.call(-0.12, -0.02, 0.22), v.call(0.2, 0.22, 0.2), Color("e8b898"), 0, 0.1).box(v.call(-0.12, 0.1, 0.24), v.call(0.52, 0.05, 0.44), Color("2a2a30")).cyl(v.call(-0.12, 0.12, 0.22), 0.19, 0.16, 0.17, Color("2a2a30")) # that's him
			m.light(v.call(0, 0.1, 1.2), Color("ffc890"), 1.0, 5.0)
		"wf_flame": m.ball(v.call(0.24, 0.42, 0.1), v.call(0.16, 0.36, 0.16), Color("ffb040"), 0, 3.0).ball(v.call(0.24, 0.34, 0.12), v.call(0.09, 0.2, 0.12), Color("fff0b0"), 0, 3.0).light(v.call(0.2, 0.8, 1.6), Color("ffb060"), 2.2, 6.0)
		"wf_ground":
			m.box(v.call(0, -1.0, 0), v.call(8.02, 2.0, 7.0), Color("4a6248"), 6).box(v.call(0, 0.02, 2.6), v.call(8.02, 0.05, 1.4), Color("6a6a70"), 7)
			if int(o.get("n", 0)) % 2 == 0: m.bar(v.call(0, 0, 1.7), v.call(0, 2.2, 1.7), 0.05, Color("3a3a42")).ball(v.call(0, 2.25, 1.7), v.call(0.16, 0.16, 0.16), Color("ffe0a0"), 0, 2.0)
		"wf_hill": m.ball(v.call(0, -2.0, 0), v.call(7.0, 5.6 + (int(o.get("n", 0)) * 7 % 5) * 0.7, 3.0), Color("2a3656")).ball(v.call(3.0, 10.0 + (int(o.get("n", 0)) * 5 % 7) * 0.7, -2), v.call(0.07, 0.07, 0.02), Color("fffbe0"), 0, 2.0).ball(v.call(-2.0, 8.6 + (int(o.get("n", 0)) * 3 % 8) * 0.8, -2), v.call(0.05, 0.05, 0.02), Color("d0e0ff"), 0, 2.0)
		"wf_yard":
			var n: int = o.get("n", 0)
			if n % 3 == 0: m.cyl(v.call(0, 0, -0.6), 0.14, 0.14, 1.0, Color("5a4434")).ball(v.call(0, 1.7, -0.6), v.call(0.9, 1.0, 0.9), Color("3a6a44"), 6)
			elif n % 3 == 1: m.cyl(v.call(0, 0.4, -0.6), 0.9, 0.0, 2.6, Color("2e5a44"), 6)
			else:
				m.box(v.call(0, 0.42, 0.4), v.call(2.2, 0.42, 1.0), Color("7a8a9a")).box(v.call(0.1, 0.78, 0.4), v.call(1.2, 0.36, 0.9), Color("2a3440"))
				for x: float in [-0.7, 0.7]: m.ball(v.call(x, 0.24, 0.9), v.call(0.24, 0.24, 0.08), Color("1a1a20"))
			for i in 5: m.box(v.call(-1.6 + i * 0.8, 0.3, 1.5), v.call(0.12, 0.6, 0.06), Color("d8d4c8"))
			m.box(v.call(0, 0.42, 1.5), v.call(3.4, 0.08, 0.05), Color("d8d4c8"))
		"wf_house":
			var wall := Color(str(o.get("wall", "a8a090")))
			var roof := Color(str(o.get("rc", "5a4a4a")))
			var who := str(o.get("who", ""))
			var tall := 2.2
			if who in ["wanda", "dot", "quill", "dale", "kiran", "gary"]: # a flat roof, and a sign up
				tall = 2.0
				m.box(v.call(0, tall / 2, -0.6), v.call(5.4, tall, 3.0), wall, 9).box(v.call(0, tall + 0.1, -0.6), v.call(5.7, 0.24, 3.2), roof)
				m.box(v.call(0, tall + 0.55, 0.8), v.call(3.4, 0.66, 0.1), roof.darkened(0.2)).say(v.call(0, tall + 0.55, 0.86), Vector3.ZERO, {"wanda": "DINER", "dot": "GAS", "quill": "LIBRARY", "dale": "SHERIFF", "kiran": "CIRCUITS", "gary": "MALL"}[who], 0.5, Color("ffe8a0"))
			else:
				m.box(v.call(0, tall / 2, -0.6), v.call(4.4, tall, 3.0), wall, 9).gable(v.call(0, tall, -0.6), v.call(4.9, 1.4, 3.4), roof, 3, wall)
				m.box(v.call(1.4, tall + 1.0, -0.8), v.call(0.42, 1.2, 0.42), Color("8a5a4a"), 2)
			for x: float in [-1.35, 1.35]: m.box(v.call(x, 1.2, 0.92), v.call(0.8, 0.8, 0.04), Color("ffd890") if o.has("far") or x > 0 else Color("a8c8e8"), 0, 0.9).box(v.call(x, 1.2, 0.95), v.call(0.05, 0.8, 0.02), Color("f0ece0"))
			m.box(v.call(0, 0.75, 0.93), v.call(0.72, 1.5, 0.05), roof.lightened(0.1))
			if o.has("far"): return true
			m.box(v.call(0, 0.04, 1.35), v.call(1.1, 0.08, 0.8), Color("d8b060"), 0, 0.3) # the mat
			match who:
				"gus": m.cyl(v.call(-3.3, 0, -0.8), 0.7, 0.7, 3.0, Color("b8bcc0"), 0, 0, 14).ball(v.call(-3.3, 3.0, -0.8), v.call(0.7, 0.5, 0.7), Color("a8443a"))
				"lou":
					for x: float in [-0.5, 0.5]: m.bar(v.call(-3.2 + x, 0, -0.8), v.call(-3.2, 5.6, -0.8), 0.06, Color("d84a3a"))
					m.ball(v.call(-3.2, 5.7, -0.8), v.call(0.14, 0.14, 0.14), Color("ff4a3a"), 0, 3.0)
				"carl": m.bar(v.call(-2.9, 0, 0.9), v.call(-2.9, 2.4, 0.9), 0.05, Color("f0ece0")).box(v.call(-2.5, 2.1, 0.9), v.call(0.8, 0.5, 0.04), Color("d8443a"))
				"pip": m.box(v.call(-3.2, 0.8, -0.4), v.call(1.2, 1.6, 0.5), Color("6aa8d8"), 19, 0.3)
				"ida": for i in 5: m.bar(v.call(-1.8 + i * 0.32, 0, 1.6), v.call(-1.8 + i * 0.32, 0.4, 1.6), 0.03, Color("4a8a3a")).ball(v.call(-1.8 + i * 0.32, 0.46, 1.6), v.call(0.1, 0.13, 0.1), Color("e85a7a"))
				"kiran": m.box(v.call(1.9, 3.0, -0.2), v.call(0.5, 0.6, 0.4), Color("a8b0b8")).box(v.call(1.9, 3.5, -0.2), v.call(0.4, 0.34, 0.34), Color("a8b0b8")).bar(v.call(2.15, 3.1, -0.2), v.call(2.6, 3.7, -0.2), 0.06, Color("a8b0b8"))
		_: return false
	return true


static func robot(g: Game) -> void:
	var s := g.story
	var need := func(ok: bool, what: String) -> bool:
		if not ok: push_error("ROBOT FAILED the post: " + what)
		return ok
	while s.now.get("id", "") != "after" or g.busy > 0: await g.get_tree().process_frame
	Extras.box("post").clear()
	Extras.box("shop")["part_balloon"] = 1
	Extras.box("shop")["crew"] = 1
	await g.go("ws_sky", "in")
	g.ui.fade(0.0, 0.0)
	if not need.call(g.place.things.has("wf_sack") and wants("wf_sack"), "no sack"): return
	var q: Dictionary = g.place.things["wf_sack"]
	var way := g.place.path(g.place.nearest_free(g.place.spots["in"]), q.at)
	if not need.call(not way.is_empty() and way[-1].distance_to(q.at) < 2.2, "can't get to the sack"): return
	if g._robot.film != "":
		g.norb.position = g.place.nearest_free(q.at + Vector3(0.9, 0, -0.6))
		g.place.enter(g.norb.position)
		await g._robot.snap("sack")
	for i in 16:
		if at("mine") > 0: break
		await s.use("wf_sack")
		print("GADGET round ", at("rounds"), ": ", got(), " there, best ", at("best"))
		if not need.call(g.busy == 0, "stuck in the air"): return
	need.call(medal("wf_all"), "never delivered it all")

class_name Finds
extends RefCounted
## SPOILERS. Other ways to come by a clue than walking up to it and pressing a button: follow somebody without being seen, look
## a photograph over, or listen at a door. make() takes everything it needs to know, words and all. However it goes, he comes
## away with the clue, so whatever's said after it can count on that. These are for trying them out, and show what goes in.

const SETS := {
	## him: who. look: how they look, for somebody who isn't in cast.gd. notes: the three things they do on the way.
	## where: "street", "store" or "woods". night. seed: which street. long: how far, 30 if it doesn't say.
	"gasman": {"kind": "follow", "him": "Sheriff Buckley", "night": true, "seed": 4,
		"notes": ["That's a key. That's the library's key. On HIS belt.", "He's brought his own coffee. He's smelling it. Decaf.", "He's practicing. In the air. With one finger."]},
	## things: [what, x, z, what he calls it, what he says if he rings it, turn]. clue: which one of them it is. folk: [who, x, z].
	"ducks": {"kind": "photo", "title": "THE POND, THE DAY BEFORE", "ask": "What's in this picture that has no business near a pond?", "clue": 3,
		"things": [["tree", -4.6, -1.8, "A tree.", "It's a tree. It's allowed."], ["bench", -2.4, -0.9, "A bench. Nobody on it.", "Nobody's on it. Nobody's EVER on it. That's another case."],
			["bin", 3.1, -1.2, "A trash can.", "Trash goes IN it. That's how they work."], ["cooler", 1.0, -1.7, "Is that a soda cooler?", "A soda cooler. In a park. And it's plugged into the pond."],
			["birdbath", 4.4, 0.5, "A birdbath.", "It's got a bird's name on it. It checks out."], ["bush", -0.6, 0.7, "A bush.", "I've BEEN in that bush. It's clean."]],
		"folk": [["Dot", -3.4, 0.9, "Dot. On her break.", "She's allowed a break. Is she? She's never had one."]]},
	## lines: [who, what's said], and false after it if it doesn't matter: that one's only said once. sign: what's on the door.
	"book": {"kind": "listen", "title": "THE STAFF ROOM", "sign": "STAFF",
		"lines": [["SOMEBODY ELSE", "No, it isn't in. It hasn't been in for six years."], ["SOMEBODY", "My cousin's got it till Friday."], ["SOMEBODY", "Did you try the soup today?", false], ["SOMEBODY ELSE", "Then it's promised to the bowling alley."], ["SOMEBODY", "I only got as far as step nine."]]},
}


static func play(which: String) -> Mini:
	return make(SETS[which]) if SETS.has(which) else null


static func make(o: Dictionary) -> Mini:
	match o.kind:
		"follow": return Follow.new(o)
		"photo": return Photo.new(o)
	return Door.new(o)


class Follow extends SpyGames.Tail:
	## The one with the newspaper (spy_games.gd), for a case. It's marked out of one, like the rest of them.
	func matters() -> int: return 2

	func begin() -> void:
		o = {"long": 30.0, "seed": 1}.merged(o, true)
		super()

	func scene() -> void:
		var w: String = o.get("where", "street")
		if w == "street":
			super()
			return
		var m := Kit.Mesher.new()
		var from := -8.0
		var long_: float = LONG + 26.0
		var rng := RandomNumberGenerator.new()
		rng.seed = o.seed
		if w == "store":
			m.box(Vector3(from + long_ / 2, -0.05, 0.5), Vector3(long_, 0.1, 6), Color("c8c0ac"))
			m.box(Vector3(from + long_ / 2, 2.4, -3.0), Vector3(long_, 4.8, 0.1), Color("8aa89a"))
			m.box(Vector3(from + long_ / 2, 2.9, -2.93), Vector3(long_, 0.3, 0.05), Color("d8533a"))
			for i in int(long_ / 2.0): m.box(Vector3(from + i * 2.0, 0.01, 1.4), Vector3(0.9, 0.02, 0.9), Color("a89e88"))
		else:
			m.box(Vector3(from + long_ / 2, -0.05, -1.0), Vector3(long_, 0.1, 9), Color("3a5a34"))
			m.box(Vector3(from + long_ / 2, 0.01, 0.3), Vector3(long_, 0.02, 1.7), Color("7a6040"))
		SpyGames.stand(view, Kit.show(m.done()), 0, 0)
		for i in int(long_ / 2.3):
			var x_ := from + i * 2.3 + rng.randf_range(-0.3, 0.3)
			if w == "store": SpyGames.stand(view, Kit.prop(["bigshelf", "cooler", "bigshelf", "bigshelf", "vending"][rng.randi() % 5]), from + i * 2.3, -2.2)
			else:
				SpyGames.stand(view, Kit.prop(["pine", "tree", "pine"][rng.randi() % 3]), x_, rng.randf_range(-3.6, -2.0), rng.randf_range(0, 360))
				if i % 2 == 0: SpyGames.stand(view, Kit.prop(["bush", "rock", "bush"][rng.randi() % 3]), x_ + 0.9, -1.0)

	func end(score := 1.0, wait := 0.0) -> void:
		super(maxf(0.25, score / 3.0), wait)


class Photo extends Mini:
	## An old photograph, and a glass to look at it with. Something in it isn't right. Put a ring round it.
	const PIC := Vector2(848, 372)
	const BIG := 1.8 # how much closer the glass is
	var view: SubViewport
	var cam: Camera3D
	var soft: Texture2D # as it looks without the glass
	var at := PIC / 2
	var vel := Vector2.ZERO
	var spots: Array = [] # [where, how big, what he calls it, what he says]
	var gone: Array[int] = [] # ringed already, and wrong
	var on := -1
	var been := 0.0
	var said := ""
	var said_t := 0.0
	var bad := Vector2.INF
	var bad_t := 0.0
	var found := false
	var gnome := false
	var ring := 0.0
	var shots := 0
	var drawn := Engine.get_frames_drawn() # when it was opened: there's nothing in the picture till it's been drawn

	func matters() -> int: return 2

	func begin() -> void:
		view = SpyGames.world(self, Vector2i(PIC), Vector3(0, 6.0, 12.0), Vector3(0, 1.15, 0), 5.0, Color("a8b8b8"))
		cam = view.get_child(0)
		if o.get("indoors", false):
			var m := Kit.Mesher.new()
			m.box(Vector3(0, -0.05, 0), Vector3(16, 0.1, 7), Color("8a7458"))
			m.box(Vector3(0, 2.0, -2.9), Vector3(16, 4.2, 0.1), Color("5a6a64"))
			SpyGames.stand(view, Kit.show(m.done()), 0, 0)
		else: SpyGames.stand(view, Kit.prop("sp_grass"), 0, 0)
		for q: Array in o.things:
			var n := SpyGames.stand(view, Kit.prop(q[0]), q[1], q[2], q[5] if q.size() > 5 else 0.0)
			var tall := clampf((n.get_meta("size") as Vector3).y if n.get_meta("size") is Vector3 else 1.2, 0.5, 2.2)
			_spot(n.position + Vector3(0, tall * 0.5, 0), 52.0, q[3], q[4])
		for q: Array in o.get("folk", []):
			var p := Person.make(q[0], Cast.look(q[0]))
			view.add_child(p)
			p.position = Vector3(q[1], 1000, q[2])
			if q.size() > 5: p.pose = q[5]
			_spot(p.position + Vector3(0, 1.1, 0), 48.0, q[3], q[4])
		# there's always a gnome
		var x := randf_range(-5.0, 5.0)
		for i in 40:
			if spots.all(func(s: Array) -> bool: return absf((s[0] as Vector2).x - cam.unproject_position(Vector3(x, 1000, 1.6)).x) > 62.0): break
			x = randf_range(-5.2, 5.2)
		var g := SpyGames.stand(view, Kit.prop("gnome"), x, 1.6, randf_range(-30, 30))
		g.scale = Vector3.ONE * 0.45
		_spot(g.position + Vector3(0, 0.15, 0), 26.0, "Is that a...?", "")

	func _spot(p: Vector3, wide_: float, name_: String, words: String) -> void:
		spots.append([cam.unproject_position(p), wide_, name_, words])

	func glass() -> float: return Settings.by(84.0, 66.0)

	func auto() -> void:
		at = spots[o.clue][0]
		look()
		mark()

	func look() -> void:
		var was := on
		on = -1
		var best := INF
		for i in spots.size():
			var d := at.distance_to(spots[i][0])
			if d < spots[i][1] and d < best and not (i == spots.size() - 1 and gnome):
				best = d
				on = i
		if on != was: been = 0.0
		if on != was and on >= 0: Sound.play("tick", -16.0)

	func step(dt: float) -> void:
		said_t -= dt
		bad_t -= dt
		if soft == null and t > 0.15 and shots < 5 and Engine.get_frames_drawn() > drawn + 3: # it's taken once, and goes blurry
			shots += 1
			var i := view.get_texture().get_image()
			if i != null and not i.is_empty():
				view.render_target_update_mode = SubViewport.UPDATE_DISABLED
				i.resize(int(PIC.x / 7.0), int(PIC.y / 7.0), Image.INTERPOLATE_BILINEAR)
				i.adjust_bcs(1.0, 0.92, 0.6)
				i.resize(int(PIC.x / 2.0), int(PIC.y / 2.0), Image.INTERPOLATE_CUBIC)
				soft = ImageTexture.create_from_image(i)
		if found: ring = minf(1.0, ring + dt * 2.4)
		if ended or t < 0.5: return
		if not robot:
			var v := Controls.stick()
			if v == Vector2.ZERO: v = Input.get_vector("g_left", "g_right", "g_up", "g_down")
			vel = vel.lerp(v * 400.0, 1.0 - exp(-dt * 11.0))
			at += vel * dt
			if Input.get_last_mouse_velocity().length() > 10.0: at = at.lerp(get_local_mouse_position() - area.position - Vector2(16, 60), 1.0 - exp(-dt * 14.0))
			at = at.clamp(Vector2(8, 8), PIC - Vector2(8, 8))
			look()
		been += dt

	func _input(e: InputEvent) -> void:
		if not ended and t > 0.6 and Mini.pressed(e): mark()

	func mark() -> void:
		if ended: return
		var c := at + area.position + Vector2(16, 60)
		if on < 0:
			say("That's just grass. ...Is it?" if said_t <= 0.0 else said)
			Sound.play("tick", -8.0)
		elif on == spots.size() - 1: # nobody asked him to find that
			gnome = true
			on = -1
			say("A GNOME. In the background. How long have they been in photos?")
			Sound.play("good")
			poof(c, "THERE'S ALWAYS ONE", UI.AMBER, 14, "star")
		elif on == int(o.clue):
			found = true
			say(spots[on][3])
			Sound.play("clue")
			poof(spots[on][0] + area.position + Vector2(16, 20), "THAT'S IT", UI.GREEN, 18, "star")
			end(clampf(1.0 - gone.size() * 0.16 + (0.16 if gnome else 0.0), 0.3, 1.0), 2.4)
		elif on not in gone:
			gone.append(on)
			bad = spots[on][0]
			bad_t = 1.0
			say(spots[on][3])
			Sound.play("bonk")

	func say(s: String) -> void:
		said = s
		said_t = 3.6

	func _draw() -> void:
		frame(o.title, "%s: move the glass     %s: circle what's wrong" % [Controls.key("move"), Controls.key("use")])
		var r := Rect2(area.position + Vector2(16, 60), PIC)
		var tint := Color("f0dcb8")
		draw_texture_rect(soft if soft != null else view.get_texture(), r, false, tint)
		for i in 5: draw_line(r.position + Vector2(90 + i * 171, 0), r.position + Vector2(74 + i * 171 + (i * 37) % 30, PIC.y), Color(1, 1, 1, 0.05), 2.0)
		for i in gone: # he's crossed those out
			var p: Vector2 = r.position + spots[i][0]
			for k: float in [-1.0, 1.0]: draw_line(p + Vector2(-13, -13 * k), p + Vector2(13, 13 * k), Color("c83a2a", 0.85), 4.0)
		if not found: _glass(r, tint)
		else:
			var p: Vector2 = r.position + spots[o.clue][0]
			draw_arc(p, 50.0, -1.4, -1.4 + TAU * 1.06 * ring, 40, Color("d8301e"), 6.0)
			draw_arc(p + Vector2(3, 2), 54.0, -1.1, -1.1 + TAU * ring, 40, Color("d8301e", 0.6), 3.0)
		edges(r)
		draw_rect(r.grow(3), Color("efe6d0"), false, 6.0) # the white bit round the edge, that everybody writes on
		var bottom := area.position + Vector2(area.size.x / 2, 470)
		if said_t > 0.0:
			var c := UI.GREEN if found else UI.AMBER
			var cut := said.find(" ", said.length() / 2) if said.length() > 84 else -1 # a long one takes two lines
			if cut < 0: middle(bottom, said, 22, c)
			else:
				middle(bottom - Vector2(0, 10), said.left(cut), 20, c)
				middle(bottom + Vector2(0, 14), said.substr(cut + 1), 20, c)
		elif on >= 0 and been > Settings.by(0.12, 0.3): middle(bottom, spots[on][2], 22, UI.TEXT)
		else: middle(bottom, o.ask, 22, UI.DIM)

	## The same picture, closer, and sharp.
	func _glass(r: Rect2, tint: Color) -> void:
		var c := r.position + at
		var pts := PackedVector2Array()
		var uvs := PackedVector2Array()
		for i in 40:
			var d := Vector2.from_angle(TAU * i / 40.0) * glass()
			var p := (c + d).clamp(r.position, r.end)
			pts.append(p)
			uvs.append(((at + (p - c) / BIG) / PIC).clamp(Vector2.ZERO, Vector2.ONE))
		if at.x > 0.0: draw_colored_polygon(pts, tint.lightened(0.35), uvs, view.get_texture())
		pts.append(pts[0])
		draw_polyline(pts, Color("2a2420"), 8.0)
		draw_polyline(pts, UI.GREEN if on >= 0 else Color("c8a050"), 3.5)
		var h := c + Vector2.from_angle(0.8) * glass()
		if r.encloses(Rect2(h, Vector2(48, 48))): draw_line(h, h + Vector2(44, 45), Color("5a3a24"), 13.0)


class Door extends Mini:
	## An ear to the door while they talk. When there are footsteps, he's a man who happens to be in a hallway.
	const WIDE := 4.0
	var view: SubViewport
	var cam: Camera3D
	var me: Person
	var them: Person
	var cat: Node3D
	var ear := false
	var lean := 0.0
	var n := 0 # which of what's still to hear
	var todo: Array = []
	var heard := {}
	var clock := -0.8
	var got := 0.0
	var pass_ := 1
	var x := 99.0 # where whoever's coming is
	var way := 1.0
	var back := false # they've forgotten something
	var kind := "" # who it is, or the cat
	var next := 3.0
	var foot := 0.0
	var caught := 0
	var seen := 0.0
	var stung := 0.0
	var said := ""
	var said_t := 0.0
	var petted := false

	func matters() -> int: return 2

	func begin() -> void:
		view = SpyGames.world(self, Vector2i(424, 170), Vector3(0, 2.6, 10), Vector3(0, 1.3, 0), 3.4, Color("3a3230"))
		cam = view.get_child(0)
		var m := Kit.Mesher.new()
		m.box(Vector3(0, -0.05, 0.6), Vector3(12, 0.1, 3.4), Color("7a4a3a"))
		m.box(Vector3(0, 0.02, 0.9), Vector3(12, 0.05, 1.3), Color("8a3038"))
		m.box(Vector3(0, 1.8, -1.0), Vector3(12, 3.6, 0.1), Color("a8a07a"))
		m.box(Vector3(0, 0.45, -0.94), Vector3(12, 0.9, 0.06), Color("6a5a40"))
		m.box(Vector3(0, 0.94, -0.92), Vector3(12, 0.07, 0.1), Color("4a3a28"))
		m.box(Vector3(0, 1.22, -0.92), Vector3(1.5, 2.44, 0.1), Color("4a3a28"))
		m.box(Vector3(0, 1.16, -0.86), Vector3(1.26, 2.28, 0.1), Color("8a5a34"))
		for k: float in [0.62, 1.62]: m.box(Vector3(0, k, -0.8), Vector3(0.86, 0.72, 0.04), Color("7a4c2a"))
		m.box(Vector3(0.5, 1.12, -0.76), Vector3(0.1, 0.1, 0.12), Color("e0b84a"))
		m.box(Vector3(-2.7, 1.75, -0.93), Vector3(1.1, 0.8, 0.05), Color("b88a5a"))
		for k in 4: m.box(Vector3(-3.05 + (k % 2) * 0.55, 1.95 - (k / 2) * 0.4, -0.89), Vector3(0.36, 0.28, 0.02), [Color("f0ead0"), Color("e8c8c0"), Color("c8dce8"), Color("e8e4a8")][k])
		var hall := Kit.show(m.done())
		SpyGames.stand(view, hall, 0, 0)
		if o.get("sign", "") != "":
			view.add_child(Kit.label(Transform3D(Basis(), Vector3(0, 1.98 - (0.1 if (o.sign as String).length() < 3 else 0.0), -0.72) + Vector3(0, 1000, 0)), o.sign, 0.42 if (o.sign as String).length() < 3 else 0.24, Color("f4e8c0")))
		SpyGames.stand(view, Kit.prop("plant"), 2.5, -0.5)
		me = Person.make("Norb", Game.norb_look())
		view.add_child(me)
		them = Person.make("n1", {"skin": "d8a888", "hair": "4a3020", "top": "5a7a6a", "legs": "3a3a4a"})
		view.add_child(them)
		cat = Kit.prop("cat")
		view.add_child(cat)
		todo = range(o.lines.size())
		_place()

	func long() -> float: return Settings.by(3.6, 3.0) + (o.lines[todo[n]][1] as String).length() * 0.02

	func matters_(i: int) -> bool: return o.lines[i].size() < 3 or o.lines[i][2]

	func near() -> bool: return kind == "man" and absf(x) < WIDE

	func auto() -> void: ear = not near()

	func say(s: String) -> void:
		said = s
		said_t = 3.0

	func _place() -> void:
		me.position = Vector3(lerpf(-1.3, -0.78, lean), 1000, lerpf(0.0, -0.35, lean))
		me.rotation.y = lerp_angle(0.0, PI * 0.8, lean)
		me.sneaking = lean > 0.5
		them.visible = kind == "man"
		them.position = Vector3(x, 1000, 0.95)
		them.rotation.y = way * PI / 2 if seen <= 0.0 else atan2(me.position.x - x, -1.0)
		them.speed = 1.7 if kind == "man" and seen <= 0.0 else 0.0
		cat.visible = kind == "cat"
		cat.position = Vector3(x, 1000, 1.1)
		cat.rotation.y = way * PI / 2

	func _send() -> void:
		way = [-1.0, 1.0].pick_random()
		kind = "cat" if (not petted and randf() < 0.4) else "man"
		x = -way * (WIDE + 3.2)
		back = kind == "man" and Settings.level >= 2 and randf() < 0.4
		foot = 0.0

	func step(dt: float) -> void:
		if robot: dt *= 5.0
		else: ear = (Input.is_action_pressed("g_use") or Input.is_action_pressed("g_up") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)) and stung <= 0.0 and not ended
		lean = move_toward(lean, 1.0 if ear else 0.0, dt * 5.0)
		said_t -= dt
		stung -= dt
		if kind != "" and seen <= 0.0:
			x += way * dt * (Settings.by(1.5, 1.9) if kind == "man" else 1.6)
			foot += dt
			if foot > (0.42 if kind == "man" else 0.2):
				foot = 0.0
				Sound.play("step", lerpf(-4.0, -20.0, clampf(absf(x) / 8.0, 0.0, 1.0)) - (0.0 if kind == "man" else 9.0), 1.0 if kind == "man" else 2.2)
			if back and absf(x) > WIDE + 0.6 and x * way > 0.0: # and here they are again
				back = false
				way = -way
			elif x * way > WIDE + 3.0:
				kind = ""
				next = randf_range(1.6, Settings.by(5.0, 3.6))
		seen = maxf(0.0, seen - dt)
		if not ended and t > 1.0:
			if kind == "":
				next -= dt
				if next <= 0.0: _send()
			elif near() and lean > 0.45 and seen <= 0.0 and stung <= 0.0:
				caught += 1
				seen = 1.4
				stung = 1.3
				back = false
				Sound.play("bad")
				say(["\"Can I help you?\" I'm inspecting this door. It's a GOOD door.", "I told them I was tired. So I was leaning. On my ear.", "\"You again.\" Yes. Me again. Door again.", "I said I was measuring. They said, \"With your FACE?\"", "I waved through the glass. I kept waving. I waved all the way down the street."][(caught - 1) % 5])
			elif kind == "cat" and not petted and absf(x) < 0.7 and lean > 0.8:
				petted = true
				got += 0.35
				poof(area.position + Vector2(440, 330), "HE'S LISTENING TOO", UI.AMBER, 8, "star")
				Sound.play("good", -6.0)
			_talk(dt)
		_place()

	func _talk(dt: float) -> void:
		clock += dt
		if clock < 0.0: return
		if lean > 0.8: got += dt / (long() * 0.52)
		if clock < long(): return
		var idle := not matters_(todo[n])
		if got >= 1.0 or idle:
			heard[todo[n]] = got >= 1.0
			if not idle: Sound.play("clue", -8.0)
			elif got >= 1.0: say("That's got NOTHING to do with it. I'll write it down anyway.")
		else: Sound.play("static", -16.0)
		got = 0.0
		clock = -0.7
		n += 1
		if n < todo.size(): return
		todo = todo.filter(func(i: int) -> bool: return not heard.has(i))
		n = 0
		if todo.is_empty() or pass_ >= 3: # by then he's heard enough to guess the rest
			var all := range(o.lines.size()).filter(func(i: int) -> bool: return matters_(i))
			var share := all.filter(func(i: int) -> bool: return heard.get(i, false)).size() / maxf(1.0, all.size())
			for i in o.lines.size(): heard[i] = true if matters_(i) else heard.get(i, false)
			todo = [0]
			clock = -99.0
			ear = false
			say("Got it. All of it. Doors are just SLOW walls." if pass_ < 3 else "I've got the gist. The gist's the best bit.")
			Sound.play("win")
			end(clampf(share - caught * 0.12 - (pass_ - 1) * 0.07, 0.3, 1.0), 2.6)
			return
		pass_ += 1
		say("One of them's a bit deaf. They're saying that again.")

	func garble(s: String, k: float) -> String:
		var out := ""
		for i in s.length(): out += s[i] if s[i] == " " or (i * 7919 % 100) / 100.0 < k else "m" if i % 3 else "h" # not f, or "in" comes out as "inf", and the word check takes that for a number
		return out

	func _draw() -> void:
		frame(o.title, "hold %s: an ear to the door     let go when somebody's coming" % Controls.key("use"))
		var r := Rect2(area.position + Vector2(16, 60), Vector2(848, 340))
		draw_texture_rect(view.get_texture(), r, false)
		var talks := clock >= 0.0 and not ended
		if talks: # there's a light on in there, and somebody's walking about in it
			var w := 0.5 + 0.35 * sin(clock * 5.0)
			var d := cam.unproject_position(Vector3(0, 1000.03, -0.7)) * 2.0 + r.position
			draw_rect(Rect2(d + Vector2(-60, -2), Vector2(120, 5)), Color("ffe08a"))
			draw_rect(Rect2(d + Vector2(-54 + 74 * w, -2), Vector2(24, 5)), Color("5a3a20"))
		if kind != "" and absf(x) >= WIDE + 0.2 and x * way < 0.0 or back and absf(x) > WIDE - 0.4: # it can only be heard yet
			var left_ := x < 0.0
			var p := Vector2(r.position.x + 70 if left_ else r.end.x - 70, r.position.y + 250)
			shout(p, "tap tap tap" if kind == "man" else "pit pat", 24 if kind == "man" else 19, Color("ff8a6a") if kind == "man" else UI.DIM)
		if near() and seen <= 0.0 and lean < 0.4:
			var h := cam.unproject_position(me.position + Vector3(0, 2.1, 0)) * 2.0 + r.position
			middle(h, "la la la", 21, UI.TEXT)
		edges(r)
		if talks:
			var l: Array = o.lines[todo[n]]
			var k := clampf(got, 0.0, 1.0)
			shout(r.position + Vector2(424, 34), garble(l[1], k), 23, UI.DIM.lerp(UI.GREEN, k) if lean > 0.6 or got > 0.0 else UI.DIM)
			if got > 0.0: bar(r.position + Vector2(324, 50), 200, k, UI.GREEN)
		if said_t > 0.0: middle(area.position + Vector2(440, 476), said, 21, UI.GREEN if ended else UI.AMBER)
		else: _notes()

	## What he's got so far, with who said it.
	func _notes() -> void:
		var last := -1
		for k: int in heard: if heard[k]: last = k
		for k in o.lines.size(): draw_circle(area.position + Vector2(36 + k * 26, 470), 9.0, UI.GREEN if heard.get(k, false) else Color(1, 1, 1, 0.16))
		if last >= 0: text(area.position + Vector2(44 + o.lines.size() * 26, 477), "%s: \"%s\"" % [o.lines[last][0], o.lines[last][1]], 20, UI.DIM)

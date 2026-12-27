class_name WsVote
extends RefCounted
## Any other business. SPOILERS: docs/spoilers/meeting-SPOILERS.md
## The meeting behind the beige door decides everything, and once it's been let go home it comes back every day because it
## likes to. So Norb brings it a motion of his own. The five of them each care about two of the four parts, and nobody will
## say which. A whole hand up is both, half a hand is one. What's carried is carried: the town does it, till he repeals it.
##
## Extras.box("vote"): met, was_<id> (it's been carried once), on_<id> (the town's doing it now), best_<id> (stars).

const TABLE := ["The Chair, 1978", "Joan, minutes", "Roger", "The Intern", "Somebody's Husband"]
## what it's called, the four parts with four ways of putting each, and what it says when it goes through
const MOTIONS := {
	"hats": ["HATS", [["EVERYBODY", "ANYBODY TALL", "THE WHOLE TOWN", "EACH PERSON"], ["WEAR", "CONSIDER", "RESPECT", "BE NEAR"], ["A HAT", "A GOOD HAT", "THE HAT", "ONE HAT EACH"], ["INDOORS", "ON THURSDAYS", "LIKE THEY MEAN IT", "TILL FURTHER NOTICE"]],
		"The whole of Pudding Falls is in a hat. A BRIMMED one. I've waited my whole life."],
	"gnomes": ["GNOMES", [["MORE GNOMES", "SOME GNOMES", "A NUMBER OF GNOMES", "GNOMES"], ["BE PUT OUT", "BE ALLOWED", "BE ENCOURAGED", "STAND"], ["ALONG MAPLE STREET", "WHERE THEY LIKE", "IN A ROW", "FACING THE ROAD"], ["FOR SAFETY", "FOR MORALE", "FOR NO REASON", "FOR EVER"]],
		"They came in the night. I didn't hear a cart. There's a dozen of them, and they're all looking at the bus stop."],
	"carpet": ["A CARPET", [["A RED CARPET", "A CARPET", "SOMETHING SOFT", "THE GOOD CARPET"], ["BE LAID", "BE UNROLLED", "BE LEFT OUT", "GO DOWN"], ["FROM NORBERT'S DOOR", "FROM A CERTAIN DOOR", "FROM THE GREEN HOUSE", "FROM NO. 1"], ["TO THE ROAD", "AS FAR AS IT GOES", "TOWARD THE BUS", "TO THE EDGE"]],
		"It goes from my front door to the road. I can arrive ANYWHERE now. As long as it's the road."],
	"cloud": ["WEATHER", [["A CLOUD", "A SMALL CLOUD", "LIGHT RAIN", "SOME WEATHER"], ["FOLLOW", "KEEP AN EYE ON", "OCCUR TO", "GET TO KNOW"], ["BRAD", "ONE BRAD", "THE BRADS", "WHOEVER'S BRAD"], ["TILL HE SAYS SORRY", "ON WEEKDAYS", "IN MODERATION", "FOR HIS OWN GOOD"]],
		"It's a very small cloud. It's only on Brad. He says there's a rational explanation. He's holding an umbrella while he says it."],
	"bunting": ["BUNTING", [["BUNTING", "LITTLE FLAGS", "SOME FLAGS", "TRIANGLES"], ["GO UP", "BE HUNG", "BE TRIED", "FLY"], ["ALL ALONG THE STREET", "BETWEEN THE LAMPS", "WHERE THERE'S ROOM", "OVER THE ROAD"], ["FOR AN OCCASION", "IN CASE", "SINCE IT'S TUESDAY", "AND STAY UP"]],
		"It says it's for an occasion. It doesn't say which. I've been walking like it's mine."],
	"balloons": ["BALLOONS", [["A BALLOON", "ONE BALLOON", "A GOOD BALLOON", "A STRING"], ["BE ISSUED", "BE GIVEN", "BE LENT", "BE TIED"], ["TO EVERYBODY", "TO ANYBODY ASKING", "TO THE QUIET ONES", "TO ALL PARTIES"], ["ON ARRIVAL", "WITHOUT COMMENT", "AND NOT TAKEN BACK", "AT THEIR OWN RISK"]],
		"Every single person's got a balloon. Nobody's asked why. The sheriff's got a yellow one."],
	"parking": ["PARKING", [["A PARKING SPACE", "ONE SPACE", "THE BEST SPACE", "A RECTANGLE"], ["BE KEPT", "BE PAINTED", "BE SET ASIDE", "BE GUARDED"], ["FOR NORBERT", "FOR A NON-DRIVER", "FOR THE HAT", "FOR THE PARTY CONCERNED"], ["AT ALL HOURS", "AND NOT BE USED", "NEAR THE SQUARE", "IN WHITE"]],
		"It's got my NAME on it. I don't have a car. I'm going to go and stand in it."],
	"statue": ["A STATUE", [["A STATUE", "A LARGE STATUE", "A BUST", "SOMETHING IN BRONZE"], ["BE PUT UP", "BE UNVEILED", "BE PUT UP WITH", "APPEAR"], ["OF NORBERT", "OF A MAN IN A HAT", "OF THE TRUTH", "OF WHOEVER ASKED"], ["WHERE PIGEONS GO", "SOMEWHERE NICE", "FACING THE SKY", "TWICE LIFE SIZE"]],
		"It's me. It's bronze. They've got the hat right. They've got the hat BETTER than right."]}
const MEDALS := {"mt_all": ["Carried", "Eight motions. All of them his. Nobody's asked who he is.", "Get every one of your own motions through the meeting."]}
const FACTS := ["Every meeting there's ever been has had one person in it who thought it was a DIFFERENT meeting.", "A \"motion\" doesn't have to move. That's the first thing they get you on.", ["@Brad", "Clouds weigh about a million pounds, Brad. EACH. I'd stay on your feet."]]


static func at(k: String) -> int:
	return int(Extras.box("vote").get(k, 0))


static func put(k: String, n := 1) -> void:
	Extras.box("vote")[k] = n


static func carried() -> int:
	return MOTIONS.keys().filter(func(k: String) -> bool: return at("was_" + k) > 0).size()


static func medal(id: String) -> bool:
	return id == "mt_all" and carried() == MOTIONS.size()


static func on(k: String) -> bool:
	return at("on_" + k) > 0


static var _out: Array = [] # flags and gnomes, with nothing to say for themselves
static var _soon := 0.0


# ================================================================ the room, and the town that has to live with it

static func people(p: Place) -> void:
	if p.key == "ws_meet" and Workshop.at("adjourned") > 0 and not p.things.has("mt_box"): p.put("mt_box", 15.6, 6.6, 270, {}, {"id": "mt_box", "name": "Any other business", "reach": 1.7})
	if p.key != "pudding" or G.special != "": return
	for id: String in ["mt_gnomes", "mt_carpet", "mt_parking", "mt_statue"]: p.remove(id) # a place is kept, once it's built
	for n: Variant in _out: if is_instance_valid(n): n.queue_free()
	_out.clear()
	_dress(p)
	if on("bunting"): for i in 6: _out.append(p.put("mt_bunting", [14.2, 31.2, 48.0, 65.5, 80.5, 93.0][i], 36.6, 0, {"w": [18.0, 15.0, 17.6, 16.6, 12.6, 11.6][i]}, {"free": true}))
	if on("gnomes"):
		for i in 12:
			var n := p.put("gnome", 58.4 + (i % 6) * 0.55, 34.9 + (i / 6) * 0.6, 200 + i * 7, {"c": ["c83a3a", "3a6ac8", "e8b030"][i % 3]}, {"id": "mt_gnomes", "name": "Twelve gnomes", "free": true, "reach": 2.0} if i == 2 else {"free": true})
			if i != 2: _out.append(n)
	if on("carpet"): p.put("mt_carpet", 11.5, 36.2, 0, {}, {"id": "mt_carpet", "name": "A red carpet", "free": true, "reach": 1.4})
	if on("parking"): p.put("mt_parking", 88.6, 42.6, 0, {}, {"id": "mt_parking", "name": "His space", "free": true, "reach": 1.8})
	if on("statue"): p.put("mt_statue", 90.6, 34.6, 0, {}, {"id": "mt_statue", "name": "The statue", "reach": 2.0})


## Whoever's about, in what's been carried. People come and go, so it has another look every second or so.
static func _dress(p: Place) -> void:
	var i := 0
	var hats := on("hats")
	var cloud := on("cloud")
	var balloons := on("balloons")
	for q: Person in p.folk.values():
		i += 1
		if not is_instance_valid(q) or q.is_queued_for_deletion(): continue
		if hats and not q.has_meta("mt_hat") and str(q.look.get("hat", "")) in ["", "cap"] and not (q.look.has("goose") or q.look.has("cow") or q.look.has("sock") or q.look.has("cube")):
			q.set_meta("mt_hat", q.look)
			q.wear(q.look.merged({"hat": "fedora"}, true))
		elif not hats and q.has_meta("mt_hat"):
			q.wear(q.get_meta("mt_hat"))
			q.remove_meta("mt_hat")
		var want := "mt_cloud" if cloud and q.who == "Brad" else "mt_balloon" if balloons and not q.look.has("goose") and not q.look.has("cow") else ""
		var has_ := str(q.get_meta("mt_has", ""))
		if want == has_: continue
		q.set_meta("mt_has", want)
		if q.has_node("mt_given"): q.get_node("mt_given").free()
		if want == "": continue
		var n := Kit.prop(want, {"c": ["d8443a", "e8c040", "4a8ad8", "5ab05a", "d870b0"][i % 5]} if want == "mt_balloon" else {})
		n.name = "mt_given"
		q.add_child(n)


static func tick(g: Game, dt: float) -> void:
	_soon -= dt
	if _soon > 0.0: return
	_soon = 1.0
	if g.place and g.place.key == "pudding" and G.special == "": _dress(g.place)


static func wants(id: String) -> bool:
	return id == "mt_box" and at("met") == 0


static func verb(id: String) -> String:
	return "Put one in" if id == "mt_box" else "Stand in it" if id == "mt_parking" else ""


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("mt_"): return false
	var g := s.g
	match id:
		"mt_box": await _box(s)
		"mt_gnomes": g.bark(["There's twelve. I counted them. Then I looked away, and I counted them again.", "One of them's got a clipboard. I don't like that one.", "They're waiting for the bus. I'm not going to be the one to TELL them."][Workshop._next("mt_gnomes", 3)])
		"mt_carpet": g.bark(["Eleven feet of it. That's further than most kings get.", "Mom's already VACUUMED it."][Workshop._next("mt_carpet", 2)])
		"mt_parking": g.bark(["Nobody can park here. I'M here.", "It's a good space. It's got a view of the other spaces.", "I've been here six minutes. I could stay ALL DAY."][Workshop._next("mt_parking", 3)])
		"mt_statue": g.bark(["\"HE LOOKED UP.\" That's what it says. That's all it says.", "There's a pigeon on me. It's fine. He's being respectful.", "They've made me taller. They've made me the right height."][Workshop._next("mt_statue", 3)])
	return true


static func _box(s: Story) -> void:
	var g := s.g
	if at("met") == 0:
		await Workshop.say(s, [["Norb", "\"ANY OTHER BUSINESS\". It's a box. It's got a slot in it. There's nothing IN it."], ["Roger", "Nobody's ever put one in. We leave it out to be polite."], ["Norb", "So if I put one in... it gets decided? Like the hot dog buns?"], ["The Chair, 1978", "If there's five hands up, it's carried. If it's carried, it happens. We don't know how. We've never liked to ask."],
			["Joan, minutes", "I'll read it out, you change the wording till everybody's happy. There's four parts to a motion."], ["Somebody's Husband", "They've each got two they mind about. They won't tell you which. A whole hand's both of them. Half a hand's one."], ["Norb", "Half a hand?"], ["Roger", "It's a system."]])
		put("met")
	var m := Agenda.new({})
	await g.play(m)
	var k := m.chosen
	if k == "": return
	if at("was_" + k) > 0:
		var up := on(k)
		var i := await Workshop.choose(s, ["Repeal it. The town's had enough." if up else "Bring it back in", "Go through it all again, for the PRACTICE", "Leave it"])
		if i == 2: return
		if i == 0:
			put("on_" + k, 0 if up else 1)
			await Workshop.say(s, [["Joan, minutes", "\"%s. Repealed.\" It'll be gone by the time you're out." % MOTIONS[k][0] if up else "\"%s. Again.\" It'll be there when you go out." % MOTIONS[k][0]]])
			G.save()
			return
	var v := Vote.new({"id": k})
	var n := int(await g.play(v))
	n = g.fair(n)
	if n == 0:
		await Workshop.say(s, [["The Chair, 1978", "It's five to five. We'll have to table it."], ["Roger", "We've still got the last one on the table. It's lunch."], ["Norb", "I'll be back."]])
		return
	var first := at("was_" + k) == 0
	put("was_" + k)
	put("on_" + k)
	G.points += 3 if first else maxi(0, n - at("best_" + k))
	put("best_" + k, maxi(at("best_" + k), n))
	Sound.play("win")
	g.ui.toast("CARRIED. " + "★".repeat(n) + "☆".repeat(3 - n), MOTIONS[k][2], UI.GREEN)
	if first: await Workshop.say(s, [["Joan, minutes", "\"That %s.\" Carried." % v.words()], [["The Chair, 1978", "Well, that's done. It's probably done already."], ["Roger", "I'd like it noted that I liked that one."], ["The Intern", "I've never carried anything before. I've only ever carried coffee."], ["Somebody's Husband", "They used to be about paper clips, you know. This is much better."]][carried() % 4]])
	if first and carried() == MOTIONS.size(): await Workshop.say(s, [["The Chair, 1978", "That's the box empty."], ["Norb", "It was always empty."], ["The Chair, 1978", "No. It was only ever not full."], ["Roger", "We took a vote, while you were out. You're not from Upstairs, are you?"], ["Norb", "...No. I'm from downstairs."], ["Joan, minutes", "I'll change it. \"A man came in. He's one of ours.\""]])
	G.save()


static func play(w: String) -> Mini:
	if w == "mt_agenda":
		put("was_hats")
		put("on_hats")
		put("was_gnomes")
		return Agenda.new({})
	if w.begins_with("mt_vote"): return Vote.new({"id": MOTIONS.keys()[int(w.substr(7))], "seed": 4, "show": 1})
	return null


class Agenda extends Workshop.Paper:
	## What he'd like to see happen. Eight things. He's had them ready for years.
	var chosen := ""
	var n := 0

	func _init(options := {}) -> void:
		super(options)
		page_only = true

	func auto() -> void:
		var l := WsVote.MOTIONS.keys().filter(func(k: String) -> bool: return WsVote.at("was_" + k) == 0)
		chosen = l[0] if not l.is_empty() else "hats"
		end(1.0)

	func row(i: int) -> Rect2:
		return Rect2(area.position + Vector2(70 + (i / 4) * 380, 126 + (i % 4) * 88), Vector2(360, 76))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var was := n
		if e.is_action_pressed("g_right") or e.is_action_pressed("g_left"): n = posmod(n + 4, 8)
		elif e.is_action_pressed("g_down"): n = posmod(n + 1, 8)
		elif e.is_action_pressed("g_up"): n = posmod(n - 1, 8)
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"): end(0.0)
		elif e is InputEventMouseMotion:
			for i in 8: if row(i).has_point(mouse_at(e)): n = i
		elif Mini.pressed(e):
			if e is InputEventMouseButton and not row(n).has_point(mouse_at(e)): return
			chosen = WsVote.MOTIONS.keys()[n]
			Sound.play("paper")
			end(1.0)
		else: return
		if was != n: Sound.play("pick", -10.0)
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		grow()
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		sheet(area.grow(-6), Color("f0e4c4"))
		middle(Vector2(area.get_center().x, area.position.y + 58), "ANY OTHER BUSINESS", 36, Color("6a3a2a"), Kit.bold)
		middle(Vector2(area.get_center().x, area.position.y + 94), "I'd like it put to the meeting that there ought to be:", 23, INK, Kit.hand)
		for i in 8:
			var k: String = WsVote.MOTIONS.keys()[i]
			var r := row(i)
			draw_rect(r, Color(0.45, 0.3, 0.15, 0.1))
			if i == n: draw_rect(r, UI.AMBER, false, 4.0)
			text(r.position + Vector2(18, 48), WsVote.MOTIONS[k][0], 28, Color("2c2620"), Kit.bold)
			if WsVote.at("was_" + k) > 0:
				var up := WsVote.on(k)
				var c := Color("2f7a3a") if up else Color("9a4a3a")
				draw_set_transform(r.position + Vector2(236, 50), -0.12)
				draw_rect(Rect2(Vector2(-8, -28), Vector2(118, 38)), c, false, 3.0)
				draw_string(Kit.bold, Vector2(0, 0), "CARRIED" if up else "REPEALED", HORIZONTAL_ALIGNMENT_LEFT, -1, 25 if up else 22, c)
				draw_set_transform(Vector2.ZERO)
			else: hand(r.position + Vector2(236, 46), "(not yet)", 21, Color("7a6a58"), 120)
		middle(Vector2(area.get_center().x, area.end.y - 30), "%s: put it in the box          %s: not today" % [Controls.key("use"), Controls.key("back")], 20, Color("6a5a48"))


class Vote extends Mini:
	## Four parts, four ways of putting each, five people. Read it out, look at the hands, change something.
	const W := 4
	var parts: Array = []
	var right: Array = [] # what would get every hand up
	var minds: Array = [] # which two parts each of them minds about
	var now := [0, 0, 0, 0]
	var past: Array = [] # [the wording, the hands]
	var col := 0
	var looking := -1 # which of Joan's minutes he's got open
	var rise := [0.0, 0.0, 0.0, 0.0, 0.0]
	var said := ""
	var view: SubViewport
	var folk: Array = []
	var rng := RandomNumberGenerator.new()

	func teach() -> Array: return ["Pick the words, have them read out, and look at the hands.", "Everybody cares about two of the parts. Half a hand's one right.", "Change a word and try again, till every hand's up."]

	func begin() -> void:
		rng.seed = int(o.get("seed", randi()))
		parts = WsVote.MOTIONS[o.id][1]
		var pairs := [[0, 1], [0, 2], [0, 3], [1, 2], [1, 3], [2, 3]]
		for i in range(5, 0, -1):
			var j := rng.randi_range(0, i)
			var q: Array = pairs[i]
			pairs[i] = pairs[j]
			pairs[j] = q
		minds = pairs.slice(0, 5)
		while true:
			right = range(4).map(func(_i: int) -> int: return rng.randi_range(0, W - 1))
			if hands(now).max() < 2: break # not first time
		said = "Choose the words, and then have it read out."
		_build()
		if o.has("show"):
			now = [right[0], 1, right[2], 2]
			read_out()
			t = 1.0

	func turns() -> int: return int(Settings.by(13, 10))

	func hands(l: Array) -> Array:
		return minds.map(func(q: Array) -> int: return int(l[q[0]] == right[q[0]]) + int(l[q[1]] == right[q[1]]))

	func words() -> String:
		return " ".join(range(4).map(func(i: int) -> String: return parts[i][now[i]]))

	func _build() -> void:
		view = SubViewport.new()
		view.size = Vector2i(424, 118)
		view.own_world_3d = true
		view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		add_child(view)
		var cam := Camera3D.new()
		cam.projection = Camera3D.PROJECTION_ORTHOGONAL
		cam.size = 2.5
		view.add_child(cam)
		cam.look_at_from_position(Vector3(0, 1002.6, 9), Vector3(0, 1001.32, 0))
		var we := WorldEnvironment.new()
		we.environment = Environment.new()
		we.environment.background_mode = Environment.BG_COLOR
		we.environment.background_color = Color("7a6a50")
		we.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		we.environment.ambient_light_color = Color("c8b898")
		we.environment.ambient_light_energy = 0.55
		view.add_child(we)
		var sun := DirectionalLight3D.new()
		sun.rotation_degrees = Vector3(-46, 24, 0)
		sun.light_color = Color("fff0d0")
		sun.light_energy = 1.0
		sun.shadow_enabled = true
		view.add_child(sun)
		var room := Kit.prop("mt_table")
		room.position = Vector3(0, 1000, 0)
		view.add_child(room)
		for i in 5:
			var q := Person.make(WsVote.TABLE[i], Cast.look(WsVote.TABLE[i]))
			q.position = Vector3((i - 2) * 1.62, 1000.0, -0.75)
			view.add_child(q)
			folk.append(q)

	func read_out() -> void:
		var h := hands(now)
		past.append([now.duplicate(), h])
		looking = -1
		var full := h.count(2)
		Sound.play("paper")
		if full == 5:
			said = "Five hands. FIVE. That's all the hands there are."
			Sound.play("good")
			end(3.0 if past.size() <= Settings.by(9, 7) else 2.0, 0.1 if robot else 2.6)
		elif past.size() >= turns():
			said = "It's five to five. There's enough hands. It'll do." if full >= 3 else "It's five to five. They've put their coats on."
			Sound.play("clunk")
			end(1.0 if full >= 3 else 0.0, 0.1 if robot else 2.6)
		else:
			said = ["Nobody. Not a finger.", "Somebody's thinking about it.", "That's a start. Somebody LIKES some of that.", "They're warming up. It's got words in it that they know.", "Nearly. It's one word. It's always ONE word."][clampi(h.reduce(func(x: int, y: int) -> int: return x + y) / 2, 0, 4)]

	func auto() -> void: # one part at a time, like anybody would
		var c := past.size()
		if c == 0: read_out(); return
		if t < c * 0.05: return
		var last: Array = past[-1]
		for i in 4:
			if last[0][i] != right[i]:
				now = last[0].duplicate()
				now[i] = (now[i] + 1) % W
				read_out()
				return

	func step(dt: float) -> void:
		var h: Array = past[looking][1] if looking >= 0 else past[-1][1] if not past.is_empty() else [0, 0, 0, 0, 0]
		for i in 5:
			rise[i] = lerpf(rise[i], [0.0, 0.5, 1.0][h[i]], minf(1.0, dt * 9.0))
			var q: Person = folk[i]
			if t > 0.2 and q._arm.size() == 2:
				q.set_process(false)
				q._arm[1].rotation = Vector3(lerpf(0.0, -3.0, rise[i]), 0, lerpf(-0.08, -0.16, rise[i]))
				q._fore[1].rotation = Vector3(-1.1 * sin(rise[i] * PI), 0, 0)
				q._head.rotation = Vector3(0.12 - rise[i] * 0.16 + sin(t * 1.3 + i) * 0.03, sin(t * 0.7 + i * 2.0) * 0.12, 0)

	func cell(i: int, j: int) -> Rect2:
		return Rect2(area.position + Vector2(18 + i * 212, 318 + j * 38), Vector2(208, 34))

	func _change(i: int, j: int) -> void:
		if looking >= 0: now = past[looking][0].duplicate()
		looking = -1
		now[i] = posmod(j, W)
		Sound.play("tick", -8.0)

	func rolls() -> Array: return ["up", "down", "left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		if e.is_action_pressed("g_right"): col = posmod(col + 1, 4)
		elif e.is_action_pressed("g_left"): col = posmod(col - 1, 4)
		elif e.is_action_pressed("g_down"): _change(col, now[col] + 1)
		elif e.is_action_pressed("g_up"): _change(col, now[col] - 1)
		elif (e.is_action_pressed("g_prev") or e.is_action_pressed("g_next")) and not past.is_empty():
			looking = posmod((past.size() - 1 if looking < 0 else looking) + (-1 if e.is_action_pressed("g_prev") else 1), past.size())
			now = past[looking][0].duplicate()
			Sound.play("paper", -8.0)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			var hit := false
			for i in 4:
				for j in W:
					if cell(i, j).has_point(mouse_at(e)):
						hit = true
						col = i
						_change(i, j)
			if not hit and _button().has_point(mouse_at(e)): read_out()
		elif e.is_action_pressed("g_use"): read_out()
		else: return
		get_viewport().set_input_as_handled()

	func _button() -> Rect2: return Rect2(area.position + Vector2(664, 480), Vector2(200, 34))

	func _draw() -> void:
		frame("A MOTION: " + (WsVote.MOTIONS[o.id][0] as String), "")
		var p := area.position
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		draw_texture_rect(view.get_texture(), Rect2(p + Vector2(16, 54), Vector2(848, 236)), false)
		var h: Array = past[looking][1] if looking >= 0 else past[-1][1] if not past.is_empty() else []
		for i in h.size(): # so that nobody has to squint
			var c := p + Vector2(16 + 424 + (i - 2) * 161, 272)
			var s: String = ["no", "half", "YES"][h[i]]
			draw_rect(Rect2(c - Vector2(30, 15), Vector2(60, 26)), Color(0, 0, 0, 0.6))
			middle(c + Vector2(0, 5), s, 20, [Color("ff9a80"), UI.AMBER, UI.GREEN][h[i]], Kit.bold)
		text(p + Vector2(470, 38), "Read out: %d of %d" % [past.size(), turns()], 21, UI.TEXT if past.size() < turns() - 2 else UI.AMBER)
		if looking >= 0: text(p + Vector2(690, 38), "Joan's minutes, no. %d" % (looking + 1), 20, UI.AMBER)
		text(p + Vector2(18, 310), "MOTION: THAT", 17, UI.DIM)
		for i in 4:
			for j in W:
				var r := cell(i, j)
				var here: bool = now[i] == j
				draw_rect(r, Color("f0e4c4") if here else Color("1e2226"))
				var px := 17
				while px > 11 and Kit.bold.get_string_size(parts[i][j], HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 196.0: px -= 1
				middle(r.get_center() + Vector2(0, 6), parts[i][j], px, Color("2c2620") if here else UI.DIM, Kit.bold)
				if here and i == col: draw_rect(r.grow(2), UI.GREEN, false, 3.0)
		text(p + Vector2(20, 503), said, 23, UI.TEXT, Kit.hand)
		if not ended:
			var b := _button()
			draw_rect(b, Color("2f5a3a"))
			middle(b.get_center() + Vector2(0, 7), "%s: read it out" % Controls.key("use"), 20, UI.TEXT, Kit.bold)
			middle(Vector2(area.get_center().x, area.end.y - 8), "Whole hand: likes both of the parts they mind about. Half: one of them.     %s %s: Joan's minutes" % [Controls.key("prev"), Controls.key("next")], 17, UI.DIM)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("mt_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	m.size = Vector3.ZERO
	match kind:
		"mt_box":
			m.size = v.call(0.7, 1.1, 0.5)
			m.box(v.call(0, 0.36, 0), v.call(0.62, 0.72, 0.42), Color("6a4a34"), 1).box(v.call(0, 0.92, 0), v.call(0.5, 0.4, 0.34), Color("9a6a40"), 1).box(v.call(0, 1.125, 0), v.call(0.26, 0.02, 0.05), Color("1a1410"))
			m.box(v.call(0, 0.94, 0.18), v.call(0.42, 0.2, 0.01), Color("f0e4c4"), 0, 0.2).say(v.call(0, 0.94, 0.19), Vector3.ZERO, "A.O.B.", 0.13, Color("6a3a2a"))
		"mt_table":
			m.box(v.call(0, 1.6, -1.6), v.call(12, 3.4, 0.1), Color("b8a888"), 17).box(v.call(0, 0.42, 0.2), v.call(9.0, 0.84, 0.9), Color("6a4a30"), 1).box(v.call(0, 0.87, 0.2), v.call(9.2, 0.07, 1.05), Color("8a6440"), 1)
			for i in 5: m.box(v.call((i - 2) * 1.62, 0.915, 0.28), v.call(0.34, 0.02, 0.4), Color("f4ecd8")).cyl(v.call((i - 2) * 1.62 + 0.42, 0.9, 0.3), 0.06, 0.07, 0.13, Color("e8e0d0"))
			m.cyl(v.call(-0.9, 2.3, -1.5), 0.001, 0.001, 0.01, Color.WHITE)
		"mt_balloon":
			var c := Color(str(o.get("c", "d8443a")))
			m.bar(v.call(0.34, 0.95, 0.1), v.call(0.46, 2.0, 0), 0.008, Color("e8e4dc"), 0, 0, 4).ball(v.call(0.46, 2.26, 0), v.call(0.22, 0.27, 0.22), c, 0, 0.15).ball(v.call(0.4, 2.34, 0.14), v.call(0.05, 0.07, 0.04), c.lightened(0.6), 0, 0.3)
		"mt_cloud":
			for q: Array in [[0, 0, 0.34], [-0.32, -0.04, 0.25], [0.32, -0.03, 0.27], [0.1, 0.12, 0.26]]: m.ball(v.call(q[0], 2.6 + q[1], 0), v.call(q[2], q[2] * 0.75, q[2]), Color("8a94a4"))
			for i in 9: m.bar(v.call(-0.4 + (i * 0.37) - floorf(i * 0.37 / 0.8) * 0.8, 1.9 + (i * 5 % 4) * 0.13, sin(i * 2.0) * 0.2), v.call(-0.42 + (i * 0.37) - floorf(i * 0.37 / 0.8) * 0.8, 2.08 + (i * 5 % 4) * 0.13, sin(i * 2.0) * 0.2), 0.012, Color("9ac8f0"), 0, 0.3, 4)
		"mt_bunting":
			var w: float = o.get("w", 12.0)
			var n := int(w / 0.62)
			var at_ := func(i: float) -> Vector3: return Vector3(-w / 2 + i * w / n, 3.5 - sin(i / n * PI) * 0.6, 0)
			for i in n:
				m.bar(at_.call(i), at_.call(i + 1), 0.012, Color("f0ece0"), 0, 0, 4)
				var a: Vector3 = at_.call(i + 0.5)
				var c: Color = [Color("d8443a"), Color("f0ece0"), Color("3a7ac8"), Color("e8c040")][i % 4]
				for s: float in [1.0, -1.0]: m.tri(a + Vector3(-0.17 * s, 0, 0), a + Vector3(0.17 * s, 0, 0), a + Vector3(0, -0.38, 0), Vector3(0, 0, -s), Vector3(0, 0, -s), Vector3(0, 0, -s), c, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2(0, 0.25))
		"mt_carpet":
			m.box(v.call(0, 0.015, 0), v.call(1.5, 0.03, 3.6), Color("a82a30"), 15)
			for x: float in [-0.7, 0.7]: m.box(v.call(x, 0.02, 0), v.call(0.08, 0.034, 3.6), Color("e0b040"), 0, 0.1)
		"mt_parking":
			for x: float in [-1.4, 1.4]: m.box(v.call(x, 0.012, 0), v.call(0.12, 0.02, 2.6), Color("f0ece0"), 0, 0.1)
			m.box(v.call(0, 0.012, -1.3), v.call(2.9, 0.02, 0.12), Color("f0ece0"), 0, 0.1).say(v.call(0, 0.03, 0.1), v.call(-90, 0, 0), "NORBERT", 0.62, Color("f0ece0"))
			m.bar(v.call(0, 0, -1.6), v.call(0, 1.5, -1.6), 0.04, Color("a8acb0")).box(v.call(0, 1.5, -1.57), v.call(0.8, 0.6, 0.04), Color("f0ece0")).say(v.call(0, 1.6, -1.54), Vector3.ZERO, "RESERVED", 0.16, Color("a83a30")).say(v.call(0, 1.38, -1.54), Vector3.ZERO, "(HE DOESN'T DRIVE)", 0.075, Color("2c2620"))
		"mt_statue":
			m.size = v.call(1.5, 3.4, 1.5)
			var b := Color("9a7440")
			var hi := Color("c89a58")
			m.box(v.call(0, 0.3, 0), v.call(1.6, 0.6, 1.6), Color("a8a49a"), 7).box(v.call(0, 0.85, 0), v.call(1.2, 0.6, 1.2), Color("b8b4aa"), 7).box(v.call(0, 0.86, 0.61), v.call(0.8, 0.3, 0.02), hi).say(v.call(0, 0.86, 0.63), Vector3.ZERO, "HE LOOKED UP", 0.13, Color("4a3418"))
			for x: float in [-0.2, 0.2]: m.bar(v.call(x, 1.15, 0), v.call(x * 0.9, 1.9, 0), 0.17, b, 0, 0.05, 8)
			m.cyl(v.call(0, 1.55, -0.04), 0.62, 0.4, 1.1, b.darkened(0.12), 0, 0.05, 12).ball(v.call(0, 2.14, 0.12), v.call(0.42, 0.44, 0.38), b, 0, 0.05)
			m.bar(v.call(-0.4, 2.5, 0), v.call(-0.62, 1.9, 0.16), 0.13, b, 0, 0.05, 7).bar(v.call(0.38, 2.5, 0), v.call(0.72, 2.86, 0.2), 0.13, b, 0, 0.05, 7).bar(v.call(0.72, 2.86, 0.2), v.call(0.66, 3.4, 0.36), 0.1, hi, 0, 0.05, 7) # one finger, at the sky
			m.at(v.call(0, 2.86, 0.04), v.call(-24, 0, 0)).ball(Vector3.ZERO, v.call(0.27, 0.3, 0.27), hi, 0, 0.05).ball(v.call(0, -0.2, 0.08), v.call(0.2, 0.16, 0.16), b, 0, 0.05).cyl(v.call(0, 0.12, 0), 0.52, 0.52, 0.05, b.darkened(0.2), 0, 0.05, 16).cyl(v.call(0, 0.15, 0), 0.3, 0.24, 0.26, b.darkened(0.2), 0, 0.05, 14).at()
			m.ball(v.call(-0.4, 3.08, -0.1), v.call(0.1, 0.09, 0.14), Color("8a90a0")).ball(v.call(-0.4, 3.18, 0.02), v.call(0.06, 0.06, 0.06), Color("6a7a80")) # and a pigeon
		_: return false
	return true


static func robot(g: Game) -> void:
	var s := g.story
	var need := func(ok: bool, what: String) -> bool:
		if not ok: push_error("ROBOT FAILED the motions: " + what)
		return ok
	while s.now.get("id", "") != "after" or g.busy > 0: await g.get_tree().process_frame
	Extras.box("vote").clear()
	Extras.box("shop")["adjourned"] = 1
	Extras.box("shop")["made_badge"] = 1
	Extras.box("shop")["part_badge"] = 1
	await g.go("ws_meet", "room")
	g.ui.fade(0.0, 0.0)
	if not need.call(g.place.things.has("mt_box") and wants("mt_box"), "no box"): return
	var q: Dictionary = g.place.things["mt_box"]
	var way := g.place.path(g.place.nearest_free(g.norb.position), q.at)
	if not need.call(not way.is_empty() and way[-1].distance_to(q.at) < 1.8, "can't get to the box"): return
	if g._robot.film != "":
		g.norb.position = g.place.nearest_free(q.at + Vector3(-1.0, 0, 0.6))
		await g._robot.snap("box")
	for i in 24:
		if carried() == MOTIONS.size(): break
		await s.use("mt_box")
		print("GADGET motions: ", carried(), " carried")
		if not need.call(g.busy == 0, "stuck in the meeting"): return
	if not need.call(medal("mt_all"), "couldn't get them all through"): return
	await g.go("pudding", "square")
	g.ui.fade(0.0, 0.0)
	for k: String in ["mt_gnomes", "mt_carpet", "mt_parking", "mt_statue"]:
		if not need.call(g.place.things.has(k), "the town hasn't got " + k): return
		var w := g.place.path(g.place.nearest_free(g.norb.position), g.place.things[k].at)
		need.call(not w.is_empty() and w[-1].distance_to(g.place.things[k].at) < 2.4, "can't get to " + k)
		if g._robot.film != "":
			g.norb.position = g.place.nearest_free(g.place.things[k].at + Vector3(1.2, 0, 1.6))
			g.place.enter(g.norb.position)
			await g._robot.snap(k)
	need.call(g.place.folk.values().any(func(w: Person) -> bool: return w.has_node("mt_given") and w.has_meta("mt_hat")), "nobody's got a balloon")
	if g._robot.film != "" and g.place.folk.has("Brad"):
		g.norb.position = g.place.nearest_free(g.place.folk["Brad"].position + Vector3(1.4, 0, 1.0))
		g.place.enter(g.norb.position)
		await g._robot.snap("brad")
	for k: String in MOTIONS: put("on_" + k, 0)
	await g.go("ws_meet", "room")
	await g.go("pudding", "square")
	need.call(not g.place.things.has("mt_statue") and not g.place.folk.values().any(func(w: Person) -> bool: return w.has_node("mt_given") or w.has_meta("mt_hat")), "it's still there")

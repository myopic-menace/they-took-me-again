class_name Hum
extends RefCounted
## Something in town is humming. He has a pocket radio with a coat hanger in it. Held to any telephone pole, it says which way,
## and he draws a string across his map. Where two strings cross there's something, and he has to go and see. No arrow goes to
## it. What he finds he brings home, to the grass behind the house, which is a museum now. How it ends is in docs/spoilers/hum-SPOILERS.md.
##
## Extras.box("hum"): got (he's got the radio), n (how many he's found), strings [[x, z, toward x, toward z]], met (they cross),
## heard (times he's listened), paid (when the box was last emptied), n_<id>.

const NEWS := {"hum": {"when": ["busride", 4], "in": "pudding", "thing": "hu_radio", "say": ["Something's humming", "It's coming from a telephone pole on Maple Street. The POLE doesn't know why."], "c": "8ad0e8"}}
const HATS := [["hangerfedora", "Hanger Fedora", "It's got a coat hanger in it. I get three stations and a dentist.", "won"]]
const MEDALS := {"hu_all": ["Curator", "Eight exhibits. One gift shop. The gift shop's a box. It's got a dollar in it.", "Find all eight things that hum."],
	"hu_two": ["Dead Reckoning", "Two poles. Two strings. One try. That's not luck, that's geometry.", "Find one with only two strings on the map."]}
const FACTS := [
	"Two lines cross in one place. That's not me saying it. That's been true since Greece.",
	"A telephone pole's a tree that got a job.",
	["night", "Everything hums at night. The fridge. The street lights. MOM."],
	["alone", "A coat hanger gets better reception than a radio does. I've stopped hanging up coats."],
	"There are thirty poles on Maple Street and Gravy. I know them all. I've LEANED on them.",
]

## What's humming: [id, where (or the nearest bit of open ground), what it's called in the museum, what he says when he sees it, what he says about it at home].
const FINDS := [
	["fridge", -59.0, -28.0, "The Fridge That's On", [["Norb", "It's a refrigerator. It's standing on the grass. It's on."], ["Norb", "It's plugged into the ground. Not a socket. The ground."], ["Norb", "There's a pickle in it. There's a light on it. Somebody wants me to have this pickle."]],
		["It's still on. I haven't plugged it in. I haven't told it that it's moved.", "The pickle's looking well. I check on it. We've got an understanding."]],
	["bulb", 113.0, 92.0, "The Big Idea", [["Norb", "It's a light bulb. It's the size of a pig."], ["Norb", "It isn't screwed into anything. It's just... thinking it over."], ["Norb", "I'm not saying it was somebody's idea. I'm saying it's an idea. And it was lying around."]],
		["It gets brighter when I'm near it. That's not physics. That's manners.", "I've stood next to it for an hour. I've had two ideas. One of them was stand nearer."]],
	["bees", 206.0, 60.0, "It Was Bees", [["Norb", "It's a box. It's humming. It's got a label on it. \"THIS IS NOT A TRANSMITTER.\""], ["Norb", "That's exactly what a transmitter would say."], ["Norb", "I opened it."], ["Norb", "..."], ["Norb", "It was bees."], ["Norb", "They were very nice about it. They moved. They left me the box."]],
		["\"THIS IS NOT A TRANSMITTER.\" It's the only honest sign in town.", "There's one bee left. He's the security guard."]],
	["open", -104.0, 62.0, "Open", [["Norb", "It's a sign. It says \"OPEN\". It's lit up. It's in the grass."], ["Norb", "What's open? Is the grass open?"], ["Norb", "I stood on it. I bought nothing. I felt very welcome."]],
		["We're open. It says so. I can't get it to say anything else.", "A man knocked at our door because of that sign. Mom sold him a lamp."]],
	["juke", 58.0, 238.0, "The One Song", [["Norb", "A jukebox. Out here. It's got one button."], ["Norb", "It says \"THE SONG\"."], ["Norb", "I pressed it. It cleared its throat. It's a hum. It's just somebody humming, for three minutes."], ["Norb", "...It's really catchy."]],
		["I pressed it again. It's still in my head from LAST time.", "Gus came around to hear it. He nodded. That's a standing ovation."]],
	["brush", 304.0, 120.0, "The Toothbrush", [["Norb", "That's a toothbrush. That's a toothbrush for a house."], ["Norb", "It's electric. It's been left on. Since when? Since who?"], ["Norb", "It's off some dentist's roof. Then why are the bristles worn?"]],
		["Somebody used that. I've put up a rope. I don't want anybody getting cleaned.", "Two minutes. Twice a day. I turn it on, and I back away."]],
	["booth", 184.0, -28.0, "Hold, Please", [["Norb", "It's a phone booth. The phone's off the hook. There's music."], ["Norb", "It's hold music. Somebody's on hold. They've gone, and the hold's still going."], ["Norb", "I picked it up. \"YOU ARE CALLER NUMBER TWO.\""], ["Norb", "I'm going to need this at home. I might be next."]],
		["\"YOU ARE CALLER NUMBER TWO.\" I've been number two for a while. Number one's got STAMINA.", "They came on. They said, \"Thank you for holding.\" I panicked. I said, \"You're welcome.\" They put me back."]],
	["other", 303.0, 246.0, "The Other Radio", [["Norb", "It's a lawn chair. And there's a radio on it. A pocket radio, with a coat hanger."], ["Norb", "That's MY radio. No. Mine's in my hand."], ["Norb", "It isn't humming. It's listening. It's been listening to mine. Mine's been listening to it."], ["Norb", "There's a tag. \"PUDDING FALLS RADIO CLUB, 1961. MEMBERS: 1.\""], ["Norb", "..."], ["Norb", "I've crossed out the one."]],
		["They're next to each other now. They've stopped humming. They've got nothing left to prove.", "\"MEMBERS: 2.\" We haven't had a meeting. We've had a very good silence."]],
]
const YARD := Rect2(25.0, 13.6, 21.0, 7.4) # the grass behind the houses, which nobody was using
const WIDE := 15.0 # how far he can be off, in degrees, and still hear it
const APART := 30.0 # how far from each other two poles have to be

static var _wait := 0.0


static func box() -> Dictionary: return Extras.box("hum")
static func num(k: String) -> int: return int(box().get(k, 0))
static func put(k: String, v: Variant) -> void: box()[k] = v
static func strings() -> Array: return box().get_or_add("strings", [])
static func medal(id: String) -> bool: return id == "hu_all" and num("n") >= FINDS.size() or id == "hu_two" and num("two") > 0
static func left() -> Array: return [["Things that hum", num("n"), FINDS.size(), "Hold the radio to a telephone pole, and draw a string. Then try a pole a good way off.", "There's a radio on a telephone pole, on Maple Street."]]
static func out() -> bool: return Streets.STAGE >= 3


## Where the one that's humming now is: open ground, as near as there is to where it's meant to be. It's the same every time,
## as long as nobody builds on it.
static func spot(p: Place, i := num("n")) -> Vector3:
	if i >= FINDS.size(): return Vector3.INF
	var l: Dictionary = p.get_meta("hu_spots", {})
	if l.has(i): return l[i]
	var to := Vector3(FINDS[i][1], 0, FINDS[i][2])
	var best := to
	var near := INF
	for j in range(-16, 17):
		for k in range(-16, 17):
			var at := to + Vector3(j, 0, k)
			var far := Vector2(j, k).length()
			if far < near and p.within(floori(at.x), floori(at.z)) and p.room_of(at) < 0 and p.underfoot(at) == 6 and not p.hits(at, 1.5) and not p.path(p.spots["porch"], at).is_empty():
				near = far
				best = at
	l[i] = best
	p.set_meta("hu_spots", l)
	return best


# ---------------------------------------------------------------- what's put out

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or not out(): return
	var poles: Array = p._still.get_children().filter(func(n: Node3D) -> bool: return n.get_meta("kind", "") == "pole")
	if num("got") == 0:
		if not p.things.has("hu_radio") and not poles.is_empty():
			poles.sort_custom(func(a: Node3D, b: Node3D) -> bool: return a.position.distance_squared_to(Vector3(30, 0, 42)) < b.position.distance_squared_to(Vector3(30, 0, 42)))
			var at: Vector3 = poles[0].position
			p.put("hu_radio", at.x, at.z + 0.16, 0, {}, {"id": "hu_radio", "name": "A radio, on a pole", "reach": 1.6, "free": true})
		return
	p.remove("hu_radio")
	var on := num("n") < FINDS.size()
	for n: Node3D in poles:
		var id := "hu_p_%d_%d" % [roundi(n.position.x), roundi(n.position.z)]
		if on and not p.things.has(id): p.add_thing(id, n, "A telephone pole", "", 1.4)
		elif not on: p.things.erase(id)
	if not num("met"): p.remove("hu_spot")
	if on and num("met") and not p.things.has("hu_spot"):
		var at := spot(p)
		p.put("hu_" + FINDS[num("n")][0], at.x, at.z, 0, {}, {"id": "hu_spot", "name": "It's HUMMING", "reach": 1.9})
	_yard(p)


static func _yard(p: Place) -> void:
	if num("n") == 0 or p.get_meta("hu_yard", -1) == num("n"): return
	if not p.has_meta("hu_yard"): # whatever's growing there
		for i in range(p._trees.size() - 1, -1, -1):
			var n: Node3D = p._trees[i]
			if is_instance_valid(n) and YARD.grow(1.2).has_point(Vector2(n.position.x, n.position.z)):
				p.unblock(n)
				p._trees.remove_at(i)
				n.queue_free()
		p.put("hu_sign", YARD.position.x + 1.4, YARD.end.y - 0.2, 0, {}, {"id": "hu_sign", "name": "The Plunkett Museum", "reach": 1.7})
		p.put("hu_box", YARD.position.x + 3.6, YARD.end.y - 0.2, 0, {}, {"id": "hu_box", "name": "The box", "reach": 1.4})
	p.set_meta("hu_yard", num("n"))
	for i in num("n"):
		var id := "hu_x_" + str(FINDS[i][0])
		var at := stand(i)
		if not p.things.has(id): p.put("hu_" + str(FINDS[i][0]), at.x, at.z, 0, {}, {"id": id, "name": FINDS[i][3], "reach": 1.9})


static func stand(i: int) -> Vector3: return Vector3(YARD.position.x + 2.6 + (i % 4) * 5.2, 0, YARD.position.y + 1.2 + (i / 4) * 3.4)


# ---------------------------------------------------------------- what he can do

static func verb(id: String) -> String:
	if id.begins_with("hu_p_"): return "Hold the radio to it"
	return {"hu_radio": "Take it down", "hu_spot": "Have a look", "hu_box": "Open the box", "hu_sign": "Straighten it"}.get(id, "Admire it" if id.begins_with("hu_x_") else "")


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if not id.begins_with("hu_"): return false
	var n := num("n_" + id)
	if not id.begins_with("hu_p_"): put("n_" + id, n + 1)
	match id:
		"hu_radio":
			await g.talk([["Norb", "It's a radio. It's on a pole. Somebody's hung it up by a coat hanger. Like a shirt."], ["Norb", "It isn't playing anything. It's just humming."], ["Norb", "...It hums louder when I turn it THAT way."], ["Norb", "There's something out there. And it's humming back."]])
			put("got", 1)
			Sound.play("item")
			people(g.place)
			g.ui.toast("The radio", "Hold it to any telephone pole, and turn it till it's loudest.", Color("8ad0e8"))
			G.save()
		"hu_spot": await _found(g)
		"hu_box": _count(g, n)
		"hu_sign": g.bark(["\"THE PLUNKETT MUSEUM. PLEASE TOUCH.\" I was going to put \"DON'T\". Then I thought about MUSEUMS.", "\"HOURS: YES.\" I'm very proud of that one.", "It keeps going crooked. It leans toward the exhibits. So would you."][n % 3])
		_:
			if id.begins_with("hu_p_"): await _listen(g, g.place.things[id].at)
			else:
				for q: Array in FINDS: if id == "hu_x_" + q[0]: g.bark(q[5][n % 2])
	return true


static func _listen(g: Game, at: Vector3) -> void:
	if num("met"):
		g.bark(["They cross already. I don't need another string. I need my shoes. It's on the map: %s." % Controls.key("map"), "It's on the map. I drew it. I've got to go and look."][num("heard") % 2])
		put("heard", num("heard") + 1)
		return
	for q: Array in strings():
		if Vector2(q[0] - at.x, q[1] - at.z).length() < 2.0:
			g.bark(["I've done this one. It says the same as it did. It's a very HONEST pole.", "One string a pole. That's not a rule. It's just how crossing works."][num("heard") % 2])
			put("heard", num("heard") + 1)
			return
	var to := spot(g.place)
	put("heard", num("heard") + 1)
	var s := await g.play(Dial.new({"way": atan2(to.z - at.z, to.x - at.x), "far": Vector2(to.x - at.x, to.z - at.z).length()}))
	if s <= 0.0: return
	strings().append([at.x, at.z, to.x, to.z])
	Sound.play("clue")
	if _crosses():
		put("met", 1)
		if strings().size() == 2: put("two_", 1)
		people(g.place)
		await g.talk([["Norb", "That's another string. And it goes across the other one."], ["Norb", "They cross. There's something there. There's only ever something there."]] if num("n") == 0 else [["Norb", ["They cross. I love it when they cross.", "There. X marks the hum.", "That's it. That's where it's coming from."][num("n") % 3]]])
		g.ui.toast("The strings cross", "Have a look at the map: %s. It hums louder as he gets closer." % Controls.key("map"), Color("c8402e"))
	elif strings().size() == 1:
		g.ui.toast("A string on the map", "It's somewhere along that. Now listen from another pole, a good way off.", Color("c8402e"))
	else: g.bark(["It's nearly the same string. I've got to try from further off.", "They don't cross. They just walk along together. I need a pole on another street."][strings().size() % 2])
	G.save()


## Two poles far enough apart, that don't both look the same way at it.
static func _crosses() -> bool:
	var l := strings()
	for i in l.size():
		for j in i:
			var a := Vector2(l[i][2] - l[i][0], l[i][3] - l[i][1])
			var b := Vector2(l[j][2] - l[j][0], l[j][3] - l[j][1])
			if Vector2(l[i][0] - l[j][0], l[i][1] - l[j][1]).length() >= APART and absf(sin(a.angle_to(b))) > 0.22: return true
	return false


static func _found(g: Game) -> void:
	if num("met") == 0 or num("n") >= FINDS.size():
		g.place.remove("hu_spot")
		return g.bark("It's stopped.")
	var q: Array = FINDS[num("n")]
	Sound.play("creak", -6.0)
	await g.talk(q[4])
	if num("two_"): put("two", 1)
	put("n", num("n") + 1)
	put("met", 0)
	put("two_", 0)
	put("strings", [])
	put("paid", float(box().get("paid", G.seconds)))
	Sound.play("win", -4.0)
	g.place.remove("hu_spot")
	people(g.place)
	var n := num("n")
	g.ui.toast("Exhibit %d of %d: %s" % [n, FINDS.size(), q[3]], "It's behind the house now, on the grass.", Color("8ad0e8"))
	Purse.earn(g, 10 + n * 2, "")
	if n == 1: await g.talk([["Norb", "I'm taking it home. It's evidence. It's going behind the house, where Mom can't see it from the sink."], ["Norb", "...And it's started again. The radio. Somewhere else."]])
	elif n == 4 and "hangerfedora" not in G.owned: g.story._new_hat("hangerfedora")
	elif n == FINDS.size():
		await g.talk([["Norb", "It's stopped. It's all gone quiet."], ["Norb", "All eight of them, on the grass. And if you stand in the middle..."]])
		await _chord(g)
		await g.talk([["Norb", "...That's not a hum. That's a chord."], ["Norb", "They weren't sending anything. They were LOOKING for each other."], ["Norb", "I'm charging two dollars now."]])
		Purse.earn(g, 100, "There was a line down the side of the house. They'd HEARD it.")
	G.save()


static func _chord(g: Game) -> void:
	for k: int in [0, 4, 7, 12, 16, 19]:
		Sound.play("cn_hum", -8.0, pow(2.0, k / 12.0) * 0.7)
		if not g.robot: await g.get_tree().create_timer(0.35).timeout


## People come, and they put something in the box. More of them, with more to see.
static func _count(g: Game, n: int) -> void:
	var due := mini(int((G.seconds - float(box().get("paid", 0.0))) / 240.0) * num("n"), num("n") * 4)
	if due <= 0:
		g.bark(["It's empty. It's early.", "There's a button in it, and a note. \"LOVELY FRIDGE.\"", "Nobody's been since last time. I've counted the footprints. They're mine."][n % 3])
		return
	put("paid", G.seconds)
	Purse.earn(g, due, ["It's all in quarters. They're warm. People really thought about it.", "And a note. \"IS THE PICKLE FOR SALE?\" No.", "And a note. \"VERY GOOD. A LITTLE CLOSE TO THE LAUNDRY.\""][n % 3])


## It ticks faster, the closer he gets.
static func tick(g: Game, dt: float) -> void:
	if g.place.key != "pudding" or num("met") == 0: return
	var far := g.norb.position.distance_to(spot(g.place))
	if far < 45.0: Sound.aside(0.6 - far / 90.0) # he's listening for something
	_wait -= dt
	if _wait > 0.0: return
	_wait = 1.0
	if far > 45.0: return
	_wait = lerpf(0.16, 1.1, far / 45.0)
	Sound.from(spot(g.place), "tick", -7.0 - far * 0.2, 1.5 - far * 0.012)


# ---------------------------------------------------------------- on his map

static func sketch(a: Atlas) -> void:
	if num("got") == 0 or a.place.key != "pudding": return
	var red := Color("c8402e")
	for q: Array in strings():
		var from := a.spot(q[0], q[1])
		var to := a.spot(q[2], q[3])
		var on := (to - from).normalized() * 4000.0
		a.sheet.draw_line(from, from + on, Color(red, 0.85), 2.5 if a.page == 0 else 2.0, true)
		a.sheet.draw_circle(from, 5.0, red)
	if num("met") and not strings().is_empty():
		var at := a.spot(strings()[0][2], strings()[0][3])
		a.sheet.draw_arc(at, 13.0 + sin(a.t * 4.0) * 2.0, 0, TAU, 24, red, 3.0, true)
		a.sheet.draw_string(Kit.hand, at + Vector2(-5, 9), "?", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, red)


# ---------------------------------------------------------------- turning it

class Dial extends Mini:
	## Turn it till it's loudest, and pin the string. It's drawn the way the street looks, so up is up.
	var a := 0.0
	var on := 0.0 # how loud it is, 0 to 1
	var shown := 0.0
	var hum := 0.0
	var said := ""
	var off := 0.0
	var fakes: Array = []

	func begin() -> void:
		a = wrapf(o.way + PI + randf_range(-1.2, 1.2), -PI, PI)
		for i in 2: fakes.append([wrapf(o.way + [2.0, -1.7][i] + randf_range(-0.4, 0.4), -PI, PI), [0.5, 0.36][i]]) # something else, that isn't it

	func auto() -> void: end(1.0)

	func loud(at: float) -> float:
		var l := exp(-pow(angle_difference(at, o.way) / 0.42, 2.0))
		for q: Array in fakes: l = maxf(l, q[1] * exp(-pow(angle_difference(at, q[0]) / 0.3, 2.0)))
		return l

	func step(dt: float) -> void:
		if ended: return
		a = wrapf(a + Controls.stick().x * dt * 1.5, -PI, PI)
		on = loud(a)
		shown = lerpf(shown, on + sin(t * 9.0) * 0.012, minf(1.0, dt * 8.0))
		off = maxf(0.0, off - dt)
		Sound.static_noise(0.5 - on * 0.42)
		hum -= dt
		if hum <= 0.0:
			hum = 0.42
			Sound.play("cn_hum", -26.0 + on * 22.0, 0.55 + on * 0.25)

	func _exit_tree() -> void: Sound.static_noise(0.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			end(0.0)
		elif e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			_pin()
		elif e is InputEventMouseMotion:
			var d := (mouse_at(e) - mid()) / Vector2(1.0, 0.58)
			if d.length() > 40.0: a = atan2((d.y - d.x) / 2.0, (d.x + d.y) / 2.0)

	func _gui_input(e: InputEvent) -> void:
		if not ended and t > 0.2 and e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: _pin()

	func _pin() -> void:
		var d := absf(rad_to_deg(angle_difference(a, o.way)))
		if d <= Settings.by(Hum.WIDE * 1.5, Hum.WIDE):
			a = o.way
			Sound.play("pin")
			said = "Right there."
			end(1.0, 0.5)
		else:
			off = 0.4
			Sound.play("bonk", -8.0)
			said = "That's something. That's a toaster. It's louder than that." if on > 0.25 else "It's hardly humming at all, that way."

	func mid() -> Vector2: return area.position + Vector2(300, 292)
	func to_(at: float, r: float) -> Vector2: return mid() + Vector2(cos(at) - sin(at), (cos(at) + sin(at)) * 0.58) * r * 0.72

	func _draw() -> void:
		frame("WHICH WAY'S THE HUM?", "%s turn it till it's loudest     %s pin a string     %s puts it away" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		var ink := Color("3a3f6a")
		var ring := PackedVector2Array()
		for i in 49: ring.append(to_(i * TAU / 48.0, 205.0))
		Solid.table(self, Rect2(area.position + Vector2(20, 60), Vector2(548, 388)), Color("6a4e38"))
		draw_set_transform(Vector2(5, 7))
		draw_colored_polygon(ring.slice(0, 48), Color(0, 0, 0, 0.3))
		draw_set_transform(Vector2.ZERO)
		draw_colored_polygon(ring.slice(0, 48), Color("e8dcc0"))
		draw_polyline(ring, ink, 3.0, true)
		for i in 24: draw_line(to_(i * TAU / 24.0, 190.0), to_(i * TAU / 24.0, 204.0), Color(ink, 0.6), 2.0, true)
		for q: Array in [["N", -PI / 2], ["E", 0.0], ["S", PI / 2], ["W", PI]]: middle(to_(q[1], 172.0) + Vector2(0, 8), q[0], 26, ink, Kit.hand)
		var shake := Vector2(sin(t * 60.0) * 5.0 * off, 0)
		draw_line(mid() + shake, to_(a, 200.0) + shake, Color("c8402e"), 4.0, true)
		draw_circle(to_(a, 200.0) + shake, 7.0, Color("c8402e"))
		draw_circle(mid(), 9.0, Color("5a4030")) # the pole, from above
		# how loud it is, to be seen as well as heard
		var w := Rect2(area.position + Vector2(596, 96), Vector2(250, 150))
		draw_rect(w, Color("0c1a16"))
		draw_rect(w, UI.LINE, false, 2.0)
		var wave := PackedVector2Array()
		for i in 63: wave.append(Vector2(w.position.x + i * 4.0 + 1.0, w.get_center().y + sin(i * 0.42 + t * 14.0) * (3.0 + shown * 62.0)))
		draw_polyline(wave, UI.GREEN, 3.0, true)
		text(w.position + Vector2(0, 186), "HOW LOUD", 20, UI.DIM)
		for i in 12: draw_rect(Rect2(w.position.x + i * 21.0, w.end.y + 48.0, 16, 22), Color("c8402e") if i < roundi(shown * 12.0) and i > 9 else UI.GREEN if i < roundi(shown * 12.0) else Color(UI.DIM, 0.25))
		var far := "It's close." if o.far < 70.0 else "It's a few streets off." if o.far < 180.0 else "It's right across town."
		text(w.position + Vector2(0, 262), far if shown > 0.75 else "", 24, UI.TEXT, Kit.hand)
		if said != "": middle(area.position + Vector2(440, 478), said, 24, Color("f0d890"), Kit.hand)


# ---------------------------------------------------------------- what they look like

static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("hu_"): return false
	var white := Color("eee8da")
	var red := Color("c8402e")
	var steel := Color("8c9296")
	var dark := Color("26262a")
	var wood := Color("7a5a3c")
	match kind:
		"hu_radio":
			m.size = v(0.3, 0.4, 0.1)
			_radio(m, v(0, 1.35, 0.06))
		"hu_fridge":
			m.size = v(1.0, 1.9, 0.9)
			m.soft(v(0, 0.95, 0), v(0.96, 1.84, 0.8), 0.12, Color("a8d0c4")).box(v(0, 1.28, 0.405), v(0.9, 0.025, 0.02), dark)
			for y: float in [1.02, 1.5]: m.bar(v(0.34, y - 0.14, 0.46), v(0.34, y + 0.14, 0.46), 0.022, steel)
			m.box(v(-0.2, 0.98, 0.41), v(0.34, 0.5, 0.01), Color("fff0b0"), 0, 1.3).bar(v(-0.2, 0.84, 0.44), v(-0.2, 1.1, 0.44), 0.06, Color("5a8a3a"))
			m.bar(v(0.4, 0.2, -0.4), v(0.9, 0.02, -0.7), 0.02, dark).cyl(v(0.9, 0, -0.7), 0.05, 0.05, 0.09, dark)
			m.light(v(0, 1.0, 0.9), Color("fff0b0"), 0.8, 3.0)
		"hu_bulb":
			m.size = v(1.3, 1.7, 1.1)
			m.ball(v(0, 1.1, 0), v(0.62, 0.64, 0.62), Color("fff2b8"), 0, 1.5, 10, 18).cyl(v(0, 0.36, 0), 0.26, 0.42, 0.34, Color("fff2b8"), 0, 1.2, 16)
			for i in 4: m.cyl(v(0, 0.06 + i * 0.085, 0), 0.24, 0.26, 0.06, steel, 0, 0, 16)
			m.cyl(v(0, 0, 0), 0.1, 0.16, 0.07, dark)
			m.light(v(0, 1.3, 0.5), Color("ffe890"), 1.8, 6.0)
		"hu_bees":
			m.size = v(0.9, 1.2, 0.8)
			for i in 3: m.box(v(0, 0.36 + i * 0.3, 0), v(0.8, 0.28, 0.66), [Color("e8e0c8"), Color("d8c890"), Color("e8e0c8")][i])
			m.box(v(0, 1.12, 0), v(0.92, 0.08, 0.78), steel).box(v(0, 0.28, 0.34), v(0.4, 0.05, 0.02), dark)
			for x: float in [-0.32, 0.32]: m.box(v(x, 0.11, 0), v(0.08, 0.22, 0.5), wood)
			m.say(v(0, 0.72, 0.36), v(0, 0, 0), "NOT A\nTRANSMITTER", 0.13, dark)
			for i in 6: m.ball(v(-0.6 + i * 0.24, 1.3 + (i * 7 % 4) * 0.12, 0.3 - (i % 3) * 0.3), v(0.035, 0.03, 0.045), Color("e8b020"), 0, 0.4, 4, 6)
		"hu_open":
			m.size = v(2.0, 1.3, 0.3)
			for x: float in [-0.8, 0.8]: m.bar(v(x, 0, 0), v(x, 0.5, 0), 0.04, steel)
			m.box(v(0, 0.85, 0), v(2.0, 0.8, 0.12), dark).say(v(0, 0.85, 0.08), v(0, 0, 0), "OPEN", 0.62, Color("ff5a4a"))
			for q: Array in [[0, 1.2, 1.9, 0.05], [0, 0.5, 1.9, 0.05], [-0.95, 0.85, 0.05, 0.7], [0.95, 0.85, 0.05, 0.7]]: m.box(v(q[0], q[1], 0.08), v(q[2], q[3], 0.04), Color("5ad0ff"), 0, 1.8)
			m.light(v(0, 0.9, 0.8), Color("ff8a70"), 1.4, 4.5)
		"hu_juke":
			m.size = v(1.1, 1.7, 0.8)
			m.box(v(0, 0.6, 0), v(1.06, 1.2, 0.66), Color("8a3a2a"), 1)
			m.at(v(0, 1.18, 0), v(90, 0, 0)).cyl(v(0, -0.33, 0), 0.53, 0.53, 0.66, Color("8a3a2a"), 1, 0, 24).at()
			for i in 9:
				var w := PI * i / 8.0
				m.ball(v(cos(w) * 0.44, 1.18 + sin(w) * 0.44, 0.34), v(0.07, 0.07, 0.04), Color.from_hsv(i / 9.0, 0.65, 1.0), 0, 1.6, 5, 8)
			m.box(v(0, 1.08, 0.34), v(0.62, 0.36, 0.02), Color("fff0c0"), 0, 1.0).box(v(0, 0.4, 0.34), v(0.8, 0.5, 0.02), Color("d8b060")).ball(v(0, 0.76, 0.36), v(0.06, 0.06, 0.04), red, 0, 1.0)
			for i in 5: m.box(v(0, 0.22 + i * 0.09, 0.355), v(0.72, 0.03, 0.01), dark)
			m.light(v(0, 1.2, 0.8), Color("ffb070"), 1.4, 4.5)
		"hu_brush":
			m.size = v(0.9, 3.2, 0.9)
			m.soft(v(0, 0.95, 0), v(0.62, 1.9, 0.62), 0.26, Color("5ab0d8")).cyl(v(0, 0, 0), 0.42, 0.38, 0.12, white, 0, 0, 18).box(v(0, 1.2, 0.31), v(0.16, 0.26, 0.04), white)
			m.bar(v(0, 1.85, 0), v(0, 2.75, 0), 0.1, white).soft(v(0, 2.85, 0), v(0.34, 0.66, 0.16), 0.07, white)
			for i in 15: m.box(v(-0.11 + (i % 3) * 0.11, 2.62 + (i / 3) * 0.115, 0.17), v(0.08, 0.08, 0.2), [Color("5ab0d8"), white, Color("5ab0d8")][i % 3])
		"hu_booth":
			m.size = v(1.1, 2.3, 1.1)
			for x: float in [-0.48, 0.48]:
				for z: float in [-0.48, 0.48]: m.box(v(x, 1.1, z), v(0.09, 2.2, 0.09), red)
			m.box(v(0, 2.26, 0), v(1.1, 0.26, 1.1), red).say(v(0, 2.26, 0.56), v(0, 0, 0), "PHONE", 0.2, white).box(v(0, 0.04, 0), v(1.06, 0.08, 1.06), steel)
			m.box(v(0, 0.45, -0.48), v(0.9, 0.7, 0.04), red).box(v(-0.48, 0.45, 0), v(0.04, 0.7, 0.9), red)
			m.box(v(0, 1.3, -0.36), v(0.4, 0.55, 0.16), dark).box(v(0, 1.4, -0.27), v(0.2, 0.2, 0.02), steel).bar(v(0.16, 1.1, -0.26), v(0.3, 0.6, -0.1), 0.015, steel).bar(v(0.3, 0.6, -0.1), v(0.3, 0.42, 0.0), 0.05, dark)
			m.light(v(0, 1.9, 0.1), Color("fff0d0"), 1.4, 4.0)
		"hu_other":
			m.size = v(0.8, 1.0, 0.8)
			for x: float in [-0.3, 0.3]:
				m.bar(v(x, 0, 0.3), v(x, 0.95, -0.34), 0.022, steel).bar(v(x, 0, -0.3), v(x, 0.45, 0.3), 0.022, steel)
			for i in 4: m.box(v(0, 0.43, -0.2 + i * 0.13), v(0.56, 0.02, 0.09), Color("5a9a5a") if i % 2 else white).box(v(0, 0.56 + i * 0.1, -0.13 - i * 0.055), v(0.56, 0.08, 0.02), Color("5a9a5a") if i % 2 else white)
			_radio(m, v(0, 0.54, 0.05))
		"hu_sign":
			m.size = v(1.9, 1.4, 0.2)
			for x: float in [-0.8, 0.8]: m.box(v(x, 0.6, 0), v(0.09, 1.2, 0.09), wood, 1)
			m.at(v(0, 1.05, 0.02), v(0, 0, -3)).box(v(0, 0, 0), v(1.9, 0.62, 0.06), white, 1).say(v(0, 0.11, 0.04), v(0, 0, 0), "MUSEUM", 0.36, red).say(v(0, -0.18, 0.04), v(0, 0, 0), "PLEASE TOUCH", 0.17, dark, "hand").at()
		"hu_box":
			m.size = v(0.5, 1.0, 0.4)
			m.box(v(0, 0.35, 0), v(0.1, 0.7, 0.1), wood, 1).box(v(0, 0.85, 0), v(0.42, 0.34, 0.32), Color("d8a828")).box(v(0, 1.025, 0), v(0.2, 0.012, 0.04), dark).say(v(0, 0.86, 0.17), v(0, 0, 0), "$1?", 0.2, dark, "hand")
		_: return false
	return true


static func _radio(m: Kit.Mesher, p: Vector3) -> void:
	m.box(p, v(0.26, 0.17, 0.08), Color("d8603a")).box(p + v(-0.05, 0, 0.042), v(0.12, 0.12, 0.01), Color("3a2a22")).cyl(p + v(0.07, 0.01, 0.045), 0.03, 0.03, 0.015, Color("e8e0c8"))
	for q: Array in [[-0.16, 0.12, 0.16, 0.12], [-0.16, 0.12, 0.0, 0.24], [0.16, 0.12, 0.0, 0.24], [0.0, 0.24, 0.03, 0.32]]: m.bar(p + v(q[0], q[1], 0), p + v(q[2], q[3], 0), 0.01, Color("a8acb0"))


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "hangerfedora": return false
	var c := Color("6a6a72")
	m.cyl(v(0, y - 0.012, 0), 0.27, 0.27, 0.018, c, 0, 0, 20).cyl(v(0, y, 0), 0.17, 0.15, 0.13, c, 0, 0, 18).cyl(v(0, y + 0.01, 0), 0.174, 0.17, 0.035, Color("c8402e"), 0, 0, 18).ball(v(0, y + 0.13, 0), v(0.15, 0.03, 0.15), c.darkened(0.12))
	for q: Array in [[-0.24, 0.2, 0.24, 0.2], [-0.24, 0.2, 0.0, 0.34], [0.24, 0.2, 0.0, 0.34], [0.0, 0.34, 0.05, 0.42], [0.0, 0.13, 0.0, 0.2]]: m.bar(v(q[0], y + q[1], 0), v(q[2], y + q[3], 0), 0.012, Color("c8ccd0"), 0, 0.2)
	return true


# ---------------------------------------------------------------- a test

static func robot(g: Game) -> void:
	if not out(): return
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the hum, " + t)
	box().clear()
	await g.go("pudding", "porch")
	var p := g.place
	if not p.things.has("hu_radio"): return bad.call("there's no radio")
	if p.path(g.norb.position, p.things.hu_radio.at).is_empty(): bad.call("can't walk to the radio")
	await s.use("hu_radio")
	var poles: Array = p.things.keys().filter(func(k: String) -> bool: return k.begins_with("hu_p_"))
	print("HUM: %d poles" % poles.size())
	for i in FINDS.size():
		var at := spot(p)
		var want := Vector3(FINDS[i][1], 0, FINDS[i][2])
		if at.distance_to(want) > 14.0 or p.hits(at, 1.0): bad.call("%s has no room: %s" % [FINDS[i][0], at])
		if p.things.has("hu_spot"): bad.call("%s is there before he's heard it" % FINDS[i][0])
		for k: String in poles:
			if num("met"): break
			if poles.find(k) % 5 == i % 5: await s.use(k)
		if num("met") == 0: return bad.call("nothing crosses for " + FINDS[i][0])
		if i % 2 == 0: # after a save it's as he left it
			G.extra["hum"] = JSON.parse_string(JSON.stringify(box()))
			people(p)
		if not p.things.has("hu_spot"): return bad.call("nothing's there: " + FINDS[i][0])
		var q := p.path(p.spots["porch"], at)
		if q.is_empty() or q[-1].distance_to(at) > float(p.things.hu_spot.reach): bad.call("can't walk to %s" % FINDS[i][0])
		tick(g, 2.0)
		await s.use("hu_spot")
		if num("n") != i + 1: return bad.call("%s wasn't found" % FINDS[i][0])
		var id := "hu_x_" + str(FINDS[i][0])
		if not p.things.has(id) or p.path(p.spots["porch"], p.things[id].at).is_empty(): bad.call("%s isn't in the yard" % FINDS[i][0])
		else: await s.use(id)
	if not medal("hu_all") or "hangerfedora" not in G.owned: bad.call("there's no prize")
	G.seconds += 2000.0
	for i in 2: await s.use("hu_box")
	await s.use("hu_sign")
	if p.things.keys().any(func(k: String) -> bool: return k.begins_with("hu_p_")): bad.call("the poles still want something")
	print("HUM all right")

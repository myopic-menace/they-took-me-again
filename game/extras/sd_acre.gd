class_name SdAcre
extends RefCounted
## The Slowest Getaway. At Shady Acres a house parks on Norb's foot, and backs up again. They're all leaving, four inches a night, and none of
## them wants the others to know. So what are they running from? SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_acre"): d (which doors have owned up, a bit each), saw (he's caught them at it), k (looks since).

const SIDE := {"id": "sd_acre", "n": 5.6, "title": "The Slowest Getaway", "sticker": "footprint",
	"lead": "A house ran over my foot. At Shady Acres. It wasn't going very fast. It took about a minute.",
	"truth": "They weren't running FROM anything. They were all sneaking up on the same bit of shade. So I stood there. I'm an acre."}
const HER := "Darlene"
const FACTS := ["A glacier does about a foot a day. If you were being chased by one, you could stop for lunch. You'd still be being chased.",
	"A snail can sleep for three years. Then it wakes up, and it's still not late.", "The slowest speeding ticket ever was in 1896. He was doing eight. A policeman caught him on a bicycle."]
const BIRD := [5.7, 229.5]
const MID := [-17.2, 238.6]
## The doors that own up: [which trailer, what's said, and how it goes on his page]
const DOORS := [
	["ld_t0", [["Number 1", "\"Is it about the goat?\""], ["Norb", "Has your house been moving?"], ["Number 1", "\"...It's not about the goat?\""], ["Norb", "It's about your house."], ["Number 1", "\"...\""], ["Number 1", "\"Four inches. A NIGHT. Don't tell number two.\""]],
		"Number one: four inches a night. I'm not to tell number two."],
	["ld_t9", [["Number 10", "\"I can't come to the door! I'm ON something!\""], ["Norb", "What are you on?"], ["Number 10", "\"...A jack.\""], ["Norb", "A car jack? Under your house?"], ["Number 10", "\"It's only little pumps! Don't tell number nine!\""]],
		"Number ten: she's got it up on a jack. I'm not to tell number nine."],
	["ld_t11", [["Number 12", "\"We don't want any! ...What have you got?\""], ["Norb", "I've got a house that moves four inches a night."], ["Number 12", "\"Four? Is that all? We're doing five.\""], ["Norb", "..."], ["Number 12", "\"...Forget I said five.\""], ["Number 12", "\"Don't tell thirteen.\""]],
		"Number twelve: FIVE inches. I'm to forget she said it. I'm not to tell thirteen."],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func asked(i: int) -> bool: return int(sub().get("d", 0)) & (1 << i) != 0
static func many() -> int: return range(DOORS.size()).filter(asked).size()
static func has(k: String) -> bool: return sub().has(k)
static func sunny() -> bool: return G.hour >= 8.0 and G.hour < 18.0


static func can(p: Place) -> bool:
	return p.key == "pudding" and DOORS.all(func(q: Array) -> bool: return p.things.has(q[0])) and [BIRD, MID].all(func(q: Array) -> bool: return p.nearest_free(Vector3(q[0], 0, q[1])).distance_to(Vector3(q[0], 0, q[1])) < 1.0)


static func note() -> Dictionary:
	if many() < DOORS.size():
		var i: int = range(DOORS.size()).filter(func(k: int) -> bool: return not asked(k))[0]
		return {"hint": "One of these houses moved. I'm asking who else has. Number %s, at Shady Acres. (%d of 3.)" % [["one", "ten", "twelve"][i], many()], "at": DOORS[i][0]}
	if not has("saw"): return {"hint": "They only do it when nobody's looking. So I'll stand in the middle of Shady Acres, on the empty lot, and I'll turn my back.", "at": "sd_ac_mid"}
	return {"hint": "They're ALL leaving. Thirteen homes, at four inches a night. Darlene's out in front of number one. She ought to be warned. (8 to 6.)", "at": "@" + HER}


static func got() -> Array:
	var l: Array = ["There's a flamingo that's been run over. SLOWLY. And then it was my turn."]
	for i in DOORS.size(): if asked(i): l.append(DOORS[i][2])
	if has("saw"): l.append("I turned my back, and I turned around fast. It's all of them. It's the whole park.")
	return l


# ================================================================ what's out there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not p.things.has("ld_t0"): return
	if Sides.at(SIDE.id) == Sides.DONE:
		if not p.things.has("sd_ac_me"): p.put("sd_ac_me", MID[0], MID[1], 20, {}, {"id": "sd_ac_me", "name": "Me, more or less", "reach": 1.5})
		return
	if not p.things.has("sd_ac_bird"): p.put("sd_ac_bird", BIRD[0], BIRD[1], 0, {}, {"id": "sd_ac_bird", "name": "A flamingo, lying down", "reach": 1.4, "free": true})
	if Sides.on(SIDE.id) and not p.things.has("sd_ac_mid"): p.put("sd_ac_mid", MID[0], MID[1], 0, {}, {"id": "sd_ac_mid", "name": "The empty lot", "reach": 1.6, "free": true})


static func verb(id: String) -> String:
	return {"sd_ac_bird": "Look at it", "sd_ac_mid": "Turn your back" if many() == DOORS.size() and not has("saw") else "Look at it", "sd_ac_me": "Look at it"}.get(id, "")
static func wants(id: String) -> bool:
	if id == "sd_ac_bird": return Sides.at(SIDE.id) == Sides.WAITING
	if not Sides.on(SIDE.id): return false
	for i in DOORS.size(): if id == DOORS[i][0]: return not asked(i)
	return id == "sd_ac_mid" and many() == DOORS.size() and not has("saw") or id == "@" + HER and has("saw") and sunny()


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if not Sides.on(SIDE.id) or g.place.key != "pudding": return false
	for i in DOORS.size():
		if id != DOORS[i][0] or asked(i): continue
		g.lock()
		Sound.play("door", -10.0)
		await g.talk(DOORS[i][1])
		sub()["d"] = int(sub().get("d", 0)) | (1 << i)
		g.loose()
		Sides.found(g, SIDE.id, "%s" % DOORS[i][2] if many() < DOORS.size() else "They're ALL doing it, and none of them knows about the others. What are they running from?")
		return true
	if id == "@" + HER and wants(id) and g.place.folk.has(HER):
		await _shade(s)
		return true
	return false


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("sd_ac_"): return false
	var g := s.g
	match id:
		"sd_ac_bird":
			if Sides.at(SIDE.id) == Sides.WAITING: await _foot(s)
			else: g.bark("It never saw it coming. It was coming for a week.")
		"sd_ac_mid":
			if many() < DOORS.size(): g.bark("There's no house here. There's a number eleven over there, and a number ten over THERE, and nothing in between. They've left a gap.")
			elif has("saw"): g.bark("They've all stopped. They're all pointing here. They didn't use to.")
			else: await _watch(s)
		"sd_ac_me":
			g.bark(["It's my old coat, on a beach umbrella. From behind, it's VERY me.", "Somebody's put a lemonade in its hand. Nobody's ever put a lemonade in mine.", "Number six has moved up. It's right at the front. Nobody saw it do it."][int(sub().get("k", 0)) % 3])
			sub()["k"] = int(sub().get("k", 0)) + 1
	return true


# ================================================================ four inches

static func _foot(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "It's a flamingo. It's been run over."], ["Norb", "...SLOWLY. You can see where it tried to get up."]])
	Sound.play("creak", -4.0, 0.7)
	await g.wait(0.7)
	Sound.play("creak", -4.0, 0.6)
	await g.talk([["Norb", "..."], ["Norb", "There's a HOUSE on my foot."], ["Number 5", "\"...Is somebody UNDER us?\""], ["Norb", "You're PARKED on me!"], ["Number 5", "\"We're not parked. We're not moving. We've never moved. Nobody's said anything about moving.\""], ["Norb", "..."], ["Norb", "I didn't SAY moving."], ["Number 5", "\"...\""]])
	Sound.play("creak", -4.0, 0.8)
	await g.wait(0.6)
	await g.talk([["Norb", "It backed up."], ["Norb", "That's a getaway. That's the slowest GETAWAY I've ever seen."]])
	Sides.begin(g, SIDE.id)
	people(g.place)
	g.loose()


static func _watch(s: Story) -> void:
	var g := s.g
	g.lock()
	g.norb.turn(0.0)
	if not has("tried"): await g.talk([["Norb", "(Right. I'm not looking. I'm just a man in a trench coat, with his BACK turned.)"]])
	sub()["tried"] = 1
	var how := await g.play(Backs.new({}))
	if how <= 0.0:
		await g.talk([["Norb", "(They're waiting me out. They've got wheels. I've only got feet.)"]])
		g.loose()
		return
	await g.talk([["Norb", "It's all of them! It's the whole PARK!"], ["Norb", "..."], ["Norb", "Thirteen homes. All sneaking away. From each other."], ["Norb", "...No. If they were running away, they'd be getting farther apart."]])
	sub()["saw"] = 1
	g.loose()
	Sides.found(g, SIDE.id, "It's all of them. And they're not getting farther apart. They're getting closer.")


static func _shade(s: Story) -> void:
	var g := s.g
	var p := g.place
	var her: Person = p.folk[HER]
	g.lock()
	g.face(her, g.norb)
	g.face(g.norb, her)
	await g.talk([["Norb", "They're MOVING! All of them! Four inches a NIGHT!"], [HER, "Well, sure they are, hon."], ["Norb", "What are they running from?"], [HER, "From? Honey, nobody's running from. Come on. I'll show you."]])
	await g.ui.fade(1.0, 0.4)
	var spot := Vector3(MID[0], 0, MID[1])
	var home := her.position
	g.norb.position = p.nearest_free(spot)
	her.position = p.nearest_free(spot + Vector3(1.8, 0, 0.9))
	g.face(her, g.norb)
	g.face(g.norb, her)
	g.cam(spot + Vector3(0.6, 0.4, 0.6), 8.5)
	g.ui.fade(0.0, 0.4)
	await g.wait(0.5)
	await g.talk([[HER, "There."], ["Norb", "That's grass."], [HER, "It's ten to four, when it comes. It's off the steeple, over at the church. It lands right there. It's about so big."], ["Norb", "What does?"], [HER, "The shade."], ["Norb", "..."], ["Norb", "It says Shady Acres. On the sign."],
		[HER, "And that's all of it. Thirteen homes, and one bit of shade. Nobody wants to be rude. So they've been sneaking up on it."], ["Norb", "At four inches a night?"], [HER, "It's called manners, hon."]]
		+ ([["Norb", "It's snowing."], [HER, "It's not the heat, hon. It's the glare."]] if Seasons.white(p) else []))
	await g.talk([["Norb", "So it isn't a getaway. It's a get-to."], ["Norb", "That's the least..."], [HER, "Stop. Don't move."], ["Norb", "WHAT? What is it?"], [HER, "Look down."], ["Norb", "..."], ["Norb", "That's my shadow."], [HER, "Look at the SIZE of it."], ["Number 1", "\"Is that shade?\""], ["Number 12", "\"How much?\""]])
	var i := await g.ask(["Hold very still", "Hold the coat OPEN"])
	g.hush()
	await g.talk([["Number 10", "\"I'm coming DOWN!\""]] if i == 0 else [["Norb", "It opens."], [HER, "Oh, it opens."]])
	await g.ui.fade(1.0, 0.5)
	var chairs: Array = [[-1.9, 1.3], [-0.6, 2.1], [0.7, 2.2], [-2.4, -0.2], [2.6, -0.3]]
	for k in chairs.size(): p.put("lawnchair", spot.x + chairs[k][0], spot.z + chairs[k][1], [30, 5, -15, 60, -60][k], {}, {"id": "sd_ac_c%d" % k, "name": "A lawn chair", "reach": 0.1, "free": true})
	g.norb.turn(0.3, true)
	if i == 1: g.norb.pose = "cheer"
	g.ui.fade(0.0, 0.5)
	await g.wait(1.0)
	await g.talk([["Norb", "How long do I have to STAND here?"], [HER, "Just till the sun goes down, hon."], ["Norb", "...How long is THAT?"], [HER, "Well, you're pointing at number nine. We'll say when you get to twelve."], ["Norb", "I'm a clock?"], [HER, "You're an acre."], ["Number 10", "\"LEFT a bit!\""], ["Norb", "..."]])
	g.norb.pose = "stand"
	await g.talk([["Norb", "I've got another coat."]])
	await g.ui.fade(1.0, 0.5)
	Sound.play("rustle", -4.0)
	p.remove("sd_ac_mid")
	p.remove("sd_ac_bird")
	p.put("sd_ac_me", MID[0], MID[1], 20, {}, {"id": "sd_ac_me", "name": "Me, more or less", "reach": 1.5})
	g.norb.position = p.nearest_free(spot + Vector3(-1.0, 0, 3.0))
	g.face(g.norb, her)
	g.ui.fade(0.0, 0.5)
	await g.wait(0.7)
	await g.talk([["Norb", "There. It's an old one. It's got my old HAT on."], [HER, "Well, look at that. It's just like having you here."], ["Norb", "It doesn't SAY anything."], [HER, "I know, hon."], ["Number 12", "\"It's PERFECT!\""]])
	await g.ui.fade(1.0, 0.4)
	for k in chairs.size(): p.remove("sd_ac_c%d" % k)
	her.position = home
	g.cam_back()
	Sides.finish(g, SIDE.id)
	g.ui.fade(0.0, 0.4)
	g.loose()
	Purse.earn(g, 20, "Thirteen envelopes. \"FOR THE SHADE.\" Number six's was stuffed full.")


# ================================================================ with his back turned

class Backs extends Mini:
	## He's got his back to them, and whoever's playing hasn't. When a house moves, turn around. A curtain isn't a house, and neither's a cat.
	const HOW := [[2], [0, 3, 5], [0, 1, 2, 3, 4, 5, 6]] # which of them go, each time
	const STILL := ["Nothing. They're standing very still. Like houses.", "Nothing. Somebody whistled.", "Nothing. That one's trying not to laugh."]
	const GOT := ["AHA! Number three! I saw that!", "Three of them! You're all STILL ROLLING!", "It's EVERYBODY! It's the whole ROW!"]
	const GONE := ["They stopped. I FELT them stop.", "Too slow. That's another four inches."]
	const FAKES := ["curtain", "cat", "lamp"]
	const PAINT := ["d8d2c0", "9ab8b0", "c8a878", "b8c0c8", "e0c0b0", "e8d8a0", "c0c8a8"]
	var n := 0
	var left := 1.8 # till something happens
	var going := 0.0 # how long the houses have been going, or 0
	var fake := ""
	var fake_t := 0.0
	var fakes := 1 # before the real one
	var turned := 0.0 # how long he's got left to look
	var won := false
	var told := ""
	var fails := 0
	var slow := 1.0
	var roll := [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]

	func matters() -> int: return 1
	func helped() -> void: slow = 1.6
	func begin() -> void: if Settings.easy: slow = 1.6

	func wide() -> float: return [1.5, 1.25, 1.1][n] * slow # how long they go for

	func step(dt: float) -> void:
		if ended: return
		if turned > 0.0:
			turned -= dt
			if turned <= 0.0: _back()
			return
		if going > 0.0:
			going += dt
			for i: int in HOW[n]: roll[i] += dt * 13.0
			if fmod(going, 0.42) < dt: Sound.play("creak", -14.0, 0.7)
			if going > wide():
				fails += 1
				_say(GONE[fails % 2], false)
			return
		if fake != "":
			fake_t += dt
			if fake_t > 1.1: fake = ""
			return
		left -= dt
		if left > 0.0: return
		if fakes > 0:
			fakes -= 1
			fake = FAKES[randi() % 3]
			fake_t = 0.0
			left = randf_range(0.9, 2.0)
			Sound.play("tick", -16.0)
		else: going = 0.01

	func _say(what: String, right: bool) -> void:
		told = what
		won = right
		turned = 1.9
		going = 0.0
		fake = ""
		Sound.play("good" if right else "bad", -8.0)
		if fails >= 3: slow = maxf(slow, 1.6)

	func _back() -> void:
		if won: n += 1
		if n >= HOW.size():
			n = HOW.size() - 1
			if is_inside_tree(): end(clampf(1.0 - fails * 0.14, 0.25, 1.0))
			else: ended = true
			return
		won = false
		fakes = randi_range(0, 2)
		left = randf_range(0.8, 1.9)

	func press() -> void:
		if turned > 0.0 or ended: return
		if going > 0.1: _say(GOT[n], true)
		else:
			fails += 1
			_say(STILL[fails % 3], false)

	func auto() -> void: if going > 0.3: press()

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif Mini.pressed(e): press()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("I'M NOT LOOKING", "%s when a HOUSE moves" % Controls.key("use") if n < 1 or fails > 1 else "")
		var a := area.position + Vector2(24, 62)
		if acre == null: _acre()
		_move_all()
		acre.show(self, a)
		_norb(a + Vector2(416, 344))
		edges(Rect2(a, Vector2(832, 346)))
		draw_rect(Rect2(a + Vector2(0, 356), Vector2(832, 60)), Color("1c1f20"))
		if turned > 0.0: middle(a + Vector2(416, 394), told, 25, UI.GREEN if won else Color("ffb08a"), Kit.hand)
		else: middle(a + Vector2(416, 394), ["(La la la.)", "(I'm just a man, looking at a fence.)", "(I can hear them not moving.)"][n], 24, UI.TEXT, Kit.hand)
		draw_rect(Rect2(a + Vector2(756, 8), Vector2(76, 28)), Color(0.06, 0.07, 0.08, 0.8))
		for i in 3: draw_circle(a + Vector2(772 + i * 22, 22), 7, Color("4aa85a") if i < n or i == n and won else Color("4a6a7a"))

	var acre: Scenery
	var homes: Array[Node3D] = []
	var wheels: Array[Node3D] = []
	var tom: Node3D
	var light_: Node3D # in number 10
	var eyes_: Node3D # and somebody's in number 3
	var busy_ := true

	func _acre() -> void:
		acre = Scenery.new(self, Vector2(832, 346), 110, {"sky": Looker.sky(Color("a8d0e4")), "night": Looker.dark()})
		acre.ground(Looker.ground(Color("86a85c")), 6, 1.0)
		acre.m.box(acre.floor_at(416, 208), Vector3(11.8, 0.03, 1.0), Looker.ground(Color("c0b498"), 0.6), 12)
		for i in 12: acre.prop("bush" if i % 3 else "tree", 20 + i * 74, 104, {}, i * 50.0, 1.3 if i % 3 else 0.55)
		for i in 7:
			var c := Color(PAINT[i])
			var b := Kit.Mesher.new().box(Vector3(0, 0.66, 0), Vector3(2.5, 0.9, 0.8), c, 9)
			b.box(Vector3(0, 1.13, 0), Vector3(2.6, 0.08, 0.9), Looker.ground(Color("d8d8d4"), 0.9)).box(Vector3(0, 0.18, 0), Vector3(2.4, 0.1, 0.7), Color("5a564e"))
			b.box(Vector3(0.3, 0.57, 0.41), Vector3(0.36, 0.7, 0.04), c.darkened(0.45))
			for x: float in [-0.86, -0.3, 0.88]:
				b.box(Vector3(x, 0.76, 0.405), Vector3(0.44, 0.4, 0.03), Color("f0ece0")).box(Vector3(x, 0.76, 0.42), Vector3(0.36, 0.32, 0.03), Color("2e3a44"))
				for q: float in [-0.14, 0.14]: b.box(Vector3(x + q, 0.76, 0.435), Vector3(0.09, 0.32, 0.02), Color("d8a8a0") if i % 2 else Color("e8e0c8"))
			var h := acre.put(Kit.show(b.done()), Vector3.ZERO)
			h.add_child(Kit.label(Transform3D(Basis.IDENTITY, Vector3(0.3, 0.74, 0.45)), str([1, 3, 5, 8, 10, 11, 12][i]), 0.26, Color("f4e8c0")))
			homes.append(h)
			for x: float in [-0.76, 0.72]:
				var w := Kit.Mesher.new().ball(Vector3.ZERO, Vector3(0.16, 0.16, 0.07), Color("26262a"), 0, 0, 8, 14)
				for q in 2: w.box(Vector3(0, 0, 0.06), Vector3(0.22, 0.045, 0.03) if q else Vector3(0.045, 0.22, 0.03), Color("a8a8b0"))
				wheels.append(Kit.show(w.done()))
				wheels[-1].position = Vector3(x, 0.15, 0.4)
				h.add_child(wheels[-1])
		light_ = Kit.show(Kit.Mesher.new().box(Vector3(-0.3, 0.76, 0.43), Vector3(0.34, 0.3, 0.03), Color("ffd878"), 0, 1.0).done())
		homes[4].add_child(light_)
		var e := Kit.Mesher.new().box(Vector3(0.84, 0.76, 0.445), Vector3(0.2, 0.3, 0.02), Color("22282e"))
		for x: float in [0.79, 0.89]: e.ball(Vector3(x, 0.78, 0.46), Vector3(0.04, 0.045, 0.02), Color.WHITE).ball(Vector3(x, 0.78, 0.48), Vector3(0.017, 0.02, 0.01), Color.BLACK)
		eyes_ = Kit.show(e.done())
		homes[1].add_child(eyes_)
		tom = acre.prop("cat", 60, 208, {"c": "d8823a"}, 90, 1.5)

	func _move_all() -> void:
		var now := going > 0.0 or fake != ""
		if now or busy_:
			for i in 7:
				var x := (34.0 + i * 270 if i < 3 else 10.0 + (i - 3) * 207) + sin(roll[i] * 0.12) * 26.0 + (sin(t * 40.0 + i) * 1.4 if going > 0.0 and i in HOW[n] else 0.0)
				homes[i].position = acre.floor_at(x + 95, 182 if i < 3 else 292) + Vector3(0, Scenery.HIGH, 0)
				for q in 2: wheels[i * 2 + q].rotation.z = -roll[i] * 0.4
			light_.visible = fake == "lamp"
			eyes_.visible = fake == "curtain"
			tom.visible = fake == "cat"
			tom.position = acre.floor_at(60 + fake_t * 330.0, 208) + Vector3(0, Scenery.HIGH + absf(sin(t * 14.0)) * 0.04, 0)
			acre.again()
		busy_ = now

	## Looking at us, till he looks at them.
	func _norb(c: Vector2) -> void:
		Dolls.bust(self, "Norb", c + Vector2(0, -120), 32.0, {"turn": 180.0 if turned > 0.0 else 0.0, "gaze": Vector2(sin(t * 1.7) * 0.15, -0.08), "clip": Rect2(c + Vector2(-160, -300), Vector2(320, 302))})


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("sd_ac_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_ac_mid": pass
		"sd_ac_bird":
			var pink := Color("e07a94")
			m.swept(Vector3(0.0, 0.015, 0.0), 1.9, 1.0)
			m.ball(Vector3(0, 0.06, 0), Vector3(0.26, 0.05, 0.18), pink, 0, 0.03).bar(Vector3(0.22, 0.05, 0), Vector3(0.44, 0.05, -0.16), 0.03, pink, 0, 0.03).ball(Vector3(0.48, 0.06, -0.2), Vector3(0.07, 0.05, 0.06), pink, 0, 0.03).box(Vector3(0.55, 0.05, -0.24), Vector3(0.07, 0.03, 0.03), Color("26242a"))
			for z: float in [-0.05, 0.07]: m.bar(Vector3(-0.22, 0.04, z), Vector3(-0.72, 0.04, z * 2.4), 0.014, Color("8a9298"), 0, 0.03)
			for k in 7: m.box(Vector3(-0.06 + (k % 2) * 0.12, 0.115, -0.15 + k * 0.05), Vector3(0.1, 0.008, 0.022), Color("4a3034"), 0, 0.03)
		"sd_ac_me": # an old coat and an old hat, on a beach umbrella
			m.size = Vector3(0.9, 2.5, 0.9)
			m.cyl(Vector3.ZERO, 0.03, 0.03, 2.5, Color("c8ccd0"), 0, 0, 8).cyl(Vector3(0, 0, 0), 0.34, 0.26, 0.1, Color("8a8880"), 0, 0, 14)
			m.cyl(Vector3(0, 0.35, 0), 0.4, 0.26, 1.0, Color("4a463e"), 0, 0, 12).soft(Vector3(0, 1.38, 0), Vector3(0.66, 0.3, 0.4), 0.12, Color("4a463e"))
			for x: float in [-1.0, 1.0]: m.bar(Vector3(0.3 * x, 1.42, 0), Vector3(0.52 * x, 0.86 if x < 0 else 1.05, 0.16), 0.085, Color("4a463e"))
			m.cyl(Vector3(0.55, 1.05, 0.2), 0.05, 0.06, 0.15, Color("f4e47a"), 0, 0, 10)
			m.cyl(Vector3(0, 1.72, 0), 0.34, 0.34, 0.035, Color("3a332c"), 0, 0.03, 16).cyl(Vector3(0, 1.74, 0), 0.2, 0.17, 0.2, Color("3a332c"), 0, 0.03, 14)
			for k in 8:
				var c := Color("f4f0e4") if k % 2 else Color("e0762a")
				var b := TAU * k / 8.0
				m.bar(Vector3(0, 2.46, 0), Vector3(cos(b) * 1.15, 2.08, sin(b) * 1.15), 0.02, Color("a8acb0"))
				m.at(Vector3(cos(b) * 0.6, 2.27, sin(b) * 0.6), Vector3(0, -rad_to_deg(b), -18)).box(Vector3.ZERO, Vector3(1.18, 0.03, 0.62), c, 0, 0.03).at()
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the getaway, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 14.0
	g.set_hour(14.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("there's something on the empty lot")
		print("ROBOT nobody's moving")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	for q: Array in [BIRD, MID]: if p.path(g.norb.position, p.nearest_free(Vector3(q[0], 0, q[1]))).is_empty(): bad.call("he can't get to %s" % [q])
	if await first(s, "ld_t0"): bad.call("they own up before he's asked")
	await s.use("sd_ac_bird")
	if not Sides.on(SIDE.id): return bad.call("his foot's fine")
	G.follow = SIDE.id
	for id: String in ["sd_ac_bird", "sd_ac_mid"]: await s.use(id)
	if has("saw"): bad.call("he's watched before he's asked")
	for i: int in [2, 0, 1]:
		if note().at == "" or not wants(DOORS[i][0]): bad.call("no arrow to a door")
		g.norb.position = p.nearest_free(p.things[DOORS[i][0]].at if p.things[DOORS[i][0]].has("at") else Vector3(0, 0, 230))
		await s.use(DOORS[i][0])
		if await first(s, DOORS[i][0]): bad.call("they own up twice")
	if many() != DOORS.size(): return bad.call("%d doors" % many())
	note()
	await s.use("sd_ac_mid")
	if not has("saw"): return bad.call("he never catches them")
	note()
	Sides.nip(g, Vector3(-47, 0, 231))
	if not p.folk.has(HER): return bad.call("Darlene's out")
	var was: Vector3 = p.folk[HER].position
	G.hour = 22.0
	if await first(s, "@" + HER): bad.call("there's shade at night")
	G.hour = 14.0
	await s.use("@" + HER)
	if Sides.at(SIDE.id) != Sides.DONE: return bad.call("it isn't over")
	if g.busy != 0 or g.norb.pose != "stand" or not p.things.has("sd_ac_me") or p.things.has("sd_ac_c0") or p.things.has("sd_ac_mid"): bad.call("he's stuck, or somebody's still sitting there")
	if p.folk.has(HER) and p.folk[HER].position.distance_to(was) > 1.0: bad.call("Darlene hasn't gone home")
	for i in 3: await s.use("sd_ac_me")
	for how in 3: # somebody who waits for it, half a second behind, somebody who only presses, and somebody who never does
		var worst := 0
		var most := 0
		for go in 6:
			var m := Backs.new({})
			m.begin()
			for k in 4000:
				if m.ended: break
				if how == 0 and m.going > 0.5 or how == 1 and k % 25 == 0: m.press()
				m.step(0.02)
			worst = maxi(worst, m.fails)
			most = maxi(most, 3 if m.ended else m.n)
			if how == 0 and not m.ended: bad.call("he can't catch them")
			m.free()
		if how == 0 and worst > 0: bad.call("half a second's too slow")
		if how == 1 and worst < 4: bad.call("he needn't look")
		if how == 2 and most > 0: bad.call("they own up by themselves")
	print("ROBOT an acre")
	G.extra.erase("sides")

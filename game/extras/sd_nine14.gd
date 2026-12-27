class_name SdNine14
extends RefCounted
## Nine Fourteen. The night the power's out there's a truck on Maple Street, and a temp who isn't allowed to throw the switch till he's
## written down why it went. Nobody did anything much. They all did it at once. SPOILERS: docs/spoilers/bigday-SPOILERS.md
##
## Only the blackout hands it out (bigday.gd). It can be seen through later on as well: by then the lights are on, but they're borrowed.
## Sides.sub("sd_nine14"): asked {who: 1}, form (it's filled in).

const SIDE := {"id": "sd_nine14", "n": 43, "long": true, "title": "Nine Fourteen", "sticker": "television",
	"lead": "The whole town went out at 9:14, all at once. The man with the switch can't throw it till somebody tells him why.",
	"truth": "Dr. Lance went to a commercial, and the whole town got up for a snack. Every one of them thought they were the only one."}
const FACTS := ["When a big soccer match ends in England, a million people put the kettle on at the same time. There's a man whose JOB is to see it coming.",
	["night", "A light switch has only got two positions. That's more than most people will ADMIT to."]]
const CHET := "Chet, by the truck"
const AT := [56.6, 43.3]
const TRUCK := [61.4, 41.0]
const BOARD := [58.0, 43.6]
const ENOUGH := 3

const ASK := {
	"Wanda": [["Norb", "What did you turn on at nine fourteen?"], ["Wanda", "Is that when it was? I'd just put the coffee on, sugar. Both pots."], ["Norb", "Why both?"], ["Wanda", "Dr. Lance had gone to a commercial. I've got two minutes, and one pot won't do me till the end."]],
	"Dot": [["Norb", "What did you turn on at nine fourteen?"], ["Dot", "Burrito."], ["Norb", "You turned on a burrito?"], ["Dot", "Microwave. Takes a minute fifty."], ["Norb", "Why right then?"], ["Dot", "Commercials are two."]],
	"Mrs. Hendershot": [["Norb", "Have you got anything written down for nine fourteen?"], ["Mrs. Hendershot", "9:14. Kettle on. 9:14. Lights out."], ["Norb", "Nothing in between?"], ["Mrs. Hendershot", "I write quickly, dear, but not that quickly. They'd only just gone to the soap commercial. I always boil during the soap."]],
	"Mom": [["Norb", "Mother, where were you at nine fourteen?"], ["Mom", "In the kitchen, hon. I was making popcorn."], ["Norb", "Can anybody back that up?"], ["Mom", "The popcorn can. Dr. Lance was just about to open the door, and they stopped for a commercial."], ["Norb", "What was BEHIND the door?"], ["Mom", "Well, I'll never know now, will I?"]],
	"Kiran": [["Norb", "How many TVs were on at nine fourteen?"], ["Kiran", "All of them, man. They've been on since Monday, though. That's not it."], ["Norb", "What did you turn on that was new?"], ["Kiran", "The nacho machine. You've got to do it in the commercials, dude, or you miss Dr. Lance."]],
	"Sheriff Buckley": [["Norb", "Where were you at nine fourteen, Sheriff?"], ["Sheriff Buckley", "Am I being questioned, son?"], ["Norb", "EVERYBODY is."], ["Sheriff Buckley", "Fair enough. I was warming up a slice of pie at the station. Dr. Lance had stopped for a commercial."]]}
const GOT := {"Wanda": "Wanda: two pots of coffee, in the commercials.", "Dot": "Dot: one burrito. A minute fifty. Commercials are two.", "Mrs. Hendershot": "Mrs. Hendershot: the kettle. She boils during the soap.",
	"Mom": "Mom: popcorn. Dr. Lance was about to open the door.", "Kiran": "Kiran: a nacho machine. You do it in the commercials.", "Sheriff Buckley": "The Sheriff: pie, in the microwave. Dr. Lance had stopped for a commercial."}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func asked() -> Dictionary:
	if not sub().has("asked"): sub()["asked"] = {}
	return sub().asked
static func enough() -> bool: return asked().size() >= ENOUGH
static func can(_p: Place) -> bool: return Sides.at(SIDE.id) != Sides.NONE
static func out() -> bool: return BigDay.kind() == "dark"


static func note() -> Dictionary:
	if sub().has("form"): return {"hint": "The form's filled in. Now somebody's got to bring the town back up. The switches are by the truck, on Maple Street, at the corner of Spoon Lane.", "at": "sd_ni_board"}
	if enough(): return {"hint": "I know why it went. Back to Chet, and his truck. Maple Street, at the corner of Spoon Lane.", "at": "@" + CHET}
	return {"hint": "What did everybody turn ON at 9:14? Ask any three. Mother's at home, Mrs. Hendershot's next door, the Sheriff's on Maple Street, and there's Wanda, Dot and Kiran. (%d of %d.)" % [asked().size(), ENOUGH]}


static func got() -> Array:
	var l: Array = ["It all went at 9:14. The needle went all the way up, and then there wasn't a needle."]
	for who: String in asked(): l.append(GOT.get(who, ""))
	if sub().has("form"): l.append("CAUSE: TOGETHER.")
	return l


static func people(p: Place) -> void: _set_out(p, true)


## Not in front of his eyes, unless he's only just got here.
static func _set_out(p: Place, now := false) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Game.me == null or Game.me.norb == null: return
	var on := Sides.at(SIDE.id) in [Sides.WAITING, Sides.ON]
	var far := Game.me.norb.position.distance_to(Vector3(AT[0], 0, AT[1]))
	if on and not p.things.has("sd_ni_truck") and (now or far > 16.0):
		BigDay.plugged(p.put("sd_ni_truck", TRUCK[0], TRUCK[1], 90, {}, {"id": "sd_ni_truck", "name": "A truck from Pudding Power & Light", "reach": 1.6}))
		BigDay.plugged(p.put("sd_ni_board", BOARD[0], BOARD[1], 0, {}, {"id": "sd_ni_board", "name": "The switches", "reach": 1.5, "free": true}))
	elif not on and p.things.has("sd_ni_truck") and far > 30.0:
		p.remove("sd_ni_truck")
		p.remove("sd_ni_board")
	if not p.folk.has(CHET) and on and far < 45.0:
		var a := p.nearest_free(Vector3(AT[0], 0, AT[1]))
		p.person("Chet", a.x, a.z, 200, "hold", CHET)
		p.things["@" + CHET].name = "Chet"
	elif p.folk.has(CHET) and (far > 55.0 or not on and far > 25.0): p.drop(CHET)


static func no_cars(p: Place, at: Vector3) -> bool: return p.things.has("sd_ni_truck") and at.distance_to(Vector3(AT[0], 0, AT[1])) < 40.0


static var _t := 0.0
static func tick(g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0 or g.place.key != "pudding" or Sides.at(SIDE.id) == Sides.NONE: return
	_t = 0.5
	_set_out(g.place)


static func verb(id: String) -> String: return {"sd_ni_truck": "Look at the truck", "sd_ni_board": "Bring the town back" if sub().has("form") and Sides.on(SIDE.id) else "Look at the switches"}.get(id, "")


static func wants(id: String) -> bool:
	if id == "@" + CHET: return Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and enough() and not sub().has("form")
	if id == "sd_ni_board": return Sides.on(SIDE.id) and sub().has("form")
	return Sides.on(SIDE.id) and not enough() and id.begins_with("@") and ASK.has(id.substr(1)) and not asked().has(id.substr(1))


static func chat(s: Story, who: String) -> Array:
	if not Sides.on(SIDE.id) or enough() or not ASK.has(who) or asked().has(who): return []
	return [["\"What did you turn on at 9:14?\"", func() -> void: await _ask(s, who)]]


static func _ask(s: Story, who: String) -> void:
	await s.g.talk(ASK[who])
	asked()[who] = 1
	Sides.found(s.g, SIDE.id, GOT[who])
	if enough(): await s.g.talk([["Norb", "Three people. Three snacks. One commercial."], ["Norb", "...How many people are there in this town?"]])


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "sd_ni_truck":
		g.bark(Fresh.of(["\"PUDDING POWER & LIGHT.\" Under that it says, \"ALSO SOCKS.\"", "The keys are in it. The engine's running. He doesn't know how to stop it."]))
		return true
	if id == "sd_ni_board":
		if Sides.on(SIDE.id) and sub().has("form"): await _board(s)
		else: g.bark("Eight switches, and a needle. I'm not touching it. Not without a form.")
		return true
	if id != "@" + CHET: return false
	if Sides.at(SIDE.id) == Sides.WAITING: await _met(s)
	elif Sides.on(SIDE.id) and sub().has("form"): await _board(s)
	elif Sides.on(SIDE.id) and enough(): await _cause(s)
	elif Sides.on(SIDE.id): await g.talk([["Chet", "Is it something we can fit in a box? The box is about this big."]])
	else: g.bark("Good night. ...Is it night?", g.place.folk[CHET])
	return true


static func _met(s: Story) -> void:
	var g := s.g
	await g.talk([["Chet", "Don't touch anything! I haven't touched anything."], ["Norb", "Are you the power company?"], ["Chet", "Since four o'clock. I'm from the temp agency. They had me down for socks."], ["Norb", "And they gave you the truck?"], ["Chet", "The phone rang, and I was the only one in the building. So I said hello."]])
	if out(): await g.talk([["Norb", "Can you turn it back on?"], ["Chet", "There's a switch for it. But I've got to fill in the form first, or the switch won't go."]])
	else: await g.talk([["Norb", "The lights came back. You're done."], ["Chet", "Those are borrowed. The next county lent us some. They'd like it back, and ours won't go on till I've done the form."]])
	await g.talk([["Norb", "What does it want to know?"], ["Chet", "\"CAUSE.\" And under that it says, \"DO NOT WRITE 'UNKNOWN'.\""], ["Norb", "So it's happened before."], ["Chet", "All I know is it was fourteen minutes past nine. The needle went all the way up, and then there wasn't a needle."],
		["Norb", "Something in this town took all of it. In one go."], ["Chet", "Could you ask people? I can't leave the truck. I don't know how to turn it off."]])
	Sides.begin(g, SIDE.id)


static func _cause(s: Story) -> void:
	var g := s.g
	await g.talk([["Chet", "Did you find out what it was?"]])
	while true:
		g.lock()
		s.right = 2 if g.robot else -1
		var i := await g.ask(["Somebody's got a MACHINE", "It was my mother's popcorn", "It was everybody"])
		s.right = -1
		g.hush()
		g.loose()
		if i == 0: await g.talk([["Chet", "What kind of machine?"], ["Norb", "A big one. It hums."], ["Chet", "...Did anybody SAY they had a machine?"], ["Norb", "They said they had a burrito, or something like it."]])
		elif i == 1: await g.talk([["Chet", "One bag of popcorn?"], ["Norb", "She shakes it."], ["Chet", "It'd have to be a bag about the size of a bank."], ["Norb", "...It was the small bag."]])
		else: break
	await g.talk([["Norb", "It wasn't one big thing. It was everybody's small thing, all at once."], ["Chet", "On purpose?"], ["Norb", "Dr. Lance went to a commercial, and the whole town stood up."], ["Chet", "So they were all at home, on their own, doing the same thing."],
		["Norb", "And every one of them thought it was just them."], ["Chet", "..."], ["Chet", "There's only room in the box for one word."], ["Norb", "Give me the pen."], ["Chet", "\"TOGETHER.\""], ["Chet", "...It's gone green. It TOOK it."]])
	sub()["form"] = 1
	Sides.found(g, SIDE.id, "CAUSE: TOGETHER. The form's happy. Now it wants the town brought back a street at a time.")
	await g.talk([["Chet", "It says to go slowly, or everybody's toaster comes on at once. Have you ever done this?"], ["Norb", "I've got nine things on one outlet."], ["Chet", "Then you'd better do it."]])
	await _board(s)


static func _board(s: Story) -> void:
	var g := s.g
	var score := await g.play(Switches.new())
	if score <= 0.0: return
	g.lock()
	var dark := out()
	Sound.play("clunk")
	BigDay.restore(g)
	Sides.put(SIDE.id, Sides.DONE)
	await g.wait(1.6 if dark else 0.4)
	if dark: await g.talk([["Norb", "Look at that. It's coming back one street at a time."], ["Chet", "Did we do that?"], ["Norb", "We gave it permission."]])
	else: await g.talk([["Chet", "It's on ours now. You can't tell any difference."], ["Norb", "I can. Ours has a warmer hum."]])
	await g.talk([["Chet", "What do I do now?"], ["Norb", "You go home."], ["Chet", "That was my first day."], ["Norb", "How was it?"], ["Chet", "Dark."]])
	g.loose()
	Sides.put(SIDE.id, Sides.ON)
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 20, "From the county. \"For services to the box marked CAUSE.\"")


# ================================================================ bringing it back

class Switches extends HandsOn.Hands:
	## Each street takes a big gulp when it comes on, and then settles down to a sip. Too many gulps at once, and the last few go off again.
	const STREETS := [["MAPLE", 0.30, 0.08], ["GRAVY", 0.46, 0.1], ["BISCUIT", 0.2, 0.06], ["CUSTARD", 0.24, 0.07], ["SPOON", 0.14, 0.04], ["FORK", 0.17, 0.05], ["DOWNTOWN", 0.56, 0.13], ["EAST SIDE", 0.38, 0.09]] # the gulp, the sip
	const KETTLES := ["Somebody's put the kettle on.", "That's a toaster. That's TWO toasters.", "Everybody's setting their clocks.", "That's my mother's popcorn."]
	var on: Array = [] # how long each has been on, or -1
	var sel := 0
	var trips := 0
	var shut := 0.0 # while it's tripped
	var extra := 0.0
	var next := 5.0
	var needle := 0.0
	var held := 0.0

	func matters() -> int: return 1

	func teach() -> Array:
		return ["Turn on all eight streets. Each one pushes the needle up, and then it settles back down.", "The bar under a switch is how big a push it gives.", "If the needle gets to the red, the last ones go off again. Wait for it to drop."]

	func begin() -> void:
		for i in STREETS.size(): on.append(-1.0)
		say("Eight streets. One needle. No pressure.")

	## Every time it trips, a few more people think to unplug the waffle iron.
	func gulp(i: int) -> float: return float(STREETS[i][1]) * Settings.by(0.75, 1.0) * maxf(0.4, 1.0 - 0.12 * trips)

	func load_() -> float:
		var l := extra
		for i in on.size(): if on[i] >= 0.0: l += float(STREETS[i][2]) + gulp(i) * exp(-float(on[i]) / 1.5)
		return l

	func auto() -> void:
		if shut > 0.0: return
		for i: int in [6, 1, 7, 0, 3, 2, 5, 4]:
			if on[i] < 0.0:
				if load_() + gulp(i) + float(STREETS[i][2]) < 0.9:
					sel = i
					throw()
				return

	func throw() -> void:
		if shut > 0.0 or ended: return
		if on[sel] >= 0.0:
			Sound.play("tick", -8.0, 0.8)
			return
		on[sel] = 0.0
		Sound.play("clunk", -4.0, 0.9 + 0.05 * sel)
		if load_() >= 1.0: _trip()

	func _trip() -> void:
		trips += 1
		shut = 1.3
		extra = 0.0
		var l := range(on.size()).filter(func(i: int) -> bool: return on[i] >= 0.0)
		l.sort_custom(func(a: int, b: int) -> bool: return on[a] < on[b])
		for i in l.size(): if i < (2 if trips < 3 else 1): on[l[i]] = -1.0
		Sound.play("static", -4.0)
		say(Fresh.of(["Too much! They've gone off again.", "That's the red. The red's bad.", "They'd only just reset their clocks. ...They're unplugging things. That'll help."]), Color("ffb0a0"))

	func step(dt: float) -> void:
		said_t += dt
		needle = lerpf(needle, 0.0 if shut > 0.0 else minf(1.05, load_()), 1.0 - exp(-dt * 9.0))
		if ended or t < 0.6: return
		shut = maxf(0.0, shut - dt)
		extra = maxf(0.0, extra - dt * 0.09)
		for i in on.size(): if on[i] >= 0.0: on[i] += dt
		next -= dt
		if next <= 0.0 and shut <= 0.0 and Settings.level > 0:
			next = randf_range(5.0, 8.0)
			extra += 0.12
			if said_t > 1.5: say(KETTLES.pick_random())
			if load_() >= 1.0: _trip()
		var s := Controls.stick()
		held = maxf(0.0, held - dt)
		if s.length() < 0.4: held = 0.0
		elif held <= 0.0 and not robot:
			held = 0.24
			sel = posmod(sel + int(signf(s.x)), 8) if absf(s.x) > absf(s.y) else posmod(sel + 4, 8)
			Sound.play("tick", -14.0)
		if on.all(func(a: float) -> bool: return a > 0.5):
			say("All eight. The whole town's on.", UI.GREEN)
			end(maxf(0.45, 1.0 - 0.14 * trips), 1.3)

	func spot(i: int) -> Vector2: return pic().position + Vector2(120.0 + (i % 4) * 200.0, 204.0 + (i / 4) * 110.0)

	func _input(e: InputEvent) -> void:
		if ended or robot: return
		if e is InputEventMouse:
			var at := mouse_at(e)
			for i in on.size(): if absf(at.x - spot(i).x) < 92.0 and absf(at.y - spot(i).y) < 54.0: sel = i
		if t > 0.6 and Mini.pressed(e):
			get_viewport().set_input_as_handled()
			throw()

	func _draw() -> void:
		frame("BRING THE TOWN BACK", "%s chooses a street, %s turns it on. Keep the needle out of the red." % [Controls.sides(), Controls.key("use")])
		var r := pic()
		var a := r.position
		draw_rect(r, Color("10141c"))
		Solid.table(self, r.grow(-6), Color("5a6a62"), 17, Color("3c4a44"))
		var dial := a + Vector2(420, 134)
		draw_circle(dial, 116.0, Color("20262a"))
		draw_circle(dial, 109.0, Color("f0e8d0"))
		draw_arc(dial, 91.0, PI, PI + PI * 0.7, 30, Color("5aa06a"), 14.0)
		draw_arc(dial, 91.0, PI + PI * 0.7, PI + PI * 0.9, 16, Color("e0b040"), 14.0)
		draw_arc(dial, 91.0, PI + PI * 0.9, TAU, 12, Color("d0402e"), 14.0)
		draw_rect(Rect2(dial + Vector2(-120, 12), Vector2(240, 108)), Color("5a6a62"))
		var way := PI + PI * clampf(needle * 0.9, 0.0, 1.0) + (sin(t * 50.0) * 0.02 if needle > 0.85 else 0.0)
		draw_line(dial, dial + Vector2.from_angle(way) * 95.0, Color("1c1c22"), 5.0)
		draw_circle(dial, 11.0, Color("1c1c22"))
		if shut <= 0.0 and on[sel] < 0.0: # where it would go, if he threw it now
			var to := PI + PI * clampf((load_() + gulp(sel) + float(STREETS[sel][2])) * 0.9, 0.0, 1.0)
			ringed(dial + Vector2.from_angle(to) * 91.0, 9.0, 0, TAU, 20, Color("d0402e") if to >= PI + PI * 0.9 else Color("2a6a3a"), 4.0)
		for i in on.size():
			var c := spot(i)
			var lit: bool = on[i] >= 0.0
			draw_rect(Rect2(c - Vector2(90, 50), Vector2(180, 100)), Color("2a3230"))
			draw_rect(Rect2(c - Vector2(86, 46), Vector2(172, 92)), Color("4a5650") if not lit else Color("6a6a44"))
			words(c + Vector2(-20, -24), STREETS[i][0], 19, Color("fff0b0") if lit else Color("d8dcd4"))
			draw_rect(Rect2(c + Vector2(-78, 18), Vector2(110, 12)), Color("1c2220"))
			draw_rect(Rect2(c + Vector2(-78, 18), Vector2(110.0 * gulp(i) / 0.56, 12)), Color("e08a3a"))
			draw_rect(Rect2(c + Vector2(48, -34), Vector2(28, 68)), Color("1a1e20"))
			draw_rect(Rect2(c + Vector2(46, -32 if lit else 6), Vector2(32, 26)), Color("ffd860") if lit else Color("a0a8a4"))
			if i == sel: draw_rect(Rect2(c - Vector2(93, 53), Vector2(186, 106)), UI.AMBER, false, 5.0)
		dots(a + Vector2(26, 26), 8, func(i: int) -> Color: return UI.GREEN if i < on.filter(func(q: float) -> bool: return q >= 0.0).size() else Color("2a3230"), 22.0, 7.0)
		strip()

	func words(at: Vector2, s: String, px: int, c: Color) -> void: shout(at, s, px, c)


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("sd_ni_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match kind:
		"sd_ni_truck": # it goes toward +z
			m.size = Vector3(1.9, 2.0, 4.8)
			var c := Color("d8a832")
			m.box(v.call(0, 0.5, -0.1), Vector3(1.7, 0.18, 4.6), Color("2a2c30"))
			m.soft(v.call(0, 1.12, 1.35), Vector3(1.8, 1.1, 1.5), 0.12, c).soft(v.call(0, 0.86, 2.2), Vector3(1.74, 0.6, 0.6), 0.1, c)
			m.box(v.call(0, 1.42, 1.98), Vector3(1.5, 0.42, 0.34), Color("26333c"), 0, 0.02)
			for x: float in [-1.0, 1.0]:
				m.box(v.call(x * 0.905, 1.4, 1.35), Vector3(0.02, 0.42, 0.9), Color("26333c"))
				m.box(v.call(x * 0.84, 1.0, -1.1), Vector3(0.18, 0.86, 3.0), c).box(v.call(x * 0.94, 1.06, -1.1), Vector3(0.012, 0.3, 2.9), Color("f0ece0"))
				m.say(v.call(x * 0.955, 1.06, -1.1), Vector3(0, 90 * x, 0), "PUDDING POWER & LIGHT", 0.17, Color("2a3a5a"), "bold").say(v.call(x * 0.945, 0.76, -1.1), Vector3(0, 90 * x, 0), "ALSO SOCKS", 0.11, Color("2a3a5a"), "bold")
				for z: float in [-1.5, 1.5]: m.at(v.call(x * 0.82, 0.38, z), Vector3(0, 0, 90)).cyl(v.call(0, -0.13, 0), 0.38, 0.38, 0.26, Color("1c1c20"), 0, 0, 14).cyl(v.call(0, -0.14, 0), 0.2, 0.2, 0.28, Color("b8bcc0"), 0, 0, 12).at()
				m.box(v.call(x * 0.62, 0.86, 2.51), Vector3(0.28, 0.2, 0.03), Color("fff0c0"), 0, 1.8).box(v.call(x * 0.7, 0.8, -2.42), Vector3(0.2, 0.16, 0.03), Color("d83a2a"), 0, 1.0)
			m.box(v.call(0, 0.7, -1.1), Vector3(1.6, 0.12, 3.0), Color("8a8e92"))
			m.cyl(v.call(0, 0.75, -0.9), 0.24, 0.2, 0.5, Color("e8e4d8"), 0, 0, 12).bar(v.call(0, 1.25, -0.9), v.call(0.1, 2.0, -2.1), 0.09, Color("e8e4d8")).bar(v.call(0.1, 2.0, -2.1), v.call(0, 2.25, 0.4), 0.07, Color("e8e4d8"))
			m.soft(v.call(0, 2.1, 0.75), Vector3(0.6, 0.62, 0.6), 0.08, Color("f0ece0"))
			m.cyl(v.call(0, 1.68, 1.4), 0.1, 0.09, 0.14, Color("ffa030"), 0, 1.8, 10)
			m.light(v.call(0, 1.5, 3.4), Color("ffecc0"), 1.6, 7.0)
		"sd_ni_board":
			m.size = Vector3.ZERO
			m.box(v.call(0, 0.5, 0), Vector3(0.1, 1.0, 0.1), Color("6a6e72")).soft(v.call(0, 1.25, 0), Vector3(0.86, 0.8, 0.26), 0.05, Color("5a6a62"))
			m.box(v.call(0, 1.25, 0.14), Vector3(0.74, 0.68, 0.02), Color("39443f")).at(v.call(0, 1.42, 0.15), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.13, 0.13, 0.02, Color("f0e8d0"), 0, 0.5, 14).at()
			for i in 8: m.box(v.call(-0.27 + (i % 4) * 0.18, 1.16 - (i / 4) * 0.16, 0.16), Vector3(0.07, 0.11, 0.03), Color("d8dcd4")).ball(v.call(-0.2 + (i % 4) * 0.18, 1.16 - (i / 4) * 0.16, 0.16), Vector3(0.016, 0.016, 0.016), Color("ff5a3a"), 0, 1.6, 4, 6)
			m.light(v.call(0, 1.7, 0.7), Color("ffe0a0"), 1.2, 4.0)
		_: return false
	return true


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: nine fourteen, " + t)
	var s := g.story
	for late: bool in [false, true]:
		G.extra.erase("sides")
		G.extra.erase("bigday")
		await g.go("pudding", "porch")
		g.set_hour(21.5 if not late else 10.0, true)
		Sides.put(SIDE.id, Sides.WAITING)
		if not late: BigDay.box()["on"] = "dark"
		Sides.nip(g, Vector3(56.4, 0, 60.4))
		Sides.nip(g, Vector3(56.6, 0, 44.5))
		if not g.place.folk.has(CHET): return bad.call("he isn't there")
		for id: String in ["@" + CHET, "sd_ni_board", "sd_ni_truck"]:
			var at: Vector3 = g.place.things[id].at
			if g.place.nearest_free(at + Vector3(0, 0, 1.2)).distance_to(at) > float(g.place.things[id].reach) + 0.3: bad.call("he can't get up to %s" % id)
		await s.use("@" + CHET)
		var l: Array = ASK.keys().slice(3) if late else ASK.keys().slice(0, 3)
		for who: String in l:
			if chat(s, who).size() != 1: bad.call("%s has no idea" % who)
			else: await chat(s, who)[0][1].call()
		await s.use("@" + CHET)
		if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over: %s" % sub())
		if not late:
			for i in 30: if BigDay.box().on != "": BigDay.tick(g, 0.5)
			if BigDay.kind() != "": bad.call("the lights never came back")
		if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("sides")
	G.extra.erase("bigday")

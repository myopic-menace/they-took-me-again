class_name SdNoon
extends RefCounted
## Until Noon. The sundial in Custard Park has lost its pointer, and somebody has to stand in for it till noon, in the sun, and not move.
## He can't do it without zinc on his nose, and that's for sale (gear.gd). SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_noon"): told (she's asked), stood (he's done it), way ("tin" straight, or "leaning"), k (talks since).

const SIDE := {"id": "sd_noon", "n": 1.4, "title": "Until Noon", "sticker": "idea",
	"lead": "The sundial in Custard Park's lost its pointer. So nobody in town can prove it's noon. Not ONE person.",
	"truth": "I stood in for a clock. Twice. The first time I was eight, and I leaned."}
const HESTER := "Hester Mott"
const NAMES := {HESTER: "e8c8e0"}
const LOOKS := {HESTER: {"skin": "ecd0be", "hair": "e8e4dc", "hair_style": "bun", "dress": "8a6a9a", "pat": 4, "coat": "c8a8c0", "glasses": "d8b04a", "tall": 0.86}}
const FACTS := ["Noon's when your shadow's shortest. So that's when there's the least evidence of you.", "A sundial's the only clock with no parts. It's also the only clock that stops for LUNCH if a cloud does."]
const DIAL := "pk_sundial"
const LOOK := {
	"none": ["The pointer's gone. Now it's a birdbath that disappoints birds.", "\"I COUNT ONLY THE SUNNY HOURS.\" It isn't counting anything. It's a table."],
	"tin": ["It's a little tin man in a hat. He's standing up very straight. He's telling the truth.", "It's me. I'm two inches thick at the shoes, and I'm never late.", "I went by at three, and I was still standing here."],
	"leaning": ["It's a little tin man in a hat. He's leaning. He's seen something.", "It's me. I'm nine minutes early, and it's official.", "It's nine minutes early. The kids all know. They're not going to say anything, and neither am I."]}
const AFTER := {
	"tin": [[[HESTER, "He's kept perfect time all week, dear. I've had to change my watch."], ["Norb", "What do you do at night?"], [HESTER, "I tell him he can go home."]],
		[["Norb", "How did the school take it?"], [HESTER, "One little girl wrote me a letter. \"Dear Sundial. How COULD you.\""], ["Norb", "What did you tell her?"], [HESTER, "I said it was the sun."]]],
	"leaning": [[[HESTER, "The bell went early again today. Off they all ran."], ["Norb", "Did anybody notice?"], [HESTER, "The principal looked at his watch, and then he looked at his sandwich."]],
		[[HESTER, "A man from the state came by. He said my dial's nine minutes out."], ["Norb", "What did you say?"], [HESTER, "I said, \"Compared to what?\" He's still in the car, dear. He's thinking."]]]}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func at(p: Place) -> Vector3: return p.things[DIAL].at
static func hand() -> String: return "" if Sides.at(SIDE.id) == Sides.NONE else str(sub().get("way", "none"))


static func can(p: Place) -> bool:
	return p.key == "pudding" and p.things.has(DIAL) and p.things.has("ge_zinc") and p.nearest_free(at(p) + Vector3(1.5, 0, 0.6)).distance_to(at(p) + Vector3(1.5, 0, 0.6)) < 1.0


static func note() -> Dictionary:
	if not Gear.has("zinc"): return {"hint": "I'd burn. She says to get zinc, for my nose. It's $%d at Pill Hill Drugs, on Gravy Boulevard, downtown." % Gear.price("zinc"), "at": "ge_zinc"}
	return {"hint": "I've got the zinc. She's by the sundial, in Custard Park. It's got to be a dry day, before one o'clock.", "at": "@" + HESTER}


static func got() -> Array:
	return ["The wind had the pointer off the sundial. Hester Mott needs to know where noon is, or the new one goes on crooked.", "At noon, a shadow's as short as it gets. So somebody has to stand up there in the SUN, and not move, till it is."] \
		+ (["It's me. She looked at me standing there, and she knew."] if Sides.at(SIDE.id) != Sides.DONE else ["N.P., age 8. In pencil, on the bottom. He leaned."])


# ================================================================ the dial

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not p.things.has(DIAL): return
	_hand(p)
	if not p.folk.has(HESTER):
		var a := p.nearest_free(at(p) + Vector3(1.5, 0, 0.6))
		p.person(HESTER, a.x, a.z, 270)


## The same sundial, with whatever's on top of it these days.
static func _hand(p: Place) -> void:
	var how := hand()
	if p.get_meta("sd_no_hand", "") == how: return
	p.set_meta("sd_no_hand", how)
	var a := at(p)
	p.remove(DIAL)
	p.put(DIAL, a.x, a.z, 0, {"hand": how}, Streets.u(DIAL, "The sundial", LOOK[how]))
	p._mark_paths()


static func wants(id: String) -> bool: return id == "@" + HESTER and (Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and Gear.has("zinc"))


static func use(s: Story, id: String) -> bool:
	if id != "@" + HESTER: return false
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk(AFTER[hand()][k % 2])
	elif not sub().has("told"): await _ask(s)
	elif not Gear.need(g, "zinc"): await g.talk(Fresh.of([[[HESTER, "Not without something on your nose, dear. I can see the lamp through your ears."]], [[HESTER, "The drugstore has it. Speak up in there. HE will."]]]))
	else: await _noon(s)
	return true


static func _ask(s: Story) -> void:
	var g := s.g
	await g.talk([[HESTER, "You there. In the coat. Don't move."], ["Norb", "I've got rights."], [HESTER, "Well, don't move while you're having them."], [HESTER, "Oh, that's very good. You don't even sway."], ["Norb", "I practice."],
		[HESTER, "Hester Mott. I look after the sundial. The wind's had the pointer off it, so now it's only a table."], ["Norb", "WHO took it?"], [HESTER, "The wind, dear."], ["Norb", "That's who I'd send."],
		[HESTER, "My nephew's making me a new one. But I've got to show him where noon is, or he'll put it on crooked. And the school rings for lunch by this dial. It always has."], ["Norb", "Can't you look at a clock?"], [HESTER, "A clock only knows what the other clocks told it."], ["Norb", "..."], ["Norb", "I've been saying that for years."],
		[HESTER, "At noon, a shadow's as short as it ever gets. So I need something tall to stand up there. I'll put a spoon in the grass at the end of its shadow, and another, and another. The shortest one's noon."], ["Norb", "And the something's me."], [HESTER, "I tried a rake. It wandered."],
		["Norb", "How long would I be up there?"], [HESTER, "Forty minutes, dear. In the sun."], ["Norb", "The sun? In the middle of the day?"], [HESTER, "That's where they keep it."], ["Norb", "I don't tan, ma'am. I go off, like milk."]])
	sub()["told"] = true
	Sides.begin(g, SIDE.id)
	if Gear.has("zinc"): await g.talk([[HESTER, "Then you'll want something on your nose."], ["Norb", "I've GOT something on my nose. It's zinc."], [HESTER, "Is it? I thought you'd had bad news."], [HESTER, "Well, then. Come and see me when you're ready to stand about."]])
	else:
		await g.talk([[HESTER, "Then get some zinc for your nose. The drugstore has it. I'm not cooking a man on my own sundial."]])
		Gear.need(g, "zinc")


# ================================================================ up on it

static func _noon(s: Story) -> void:
	var g := s.g
	if g.weather.amount > 0.3:
		await g.talk([[HESTER, "Not in this, dear. There's no shadow. As far as the dial's concerned, today hasn't happened."]])
		return
	if g.hour < 10.4 or g.hour > 12.1:
		var late := g.hour > 12.1
		await g.talk([[HESTER, "You've missed it, dear. There'll be another one tomorrow. They're very regular." if late else "You're early. Noon's not till noon."]])
		var i := await g.ask(["Wait for noon", "Come back later"])
		g.hush()
		if i == 1: return
		g.lock()
		await g.ui.fade(1.0, 0.6)
		g.set_hour(11.0, true)
		await g.wait(0.4)
	else:
		g.lock()
		await g.ui.fade(1.0, 0.6)
	var p := g.place
	var a := at(p)
	var from := p.nearest_free(a + Vector3(-1.0, 0, 1.0))
	if p.folk.has(HESTER): g.face(p.folk[HESTER], a)
	g.norb.position = a + Vector3(0, 0.88, 0)
	g.norb.turn(PI * 0.5, true)
	g.cam(a + Vector3(0.6, 0.8, 0), 6.0)
	await g.ui.fade(0.0, 0.6)
	await g.talk([[HESTER, "There. Mind the two."], ["Norb", "What happens if I step on the two?"], [HESTER, "Then it's three."], [HESTER, "Now. Whatever you see, and whatever you hear, don't do a thing about it."], ["Norb", "Ma'am, that's my whole week."]])
	var how := await g.play(Still.new())
	await g.ui.fade(1.0, 0.4)
	g.norb.position = from
	if p.folk.has(HESTER): g.face(g.norb, p.folk[HESTER])
	g.cam_back()
	if how <= 0.0:
		await g.ui.fade(0.0, 0.4)
		await g.talk([["Norb", "I've got to come down. My knees have started talking to each other."], [HESTER, "Whenever you like, dear. It does it every day."]])
		g.loose()
		return
	g.set_hour(12.2, true)
	await g.ui.fade(0.0, 0.6)
	await _found(s)
	g.loose()


static func _found(s: Story) -> void:
	var g := s.g
	await g.talk([[HESTER, "That's the one! That's the short one. That's noon!"], ["Norb", "I can't feel my face."], [HESTER, "It's still there, dear. It's gone pink around the edges."], [HESTER, "Now, that ought to be right on top of the old line. And it's..."], [HESTER, "Oh."], ["Norb", "What?"],
		[HESTER, "The old line's over here. It's been nine minutes early."], [HESTER, "But I drew that myself. In 1992. The wind had the pointer that time, too."], ["Norb", "So who stood in for it?"], [HESTER, "A little boy. He was on his own, and he wasn't doing anything. He was awfully good at it."], [HESTER, "He only moved the once. I made a note of it, under the plate. Hold this, dear."]])
	Sound.play("creak", -8.0)
	await g.talk([["...", "(It's in pencil. \"NOON. HELD BY N.P., AGE 8. LEANED.\")"], ["Norb", "..."], ["Norb", "That's me."], [HESTER, "Well, of course it is. You haven't changed your coat."],
		["Norb", "I had to lean! There was something UP there! It was round, and it was shiny, and it was looking straight at me!"], [HESTER, "At noon."], ["Norb", "..."], ["Norb", "It was the sun."], [HESTER, "It was the sun, dear."],
		["Norb", "So the school's been ringing for lunch..."], [HESTER, "Nine minutes early. And they ring them back in by the clock. So that's nine extra minutes, every day, for twenty six years."], ["Norb", "I just thought it was a good school."],
		[HESTER, "Well, my nephew's coming at one. He can put the new pointer on straight. Or he can put it on the way you stood."]])
	var i := await g.ask(["\"Put it on straight.\"", "\"Put it on leaning.\""])
	g.hush()
	if i == 0: await g.talk([["Norb", "Straight. There ought to be one clock in this town that hasn't been gotten to."], [HESTER, "And the nine minutes?"], ["Norb", "It was a good run. If anybody asks, tell them it was the sun."]])
	else: await g.talk([["Norb", "Leaning."], [HESTER, "It'll be wrong, dear."], ["Norb", "There's three hundred kids out there with nine minutes nobody knows about. I'm not turning them in."]])
	await g.talk([["Norb", "What's he making it out of?"], [HESTER, "Tin. He's very quick, once he's got something to trace."], ["Norb", "What's he going to trace?"], [HESTER, "Don't move."]])
	sub()["way"] = "tin" if i == 0 else "leaning"
	await g.ui.fade(1.0, 0.5)
	Sound.play("creak", -10.0, 1.6)
	g.set_hour(13.4, true)
	_hand(g.place)
	await g.wait(0.5)
	await g.ui.fade(0.0, 0.6)
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 14, "From a lady who keeps the time. It's mostly quarters.")


# ================================================================ standing still

class Still extends Mini:
	## The one small game that's lost by playing it. Somebody asks him to press something every few seconds, and he mustn't.
	const EACH := 4.6 # seconds
	const COAX := [ # what it says he can do, what he says if he does, and what he thinks when he hasn't
		["Say good morning", "Good MORNING!", "He said good morning. I said nothing. I've never felt so powerful."],
		["Scratch your nose", "Ahh.", "It's stopped itching. It's gone to find somebody weaker."],
		["Pick up the $5", "It's a coupon.", "That was five dollars. Or it was bait."],
		["Shoo", "Shoo! ...It's come back with a friend.", "He's still up there. He thinks I'm a statue. That's the best review I've ever had."],
		["Answer the phone", "Hello? ...They hung up. They were COUNTING on me.", "Nobody calls a park. Nobody I'd want to talk to."],
		["Take a bow", "She hasn't said so. That wasn't even her.", "I nearly fell for that. I had one knee bent."],
		["Look up", "It's round! It's shiny! It's LOOKING at me!", "There's something round and shiny up there. ...I'm not looking."]]
	const TUT := ["The shadow's jumped, dear. I've got to pull up a spoon.", "That was your whole elbow.", "We'll have that bit again.", "The rake got farther than this."]
	var n := 0
	var been := 0.0 # how long he's stood through this one
	var oops := 0.0 # and how much longer he's got to be sorry for
	var slips := 0
	var here := 0 # slips at this one
	var last := ""
	var kind := 1.0

	func matters() -> int: return 1
	func teach() -> Array: return ["Stand still until noon.", "That means don't press anything, whatever it says you can press."]
	func helped() -> void: kind = 0.7
	func begin() -> void: if Settings.easy: kind = 0.7
	func auto() -> void: pass

	func far() -> float: return (n + clampf(been / (EACH * kind), 0.0, 1.0)) / COAX.size()
	func score() -> float: return clampf(1.0 - slips * 0.12, 0.3, 1.0)

	func step(dt: float) -> void:
		if ended: return
		if oops > 0.0:
			oops -= dt
			return
		var was := been
		been += dt
		if n == 4 and fmod(been, 1.5) < fmod(was, 1.5): Sound.play("ring", -8.0)
		if been >= EACH * kind or here >= 3:
			last = COAX[n][2]
			n += 1
			been = 0.0
			here = 0
			Sound.play("tick", -10.0)
			if n >= COAX.size():
				n = COAX.size() - 1
				been = EACH * kind
				Sound.play("good", -6.0)
				end(score())

	func slip() -> void:
		if ended or oops > 0.0 or t < 0.8 or been < 0.7: return
		slips += 1
		here += 1
		oops = 2.4
		been = 0.0
		last = ""
		Sound.play("bad", -8.0)

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif Mini.pressed(e) or ["g_left", "g_right", "g_up", "g_down"].any(func(a: String) -> bool: return e.is_action_pressed(a)): slip()
		else: return
		get_viewport().set_input_as_handled()

	var park: Scenery
	var him: Person
	var her: Person
	var jogger: Person
	var bird: Node3D
	var sun: DirectionalLight3D
	var _lit := -1.0
	var _spoons := 0

	func _park() -> void:
		park = Scenery.new(self, Vector2(832, 346), 120, {"sky": Looker.sky(Color("a8d0e4")), "tilt": 34.0})
		park.ground(Sides.ground(Color("6a9450")), 6, 3.0)
		for q: Array in [[60, 150, "tree"], [180, 128, "pine"], [640, 130, "tree"], [780, 156, "tree"]]: park.prop(q[2], q[0], q[1])
		for q: Array in [[120, 236, 0], [720, 240, 1], [70, 318, 2], [776, 326, 3]]: park.prop("pk_roses", q[0], q[1], {"n": q[2]})
		park.prop("pk_sundial", 416, 296, {"hand": "none"}, 0.0, 1.25)
		him = park.person("Norb", 416, 296)
		him.position.y += 1.1
		her = park.person(HESTER, 566, 286, 240)
		jogger = park.person("Jogging Man", -40, 214, 90)
		jogger.speed = 3.0
		bird = Node3D.new()
		var m := Kit.Mesher.new()
		m.ball(Vector3(0, 0.09, 0), Vector3(0.09, 0.08, 0.15), Color("8a94a4")).ball(Vector3(0, 0.2, 0.1), Vector3(0.05, 0.055, 0.05), Color("5a6478")).box(Vector3(0, 0.19, 0.17), Vector3(0.02, 0.02, 0.06), Color("e8a83a")).box(Vector3(0, 0.1, -0.17), Vector3(0.09, 0.02, 0.12), Color("5a6478"))
		bird.add_child(Kit.show(m.done()))
		park.put(bird, him.position - Vector3(0, Scenery.HIGH, 0) + Vector3(0, him.tall * 1.95, 0), 60.0)
		sun = park.view.find_children("*", "DirectionalLight3D", true, false)[0]

	## The real sun, going around, so it's his real shadow. A spoon goes in at the end of it now and then.
	func _shine() -> void:
		if jogger.visible: # good morning
			jogger.visible = n == 0 and oops <= 0.0
			jogger.position.x = park.floor_at(lerpf(-60.0, 900.0, been / (EACH * kind)), 214).x
			park.again()
		var k := far()
		if oops > 0.0: k = maxf(0.0, k - 0.05 * sin(oops * 5.0))
		if absf(k - _lit) < 0.003 and _lit >= 0.0: return
		_lit = k
		sun.rotation_degrees = Vector3(-lerpf(36.0, 58.0, k), lerpf(62.0, 6.0, k), 0)
		bird.visible = n == 3 and oops <= 0.0
		if int(k * 10.0) > _spoons:
			_spoons = int(k * 10.0)
			var d := -sun.basis.z
			var foot := him.position
			foot.y = Scenery.HIGH
			var tip := foot + Vector3(d.x, 0, d.z) * (2.9 / maxf(0.2, -d.y))
			var m := Kit.Mesher.new()
			m.bar(Vector3.ZERO, Vector3(0, 0.3, 0), 0.02, Color("d8dce4"), 0, 0.2).ball(Vector3(0, 0.37, 0), Vector3(0.06, 0.09, 0.025), Color("e8ecf4"), 0, 0.2)
			park.put(Kit.show(m.done()), tip - Vector3(0, Scenery.HIGH, 0))
		park.again()

	func _draw() -> void:
		frame("STAND STILL", "Don't press anything.   [%s] get down" % Controls.key("back") if n < 1 else "%s Get down" % Controls.key("back"))
		if park == null: _park()
		_shine()
		var a := area.position + Vector2(24, 62)
		park.show(self, a)
		bar(a + Vector2(16, 14), 220, far(), UI.AMBER)
		shout(a + Vector2(290, 30), "Noon", 20, UI.TEXT)
		var c: Array = COAX[n]
		var k := been / (EACH * kind)
		if n == 2 and oops <= 0.0: # five dollars, going by
			var q := a + Vector2(lerpf(-30, 850, k), 262 + sin(been * 5.0) * 16.0)
			draw_set_transform(q, sin(been * 4.0) * 0.5)
			draw_rect(Rect2(-24, -12, 48, 24), Color("7aa870"))
			draw_rect(Rect2(-20, -8, 40, 16), Color("4a7a48"), false, 2.0)
			draw_circle(Vector2.ZERO, 6, Color("c8dcb8"))
			draw_set_transform(Vector2.ZERO)
			edges(Rect2(a, Vector2(832, 346)))
		if n == 5 and oops <= 0.0 and been > 0.6: # it looks just like the real thing
			shout(a + Vector2(416, 92), "YOU DID IT!", 44, UI.AMBER, Kit.title)
		if n == 6 and oops <= 0.0:
			var glow := 0.6 + 0.4 * sin(been * 6.0)
			draw_circle(a + Vector2(600, 40), 30, Color("fff4b0", 0.35 * glow))
			draw_circle(a + Vector2(600, 40), 18, Color("fff8d0"))
		if oops > 0.0:
			shout(a + Vector2(416, 226), "\"%s\"" % c[1], 26, UI.TEXT, Kit.hand)
			middle(a + Vector2(416, 384), "\"%s\"" % TUT[(slips - 1) % TUT.size()], 26, Color("e8c8e0"), Kit.hand)
		else:
			if been > 0.7 or n > 0 and been > 0.4: shout(a + Vector2(416, 222), "%s %s" % [Controls.key("use"), c[0]], 28 + int(sin(been * 5.0) * 1.5), UI.TEXT)
			if last != "" and been < 3.6: middle(a + Vector2(416, 384), "(%s)" % last, 24, UI.TEXT, Kit.hand)


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: until noon, " + t)
	var s := g.story
	for k: String in ["sides", "gear"]: G.extra.erase(k)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p): return bad.call("there's no sundial, or no zinc")
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	if hand() != "none" or p.path(g.norb.position, p.nearest_free(p.folk[HESTER].position + Vector3(0, 0, 1.0))).is_empty(): bad.call("he can't get to her")
	Extras.box("purse")["cash"] = 0
	g.set_hour(15.0, true)
	await s.use("@" + HESTER)
	if not Sides.on(SIDE.id): return bad.call("she isn't asking")
	if note().at != "ge_zinc" or not p.things.has("ge_zinc"): bad.call("nothing says where the zinc is")
	await s.use("@" + HESTER)
	if hand() != "none": bad.call("he did it with nothing on his nose")
	Gear.give("zinc")
	Weather.force = "rain"
	g.weather.kind = "rain"
	g.weather.amount = 1.0
	await s.use("@" + HESTER)
	if Sides.at(SIDE.id) == Sides.DONE: bad.call("it was noon in the rain")
	Weather.force = ""
	g.weather.amount = 0.0
	if not wants("@" + HESTER): bad.call("no arrow back to her")
	for i in 8: # he may say he'll come back later
		if Sides.at(SIDE.id) != Sides.DONE: await s.use("@" + HESTER)
	if Sides.at(SIDE.id) != Sides.DONE or hand() not in ["tin", "leaning"]: return bad.call("it's never noon")
	if g.busy != 0 or absf(g.norb.position.y) > 0.01: bad.call("he's still up there")
	for w: String in ["leaning", "tin"]:
		sub()["way"] = w
		people(p)
		for i in 3: await s.use(DIAL)
		for i in 2: await s.use("@" + HESTER)
	for how in 3: # somebody who does nothing, somebody who can't help it, and somebody who's leaning on the button
		var m := Still.new()
		m.begin()
		var secs := 0.0
		while not m.ended and secs < 200.0:
			m.t += 0.05
			secs += 0.05
			m.step(0.05)
			if how == 2 or how == 1 and m.here == 0 and m.been > 1.5: m.slip()
		if not m.ended or how == 0 and m.slips != 0 or how == 0 and secs > 40.0: bad.call("player %d is up there for %d seconds, %d slips" % [how, secs, m.slips])
		m.free()
	print("ROBOT it was the sun")
	for k: String in ["sides", "gear"]: G.extra.erase(k)

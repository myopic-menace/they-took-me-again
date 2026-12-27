class_name RoastLine
extends RefCounted
## SPOILERS. Strangers keep calling about somebody small who's been in the tub since last night. He's a turkey. They're all turkeys, and they've got Norb's number on them.
## And hers was on his posters, the wrong way around, for six years. Whichever they had, she told them to cover it with foil.

const BRAD := "Brad, out of breath"

const CASES := [
	{"id": "roast", "from": 4, "sticker": "drumstick", "tell": 2, "title": "Twenty Two Pounds", "lead": "Strangers keep calling the house. They all ask the same thing. \"He's been in the tub since last night. Is he READY?\" ...Ready for what?",
		"stops": [
			{"at": "phone", "place": "pudding", "hint": "The telephone's in the house. It'll ring again. It's rung four times since breakfast.", "got": "They've got a man in a bathtub. He's twenty two pounds, he's tied by the legs, and he's been buttered.",
				"talk": [[null, "ring"], ["Norb", "Talk."], ["A caller", "Hi! He's been in the tub since last night. Is he ready?"], ["Norb", "Ready for what?"], ["A caller", "Well, for tonight. There's ten of us coming."], ["Norb", "..."], ["Norb", "Who IS this?"], ["A caller", "He's still a little hard in the middle."], ["Norb", "So am I, lady. What do you want?"],
					[null, "slam"], ["Norb", "They've got somebody. They've got him in a tub. Next time it rings, I'm going to be ready. I've got a form."]],
				"mini": "turns:form", "then": [["Norb", "Twenty two pounds. Tied by the legs. They've BUTTERED him, and he still won't say where the bag is."], ["Norb", "That's the bravest man I've ever heard of."]]},
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "There's a man being held in a bathtub. That's one for the Sheriff.", "got": "Dale's got one in the CELL, under a towel. He says they're half price, at Spoon & Save.",
				"talk": [["Norb", "Dale. There's a hostage. He's in a tub. He's very small."], ["Sheriff Buckley", "Keep your voice down, son. I've got one resting."], ["Norb", "You've got one what?"], ["Sheriff Buckley", "In the cell. He's got a towel on him. Nobody touches him for half an hour."], ["Norb", "What did he DO?"], ["Sheriff Buckley", "He was in there since six this morning. He's earned it."],
					["Norb", "You're IN on it. How did you get mixed up in this, Dale?"], ["Sheriff Buckley", "They're half price, son. At Spoon & Save."], ["Norb", "..."], ["Norb", "HALF price?"]]},
			{"at": "@" + BRAD, "place": "pudding", "hint": "Spoon & Save. It's the grocery store, downtown, where Ladle Lane meets Noodle Street. They're selling them HALF PRICE, and there's somebody out front, yelling.", "got": "They're turkeys. They're all turkeys. And somebody's put my phone number on them.",
				"talk": [["Brad", "BRO! They got OUT! I hit a bump, and the whole cart went over!"], ["Norb", "How many?"], ["Brad", "Three! They just washed the lot, bro! They're not STOPPING!"], ["Norb", "They've made a BREAK for it! Which way did they turn?"], ["Brad", "They don't turn! They're frozen SOLID!"], ["Norb", "Those poor little men. Give me that broom."]],
				"mini": "turns:slide", "then": [["Norb", "You're SAFE, sir. It's all over. I'm just going to take this net off your..."], ["Norb", "..."], ["Norb", "Brad. This man's a turkey."], ["Brad", "...Yeah, bro."], ["Norb", "Are they all turkeys?"], ["Brad", "What did you think they were?"], ["Norb", "..."],
					["Norb", "There's a sticker on him. \"QUESTIONS? CALL THE ROAST LINE.\" ...Brad. That's MY number."]]},
			{"at": "rl_pole", "place": "pudding", "hint": "There's a pole in front of Spoon & Save, and there's a poster on it. It's one of mine.", "got": "My posters have had the wrong number on them for six years. I fixed this one on Sunday, with a pen.",
				"talk": [["Norb", "This is my poster. I put up two hundred of them, six years ago. I was out here on Sunday, fixing it."], ["Norb", "\"IS IT BIG? IS IT ROUND? IS IT WARM? DON'T TOUCH IT. CALL...\""], ["Norb", "They'd printed the last two numbers backward. I only just saw it. I've put it right, with a pen."],
					["Norb", "Six years, and nobody ever called. I thought they'd all stopped looking up."], ["Norb", "..."], ["Norb", "So who's been getting the wrong one?"]]}],
		"at": "@Goldie", "place": "pudding", "hint": "There's a lady in front of Spoon & Save, at a folding table, with a telephone. The sign says \"THE ROAST LINE\".", "talk": [["Goldie", "The Roast Line. Go ahead, caller."], ["Norb", "I'm standing right here."], ["Goldie", "Go ahead, caller."], ["Norb", "Your turkeys have MY number on them."], ["Goldie", "Do they? I wondered. It's been so quiet today. I've only had the other kind."]],
		"q": ["You're tapping my phone. With poultry", "The turkeys are trying to reach ME", "Somebody copied it off my poster"], "right": 2,
		"wrong": ["I wouldn't know how, caller. It's a very small plug.", "They'd have been in touch before now, caller.", ""],
		"after": [["Goldie", "The store lost my card. So Kenny ran out front, and there it was, on the pole. \"IS IT BIG? IS IT ROUND? IS IT WARM? DON'T TOUCH IT.\" He figured that was me."], ["Norb", "That's about SAUCERS!"], ["Goldie", "It's good advice, though."],
			["Norb", "And till Sunday, it had the wrong number on it. It said five five five, oh one seven four."], ["Goldie", "..."], ["Goldie", "That's mine, caller."], ["Norb", "..."], ["Norb", "So for six years, if anybody saw something over the barn..."], ["Goldie", "They got me. About one a night. \"It's big, it's round, it's glowing, and it's just sitting there.\""],
			["Norb", "And what did you tell them?"], ["Goldie", "What I tell everybody. Don't open it up to look. Cover it with foil. Give it twenty minutes."], ["Norb", "..."], ["Norb", "That's perfect."], ["Goldie", "It's always gone by then."], ["Goldie", "Could you hold the fort, caller? I've been needing the bathroom since ten."]],
		"encore": {"mini": "turns:jacks", "then": [[null, "ring"], ["Norb", "Roast Line. Go ahead, caller."], ["Mom", "Hello. I've got one that's been downstairs for thirty four years. How do I know when he's done?"], ["Norb", "Is he brown on top?"], ["Mom", "He's got a hat on."], ["Norb", "Cover him with foil, and give him..."], ["Mom", "He's done that himself."], ["Norb", "..."], ["Norb", "MOTHER?"], ["Mom", "Supper's at six, hon."]]},
		"truth": "One lady's been telling this whole county the same three things for six years. Don't open it up to look. Cover it with foil. Give it twenty minutes. It works on a turkey, and it works on a saucer.",
		"end": "We've left the numbers the way they are. She takes the lights, and I take the birds. I told a man twenty minutes a pound. He asked me how you WEIGH one. It was over his garage.",
		"post": ["NO SMALL MEN IN DANGER", "Sheriff explains turkeys to resident", "Fears that a man was being held in bathtubs all over town were put to rest on Maple Street, by a label. The Sheriff did have one in his cell at the time, under a towel. It has since been released, with potatoes."]},
]

const FACTS := ["A twenty pound turkey takes four DAYS to thaw in the refrigerator. That's longer than anybody's ever stayed at our house."]
const NAMES := {"A caller": "b0a8c8", "Goldie": "e8c060"}
const LOOKS := {"Goldie": {"skin": "c89070", "hair": "d8d4cc", "hair_style": "bun", "top": "c8902a", "sleeves": "c8902a", "legs": "5a4a4a", "glasses": "4a3a30", "tall": 0.95}}
## The front of the store, on the sidewalk.
const DESK := [200.6, 146.2]
const POLE := [224.6, 146.6]
const SPILT := [219.4, 146.9]


static func at() -> int: return int(G.cases.get("roast", 0)) if G.hero == "Norb" else -1


static func people(p: Place) -> void:
	if p.key != "pudding" or at() < 0 or not Cases.is_open("roast") or not Streets.out("grocery") or p.folk.has(BRAD): return
	put_out(p)


static func put_out(p: Place) -> void:
	p.person("Goldie", DESK[0], DESK[1] - 0.25, 0, "stand")
	p.person("Brad", SPILT[0], SPILT[1], 0, "arms", BRAD)
	if p.things.has("rl_pole"): return # his things stay where they are when people are put back
	p.put("rl_desk", DESK[0], DESK[1] + 0.6, 0, {}, {"id": "rl_desk", "name": "A folding table", "look": "\"THE ROAST LINE. ANY BIRD, ANY DAY.\" There's one phone, and the cord goes in through the mail slot.", "reach": 1.6})
	p.put("rl_pole", POLE[0], POLE[1], 0, {}, {"id": "rl_pole", "name": "One of my posters", "look": "\"IS IT BIG? IS IT ROUND? IS IT WARM?\" I wrote that. It still gives me a chill.", "reach": 1.8})
	p.put("rl_cart", SPILT[0] + 1.7, SPILT[1] - 0.5, 0, {}, {"id": "rl_cart", "name": "A cart, on its side", "look": "One of its wheels wanted to go somewhere else. It went.", "reach": 1.6})


static var _wait := 0.0


## It can turn up while he's in town, but not right in front of him, unless he's on his way.
static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0: return
	_wait = 1.0
	if g.place.key != "pudding" or g.busy > 0 or at() < 0 or g.place.folk.has(BRAD): return
	if G.follow == "roast" or g.norb.position.distance_to(Vector3(212.0, 0, 146.0)) > 24.0: people(g.place)


static func use(s: Story, id: String) -> bool:
	if id == "@Goldie": await s.g.talk([["Goldie", "The Roast Line. Go ahead, caller."], ["Norb", "I haven't called."], ["Goldie", "Take your time, caller."]])
	elif id == "@" + BRAD: await s.g.talk([["Brad", "They were half price, bro. Nobody TELLS you what a turkey weighs."]])
	else: return false
	return true


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"rl_desk":
			m.size = Vector3(1.7, 1.2, 0.7)
			m.box(Vector3(0, 0.74, 0), Vector3(1.6, 0.05, 0.66), Color("e8e0d0"))
			for x: float in [-0.7, 0.7]: m.bar(Vector3(x, 0, -0.24), Vector3(x, 0.72, 0.24), 0.035, Color("7a7a80")).bar(Vector3(x, 0, 0.24), Vector3(x, 0.72, -0.24), 0.035, Color("7a7a80"))
			m.box(Vector3(0.46, 0.8, 0.02), Vector3(0.3, 0.09, 0.24), Color("c83a30")).bar(Vector3(0.3, 0.89, 0.02), Vector3(0.62, 0.89, 0.02), 0.06, Color("a82a24"))
			m.box(Vector3(-0.4, 0.785, 0.0), Vector3(0.34, 0.03, 0.26), Color("f8f4ea"))
			m.box(Vector3(0, 0.5, 0.335), Vector3(1.5, 0.42, 0.02), Color("c8902a")).say(Vector3(0, 0.5, 0.35), Vector3.ZERO, "THE ROAST LINE", 0.17, Color("fff4e0"))
		"rl_pole":
			m.size = Vector3(0.5, 2.6, 0.5)
			m.cyl(Vector3(0, 1.3, 0), 0.08, 0.07, 2.6, Color("6a5a48"))
			m.box(Vector3(0, 1.35, 0.1), Vector3(0.62, 0.8, 0.02), Color("f0e48a"))
			m.say(Vector3(0, 1.6, 0.115), Vector3.ZERO, "IS IT BIG?\nIS IT ROUND?", 0.1, Color("2a2420")).say(Vector3(0, 1.3, 0.115), Vector3.ZERO, "CALL", 0.11, Color("2a2420"))
			m.box(Vector3(0, 1.12, 0.115), Vector3(0.44, 0.09, 0.005), Color("c83a30"))
		"rl_cart":
			m.size = Vector3(1.1, 0.8, 0.8)
			var steel := Color("a8acb4")
			for y: float in [0.06, 0.34, 0.62]:
				for z: float in [-0.32, 0.32]: m.bar(Vector3(-0.5, y, z), Vector3(0.46, y, z), 0.022, steel)
			for x: float in [-0.5, -0.18, 0.14, 0.46]:
				for z: float in [-0.32, 0.32]: m.bar(Vector3(x, 0.06, z), Vector3(x, 0.62, z), 0.022, steel)
			for y: float in [0.06, 0.62]: m.bar(Vector3(0.46, y, -0.32), Vector3(0.46, y, 0.32), 0.022, steel)
			m.bar(Vector3(-0.56, 0.34, -0.36), Vector3(-0.56, 0.34, 0.36), 0.05, Color("c83a30"))
			for z: float in [-0.22, 0.22]: m.cyl(Vector3(0.62, 0.34, z), 0.07, 0.07, 0.04, Color("2a2a30"))
		_: return false
	return true


## One of them, from above, and which way his legs are. In his wrapper, with a net on, or done.
static func bird(c: Mini, p: Vector2, big: float, spin := 0.0, done := false) -> void:
	var key := "bird_done" if done else "bird"
	if not c.has_meta(key):
		var skin := Color("c87a2c") if done else Color("e6ebf0")
		var dark := Color("8a4a18") if done else Color("b4c0cc")
		var b := Kit.Mesher.new().ball(Vector3(-0.05, 0.26, 0), Vector3(0.42, 0.26, 0.32), skin, 0, 0, 9, 16).ball(Vector3(-0.16, 0.36, 0), Vector3(0.28, 0.2, 0.24), skin.lightened(0.05))
		for z: float in [-1.0, 1.0]:
			b.bar(Vector3(0.18, 0.22, z * 0.2), Vector3(0.5, 0.26, z * 0.12), 0.12, skin, 0, 0, 9, 0.07).ball(Vector3(0.56, 0.27, z * 0.12), Vector3.ONE * 0.08, Color("f8f0e0"))
			b.ball(Vector3(-0.08, 0.26, z * 0.33), Vector3(0.18, 0.09, 0.1), dark)
		c.set_meta(key, Scenery.alone(c, Kit.show(b.done()), Vector2(140, 110), {"tilt": 58.0}))
	c.draw_set_transform(p, spin, Vector2.ONE * big)
	(c.get_meta(key) as Scenery).stand(c, Vector2(0, 14))
	c.draw_set_transform(Vector2.ZERO)



# ================================================================ a form for it
class Form extends Turns.Desk:
	## calls: [[what they say, [what the box on the form is, [three things he could put], which one it was, what he says to each]], ...]
	var call := 0
	var box_ := -1 # -1 while they're still talking
	var pick := 0
	var got: Array = [] # [box, what he put]
	var talk_ := 0.0
	var done := false

	func begin() -> void:
		said = o.get("ask", "")
		Sound.play("ring", -6.0)

	func auto() -> void:
		if box_ < 0: down()
		else: put_(field()[2])

	func field() -> Array: return o.calls[call][1 + box_]

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(36, 236 + i * 60), Vector2(420, 50))

	func _input(e: InputEvent) -> void:
		if ended or done or hush > 0.0: return
		var w := way(e)
		if w != Vector2i.ZERO: pick = posmod(pick + w.x + w.y, 3)
		elif e is InputEventMouseMotion:
			for i in 3: if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if box_ < 0: down()
			elif e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			else: put_(pick)

	func down() -> void:
		if talk_ < 0.5: return
		box_ = 0
		pick = 0
		Sound.play("bonk", -8.0)
		said = o.down[call]
		good = true

	func put_(i: int) -> void:
		var f := field()
		if i != f[2]:
			say(f[3][i], false)
			return
		got.append([f[0], f[1][i]])
		say(f[3][i])
		Sound.play("paper", -4.0)
		pick = 0
		box_ += 1
		if box_ + 1 < o.calls[call].size(): return
		box_ = -1
		call += 1
		talk_ = 0.0
		hush = 1.0
		if call < o.calls.size(): return
		call -= 1
		done = true
		said = o.won
		Sound.play("stamp")
		end(marks(), 5.5)

	func step(dt: float) -> void:
		super(dt)
		if hush <= 0.0 and box_ < 0 and not done:
			if talk_ == 0.0 and call > 0: Sound.play("ring", -6.0)
			talk_ += dt

	func _draw() -> void:
		frame(o.title, "" if done else ("%s: hang up, and write it down" % Controls.key("use") if box_ < 0 else "%s: look     %s: write it" % [Controls.key("move"), Controls.key("use")]))
		Solid.table(self, Rect2(area.position + Vector2(16, 54), Vector2(848, 376)), Color("7a5e42"))
		var sheet := Rect2(area.position + Vector2(490, 66), Vector2(356, 352)) if not done else Rect2(area.position + Vector2(200, 62), Vector2(480, 360))
		draw_rect(Rect2(sheet.position + Vector2(5, 6), sheet.size), Color(0, 0, 0, 0.3))
		draw_rect(sheet, Color("f4eed8"))
		block(Rect2(sheet.position + Vector2(10, 8), Vector2(sheet.size.x - 20, 34)), o.head, 25, Color("a82a24"), Kit.bold, true)
		var n := 0
		var wide := sheet.size.x - 28
		for c: Array in o.calls:
			for i in c.size() - 1:
				var y := sheet.position.y + 50 + n * 50
				block(Rect2(sheet.position.x + 14, y, wide, 18), c[1 + i][0], 15, Color("6a6256"), Kit.bold)
				draw_line(Vector2(sheet.position.x + 14, y + 44), Vector2(sheet.end.x - 14, y + 44), Color("b8b09a"), 1.5)
				if n < got.size(): block(Rect2(sheet.position.x + 20, y + 16, wide, 28), got[n][1], 24, Color("23407a"), Kit.hand)
				n += 1
		if done: return speaks(436)
		var ph := area.position + Vector2(70, 128) # the phone, off the hook while they're on it
		Solid.stand(self, "phone", ph + Vector2(0, 50), 1.0, func(c: Solid) -> void:
			c.deep = 34.0
			c.draw_rect(Rect2(-38, -44, 76, 44), Color("c83a30"))
			c.deep = 6.0
			c.disc(Vector2(0, -21), 16, Color("f4e8d0"))
			for k in 8: c.disc(Vector2(0, -21) + Vector2.from_angle(k * TAU / 9.0) * 11, 2.6, Color("6a5a4a")), {"pitch": 24.0})
		var up := Vector2(sin(t * 40.0) * 2.0, -30) if box_ < 0 and hush <= 0.0 else Vector2(0, 4)
		Solid.stand(self, "receiver", ph + up, 1.0, func(c: Solid) -> void:
			c.draw_line(Vector2(-32, -4), Vector2(32, -4), Color("a82a24"), 14)
			for x: float in [-35.0, 35.0]: c.draw_circle(Vector2(x, 2), 12, Color("a82a24")), {"low": 18.0, "pitch": 20.0})
		if box_ < 0 and hush <= 0.0:
			var b := Rect2(area.position + Vector2(124, 70), Vector2(346, 170))
			paper(b, Color("fbf8f0"))
			block(b.grow(-12), o.calls[call][0], 25, INK, Kit.hand, true)
		elif box_ >= 0:
			block(Rect2(area.position + Vector2(124, 100), Vector2(330, 110)), field()[0], 30, Color("f4e8d0"), Kit.bold, true)
			for i in 3:
				var r := spot(i)
				paper(r, Color("efe8d2"), i == pick)
				block(r.grow_individual(-12, -4, -12, -4), field()[1][i], 25, INK, Kit.hand, true)
		speaks(436)


# ================================================================ they're getting away
class Slide extends Turns.Desk:
	## Three of them, over a wet parking lot, one after another. Sweep in front and he goes farther. Push him up or down, or he misses the cart.
	const FROM := 70.0
	const GOAL := 690.0
	const MOUTH := 46.0
	var on := 0
	var x_ := FROM
	var y_ := 0.0
	var v := 0.0
	var vy := 0.0
	var spin := 0.0
	var sweep := false
	var in_ := 0
	var rest := 0.0 # after one's stopped
	var done := false
	var shut := false # he's in
	var bot := false
	var ready_ := 3.5 # he's got to find the broom first

	func begin() -> void:
		said = o.get("ask", "")
		go()

	func go() -> void:
		x_ = FROM
		y_ = [-46.0, 58.0, -20.0][on]
		v = [268.0, 252.0, 238.0][on]
		vy = 0.0
		shut = false
		rest = 0.0
		Sound.play("whoosh", -8.0)

	func auto() -> void: bot = true

	func _input(e: InputEvent) -> void:
		if ended or done: return
		if Mini.pressed(e):
			get_viewport().set_input_as_handled()
			sweep = true
			ready_ = 0.0
		elif e.is_action_released("g_use") or e is InputEventMouseButton and not e.pressed and e.button_index == MOUSE_BUTTON_LEFT: sweep = false

	func push() -> float:
		if bot: return clampf(-y_ * 0.08 - vy * 0.06, -1.0, 1.0)
		return Input.get_axis("g_up", "g_down")

	func step(dt: float) -> void:
		super(dt)
		if done: return
		if ready_ > 0.0 and not bot:
			ready_ -= dt
			return
		if rest > 0.0:
			rest -= dt
			if rest > 0.0: return
			on += 1
			if on >= 3:
				done = true
				say(o.won if in_ > 0 else o.lost)
				end(0.5 + in_ / 6.0, 4.0)
			else: go()
			return
		if bot: sweep = x_ + v * v / 164.0 < GOAL
		v = maxf(0.0, v - (40.0 if sweep else 82.0) * dt)
		vy = clampf(vy + (push() * 210.0 + sin(x_ * 0.011 + on * 2.0) * 46.0) * dt, -90.0, 90.0) * (1.0 - 0.9 * dt)
		if v < 2.0: vy = 0.0
		x_ += v * dt
		y_ = clampf(y_ + vy * dt, -112.0, 112.0)
		spin += v * dt * 0.012
		if absf(x_ - GOAL) < 40.0 and v < 96.0 and absf(y_) < MOUTH:
			shut = true
			in_ += 1
			landed(o.good[on], true)
		elif x_ > GOAL + 6.0 and x_ < GOAL + 30.0 and v >= 96.0 and absf(y_) < MOUTH:
			landed(o.fast[on], false)
		elif x_ > 790.0: landed(o.past[on], false)
		elif v <= 1.0: landed(o.short[on] if x_ < GOAL - 40.0 else o.past[on], false)

	func landed(s: String, right: bool) -> void:
		say(s, right)
		Sound.play("thump" if right else "clunk", -3.0)
		rest = 2.6

	var lot: Scenery
	var cage: Scenery

	func _lot() -> void:
		lot = Scenery.new(self, Vector2(848, 376), 0, {"tilt": 62.0})
		lot.ground(Looker.ground(Color("5c5e66"), 0.5), 7, 2.0)
		for i in 6: for y: float in [31.0, 345.0]: lot.m.box(lot.floor_at(90 + i * 110, y) + Vector3(0, 0.02, 0), Vector3(0.06, 0.03, 0.94), Color("d8d4c4")) # where the cars go
		for i in 9: lot.m.cyl(lot.floor_at(60 + i * 92, 110 + (i * 67) % 160), 0.7, 0.7, 0.03, Color("8a9cac"), 19, 0, 16) # it's wet
		for q: Array in [[145, 4, "8a3a34"], [475, 2, "4a6a8a"], [255, 420, "c8b070"], [585, 424, "5a7a5a"]]: lot.prop("car", q[0], q[1], {"c": q[2]}, 0.0, 0.8)
		cage = Scenery.new(self, Vector2(200, 200), 100, {"tilt": 58.0, "clear": true}) # a shopping cart, on its side
		var z := (MOUTH + 10.0) / 75.0 / sin(deg_to_rad(58.0))
		var wire := Color("c8ccd4")
		for h: float in [0.0, 0.34, 0.68]:
			for q: float in [-1.0, 1.0]: cage.m.bar(Vector3(-0.96, h, q * z * 1.08), Vector3(0.3, h, q * z * 0.96), 0.025, wire)
			cage.m.bar(Vector3(0.3, h, -z * 0.96), Vector3(0.3, h, z * 0.96), 0.025, wire)
		for i in 5: cage.m.bar(Vector3(-0.9 + i * 0.29, 0.68, -z), Vector3(-0.9 + i * 0.29, 0.68, z), 0.016, wire).bar(Vector3(-0.9 + i * 0.29, 0, -z), Vector3(-0.9 + i * 0.29, 0.68, -z), 0.016, wire).bar(Vector3(-0.9 + i * 0.29, 0, z), Vector3(-0.9 + i * 0.29, 0.68, z), 0.016, wire)
		cage.m.bar(Vector3(0.52, 0.5, -z * 0.8), Vector3(0.52, 0.5, z * 0.8), 0.06, Color("c83a30")).bar(Vector3(0.3, 0.34, -z * 0.8), Vector3(0.52, 0.5, -z * 0.8), 0.03, wire).bar(Vector3(0.3, 0.34, z * 0.8), Vector3(0.52, 0.5, z * 0.8), 0.03, wire)
		for q: float in [-1.0, 1.0]: cage.m.ball(Vector3(-0.7, 0.4, q * z * 1.14), Vector3(0.09, 0.09, 0.05), Color("26262a"))

	func _draw() -> void:
		frame(o.title, "" if done else "Hold %s: sweep, and he goes farther     %s: up and down     %d of 3" % [Controls.key("use"), Controls.key("move"), mini(on + 1, 3)])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if lot == null: _lot()
		lot.show(self, r.position)
		var mid := r.position.y + 188.0
		var c := Vector2(area.position.x + 16 + GOAL, mid)
		for i in in_: if not (shut and i == in_ - 1): RoastLine.bird(self, c + Vector2(34, -24 + i * 26), 0.6, i * 0.9)
		cage.show(self, c + Vector2(-60, -96))
		if on < 3 and not done or shut:
			var p := Vector2(area.position.x + 16 + x_, mid + y_)
			draw_set_transform(p + Vector2(5, 18), 0.0, Vector2(1.5, 0.5))
			draw_circle(Vector2.ZERO, 22, Color(0, 0, 0, 0.25))
			draw_set_transform(Vector2.ZERO)
			RoastLine.bird(self, p, [0.85, 1.0, 1.2][mini(on, 2)], spin)
			if rest <= 0.0: _sweeper(p)
		speaks(436)

	func _sweeper(p: Vector2) -> void:
		var up := -1.0 if y_ > 0.0 else 1.0 # whichever side there's room
		var me := p + Vector2(74, 78 * up)
		var brush := p + Vector2(52 + (sin(t * 26.0) * 13.0 if sweep else 0.0), 8.0 * up)
		if up > 0.0: _broom(me, brush)
		Dolls.draw(self, "Norb", me + Vector2(8, 44 if up > 0.0 else 30), 0.72, {"face": -1.0, "walk": 1.4 if v > 8.0 else 0.0, "left": me + Vector2(-14, -4), "right": me + Vector2(2, -14)})
		if up < 0.0: _broom(me, brush)
		if sweep: for i in 3: draw_circle(brush + Vector2(-8 + i * 9, sin(t * 20.0 + i * 2.0) * 16.0), 3, Color(0.85, 0.93, 1.0, 0.7))

	func _broom(me: Vector2, brush: Vector2) -> void:
		draw_line(me + Vector2(-2, -12), brush, Color("c8a060"), 5)
		draw_line(brush - Vector2(0, 13), brush + Vector2(0, 13), Color("e8c85a"), 13)
		for i in 4: draw_line(brush + Vector2(-6, -10 + i * 7), brush + Vector2(6, -10 + i * 7), Color("b8943a"), 1.5)



# ================================================================ go ahead, caller
class Jacks extends Turns.Desk:
	## calls: [what they say, 0 the oven or 1 the sky, what she writes down after, what he says if he got it right, and if he didn't]. Nobody's ever in both.
	var on := 0
	var side := -1 # where the plug is
	var show_ := 0.0
	var ok := 0
	var done := false

	func begin() -> void:
		said = o.get("ask", "")
		Sound.play("ring", -6.0)

	func auto() -> void: plug(o.calls[on][1])

	func jack(i: int) -> Vector2: return area.position + Vector2(190 + i * 500, 330)

	func _input(e: InputEvent) -> void:
		if ended or done or show_ > 0.0: return
		var w := way(e)
		if w.x != 0: plug(0 if w.x < 0 else 1)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in 2: if mouse_at(e).distance_to(jack(i)) < 90.0: plug(i)

	func plug(i: int) -> void:
		if show_ > 0.0 or done: return
		side = i
		var c: Array = o.calls[on]
		var right: bool = i == c[1]
		if right: ok += 1
		say(c[3] if right else c[4], right)
		show_ = 3.2

	func step(dt: float) -> void:
		super(dt)
		if show_ <= 0.0 or done: return
		show_ -= dt
		if show_ > 0.0: return
		if on + 1 >= o.calls.size():
			done = true
			said = o.won
			good = true
			Sound.play("clue")
			end(marks(), 4.5)
			return
		on += 1
		side = -1
		Sound.play("ring", -8.0)

	func _draw() -> void:
		frame(o.title, "" if done else "%s: left for the OVEN, right for the SKY     %d of %d" % [Controls.key("move"), on + 1, o.calls.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		Solid.table(self, r, Color("705844"), 17, Color("4a3a30"), 13.0)
		var card := Rect2(area.position + Vector2(130, 74), Vector2(620, 148))
		paper(card, Color("fbf8f0"))
		block(card.grow(-16), o.calls[on][0], 31, INK, Kit.hand, true)
		for i in 2:
			var j := jack(i)
			var lit := side == i
			var tone := (Color("e8a040") if i == 0 else Color("5a7ac8")) if lit or side < 0 else Color("6a6058")
			Solid.piece(self, "jack " + tone.to_html(), j, Vector2(66, 66), func(c: Solid) -> void:
				c.disc(Vector2.ZERO, 56, tone)
				c.draw_arc(Vector2.ZERO, 57, 0, TAU, 24, Color("c8a050"), 10.0))
			if i == 0: RoastLine.bird(self, j + Vector2(-6, 2), 0.95, 0.0, true)
			else:
				Solid.stand(self, "saucer", j + Vector2(0, 14), 1.0, func(c: Solid) -> void:
					c.m.at(Vector3(0, 0.18, 0.3)).ball(Vector3(0, 0.12, 0), Vector3(0.24, 0.24, 0.24), Color("a8e8c0"), 0, 0.2).ball(Vector3.ZERO, Vector3(0.58, 0.14, 0.58), Color("d8dce4"), 0, 0, 8, 24)
					for k in 7: c.m.ball(Vector3(cos(k * PI / 6.0) * 0.46, 0.0, sin(k * PI / 6.0) * 0.46), Vector3.ONE * 0.06, Color("f4e04a"), 0, 0.8)
					c.m.at(), {"pitch": 24.0, "yaw": 0.0, "low": 30.0})
			block(Rect2(j + Vector2(-100, 62), Vector2(200, 30)), ["IN THE OVEN", "IN THE SKY"][i], 24, Color("f4e8d0"), Kit.bold, true)
		var from := area.position + Vector2(440, 424)
		var to := jack(side) + Vector2(0, 26) if side >= 0 else area.position + Vector2(440 + sin(t * 2.0) * 30.0, 300)
		var line := PackedVector2Array()
		for k in 17: line.append(from.bezier_interpolate(from + Vector2(0, -90), to + Vector2(0, 70), to, k / 16.0))
		draw_set_transform(Vector2(4, 6))
		draw_polyline(line, Color(0, 0, 0, 0.25), 8)
		draw_set_transform(Vector2.ZERO)
		draw_polyline(line, Color("a02c24"), 9)
		draw_polyline(line, Color("d84a3e"), 4)
		Solid.piece(self, "plug", to, Vector2(16, 16), func(c: Solid) -> void: c.draw_circle(Vector2.ZERO, 13, Color("d8b048")))
		if show_ > 0.0 and show_ < 2.8 or done:
			var s := Rect2(area.position + Vector2(310, 236), Vector2(260, 52))
			paper(s, Color("ffe89a"))
			block(s.grow_individual(-8, -4, -8, -4), o.calls[on][2], 22, INK, Kit.bold, true)
		speaks(436)

class_name CandleGames
extends RefCounted
## SPOILERS. The small games of chapter ten (candle.gd): a tune in pins, Mom's phone, three frames with Mom, keeping quiet,
## hiding a town in a basement, and getting somebody to stay sat down. All but the tune are dealt afresh each time.

const PAPER := Color("fff6dc")
const INK := Color("26222a")
const SEMI := [0, 2, 4, 7, 9, 12] # the six heights a pin can be, low to high: C D E G A C
const LONG := [1, 1, 1, 2, 1, 2, 1, 3] # how long each note is
const FIRST := [2, 3, 5, 4, 3, 2, 1, 3] # what she hums over the dishes
const LAST := [4, 5, 4, 3, 2, 3, 1, 0] # and how it ends

static func play(which: String) -> Mini:
	match which:
		"drum": return Drum.new({"tune": FIRST, "title": "EIGHT PINS"})
		"drum2": return Drum.new({"tune": LAST, "title": "THE LAST EIGHT"})
		"calls": return Calls.new({"n": 6, "last": "Kiran"})
		"calls3": return Calls.new({"n": 8})
		"frame": return Frame.new({"nth": 0})
		"frame2": return Frame.new({"nth": 2})
		"quiet": return Quiet.new()
		"hide": return Hide.new()
		"sit": return Sit.new({"long": 40.0})
	return Sit.new({"long": 70.0})

static func box() -> Dictionary: return Extras.box("cn")

## One pin, or one bit of humming.
static func note(row: int, hum := false, db := -4.0) -> void:
	Sound.play("cn_hum" if hum else "cn_pin", db, pow(2.0, SEMI[row] / 12.0))

## A face, if there's a painting of it. They're held on to, or they're gone again before they're drawn, and it's a white square.
static var _faces := {}
static func face(c: CanvasItem, who: String, r: Rect2, tint := Color.WHITE) -> void:
	c.draw_rect(r, Color("3a3f4a"))
	if not _faces.has(who): _faces[who] = Art.face(who, {})
	if _faces[who] == null: return
	c.draw_texture_rect(_faces[who], r, false, tint)


# ================================================================ a tune, in pins

class Drum extends Mini:
	## A music box drum with eight pins in it, all at the wrong height. She hums it; he sets them; it plays what he set.
	const BEAT := 0.36
	const WORDS := ["", "Third from the left's a semitone out. My EAR'S out.", "It's nearly a tune. It's a tune with a limp.", "It's that bit in the middle. She always SMILES at that bit.", "One of these is just being difficult."]
	var drum: Scenery
	var tune: Array = []
	var pins: Array = []
	var ok: Array = []
	var tip: Array = [] # which way a wrong one has to go, once it has been played
	var at_ := 0 # 0 is listening again, 1 to 8 the pins, 9 the handle
	var mode := "hum" # hum, set, crank
	var i := -1
	var clock := 0.9
	var goes := 0
	var turn := 0.0
	var heard: Array = [] # what's left showing on Gentle

	func teach() -> Array: return ["She hums eight notes. Set the eight pins to match.", "A higher pin plays a higher note.", "Turn the handle at the end to hear yours. What's right stays put."]

	func matters() -> int: return 1

	func begin() -> void:
		tune = o.get("tune", CandleGames.FIRST)
		for k in tune.size():
			pins.append(posmod(tune[k] + randi_range(1, 5), 6))
			ok.append(false)
			tip.append(0)

	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		if ended: return
		if mode == "set": return
		if mode == "crank": turn += dt * 3.0
		clock -= dt
		if clock > 0.0: return
		i += 1
		if i < tune.size():
			clock = CandleGames.LONG[i] * BEAT
			if mode == "hum": CandleGames.note(tune[i], true, -2.0)
			else:
				CandleGames.note(pins[i])
				if not ok[i]:
					ok[i] = pins[i] == tune[i]
					tip[i] = signi(tune[i] - pins[i])
			return
		if mode == "hum" or not ok.all(func(b: bool) -> bool: return b):
			if mode == "crank":
				goes += 1
				Sound.play("clunk", -8.0)
				if goes >= 5: # somebody's got better ears than his
					var k := ok.find(false)
					pins[k] = tune[k]
					ok[k] = true
					tip[k] = 0
			at_ = maxi(1, 1 + ok.find(false))
			_edit()
		else:
			Sound.play("win")
			end(clampf(1.0 - maxi(0, goes - 1) * 0.12, 0.3, 1.0), 1.2)

	func _edit() -> void:
		mode = "set"
		i = -1

	func _go(what: String) -> void:
		mode = what
		i = -1
		clock = 0.35
		if what == "crank": Sound.play("creak", -10.0)

	func grid() -> Rect2: return Rect2(area.position + Vector2(150, 118), Vector2(560, 246))
	func listen() -> Rect2: return Rect2(area.position + Vector2(24, 186), Vector2(108, 110))
	func handle() -> Rect2: return Rect2(area.position + Vector2(732, 186), Vector2(124, 110))
	func spot(k: int, row: int) -> Vector2: return grid().position + Vector2(35 + k * 70, 226 - row * 39)

	func _use() -> void:
		if at_ == 0: _go("hum")
		elif at_ == 9: _go("crank")
		else: CandleGames.note(tune[at_ - 1], true, 0.0)

	func _input(e: InputEvent) -> void:
		if ended or mode != "set": return
		if e is InputEventMouseButton:
			if not e.pressed or e.button_index != MOUSE_BUTTON_LEFT: return
			var m := mouse_at(e)
			if listen().has_point(m): at_ = 0; _use()
			elif handle().has_point(m): at_ = 9; _use()
			elif grid().has_point(m):
				at_ = clampi(int((m.x - grid().position.x) / 70.0), 0, 7) + 1
				if not ok[at_ - 1]:
					pins[at_ - 1] = clampi(roundi((grid().position.y + 226 - m.y) / 39.0), 0, 5)
					tip[at_ - 1] = 0
				CandleGames.note(pins[at_ - 1])
		elif e.is_action_pressed("g_left", true): at_ = maxi(0, at_ - 1)
		elif e.is_action_pressed("g_right", true): at_ = mini(9, at_ + 1)
		elif at_ in range(1, 9) and (e.is_action_pressed("g_up", true) or e.is_action_pressed("g_down", true)):
			var k := at_ - 1
			if not ok[k]:
				pins[k] = clampi(pins[k] + (1 if e.is_action_pressed("g_up", true) else -1), 0, 5)
				tip[k] = 0
			CandleGames.note(pins[k])
		elif pressed(e) and not (e is InputEventKey and e.echo): _use()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		var help := "Listen to how she hums it." if mode == "hum" else "" if mode == "crank" else "%s: hear her hum it again" % Controls.key("use") if at_ == 0 else "%s: turn the handle" % Controls.key("use") if at_ == 9 else "%s: up and down sets the pin.  %s: how does SHE hum that one?" % [Controls.key("move"), Controls.key("use")]
		frame(o.get("title", "EIGHT PINS"), help)
		var g := grid()
		Solid.table(self, Rect2(area.position + Vector2(2, 58), Vector2(876, 380)), Color("5a4232"))
		if drum == null: # seen from the front
			drum = Scenery.new(self, Vector2(620, 280), 280, {"tilt": 0.0, "clear": true})
			var m := drum.m
			for q: Array in [[0.0, 7.5, 1.62, "9a7838"], [-3.78, 0.16, 1.72, "c8a050"], [3.78, 0.16, 1.72, "c8a050"], [-4.0, 0.3, 0.2, "c8b070"], [4.0, 0.3, 0.2, "c8b070"]]:
				m.at(drum.wall_at(310, 140, -1.0) + Vector3(q[0], 0, 0), Vector3(0, 0, 90)).cyl(Vector3(0, -q[1] / 2.0, 0), q[2], q[2], q[1], Color(q[3]), 0, 0, 40).at()
		drum.show(self, g.position - Vector2(30, 17))
		for k in 12:
			var y := fposmod(k / 12.0 + turn * 0.12, 1.0)
			draw_rect(Rect2(g.position + Vector2(0, y * g.size.y), Vector2(g.size.x, 2)), Color("8a6a30") if k % 2 else Color("a8843e"))
		draw_rect(Rect2(g.position, Vector2(g.size.x, 34)), Color(0, 0, 0, 0.16)); draw_rect(Rect2(g.position + Vector2(0, g.size.y - 30), Vector2(g.size.x, 30)), Color(0, 0, 0, 0.22))
		for row in 6: draw_line(spot(0, row) - Vector2(30, 0), spot(7, row) + Vector2(30, 0), Color(1, 0.94, 0.75, 0.16), 1.0)
		if at_ in range(1, 9) and mode == "set": draw_rect(Rect2(spot(at_ - 1, 5) - Vector2(33, 24), Vector2(66, 244)), Color(1, 0.95, 0.7, 0.16)); draw_rect(Rect2(spot(at_ - 1, 5) - Vector2(33, 24), Vector2(66, 244)), UI.AMBER, false, 2.0)
		for k in 8:
			var p := spot(k, pins[k])
			var on: bool = mode == "crank" and i == k
			draw_circle(p + Vector2(2, 4), 13, Color(0, 0, 0, 0.35))
			Solid.piece(self, "pin %s %s" % [on, ok[k]], p, Vector2(18, 18), func(c: Solid) -> void: c.draw_circle(Vector2.ZERO, 16.0 if on else 13.0, Color("ffffff") if on else UI.GREEN if ok[k] else Color("f4d888")))
			if tip[k] != 0 and not ok[k]:
				var up := float(-tip[k])
				var a := p + Vector2(0, up * 27)
				draw_colored_polygon(PackedVector2Array([a + Vector2(-9, 0), a + Vector2(9, 0), a + Vector2(0, up * 11)]), Color("ffb0a0"))
		if mode == "hum" and i >= 0 and i < 8: # where it is, for as long as she's on it
			var h := spot(i, tune[i])
			draw_arc(h, 19 + sin(t * 9.0) * 2.0, 0, TAU, 24, Color("ff9ad0"), 4.0)
			if i not in heard: heard.append(i)
		if Settings.easy:
			for k: int in heard: draw_arc(spot(k, tune[k]), 19, 0, TAU, 24, Color("ff9ad0", 0.4), 2.0)
		for q: Array in [[listen(), "LISTEN", 0], [handle(), "HANDLE", 9]]:
			var on: bool = at_ == q[2] and mode == "set"
			draw_rect(q[0], Color("33404a") if on else Color("1e2226")); draw_rect(q[0], UI.AMBER if on else UI.LINE, false, 3.0 if on else 1.0)
			middle(q[0].position + Vector2(q[0].size.x / 2, 96), q[1], 19, UI.TEXT, Kit.bold)
		var n := listen().position + Vector2(54, 44)
		for k in 3: draw_arc(n - Vector2(14, 0), 12 + k * 11, -0.7, 0.7, 10, Color("ff9ad0") if mode == "hum" and fmod(t * 3.0, 3.0) > k else Color("a87a90"), 3.0)
		var c := handle().position + Vector2(62, 44)
		var arm := Vector2.from_angle(turn * 2.0 - 0.8) * 25.0
		draw_circle(c, 9, Color("c8b070")); draw_line(c, c + arm, Color("c8b070"), 6.0); draw_circle(c + arm, 8, Color("8a3a2a"))
		var words: String = "She's humming it." if mode == "hum" else "..." if mode == "crank" else "Set all eight. Then turn the handle." if goes == 0 else WORDS[mini(goes, 4)]
		if ended: words = "That's it. That's what comes through the floor."
		middle(area.position + Vector2(440, 416), words, 24, Color("ffe9c0"), Kit.hand)
		middle(area.position + Vector2(440, 470), "Green's right. An arrow means it wants to go that way." if goes > 0 else "It's all shaken loose. Every pin's at the wrong height.", 20, UI.DIM)


# ================================================================ Mom's phone

## Who it is, what they want, what Mom would say, two things she wouldn't, and what they say to each.
const CALLS := [
	["Sheriff Buckley", "Barb? It's Dale. The brown tie, or the other brown tie?", ["The one you're wearing, hon. You look very nice.", "Ties were invented in Croatia, Dale. Sit down.", "You've got two?"], ["...Thank you, Barb. That's what I needed.", "I'm sitting. I've been sitting twelve minutes. I'm late.", "...I did have. Now I'm not sure of either of them."]],
	["Wanda", "Barb, sugar, it's the soup. It's not right, and I can't say why.", ["Put a lid on it, and leave it alone.", "Soup's just HOT SALAD, Wanda.", "Throw it out. Start again. Start your LIFE again."], ["Lid's on. Oh. Oh, there it goes. Bless you.", "I've got to go and look out of a window, hon.", "I've got forty people in, sugar!"]],
	["Mrs. Hendershot", "Barbara? There's a man on the corner. He's been there four minutes.", ["That's the bus stop, Ida. He'll be gone by ten past.", "WHAT'S HE WEARING? WHAT'S HE WEARING?", "I'll get my telescope."], ["So it is. And there's the bus. 10:08. I'll put him down as \"early\".", "A COAT, dear. Now you've got me frightened.", "Two of us are looking at him now. He's started to run."]],
	["Kiran", "Hey, Mrs. Plunkett. My mom's birthday's tomorrow, and I've got a cable.", ["Call her at breakfast, hon. Then give her the cable.", "What KIND of cable?", "Mothers don't like cables. I've done research."], ["...Yeah. Yeah, I can do that. She'd like that.", "A nine foot one. Norb, is that YOU?", "Did you do it on ONE mother?"]],
	["Ms. Quill", "Barbara. Somebody has returned a book with bacon in it. As a bookmark.", ["Then they were enjoying it, dear.", "That's a fine. That's a fine in every state.", "Which PAGE was he on?"], ["...I suppose they were. They'd gotten to the last chapter.", "I'm aware of the fines, Mr. Plunkett. I wrote the fines.", "I'm going to put the phone down now. Gently."]],
	["Dot", "Hey. It's Dot. I don't need anything.", ["I know, hon. It's nice to hear you.", "Then why'd you call?", "That's what somebody who NEEDS something would say."], ["Yeah. You too. ...Okay. Bye.", "I don't know. Bye.", "Okay, now I need something."]],
	["Gus", "Barb? One of the cows is lookin' at me.", ["Look back, Gus. She'll tell you.", "They ALL look at you. They're cows.", "Don't make any sudden moves."], ["...She wants the other field. Well, I'll be.", "This one means it, though.", "I been standin' here since Tuesday."]],
	["Regular Steve", "HELLO. I AM CALLING ABOUT NOTHING, AS A NEIGHBOR DOES.", ["Hello, Steve. Isn't it mild?", "NOBODY says they're doing that, Steve!", "Which nothing?"], ["IT IS VERY MILD. THAT WAS A GOOD CALL. GOODBYE.", "THEN HOW DO THEY KNOW?", "...I HAD NOT PREPARED FOR QUESTIONS."]],
	["A man from Toledo", "Hi, is this Pete's Mufflers?", ["No, hon. But what's it doing? Is it a rattle?", "Pete's dead. ...I don't know why I said that.", "Who WANTS to know?"], ["It's more of a clunk. ...Loose clamp? You think? Thanks, ma'am. Same time next week.", "PETE'S DEAD?", "Just... me. I want to know. About my muffler."]],
	["The Bureau", "Good afternoon. This is nobody. Is it still going to be beige tomorrow?", ["All day, dear. There's a little gray after three.", "I KNOW WHO THIS IS.", "Beige is just a coward's yellow."], ["Gray. Oh, how nice. Don't tell the others. They'll want to go out.", "...Do you? Nobody else here does.", "I've got to go and lie down on the carpet."]],
	["Gleeb", "Hello, is that Barb? It's Vleem. We've got a toddler. It won't sleep.", ["Warm milk, and hum to it. Low down.", "Have you tried an eleven part series?", "Have you tried turning it off?"], ["It's going. It's GOING. There's five eyes shut. Oh, you're a marvel.", "It asked for part twelve.", "WE CAN DO THAT?"]],
	["Lonesome Lou", "Barb. You're on the air. What should I play for a rainy one?", ["Something slow, Lou. And one for after.", "Forty minutes of accordion. And then stop.", "Rain's not REAL, Lou. It's a leak."], ["Something slow, and one for after. That's the whole job, folks.", "I'm good for the first bit of that.", "That's why we've got the button, folks. We didn't get to it."]],
	["Brad", "Hey, is Norb's mom there? I, uh. I made a chicken. It's pink.", ["Back in it goes, hon. An hour. Don't peek.", "It's a DEBUNKED chicken, Brad.", "Eat it. For science."], ["An hour. Got it. Don't tell Norb I called.", "...Is this Norb?", "I'm filming this. I'm filming it for my lawyer."]],
	["Kevin", "Hello from the Moon! Is my mom okay? Did she wave?", ["Nine o'clock, hon, same as ever. Both arms.", "The Moon's PLYWOOD, Kevin.", "How are you paying for this call?"], ["BOTH arms? She must have had a good day. Thank you, Mrs. Plunkett.", "Only the front, buddy.", "...I hadn't thought about it. Oh no. Oh NO."]],
	["Some Kid", "Is this the lady with the Band-Aids? I fell off a thing.", ["Come around the back, sweetie. Bring the knee.", "What WAS the thing? How high was the thing?", "Walk it off. That's what I do. I don't, actually."], ["Okay. It's mostly on.", "It was a kind of a roof.", "I can't walk. That's what I'm CALLING about."]],
	["Sheriff Buckley", "Barb, there's a fella here says he's lost. I've told him where he is. He's still upset.", ["Give him a cookie first, Dale. THEN the map.", "Ask him who SENT him!", "Everybody's lost. That's the human condition."], ["He's had two. He's from Dayton. He's got a daughter in a play.", "His wife. For milk.", "He's crying, Norbert. Now I'm crying."]],
	["Wanda", "It's me again. Table four's proposing, and he's dropped the ring in the chili.", ["Give them both a spoon.", "It's in the BEANS now. It belongs to the beans.", "Has she SEEN him eat?"], ["She found it! She's crying! It's the chili, but she's CRYING!", "...I can't tell him that, hon.", "She's seen him eat, sugar. That's what's so lovely about it."]],
	["Mrs. Hendershot", "It's only me. I had something to tell you, and it's gone.", ["Then tell me something else, Ida.", "It's EARLY ONSET something. I looked it up.", "Was it about ME? What did I do?"], ["Well! The heron's back. I'll start with the heron.", "I'm eighty one, dear. Nothing's early.", "...Oh, that was it. Your trash cans."]],
	["Mr. Underhill", "Madam. It is I, below you. There has been a thump.", ["That's Norbert, dancing. I'm so pleased.", "That was a RESEARCH thump.", "What do you mean, BELOW me?"], ["...Dancing. Oh. Well. In that case, I shall have a cookie to it.", "It was an elbow, sir. I know an elbow.", "Sixty years, madam. SIXTY YEARS."]],
	["Glorna's sister", "Is Barbara there? Tell her the plant died. She'll know which.", ["Oh, honey. Put the coffee on. Which side?", "WHICH PLANT? THERE'S A PLANT?", "Plants don't die. They go to a farm."], ["The left side. The one that sang. Thank you, love. I'll put it on.", "It isn't any now, dear.", "...But it lived on a farm."]],
]

class Calls extends Mini:
	## The phone rings. Pick what Mom would say. It isn't what he'd say.
	var deck: Array = []
	var i := 0
	var at_ := 0
	var order: Array = []
	var told := -1
	var right_ := 0
	var ring := 0.9
	var hold := 0.0

	func matters() -> int: return 1

	func begin() -> void:
		var had := {}
		var l := CandleGames.CALLS.duplicate()
		l.shuffle()
		var seen: Array = CandleGames.box().get("heard", [])
		l.sort_custom(func(a: Array, b: Array) -> bool: return int(a[1] in seen) < int(b[1] in seen)) # new ones first
		for q: Array in l:
			if had.has(q[0]) or deck.size() >= int(o.get("n", 6)): continue
			had[q[0]] = 1
			deck.append(q)
		if o.has("last"): # this one matters, today
			var k := CandleGames.CALLS.find_custom(func(q: Array) -> bool: return q[0] == o.last)
			deck = deck.filter(func(q: Array) -> bool: return q[0] != o.last).slice(0, int(o.get("n", 6)) - 1) + [CandleGames.CALLS[k]]
		_deal()

	func auto() -> void: end(1.0)

	func _deal() -> void:
		order = [0, 1, 2]
		order.shuffle()
		at_ = 0
		told = -1
		ring = 0.8
		Sound.play("ring", -6.0)

	func row(k: int) -> Rect2:
		return Rect2(area.position + Vector2(40, 262 + k * 68), Vector2(800, 58))

	func step(dt: float) -> void:
		ring = maxf(0.0, ring - dt)
		hold = maxf(0.0, hold - dt)

	func _choose() -> void:
		if told < 0:
			told = order[at_]
			hold = 0.45
			right_ += int(told == 0)
			Sound.play("good" if told == 0 else "bonk", -5.0)
			var b := CandleGames.box()
			if not b.get("heard") is Array: b["heard"] = []
			if deck[i][1] not in b.heard: b.heard.append(deck[i][1])
			if b.heard.size() >= CandleGames.CALLS.size(): b["heard"] = []
			return
		if hold > 0.0: return
		i += 1
		if i < deck.size(): _deal()
		else:
			i -= 1
			Sound.play("win" if right_ * 3 >= deck.size() * 2 else "ding")
			end(float(right_) / deck.size())

	func _input(e: InputEvent) -> void:
		if ended or ring > 0.3: return
		if e is InputEventMouseMotion and told < 0:
			for k in 3: if row(k).has_point(mouse_at(e)): at_ = k
			return
		if e.is_action_pressed("g_up", true) and told < 0: at_ = posmod(at_ - 1, 3)
		elif e.is_action_pressed("g_down", true) and told < 0: at_ = posmod(at_ + 1, 3)
		elif pressed(e) and not (e is InputEventKey and e.echo):
			if e is InputEventMouseButton and told < 0:
				if not row(at_).has_point(mouse_at(e)): return
			_choose()
		else: return
		get_viewport().set_input_as_handled()

	var wall: Scenery

	func _phone(c: Solid) -> void:
		c.deep = 30.0
		c.draw_rect(Rect2(-48, -112, 96, 112), Color("c84a42"))
		c.deep = 8.0
		c.disc(Vector2(0, -50), 33, Color("f4ead0"))
		for k in 10: c.disc(Vector2(0, -50) + Vector2.from_angle(k * 0.58 - 0.8) * 23, 5, Color("8a7a68"))
		c.disc(Vector2(0, -50), 12, Color("c84a42"))
		c.deep = 26.0
		c.draw_line(Vector2(-44, -118), Vector2(44, -118), Color("a83a34"), 18.0)
		for x: float in [-46.0, 46.0]: c.draw_circle(Vector2(x, -112), 17, Color("a83a34"))

	func _draw() -> void:
		frame("MOM'S PHONE", ("%s: choose. %s: say it. What would MOM say?" % [Controls.key("move"), Controls.key("use")]) if told < 0 else "%s: hang up" % Controls.key("use"))
		var a := area.position
		var q: Array = deck[i]
		for k in deck.size(): draw_circle(a + Vector2(844 - (deck.size() - 1 - k) * 22, 32), 7, UI.AMBER if k == i else Color("5a8a6a") if k < i else Color("3a4048"))
		if wall == null: # the kitchen, with little flowers on it
			wall = Scenery.new(self, Vector2(876, 190), 190, {"tilt": 0.0})
			wall.wall(Color("e8c8a0"), 8)
			for x in 15:
				for y in 3: if x < 14 or y != 1:
					for l in 5: wall.m.ball(wall.wall_at(20 + x * 60 + (y % 2) * 28, 20 + y * 58, 0.03) + Vector3(cos(l * TAU / 5.0), sin(l * TAU / 5.0), 0) * 0.055, Vector3(0.04, 0.04, 0.02), Color("d07a78"), 0, 0, 4, 8)
					wall.m.ball(wall.wall_at(20 + x * 60 + (y % 2) * 28, 20 + y * 58, 0.05), Vector3(0.035, 0.035, 0.02), Color("f0d070"), 0, 0, 4, 8)
			wall.m.soft(wall.wall_at(438, 182, 0.08), Vector3(12, 0.2, 0.16), 0.03, Color("8a6040"), 1)
		wall.show(self, a + Vector2(2, 58))
		var shake := sin(t * 60.0) * 4.0 * float(ring > 0.0)
		Solid.stand(self, "phone", a + Vector2(96 + shake, 212), 1.0, _phone, {"size": Vector2(150, 160)})
		CandleGames.face(self, q[0], Rect2(a + Vector2(176, 92), Vector2(124, 124)))
		if Art.face(q[0], {}) == null: middle(a + Vector2(238, 172), "?", 60, UI.TEXT, Kit.title)
		var r := Rect2(a + Vector2(320, 76), Vector2(534, 160))
		draw_rect(r, CandleGames.PAPER); draw_rect(r, Color("8a6a4a"), false, 2.0)
		text(r.position + Vector2(18, 32), q[0].to_upper(), 21, Color("8a3a2a"), Kit.bold)
		var words: String = "..." if ring > 0.3 else q[1] if told < 0 else q[3][told]
		draw_multiline_string(Kit.bold, r.position + Vector2(18, 66), words, HORIZONTAL_ALIGNMENT_LEFT, 498, 24, 3, CandleGames.INK)
		for k in 3:
			var b := row(k)
			var mine := k == at_
			var good: bool = told >= 0 and order[k] == 0
			draw_rect(b, Color("2e4a3c") if good else Color("4a2e2e") if told >= 0 and mine else Color("33404a") if mine else Color("1e2226"))
			draw_rect(b, UI.GREEN if good else UI.AMBER if mine else UI.LINE, false, 3.0 if mine or good else 1.0)
			text(b.position + Vector2(20, 38), "\"%s\"" % q[2][order[k]], 23, UI.TEXT)
		if told >= 0: middle(a + Vector2(440, 488), "That's what she'd say." if told == 0 else "That isn't what she'd say. That's what I'D say.", 22, UI.GREEN if told == 0 else UI.AMBER, Kit.hand)


# ================================================================ a frame with Mom

class Frame extends Mini.Bowl:
	## One frame at a time, so there's room to talk in between. She gets ten. She always gets ten. She's looking at him, not the pins.
	const HERS := [["Don't aim at them, hon. Just think of somewhere nice.", "Lovely. That was lovely. Did you see that one go?"], ["You're doing so well. Is your wrist all right?", "Well, it certainly made a noise."], ["Last one. I wish it was longer.", "That's my boy. Everybody, that's my boy."]]

	func _init(opts := {}) -> void:
		super(opts)
		o["who"] = "MOM"

	func begin() -> void:
		super()
		turn = int(o.get("nth", 0))
		var out: Dictionary = o.get("out", {})
		mine = int(out.get("mine", 0))
		his = int(out.get("hers", turn * 10))

	func auto() -> void:
		mine += 7
		his += 10
		_keep()
		end(1.0)

	func step(dt: float) -> void:
		if ended: return
		var was := his
		var now_ := turn
		super(dt)
		if his > was: his = was + 10
		if turn != now_:
			turn = now_
			_keep()
			end(1.0)

	func _draw() -> void:
		super()
		var a := area.position
		CandleGames.face(self, "Mom", Rect2(a + Vector2(676, 76), Vector2(128, 128)))
		var hers: String = HERS[mini(turn, 2)][1 if state == 3 else 0]
		draw_multiline_string(Kit.hand, a + Vector2(630, 264), hers, HORIZONTAL_ALIGNMENT_CENTER, 222, fit(Kit.hand, hers, 22, 222, 108.0), 4, Color("ffc0dc"))

	func _keep() -> void:
		if not o.has("out"): return
		o.out["mine"] = mine
		o.out["hers"] = his


# ================================================================ saying nothing

class Quiet extends Mini:
	## She's about to say it. All he has to do is not say anything. Hold the button and his mouth's shut; let go, and he can breathe.
	const URGES := ["BEES", "1947", "SOAP", "THE MOON", "TENDERS", "HONEY", "CORN", "MAGNETS", "SHOELACES", "THE TITANIC", "GRAVITY", "FRIDGES", "GEESE", "DUST", "TUESDAY", "ELBOWS"]
	const SLIPS := ["Well, ACTUALLY, %s...", "Funny you should say NOTHING, because %s...", "Did you know that %s...", "Everybody gets this wrong, but %s...", "Speaking of %s...", "I've got a THEORY about %s..."]
	const HERS := ["Is that right, hon?", "Mm. Go on, hon.", "Well, I never knew that."]
	const LINES := ["...", "Well.", "I don't know, hon. Nobody's ever asked.", "...", "I'd like to sit down, I suppose.", "And have somebody bring me something hot. That I didn't make.", "And a little quiet. With everybody IN it."]
	const FAST := 190.0
	var urges: Array = [] # [when it gets to him, how long it lasts, the word, how much of it has got out, 0 to come, 1 swallowed, -1 said]
	var breath := 1.0
	var gasp := 0.0
	var clock := -1.6
	var said := ""
	var hers := ""
	var said_t := 0.0
	var slips := 0
	var shut := false
	var mouse := false

	func matters() -> int: return 1

	func begin() -> void:
		var words := URGES.duplicate()
		words.shuffle()
		var at := 0.0
		for k in 11:
			var wide := (Kit.bold.get_string_size(words[k], HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x + 30.0) / FAST
			urges.append([at, wide, words[k], 0.0, 0])
			at += wide + randf_range(0.75, 1.5) * Settings.by(1.35, 1.0)
			if k in [4, 7]: at -= 0.35 * Settings.by(0.0, 1.0) # two together

	func auto() -> void: end(1.0)

	func _input(e: InputEvent) -> void:
		if e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT: mouse = e.pressed

	func done_() -> int: return urges.filter(func(q: Array) -> bool: return q[4] != 0).size()

	func step(dt: float) -> void:
		if ended: return
		if said_t > 0.0: # out it comes, and she waits for it to be over
			said_t -= dt
			if said_t <= 0.0: said = ""
			breath = minf(1.0, breath + dt)
			shut = false
			return
		gasp = maxf(0.0, gasp - dt)
		shut = (Input.is_action_pressed("g_use") or mouse) and gasp <= 0.0
		breath = breath - dt / Settings.by(4.2, 2.9) if shut else minf(1.0, breath + dt / 0.9)
		if breath <= 0.0:
			breath = 0.0
			gasp = 0.75
			Sound.play("whoosh", -10.0, 1.4)
		clock += dt
		for q: Array in urges:
			if q[4] != 0 or clock < q[0]: continue
			if clock > q[0] + q[1]:
				q[4] = 1
				Sound.play("pop", -10.0, 0.8)
			elif not shut:
				q[3] += dt
				if q[3] > Settings.by(0.34, 0.2):
					q[4] = -1
					said = SLIPS[slips % SLIPS.size()] % q[2]
					hers = HERS[slips % HERS.size()]
					said_t = 1.9
					slips += 1
					Sound.play("bonk", -5.0)
		if done_() == urges.size() and clock > urges[-1][0] + urges[-1][1] + 1.3:
			Sound.play("chime")
			end(clampf(1.0 - float(slips) / urges.size(), 0.1, 1.0), 2.6)

	func _draw() -> void:
		frame("SAY NOTHING", "Hold %s to keep your mouth shut.  Let go to breathe." % Controls.key("use"))
		var a := area.position
		Looker.room(self, Rect2(a + Vector2(2, 58), Vector2(876, 236)), "kitchen")
		CandleGames.face(self, "Mom", Rect2(a + Vector2(700, 92), Vector2(150, 150)))
		var r := Rect2(a + Vector2(210, 82), Vector2(470, 170))
		draw_colored_polygon(PackedVector2Array([r.end - Vector2(2, 96), r.end - Vector2(2, 66), r.end + Vector2(20, -80)]), CandleGames.PAPER)
		draw_rect(r, CandleGames.PAPER)
		var n := clampi(int(done_() * float(LINES.size()) / urges.size()), 0, LINES.size() - 1)
		if ended: n = LINES.size() - 1
		var words: String = "\"%s\"" % hers if said != "" else LINES[n]
		draw_multiline_string(Kit.bold, r.position + Vector2(22, 48), words, HORIZONTAL_ALIGNMENT_LEFT, 426, 27, 4, CandleGames.INK)
		for k in LINES.size(): draw_circle(r.position + Vector2(26 + k * 20, 150), 5, Color("a86a9a") if k <= n else Color("d8c8a8"))
		CandleGames.face(self, "Norb", Rect2(a + Vector2(32, 92), Vector2(150, 150)), Color("ffd8d0") if breath < 0.3 else Color.WHITE)
		if shut: # his hand's over it
			Solid.stand(self, "hand", a + Vector2(107, 236), 1.0, func(c: Solid) -> void:
				c.deep = 22.0
				c.draw_circle(Vector2(0, -22), 24, Color("e0ac8c"))
				for k in 4: c.draw_line(Vector2(-19 + k * 12.5, -44), Vector2(-17 + k * 11, -22), Color("ecc4aa"), 12.0), {"yaw": 0.0, "clip": Rect2(a + Vector2(32, 92), Vector2(150, 150))})
		bar(a + Vector2(32, 262), 150, breath, Color("d8604a") if breath < 0.3 else Color("6ab8e8"))
		text(a + Vector2(196, 277), "GASP!" if gasp > 0.0 else "breath", 19, UI.AMBER if gasp > 0.0 else UI.TEXT)
		# what he's trying not to say
		var road := Rect2(a + Vector2(2, 318), Vector2(876, 92))
		draw_rect(road, Color("1a1e24"))
		draw_rect(Rect2(road.position + Vector2(104, 0), Vector2(6, 92)), UI.GREEN if shut else UI.AMBER)
		for q: Array in urges:
			var x: float = 107.0 + (q[0] - clock) * FAST
			var w: float = q[1] * FAST
			if x > 876.0 or x + w < 2.0: continue
			var b := Rect2(road.position + Vector2(maxf(x, 0.0), 18), Vector2(minf(x + w, 876.0) - maxf(x, 0.0), 56))
			var c := Color("5a3434") if q[4] < 0 else Color("2e4a3c") if q[4] > 0 else Color("6a4a8a")
			draw_rect(b, c)
			if x > 2.0 and x + w < 874.0: text(road.position + Vector2(x + 15, 55), q[2], 24, UI.TEXT if q[4] >= 0 else Color("ffc0b0"), Kit.bold)
		text(a + Vector2(24, 440), said if said != "" else "", 24, Color("ffb0a0"), Kit.hand)
		if said == "": middle(a + Vector2(440, 446), "She's told you. ...You were HERE for it." if ended else "Something's coming up. Swallow it." if clock > 0.0 else "Just let her think.", 24, Color("ffe9c0"), Kit.hand)
		middle(a + Vector2(440, 482), "%d said out loud" % slips if slips else "Not a word, so far", 20, UI.DIM)


# ================================================================ everybody hides

## What's good about each place, and who needs what. A guest is dealt two of theirs, that some place has.
const GOOD := {"warm": "warm", "dark": "dark", "seat": "a seat", "tall": "room to stand", "view": "sees the stairs", "far": "out of the way"}
const NOISE := {"warm": "(teeth, chattering)", "dark": "(glowing, slightly)", "seat": "(a knee, clicking)", "tall": "(a thud. \"Sorry.\")", "view": "(\"Is it NOW?\")", "far": "(giggling)"}
const SPOTS := [["Behind the boiler", ["warm", "dark", "tall"]], ["Under the bed", ["dark", "seat", "far"]], ["In the laundry pile", ["warm", "seat", "view"]], ["Behind the Throne", ["seat", "view", "far"]],
	["Under the stairs", ["dark", "tall", "view"]], ["In Mom's storage", ["tall", "far", "dark"]], ["Behind the map", ["tall", "view", "warm"]], ["By the dryer vent", ["warm", "far", "seat"]]]
const GUESTS := {
	"Wanda": {"warm": "I've got a cake with me, sugar. If it gets COLD, it sinks.", "seat": "Fourteen hours on my feet, hon. I'll take anything with a cushion.", "far": "Put me on my own. I giggle.", "dark": "This apron glows, sugar. Don't ask."},
	"Sheriff Buckley": {"dark": "If there's a light on me, I'll wave. It's my training.", "seat": "I've got a knee, Norbert. It's not a kneeling knee.", "tall": "I can't crouch in these pants. I tried it. There was a noise.", "view": "An officer's got to see the way in."},
	"Mrs. Hendershot": {"view": "I'll need to see the stairs, dear. I'm keeping the time.", "warm": "My hands go, in the cold. Then my WRITING goes.", "seat": "I'm eighty one. I'll be hiding sitting down.", "far": "Not next to Dale. He whispers what he's whispering."},
	"Ms. Quill": {"far": "Away from everybody. I'll be the only one doing it properly.", "tall": "I don't go under things, Mr. Plunkett.", "dark": "Dark, please. My face says what it's thinking.", "seat": "I've brought a book. I'll be sitting."},
	"Kiran": {"dark": "My phone's going to go off, man. Somewhere nobody'll see it.", "view": "I want to FILM it. I've got to see the stairs.", "warm": "I came out in a T-shirt. I didn't think it through.", "seat": "I've been on my feet since the refunds."},
	"Regular Steve": {"tall": "I AM NOT A FOLDING TYPE.", "warm": "WHERE IS IT WARM? I ASK AS A MAMMAL.", "far": "I BREATHE LOUDLY WHEN I AM HAPPY. PUT ME FAR AWAY.", "view": "I WISH TO SEE THE EXACT MOMENT."},
	"Glorna": {"dark": "I go a little blue when I'm excited, dear. It shows.", "tall": "There's a whole lot of me, standing up.", "warm": "It's a dry cold, on this planet. Have you got a warm bit?", "far": "I'll cry, love. Put me where nobody'll catch it."},
	"Dot": {"seat": "I'll sit. I'm good at it.", "far": "Not near anybody.", "dark": "Off's better.", "warm": "Freezer shift. Haven't thawed."},
	"Gus": {"tall": "I don't bend. I lean.", "warm": "I'm used to a cow.", "view": "I like to see what's comin'.", "far": "I had onions."},
}

class Hide extends Mini:
	## Eight places to hide, and more of the town than you'd think. Give everybody somewhere that suits them, and turn the lights off.
	var who: Array = [] # [name, what they need, where they are (-1), whether it went right (0 not known, 1, -1)]
	var best: Array = [] # one way it all works
	var row := 2 # 0 and 1 the places, 2 the people and the switch
	var col := 0
	var held := -1
	var dark := 0.0
	var goes := 0
	var words := ""

	func teach() -> Array: return ["Give everybody a place to hide.", "What they say tells you what they need. Each place says what it's got.", "Then try the lights. Whoever isn't happy comes back out."]

	func matters() -> int: return 1

	func begin() -> void:
		var many := 5 if Settings.easy else 7
		var names := CandleGames.GUESTS.keys()
		names.shuffle()
		names = names.slice(0, many)
		var needs := 1 if Settings.easy else 2
		for tries in 400: # places first, then what they'd ask for
			var at := range(8)
			at.shuffle()
			who = []
			best = []
			for k in many:
				var can: Array = CandleGames.SPOTS[at[k]][1].filter(func(p: String) -> bool: return CandleGames.GUESTS[names[k]].has(p))
				can.shuffle()
				if can.size() < needs: break
				who.append([names[k], can.slice(0, needs), -1, 0])
				best.append(at[k])
			if who.size() == many: break

	func auto() -> void: end(1.0)

	func in_(spot: int) -> int: return who.find_custom(func(q: Array) -> bool: return q[2] == spot)
	func wrong(q: Array) -> String:
		for p: String in q[1]: if p not in CandleGames.SPOTS[q[2]][1]: return p
		return ""
	func next() -> int: return who.find_custom(func(q: Array) -> bool: return q[2] < 0)

	func spot_rect(k: int) -> Rect2: return Rect2(area.position + Vector2(20 + (k % 4) * 212, 62 + (k / 4) * 132), Vector2(204, 124))
	func face_rect(k: int) -> Rect2: return Rect2(area.position + Vector2(20 + k * 92, 412), Vector2(80, 80))
	func switch_rect() -> Rect2: return Rect2(area.position + Vector2(676, 412), Vector2(184, 80))

	func helped() -> void: # two fewer of them, and not so fussy
		while who.size() > 5 and who[-1][2] < 0:
			who.pop_back()
			best.pop_back()
		for q: Array in who: q[1] = q[1].slice(0, 1)
		held = -1
		col = mini(col, who.size() - 1) if row == 2 else col

	func step(dt: float) -> void:
		if ended or dark <= 0.0: return
		dark -= dt
		if dark > 0.0: return
		var bad := 0
		for q: Array in who:
			q[3] = 1 if wrong(q) == "" else -1
			if q[3] < 0:
				q[2] = -1
				bad += 1
		if bad == 0:
			Sound.play("win")
			words = "Nobody. There's NOBODY in here. It's the best room I've ever seen."
			end(clampf(1.0 - goes * 0.15, 0.3, 1.0), 1.8)
			return
		goes += 1
		Sound.play("bonk", -5.0)
		if goes >= 4: # they've all known each other for sixty years
			for k in who.size():
				who[k][2] = best[k]
				who[k][3] = 0
			words = "They've had a word with each other, and moved. Try the lights."
			row = 2
			col = who.size()
			return
		words = "%s stuck out. They've come out to talk about it." % ("One" if bad == 1 else str(bad))
		row = 2
		col = next()

	func _use() -> void:
		words = ""
		if row == 2:
			if col >= who.size():
				if next() >= 0:
					words = "There's still somebody standing in the middle of the room."
					Sound.play("bad", -8.0)
				else:
					Sound.play("clunk")
					dark = 2.4
				return
			held = -1 if held == col else col
			Sound.play("pick", -8.0)
			if held >= 0:
				row = 0
				col = 0
			return
		var spot := row * 4 + col
		var there := in_(spot)
		if held < 0:
			if there >= 0:
				held = there
				who[there][2] = -1
				who[there][3] = 0
				Sound.play("pick", -8.0)
			return
		if there >= 0 and there != held:
			who[there][2] = who[held][2]
			who[there][3] = 0
		who[held][2] = spot
		who[held][3] = 0
		held = -1
		Sound.play("rustle", -4.0)
		row = 2
		col = next() if next() >= 0 else who.size()

	func _input(e: InputEvent) -> void:
		if ended or dark > 0.0: return
		if e is InputEventMouse:
			var m := mouse_at(e)
			var hit := false
			for k in 8: if spot_rect(k).has_point(m): row = k / 4; col = k % 4; hit = true
			for k in who.size(): if face_rect(k).has_point(m): row = 2; col = k; hit = true
			if switch_rect().has_point(m): row = 2; col = who.size(); hit = true
			if hit and e is InputEventMouseButton and pressed(e): _use()
			return
		var wide := who.size() + 1 if row == 2 else 4
		if e.is_action_pressed("g_left", true): col = posmod(col - 1, wide)
		elif e.is_action_pressed("g_right", true): col = posmod(col + 1, wide)
		elif e.is_action_pressed("g_up", true) or e.is_action_pressed("g_down", true):
			var to := posmod(row + (1 if e.is_action_pressed("g_down", true) else -1), 3)
			if to == 2 and row != 2: col = clampi(col * 2, 0, who.size())
			elif row == 2: col = clampi(col / 2, 0, 3)
			row = to
		elif pressed(e) and not (e is InputEventKey and e.echo): _use()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("EVERYBODY HIDE", "%s and %s: %s" % [Controls.key("move"), Controls.key("use"), "pick somebody up, or try the lights" if held < 0 else "find %s a place" % who[held][0]])
		var on := row * 4 + col if row < 2 else -1
		for k in 8:
			var r := spot_rect(k)
			draw_rect(r, Color("2a3440") if k == on else Color("20242a"))
			var i := in_(k)
			draw_rect(r, UI.AMBER if k == on else UI.GREEN if i >= 0 and who[i][3] > 0 else UI.LINE, false, 3.0 if k == on or i >= 0 and who[i][3] > 0 else 1.0)
			text(r.position + Vector2(12, 26), CandleGames.SPOTS[k][0], 19, UI.TEXT, Kit.bold)
			for p in 3: text(r.position + Vector2(12, 54 + p * 25), CandleGames.GOOD[CandleGames.SPOTS[k][1][p]], 18, Color("c0d0c4"))
			if i >= 0: CandleGames.face(self, who[i][0], Rect2(r.position + Vector2(148, 66), Vector2(50, 50)) if Settings.large else Rect2(r.position + Vector2(134, 50), Vector2(62, 62)))
		var about := held if held >= 0 else col if row == 2 and col < who.size() else in_(on) if on >= 0 else -1
		var l := Rect2(area.position + Vector2(20, 328), Vector2(840, 74))
		draw_rect(l, CandleGames.PAPER)
		if words != "": middle(l.get_center() + Vector2(0, 8), words, 22, CandleGames.INK, Kit.bold)
		elif about >= 0:
			var q: Array = who[about]
			for p in q[1].size(): text(l.position + Vector2(16, (46 if q[1].size() == 1 else 31) + p * 29), ("%s: " % q[0] if p == 0 else "And ") + "\"%s\"" % CandleGames.GUESTS[q[0]][q[1][p]], 20, CandleGames.INK)
		else: middle(l.get_center() + Vector2(0, 8), "Who's going where? She'll be down in a minute.", 22, CandleGames.INK, Kit.bold)
		for k in who.size():
			var r := face_rect(k)
			var out: bool = who[k][2] < 0
			CandleGames.face(self, who[k][0], r, Color.WHITE if out else Color(0.35, 0.4, 0.4))
			if not out: middle(r.get_center() + Vector2(0, 7), "hidden", 18, UI.TEXT, Kit.bold)
			draw_rect(r, UI.AMBER if held == k or row == 2 and col == k else Color("d8604a") if who[k][3] < 0 and out else UI.LINE, false, 4.0 if held == k or row == 2 and col == k else 2.0)
		var s := switch_rect()
		var ready_ := next() < 0
		draw_rect(s, Color("4a4020") if ready_ else Color("1e2226"))
		draw_rect(s, UI.AMBER if row == 2 and col >= who.size() else UI.LINE, false, 4.0 if row == 2 and col >= who.size() else 1.0)
		middle(s.get_center() + Vector2(0, 8), "LIGHTS OFF", 23, UI.TEXT if ready_ else UI.DIM, Kit.bold)
		if dark > 0.0:
			draw_rect(Rect2(area.position + Vector2(2, 56), Vector2(876, 442)), Color(0.02, 0.02, 0.05))
			for q: Array in who:
				var no := wrong(q)
				var c := spot_rect(q[2]).get_center()
				if no != "" and dark < 1.6: middle(c + Vector2(0, 6), CandleGames.NOISE[no], 19, Color("ffd890"), Kit.hand)
				elif sin(t * 2.0 + q[2] * 2.1) > -0.7: for x: float in [-7.0, 7.0]: draw_circle(c + Vector2(x, 0), 3.5, Color("e8f0e8")) # eyes


# ================================================================ sit down, Mother

class Sit extends Mini:
	## Every time something wants doing, she starts to get up. So he does it first. She's never sat through a whole evening.
	const JOBS := [["phone", "PHONE", 74.0], ["wash", "DRYER", 196.0], ["plates", "PLATES", 318.0], ["drink", "PUNCH", 600.0], ["spill", "SPILL", 704.0], ["door", "STAIRS", 806.0]]
	const DID := {"phone": "\"She's busy. She's busy sitting.\"", "wash": "It buzzed. I've buzzed it back.", "plates": "They're IN the sink. That's as far as I go.", "drink": "Lime green. It's a light.", "spill": "I've put a towel on it. I've put a HAT on the towel.", "door": "\"It's OPEN! Stop KNOCKING!\""}
	const HERS := ["Oh, I'll just get that.", "I'm up now, hon.", "It won't take me a second.", "I was going that way anyway."]
	const HOME := 440.0
	var x := 380.0
	var side := 1.0
	var mouse := -1.0
	var up: Dictionary = {} # which job, and how long before she sees to it
	var next := 1.2
	var clock := 0.0
	var work := 0.0
	var working := ""
	var ups := 0
	var mine := 0
	var gone := 0.0 # she's up
	var where := ""
	var told := 0.0 # till he can say it again
	var words := "SIT, Mother. It's all in hand."
	var last := false
	var late := 0.0

	func matters() -> int: return 1

	func long() -> float: return float(o.get("long", 40.0))
	func auto() -> void: end(1.0)
	func spot(id: String) -> float: return JOBS.filter(func(q: Array) -> bool: return q[0] == id)[0][2]

	func step(dt: float) -> void:
		if ended: return
		clock += dt
		told = maxf(0.0, told - dt)
		if work > 0.0:
			work -= dt
			if work <= 0.0:
				up.erase(working)
				mine += 1
				words = DID[working]
				working = ""
				Sound.play("good", -8.0)
		else:
			var s := Controls.stick().x
			if s != 0.0: mouse = -1.0
			var to := x + s * 420.0 * dt
			if mouse >= 0.0: to = move_toward(x, mouse, 420.0 * dt)
			if absf(to - x) > 0.1: side = signf(to - x)
			x = clampf(to, 40.0, 840.0)
		if last:
			late += dt
			if late > 14.0: _sat()
			return
		if gone > 0.0:
			gone -= dt
			if gone <= 0.0:
				up.erase(where)
				where = ""
		for id: String in up.keys():
			if id == working or id == where: continue
			up[id] -= dt
			if up[id] <= 0.0 and gone <= 0.0:
				where = id
				gone = 2.2
				ups += 1
				words = "\"%s\"" % HERS[(ups - 1) % HERS.size()]
				Sound.play("creak", -4.0)
		next -= dt
		if clock < long():
			if next <= 0.0 and up.size() < 4:
				var free := JOBS.filter(func(q: Array) -> bool: return not up.has(q[0]))
				var id: String = free.pick_random()[0]
				up[id] = Settings.by(9.5, 6.8)
				Sound.play({"phone": "ring", "wash": "beepbeep", "plates": "clunk", "drink": "clue", "spill": "splash", "door": "knock"}[id], -9.0)
				next = lerpf(2.6, 1.36, clampf(clock / 55.0, 0.0, 1.0)) * Settings.by(1.35, 1.0)
		elif up.is_empty() and gone <= 0.0 and work <= 0.0:
			last = true
			words = "There's nothing left to do. ...There's a chair."

	func _sat() -> void:
		if o.has("out"): o.out["ups"] = ups
		x = 520.0
		words = "..."
		Sound.play("chime")
		end(clampf(1.0 - ups * 0.12, 0.1, 1.0), 2.2)

	func _use() -> void:
		if work > 0.0: return
		if last:
			if absf(x - 520.0) < 60.0: _sat()
			return
		var near := ""
		var far := 64.0
		for id: String in up:
			if absf(spot(id) - x) < far and id != where:
				far = absf(spot(id) - x)
				near = id
		if near != "":
			working = near
			work = 0.5
			Sound.play("tick", -8.0)
		elif absf(x - HOME) < 80.0 and gone <= 0.0 and told <= 0.0:
			told = 9.0
			for id: String in up: up[id] = minf(up[id] + 3.0, 9.5)
			words = "\"SIT, Mother.\"  \"I'm only LOOKING, hon.\""
			Sound.play("item", -8.0)

	func _input(e: InputEvent) -> void:
		if ended: return
		if e is InputEventMouseMotion and e.relative.length() > 0.5: mouse = clampf(mouse_at(e).x - area.position.x, 40.0, 840.0)
		elif pressed(e) and not (e is InputEventKey and e.echo):
			_use()
			get_viewport().set_input_as_handled()

	var room: Scenery
	var stuff := {} # the last thing in each of them's only there some of the time
	var spare: Node3D # the other chair

	func _room() -> void:
		room = Scenery.new(self, Vector2(876, 370), 262, {"dim": 0.85})
		room.wall(Color("7a6650"), 1, Color("4a3a2c")).ground(Color("8a7a68"), 13)
		var red := Color("c84a42")
		var shake := Kit.show(Kit.Mesher.new().box(Vector3(0, 0, 0), Vector3(0.62, 0.8, 0.14), red).box(Vector3(0, -0.1, 0.09), Vector3(0.36, 0.36, 0.05), Color("f4ead0")).bar(Vector3(-0.42, 0.5, 0.1), Vector3(0.42, 0.5, 0.1), 0.07, red.darkened(0.2)).done())
		shake.add_child(Kit.show(Kit.Mesher.new().ball(Vector3(0.22, 0.28, 0.1), Vector3.ONE * 0.05, Color("ffe08a"), 0, 1.6).done()))
		stuff.phone = room.put(shake, room.wall_at(72, 172, 0.08))
		var w := Kit.prop("washer", {})
		w.add_child(Kit.show(Kit.Mesher.new().ball(Vector3(0.28, 1.02, -0.2), Vector3.ONE * 0.05, Color("ff6a4a"), 0, 1.6).done()))
		stuff.wash = room.put(w, room.floor_at(194, 286), 0, 1.25)
		var plate := func(n: int) -> Node3D:
			var b := Kit.Mesher.new()
			for i in n: b.cyl(Vector3((i % 2) * 0.04, 0.8 + i * 0.05, 0.05), 0.2, 0.26, 0.04, Color("f4f0e4"), 0, 0, 14)
			return Kit.show(b.done())
		var sink := Kit.prop("sink", {})
		sink.add_child(plate.call(7))
		stuff.plates = room.put(sink, room.floor_at(316, 280), 0, 1.15)
		var bowl := Kit.prop("table", {"w": 1.1, "d": 0.6})
		bowl.add_child(Kit.show(Kit.Mesher.new().cyl(Vector3(0, 0.78, 0), 0.22, 0.4, 0.34, Color("a8c8d0"), 0, 0, 14).cyl(Vector3(0.44, 0.78, 0.1), 0.05, 0.07, 0.12, Color("d8503a")).cyl(Vector3(-0.44, 0.78, 0.12), 0.05, 0.07, 0.12, Color("d8503a")).done()))
		bowl.add_child(Kit.show(Kit.Mesher.new().cyl(Vector3(0, 1.1, 0), 0.38, 0.38, 0.03, Color("7ae05a"), 0, 0.2, 14).done()))
		stuff.drink = room.put(bowl, room.floor_at(598, 286), 0, 1.1)
		var up_ := Kit.prop("stairs_up", {})
		up_.add_child(Node3D.new())
		stuff.door = room.put(up_, room.floor_at(806, 290), 0, 1.0)
		var seat := func() -> Node3D: return Kit.prop("chair", {"c": "8a4656"})
		room.put(seat.call(), room.floor_at(HOME - 2, 300), 0, 1.1)
		spare = room.put(seat.call(), room.floor_at(518, 300), 0, 1.1)

	func _draw() -> void:
		frame("SIT DOWN, MOTHER", "%s: go to a job.  %s: do it, before she does." % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		if room == null: _room()
		for k: String in stuff:
			stuff[k].position.x = room.floor_at(float(JOBS.filter(func(q: Array) -> bool: return q[0] == k)[0][2]) - 2.0, 200).x + (sin(t * 40.0) * 0.03 if up.has(k) else 0.0)
			var more := stuff[k].get_child(-1) as Node3D
			more.visible = up.has(k) if k != "drink" else not up.has(k)
		spare.visible = last or ended
		room.again()
		room.show(self, a + Vector2(2, 58))
		var low := 0.0
		for k in 23: # somebody's put lights up
			var p := a + Vector2(18 + k * 38.5, 72 + sin(k * 0.8) * 7.0)
			draw_circle(p, 4.5, [Color("ffd86a"), Color("ff9ad0"), Color("8ad8ff"), Color("a8f0a0")][k % 4].darkened(0.25 * float(int(t * 2.0 + k) % 3 == 0)))
		for q: Array in JOBS: _thing(q, a + Vector2(q[2], 0))
		# and her
		if not up.is_empty(): low = 1.0 - clampf(up.values().min() / 7.0, 0.0, 1.0)
		var her := Vector2(HOME, 366.0 - low * 16.0) if gone <= 0.0 else Vector2(lerpf(spot(where), HOME, absf(gone - 1.1) / 1.1), 372.0)
		ConGames.body(self, a + her, 0.92, Color("d888a8"), Color("ecbca0"), Color("c8b8b0"), "curlers", 1.0)
		draw_set_transform(Vector2.ZERO)
		if gone <= 0.0 and low > 0.55 and not last: ConGames.bubble(self, a + Vector2(HOME, 214), "I'll just...", UI.AMBER, 20)
		var me := Vector2(x, 420.0 if not (ended or last and absf(x - 520.0) < 8.0 and ended) else 372.0)
		ConGames.norb(self, a + me, 0.92, side, true, sin(t * 16.0) * 0.05 * float(work > 0.0))
		if work > 0.0: bar(a + Vector2(x - 40, 262), 80, 1.0 - work / 0.5, UI.GREEN)
		if last and not ended: ConGames.bubble(self, a + Vector2(520, 214), "%s: sit down" % Controls.key("use"), UI.GREEN, 20)
		middle(a + Vector2(440, 462), words, 24, Color("ffe9c0"), Kit.hand)
		text(a + Vector2(24, 494), "Done: %d" % mine, 20, UI.DIM)
		var got := "She's got up: %d" % ups
		text(a + Vector2(856 - Kit.ui.get_string_size(got, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x, 494), got, 20, UI.DIM)
		bar(a + Vector2(340, 480), 200, clampf(clock / long(), 0.0, 1.0), Color("c89ad8"))

	func _thing(q: Array, p: Vector2) -> void:
		var on := up.has(q[0])
		if q[0] == "spill" and on:
			draw_set_transform(p + Vector2(0, 352), 0.0, Vector2(1.0, 0.3))
			draw_circle(Vector2.ZERO, 46, Color("7ae05a"))
			draw_circle(Vector2(38, 10), 22, Color("7ae05a"))
			draw_circle(Vector2(-14, -10), 14, Color("a8f08a"))
			draw_set_transform(Vector2.ZERO)
		draw_rect(Rect2(p + Vector2(-40, 101), Vector2(80, 24)), Color(0.05, 0.05, 0.06, 0.75))
		middle(p + Vector2(0, 118), q[1], 18, UI.TEXT if on else UI.DIM, Kit.bold)
		if on:
			var k := clampf(up[q[0]] / 7.0, 0.0, 1.0)
			draw_circle(p + Vector2(0, 150), 17, Color(0, 0, 0, 0.6)); draw_arc(p + Vector2(0, 150), 13, -PI / 2, -PI / 2 + TAU * k, 24, UI.GREEN if k > 0.5 else UI.AMBER if k > 0.25 else Color("ff6a4a"), 6.0)

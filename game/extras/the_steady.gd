class_name TheSteady
extends RefCounted
## SPOILERS. The same man's outside every shop downtown, and he's never once blinked. He's a dummy. Four shopkeepers went in together, since
## nobody walks into an empty place. And Wanda's already got one, in the window of the Comet. He's got a beard.

const LADY := "Imogen, outside"
const WHERE := [[211.0, 61.6, 0], [167.6, 62.0, 0], [200.0, 90.4, 0]] # the coffee shop, the barber's, the movies
const HER := [198.3, 91.0, -20]

const CASES := [
	{"id": "steady", "from": 2, "sticker": "eye", "tell": 2, "turn": 5, "title": "A Very Good Customer", "lead": "There's a man outside the coffee shop, downtown. Same chair, same cup, three days. Somebody's PAYING him to sit there.",
		"stops": [
			{"at": "tq_man0", "place": "pudding", "hint": "Downtown's a long way east. It's on Gravy Boulevard, past Ladle Lane. He's outside the coffee shop. I'll act natural.", "got": "He never blinked. He never touched his coffee. There's a cobweb from the cup to his thumb.",
				"talk": [["Norb", "Nice day for it."], ["Norb", "..."], ["Norb", "\"For what,\" you're thinking. Good. You're a listener."], ["Norb", "Who are you waiting for, pal? Is it ME?"], ["Norb", "..."], ["Norb", "He's giving me nothing. Well, I can do nothing. I've done it for years."]],
				"mini": "turns:stare", "then": [["Norb", "Twenty minutes. My eyes are like two raisins. His aren't even wet."], ["Norb", "And there's a cobweb on his coffee. It goes from the cup to his thumb."], ["Norb", "He's the best they've got."]]},
			{"at": "tq_man1", "place": "pudding", "hint": "I went around the block to throw him off, and his chair's empty. There's a coat like that farther west on Gravy Boulevard. It's outside the barber's.", "got": "He beat me here, and he never PASSED me. His newspaper's from 2011.",
				"talk": [["Norb", "YOU. I came straight down the street. You never passed me."], ["Norb", "..."], ["Norb", "He's got a newspaper now. He's been on page four since I sat down."], ["Norb", "\"BEANS EXPECTED.\" This is from 2011. The beans have been and gone."],
					["Norb", "And it says \"BACK IN 10 MINUTES\" on that door. The tape's gone yellow. You're waiting for a man who's never coming back."], ["Norb", "...Is it sad, or is it a really good cover?"]]},
			{"at": "tq_man2", "place": "pudding", "hint": "Gone again. But he's left two thin tracks, from the bench to Biscuit Street. It's one street south. They stop outside the movies.", "got": "The tracks go right up to his shoes. And there's a card in his pocket, in four people's handwriting.",
				"talk": [["Norb", "He's first in line. And there isn't a line."], ["Norb", "These are wheels. Two of them. They go right up to his shoes, and then they stop."], ["Norb", "He doesn't walk anywhere. He gets delivered."],
					["Norb", "There's a card in his top pocket. \"Coffee, till somebody sits with him. Then the barber's. Then the movies. Pizza, if dry.\""], ["Norb", "It's in four different people's writing. So he's got four BOSSES. I haven't even got one."]]}],
		"at": "@Imogen, outside", "place": "pudding", "hint": "There's a lady coming out of the movies, on Biscuit Street, with a hand truck. She walked straight up to him. She didn't even say hello. Tell her who he really is.",
		"talk": [["Imogen", "Would you mind, darling? He's due somewhere else."], ["Norb", "He's not going anywhere. I've got some questions for him."], ["Imogen", "You'll find him very discreet."]],
		"q": ["He's a professional. He's here to watch ME", "There are THREE of him. They're brothers", "He's a DUMMY. You all SHARE him"], "right": 2,
		"wrong": ["You, darling? He's fully booked.", "Three? We can hardly keep one in socks.", ""],
		"after": [["Imogen", "Sh! Not in front of the street."], ["Norb", "He's PLASTER! I told that man about my MOTHER!"], ["Imogen", "Nobody goes into an empty place, darling. They look in the window, they see nobody, and they keep walking."], ["Imogen", "So four of us went in together. He was $40 each."],
			["Norb", "The barber's isn't even OPEN!"], ["Imogen", "No, darling. But he'd paid his share."], ["Norb", "So the whole street thinks you've got a customer. And you've NEVER had a customer."], ["Imogen", "It works on everybody. You sat down next to him."],
			["Norb", "..."], ["Imogen", "We did ask Wanda to come in on it, at the Comet. She said no, thank you, she's got one."], ["Norb", "Wanda's got one too? Where?"], ["Imogen", "On a stool, darling. Right where you can see him from the road. Beard. Old brown hat. She says he talks."],
			["Norb", "He talks?"], ["Imogen", "All day. She says he runs on tenders."], ["Norb", "I've never seen him. And I'm in there every..."], ["Norb", "..."], ["Norb", "I'm a regular."], ["Imogen", "That's what it says on his card, darling."]],
		"truth": "He's got four jobs, and he's made of plaster. I've been doing the same work for years, for nothing. I asked Wanda about it. She refilled my coffee, and she turned my stool to face the road.",
		"end": "I still say hello to him. He knows more about me than anybody in town, and he's never told a SOUL. You can't buy that. Well, you can. It was $40 each.",
		"post": ["DOWNTOWN IS BUSY, SAYS DOWNTOWN", "\"He never complains,\" say four stores", "Trade is up on Gravy Boulevard and Biscuit Street, and owners are thanking one loyal customer. Asked for his secret, he said nothing, and he went on saying it until our reporter left."]},
]

const FACTS := ["There's a kind of statue that's only a statue when you LOOK at it. I read that on a bus. The other passengers were very still.", ["@Imogen", "She's shared a man with three other stores for years, and nobody's said a thing."]]


static func at() -> int: return int(G.cases.get("steady", 0)) if G.hero == "Norb" else 0
static func out(p: Place) -> bool: return p.key == "pudding" and G.hero == "Norb" and Streets.out("city_hall")

## Which of the three he's at. Afterwards he goes on doing his rounds.
static func spot() -> int: return mini(at(), 2) if at() >= 0 else Eats.day() % 3


static func people(p: Place) -> void:
	if not out(p) or at() >= 0 and not Cases.is_open("steady"): return
	for i in 3: if i != spot(): p.remove("tq_man%d" % i)
	put_out(p, spot())


static func put_out(p: Place, n: int) -> void:
	var id := "tq_man%d" % n
	if not p.things.has(id):
		p.put("tq_man", WHERE[n][0], WHERE[n][1], WHERE[n][2], {"n": n}, {"id": id, "name": "A man" if at() >= 0 else "A very good customer", "reach": 1.8,
			"look": ["He's looking right through me. That takes training.", "He hasn't turned the page. Maybe it's a very good page.", "He's first in line. He'll be first tomorrow, too."][n] if at() >= 0 else
				["\"Morning.\" ...He's a good listener.", "Page four. I told him how it ends. The beans come.", "I told him about the thing with the moon. He took it very well."][n]})
	if at() == 3:
		if not p.folk.has(LADY):
			p.person("Imogen", HER[0], HER[1], HER[2], "stand", LADY)
			p.put("tq_truck", HER[0] + 0.75, HER[1] - 0.5, 20, {}, {"id": "tq_truck", "name": "", "look": "", "reach": -9.0, "free": true})
	elif p.folk.has(LADY):
		p.drop(LADY)
		p.remove("tq_truck")


static var _wait := 0.0
static var _was := 0


## He's only ever moved while nobody's looking.
static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0 and at() == _was: return
	_wait = 0.2
	_was = at()
	if not out(g.place) or g.norb == null: return
	if g.place.folk.has(LADY) and g.place.folk.has("Imogen"): g.place.drop("Imogen") # there's only one of her, and she's out here
	if at() >= 0 and not Cases.is_open("steady"): return
	var n := spot()
	for i in 3: if i != n and g.place.things.has("tq_man%d" % i) and not _near(g, WHERE[i], 13.0): g.place.remove("tq_man%d" % i)
	if not g.place.things.has("tq_man%d" % n):
		if not _near(g, WHERE[n], 5.0): # never on top of him
			put_out(g.place, n)
			g.place.mark_new()
			if not g.route.is_empty(): g.route = g.place.path(g.norb.position, g.route[-1]) # nor in his way
	elif (at() == 3) != g.place.folk.has(LADY) and (at() == 3 or not _near(g, HER, 16.0)): put_out(g.place, n) # she comes straight out


static func _near(g: Game, q: Array, m: float) -> bool: return g.norb.position.distance_to(Vector3(q[0], 0, q[1])) < m


static func use(s: Story, id: String) -> bool:
	if id != "@" + LADY: return false
	await s.g.talk([["Imogen", "I'm not here, darling. If anybody asks, neither is he."]])
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind == "tq_truck":
		m.size = Vector3(0.5, 1.2, 0.5)
		for x: float in [-0.2, 0.2]:
			m.bar(Vector3(x, 0.12, 0), Vector3(x, 1.15, -0.22), 0.025, Color("c83028"))
			m.cyl(Vector3(x * 1.35 - 0.03, 0.02, -0.08), 0.1, 0.1, 0.06, Color("2a2a2e"))
		for y: float in [0.4, 0.75, 1.15]: m.bar(Vector3(-0.2, y, -0.05 - (y - 0.12) * 0.17), Vector3(0.2, y, -0.05 - (y - 0.12) * 0.17), 0.02, Color("c83028"))
		m.box(Vector3(0, 0.05, 0.14), Vector3(0.46, 0.03, 0.3), Color("9aa0a8"), 0, 0.02)
		return true
	if kind != "tq_man": return false
	var n: int = int(o.get("n", 0))
	var sits := n < 2
	var skin := Color("e8bfa4")
	var coat := Color("b8925a")
	var y := -0.42 if sits else 0.0 # how much lower the top of him is
	m.size = Vector3(1.7 if n == 0 else 0.7, 1.0, 0.7)
	if sits:
		for x: float in [-0.13, 0.13]:
			m.bar(Vector3(x, 0.5, 0.02), Vector3(x, 0.5, 0.42), 0.085, Color("4a4a58"))
			m.bar(Vector3(x, 0.5, 0.42), Vector3(x, 0.08, 0.46), 0.075, Color("4a4a58"))
			m.soft(Vector3(x, 0.05, 0.53), Vector3(0.13, 0.1, 0.28), 0.04, Color("3a2a20"))
		if n == 0:
			m.box(Vector3(0, 0.4, 0), Vector3(0.46, 0.05, 0.46), Color("6a7a5a")).box(Vector3(0, 0.75, -0.24), Vector3(0.46, 0.5, 0.04), Color("6a7a5a"))
			for x: float in [-0.2, 0.2]: for z: float in [-0.2, 0.2]: m.bar(Vector3(x, 0, z), Vector3(x, 0.4, z), 0.02, Color("3a3a3a"))
			m.cyl(Vector3(0.72, 0, 0.25), 0.2, 0.05, 0.05, Color("3a3a3a")).bar(Vector3(0.72, 0, 0.25), Vector3(0.72, 0.7, 0.25), 0.03, Color("3a3a3a"))
			m.cyl(Vector3(0.72, 0.7, 0.25), 0.34, 0.34, 0.03, Color("e8e0d0"), 0, 0.02)
			m.cyl(Vector3(0.55, 0.73, 0.28), 0.045, 0.06, 0.09, Color("a83a3a"), 0, 0.02)
		else:
			m.box(Vector3(0, 0.42, -0.02), Vector3(1.6, 0.06, 0.44), Color("8a5a34"), 1).box(Vector3(0, 0.8, -0.25), Vector3(1.6, 0.4, 0.05), Color("8a5a34"), 1)
			for x: float in [-0.7, 0.7]: m.box(Vector3(x, 0.2, -0.02), Vector3(0.06, 0.4, 0.4), Color("3a3a3a"))
	else:
		m.size = Vector3(0.6, 1.0, 0.5)
		for x: float in [-0.11, 0.11]:
			m.bar(Vector3(x, 0.08, 0), Vector3(x, 0.8, 0), 0.085, Color("4a4a58"))
			m.soft(Vector3(x, 0.05, 0.06), Vector3(0.13, 0.1, 0.28), 0.04, Color("3a2a20"))
	m.soft(Vector3(0, 1.12 + y, 0), Vector3(0.52, 0.68, 0.32), 0.13, coat, 15)
	m.box(Vector3(0, 1.1 + y, 0.162), Vector3(0.02, 0.5, 0.01), coat.darkened(0.3))
	m.box(Vector3(0.14, 1.22 + y, 0.165), Vector3(0.11, 0.1, 0.01), Color("f4efe2"), 0, 0.04) # his card
	m.cyl(Vector3(0, 1.4 + y, 0), 0.15, 0.13, 0.1, Color("3a7a5a"))
	for x: float in [-1.0, 1.0]:
		var hand := Vector3(0.42 if x > 0 and n == 0 else x * 0.16, 1.02 + y + (0.16 if n == 0 and x > 0 else 0.0), 0.3) if sits else Vector3(x * 0.33, 0.78, 0.04)
		m.bar(Vector3(x * 0.27, 1.34 + y, 0), Vector3(x * 0.34, 1.05 + y, 0.06), 0.075, coat, 15).bar(Vector3(x * 0.34, 1.05 + y, 0.06), hand, 0.065, coat, 15)
		m.ball(hand, Vector3.ONE * 0.065, skin)
	if n == 1:
		m.box(Vector3(0, 0.72, 0.36), Vector3(0.6, 0.4, 0.01), Color("efe6cc"), 0, 0.03) # upside down would've been too much
		for i in 4: m.box(Vector3(0, 0.84 - i * 0.07, 0.367), Vector3(0.5, 0.02, 0.004), Color("8a8478"))
	m.ball(Vector3(0, 1.62 + y, 0), Vector3(0.145, 0.18, 0.15), skin)
	m.ball(Vector3(0, 1.6 + y, 0.155), Vector3(0.028, 0.035, 0.03), skin.darkened(0.06))
	for x: float in [-0.055, 0.055]:
		m.ball(Vector3(x, 1.655 + y, 0.128), Vector3(0.03, 0.03, 0.02), Color("ffffff"))
		m.ball(Vector3(x, 1.655 + y, 0.144), Vector3(0.014, 0.016, 0.01), Color("2a3a5a"))
	m.box(Vector3(0, 1.555 + y, 0.145), Vector3(0.12, 0.025, 0.02), Color("6a4a30"))
	m.ball(Vector3(0, 1.74 + y, -0.01), Vector3(0.165, 0.09, 0.17), Color("5a6a4a"), 4).box(Vector3(0, 1.715 + y, 0.15), Vector3(0.2, 0.025, 0.1), Color("5a6a4a"))
	return true


# ================================================================ whoever blinks first
class Stare extends Turns.Desk:
	## Keep looking at him. Things go by, and they pull. Push the other way. It takes as long as it takes, however it goes.
	## go: [what goes by, which way it pulls (x, y), what he thinks].
	const EACH := 4.2
	const REST := 1.3
	var look := Vector2.ZERO # where his eyes are. Past 1 they've gone
	var on := -1
	var clock := -1.6
	var shut := 0.0
	var pointer := false
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func pull() -> Vector2:
		if on < 0 or on >= o.go.size() or clock < 0.0: return Vector2.ZERO
		return Vector2(o.go[on][1][0], o.go[on][1][1]).normalized()

	func auto() -> void:
		look = Vector2.ZERO
		clock += 0.35

	func _input(e: InputEvent) -> void: if e is InputEventMouseMotion: pointer = true

	func step(dt: float) -> void:
		super(dt)
		if done: return
		shut = maxf(0.0, shut - dt)
		clock += dt
		if clock >= EACH or on < 0 and clock >= 0.0:
			on += 1
			clock = -REST if on > 0 else 0.0
			if on >= o.go.size():
				done = true
				say(o.good)
				end(marks(), 3.0)
				return
		if on >= 0 and clock >= 0.0 and clock - dt < 0.0: say(o.go[on][2])
		if shut > 0.0: return
		var s := Controls.stick()
		if s == Vector2.ZERO and pointer and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			s = ((get_local_mouse_position() - mid()) / 160.0).limit_length(1.0)
		var k := minf(1.0, clock / 0.8) * (0.62 + on * 0.055)
		look += (pull() * k + s * 1.25) * dt
		look += Vector2(sin(t * 1.9), cos(t * 1.4)) * 0.09 * dt
		if pull() == Vector2.ZERO and s == Vector2.ZERO: look = look.move_toward(Vector2.ZERO, dt * 0.5)
		if look.length() <= 1.0: return
		look = Vector2.ZERO
		shut = 0.8
		say(o.no[slips % o.no.size()], false)

	func mid() -> Vector2: return area.position + Vector2(440, 242)

	func _draw() -> void:
		var near := clampf(look.length(), 0.0, 1.0)
		frame(o.title, "" if done else "%s: push your eyes back to his     %d of %d" % [Controls.key("move"), clampi(on + 1, 1, o.go.size()), o.go.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("a8bcc0"))
		draw_rect(Rect2(r.position + Vector2(0, 270), Vector2(848, 106)), Color("8f8a80"))
		draw_rect(Rect2(r.position + Vector2(60, 20), Vector2(190, 250)), Color("7a5a48")) # the coffee shop
		draw_rect(Rect2(r.position + Vector2(76, 60), Vector2(158, 130)), Color("dfe8d8"))
		var c := mid() + Vector2(0, 18)
		var under := r.end.y - c.y
		draw_colored_polygon(PackedVector2Array([c + Vector2(-52, 92), c + Vector2(52, 92), c + Vector2(128, 126), Vector2(c.x + 142, r.end.y), Vector2(c.x - 142, r.end.y), c + Vector2(-128, 126)]), Color("b8925a"))
		draw_line(c + Vector2(0, 112), c + Vector2(0, under), Color("8a6a3c"), 4)
		draw_rect(Rect2(c + Vector2(-44, 74), Vector2(88, 38)), Color("3a7a5a"))
		draw_set_transform(c, 0.0, Vector2(0.84, 1.0))
		draw_circle(Vector2.ZERO, 102, Color("e8bfa4"))
		draw_set_transform(Vector2.ZERO)
		draw_circle(c + Vector2(40, -8), 4, Color("d0a088")) # a chip out of him
		for d: float in [-34.0, 34.0]:
			draw_circle(c + Vector2(d, -22), 21, Color.WHITE)
			draw_circle(c + Vector2(d, -22), 10, Color("2a3a5a"))
			draw_circle(c + Vector2(d + 3, -26), 3, Color.WHITE)
		draw_circle(c + Vector2(0, 12), 12, Color("dcae92"))
		draw_rect(Rect2(c + Vector2(-36, 30), Vector2(72, 13)), Color("6a4a30"))
		draw_line(c + Vector2(-16, 58), c + Vector2(16, 58), Color("a86a5a"), 4)
		var cap := PackedVector2Array([c + Vector2(-92, -54)])
		for i in 17: cap.append(c + Vector2(-cos(i * PI / 16.0) * 90.0, -58 - sin(i * PI / 16.0) * 58.0))
		cap.append(c + Vector2(92, -54))
		draw_colored_polygon(cap, Color("5a6a4a"))
		draw_rect(Rect2(c + Vector2(-98, -62), Vector2(196, 15)), Color("4a5a3a"))
		if on >= 0 and on < o.go.size() and clock >= 0.0: _by(o.go[on][0], r, clock / EACH)
		var eye := mid() + Vector2(0, -4) + look * Vector2(190, 130) # where he's looking
		var col := UI.GREEN.lerp(UI.AMBER, near)
		draw_arc(eye, 58, 0, TAU, 48, Color(col, 0.95), 5)
		draw_arc(eye, 66, 0, TAU, 48, Color(0, 0, 0, 0.35), 3)
		if pull() != Vector2.ZERO and shut <= 0.0: # which way it's going
			var a := eye + pull() * 78.0
			var side := pull().orthogonal() * 11.0
			draw_colored_polygon(PackedVector2Array([a + pull() * 20.0, a + side, a - side]), UI.AMBER)
		var lid := 1.0 if shut > 0.55 else shut / 0.55
		if lid > 0.0:
			draw_rect(Rect2(r.position, Vector2(848, 190.0 * lid)), Color("1a1210"))
			draw_rect(Rect2(r.position + Vector2(0, 376.0 - 190.0 * lid), Vector2(848, 190.0 * lid)), Color("1a1210"))
		speaks(436)

	func _by(what: String, r: Rect2, k: float) -> void:
		var p := r.position
		match what:
			"bus":
				var x := lerpf(520.0, 700.0, minf(1.0, k * 2.0))
				draw_rect(Rect2(p + Vector2(x, 150), Vector2(848 - x, 130)), Color("d8a03a"))
				for i in 3: if x + 20 + i * 70 < 800: draw_rect(Rect2(p + Vector2(x + 16 + i * 70, 168), Vector2(minf(52.0, 832 - x - i * 70), 44)), Color("2a3a44"))
				draw_circle(p + Vector2(x + 50, 282), 20, Color("2a2a2e"))
			"pigeon":
				var q := p + Vector2(424, 72 - 40.0 * maxf(0.0, 1.0 - k * 4.0) + sin(t * 9.0) * 2.0)
				draw_set_transform(q, 0.0, Vector2(1.5, 1.0))
				draw_circle(Vector2.ZERO, 20, Color("8a94a4"))
				draw_set_transform(Vector2.ZERO)
				draw_circle(q + Vector2(26, -20), 12, Color("6a7a90"))
				draw_circle(q + Vector2(30, -22), 3, Color("f0a040"))
				draw_line(q + Vector2(36, -20), q + Vector2(48, -16), Color("3a3a40"), 5)
			"dog":
				var q := p + Vector2(lerpf(20.0, 170.0, minf(1.0, k * 2.5)), 330)
				draw_rect(Rect2(q + Vector2(-60, -30), Vector2(90, 40)), Color("a8683a"))
				for d: float in [-50.0, -30.0, 6.0, 22.0]: draw_line(q + Vector2(d, 8), q + Vector2(d + sin(t * 9.0 + d) * 4.0, 36), Color("8a5028"), 9)
				draw_circle(q + Vector2(38, -40), 24, Color("a8683a"))
				draw_circle(q + Vector2(58, -34), 11, Color("c88a5a"))
				draw_circle(q + Vector2(66, -38), 5, INK)
				draw_circle(q + Vector2(42, -46), 4, INK)
				draw_line(q + Vector2(-60, -24), q + Vector2(-82, -46 + sin(t * 16.0) * 10.0), Color("a8683a"), 9)
			"donut":
				var q := p + Vector2(lerpf(40.0, 200.0, minf(1.0, k * 1.6)), 100)
				draw_arc(q, 26, 0, TAU, 32, Color("c88a4a"), 22)
				draw_arc(q, 27, 0, TAU, 32, Color("f08ab0"), 14)
				for i in 8: draw_circle(q + Vector2.from_angle(i * 0.8) * 27.0, 3, [Color.WHITE, Color("ffe08a"), Color("8ad0f0")][i % 3])
			"saucer": # it's a hubcap
				var q := p + Vector2(720 + sin(t * 3.0) * 16.0, 74)
				draw_set_transform(q, sin(t * 5.0) * 0.2, Vector2(1.0, 0.42))
				draw_circle(Vector2.ZERO, 58, Color("b0b8c0"))
				draw_circle(Vector2(0, -14), 26, Color("dfe6ea"))
				draw_set_transform(Vector2.ZERO)

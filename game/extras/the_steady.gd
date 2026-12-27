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
			{"at": "tq_man0", "place": "pudding", "hint": "Downtown's a long way east. Gravy Boulevard, past the bank and the post office, and over Ladle Lane. The coffee shop's right after the bakery. He's outside. I'll act natural.", "got": "He never blinked. He never touched his coffee. There's a cobweb from the cup to his thumb.",
				"talk": [["Norb", "Nice day for it."], ["Norb", "..."], ["Norb", "\"For what,\" you're thinking. Good. You're a listener."], ["Norb", "Who are you waiting for, pal? Is it ME?"], ["Norb", "..."], ["Norb", "He's giving me nothing. Well, I can do nothing. I've done it for years."]],
				"mini": "turns:stare", "then": [["Norb", "Twenty minutes. My eyes are like two raisins. His aren't even wet."], ["Norb", "And there's a cobweb on his coffee. It goes from the cup to his thumb."], ["Norb", "He's the best they've got."]]},
			{"at": "tq_man1", "place": "pudding", "hint": "I went around the block, and his chair's empty. There's a coat like that back west on Gravy Boulevard, over Ladle Lane. It's outside the barber's, by the drugstore.", "got": "He beat me here, and he never PASSED me. His newspaper's from 2011.",
				"talk": [["Norb", "YOU. I came straight down the street. You never passed me."], ["Norb", "..."], ["Norb", "He's got a newspaper now. He's been on page four since I sat down."], ["Norb", "\"BEANS EXPECTED.\" This is from 2011. The beans have been and gone."],
					["Norb", "And it says \"BACK IN 10 MINUTES\" on that door. The tape's gone yellow. You're waiting for a man who's never coming back."], ["Norb", "...Is it sad, or is it a really good cover?"]]},
			{"at": "tq_man2", "place": "pudding", "hint": "Gone again. But he's left two thin tracks, from the bench to Biscuit Street. It's one street south. They stop outside the movies, next to the pizza place.", "got": "The tracks go right up to his shoes. And there's a card in his pocket, in four people's handwriting.",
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

	var town: Scenery
	var him: Scenery
	var by := {}

	func _town() -> void:
		town = Scenery.new(self, Vector2(848, 376), 270, {"sky": Looker.sky(Color("a8bcc0")), "per": 110.0})
		town.street(0.0, 2.9)
		town.prop("lamppost", 700, 290)
		var c := mid() + Vector2(0, 18) - area.position - Vector2(16, 54)
		him = Scenery.new(self, Vector2(848, 376), 376, {"tilt": 0.0, "clear": true})
		var p := func(x: float, y: float, z := 0.0) -> Vector3: return him.wall_at(c.x + x, c.y + y, z)
		var skin := Color("e8bfa4")
		var b := him.m
		b.soft(p.call(0, 176, -0.3), Vector3(3.9, 2.2, 1.3), 0.5, Color("b8925a"), 15).bar(p.call(0, 116, 0.36), p.call(0, 260, 0.4), 0.04, Color("8a6a3c"))
		b.cyl(p.call(0, 150, 0.0), 0.62, 0.62, 1.0, skin.darkened(0.08)).soft(p.call(0, 100, 0.2), Vector3(1.8, 0.56, 1.3), 0.2, Color("3a7a5a"), 16)
		b.ball(p.call(0, 0), Vector3(1.14, 1.36, 1.1), skin, 0, 0, 14, 24)
		for x: float in [-1.0, 1.0]:
			b.ball(p.call(x * 88, -4, -0.1), Vector3(0.16, 0.3, 0.2), skin.darkened(0.06))
			b.ball(p.call(x * 34, -22, 0.96), Vector3(0.29, 0.27, 0.16), Color("fbf8f4"), 0, 0.12, 9, 16).ball(p.call(x * 34, -22, 1.08), Vector3(0.14, 0.14, 0.08), Color("2a3a5a")).ball(p.call(x * 34 + 3, -26, 1.17), Vector3.ONE * 0.035, Color.WHITE, 0, 0.8)
			b.soft(p.call(x * 34, -50, 1.0), Vector3(0.5, 0.09, 0.14), 0.04, Color("6a4a30"))
			b.soft(p.call(x * 20, 36, 1.06), Vector3(0.52, 0.2, 0.2), 0.08, Color("6a4a30"), 15)
		b.ball(p.call(0, 10, 1.1), Vector3(0.16, 0.2, 0.22), Color("dcae92")).soft(p.call(0, 60, 0.96), Vector3(0.46, 0.07, 0.1), 0.03, Color("a86a5a"))
		b.ball(p.call(52, 6, 0.92), Vector3.ONE * 0.05, Color("fbf4ec")) # a chip out of him
		b.soft(p.call(0, -86, -0.05), Vector3(2.5, 0.94, 2.4), 0.36, Color("5a6a4a"), 15).soft(p.call(0, -56, 0.25), Vector3(2.62, 0.2, 2.3), 0.09, Color("4a5a3a"), 15)
		var m := Kit.Mesher.new().soft(Vector3(0, 1.2, 0), Vector3(4.6, 1.9, 1.0), 0.14, Color("d8a03a"))
		for i in 5: m.box(Vector3(-1.8 + i * 0.86, 1.5, 0.5), Vector3(0.68, 0.62, 0.04), Color("2a3a44"))
		m.box(Vector3(0, 0.76, 0.51), Vector3(4.4, 0.1, 0.02), Color("3f6a68"))
		for x: float in [-1.5, 1.4]: m.at(Vector3(x, 0.3, 0.4), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.3, 0.3, 0.16, Color("1c1c20"), 0, 0, 16).cyl(Vector3(0, 0.15, 0), 0.13, 0.13, 0.03, Color("a0a0a8")).at()
		by.bus = Scenery.alone(self, Kit.show(m.done()), Vector2(370, 190))
		var bird := Kit.prop("pigeon")
		bird.rotation_degrees.y = 60
		bird.scale = Vector3.ONE * 2.4
		var hold_ := Node3D.new()
		hold_.add_child(bird)
		by.pigeon = Scenery.alone(self, hold_, Vector2(140, 100))
		m = Kit.Mesher.new()
		ParkProps.dog(m, "", ["a8683a", "e0b080", 1.0, 1.0, false, false])
		var d := Kit.show(m.done())
		d.rotation_degrees.y = 70
		d.scale = Vector3.ONE * 1.9
		hold_ = Node3D.new()
		hold_.add_child(d)
		by.dog = Scenery.alone(self, hold_, Vector2(220, 150))
		m = Kit.Mesher.new() # and there's a hand on it
		for i in 20:
			var u := Vector3(cos(i * TAU / 20.0), sin(i * TAU / 20.0), 0) * 0.34 + Vector3(0, 0.6, 0)
			var w := Vector3(cos((i + 1) * TAU / 20.0), sin((i + 1) * TAU / 20.0), 0) * 0.34 + Vector3(0, 0.6, 0)
			m.bar(u, w, 0.2, Color("c88a4a"), 0, 0, 8).bar(u + Vector3(0, 0, 0.09), w + Vector3(0, 0, 0.09), 0.16, Color("f08ab0"), 0, 0, 8)
			if i % 2: m.box(u * 1.0 + Vector3(0, 0, 0.26), Vector3(0.09, 0.04, 0.04), [Color.WHITE, Color("ffe08a"), Color("8ad0f0")][i / 2 % 3])
		m.bar(Vector3(-0.9, -0.1, 0), Vector3(-0.3, 0.2, 0.05), 0.16, Color("4a6a8a"), 15).ball(Vector3(-0.26, 0.24, 0.1), Vector3(0.17, 0.15, 0.17), Color("d8a888"))
		by.donut = Scenery.alone(self, Kit.show(m.done()), Vector2(170, 130))
		by.saucer = Scenery.alone(self, Kit.show(Kit.Mesher.new().cyl(Vector3(0, 0.3, 0), 0.76, 0.6, 0.14, Color("b0b8c0"), 0, 0, 24).ball(Vector3(0, 0.44, 0), Vector3(0.36, 0.18, 0.36), Color("dfe6ea")).done()), Vector2(150, 80), {"tilt": 24.0})

	func _draw() -> void:
		var near := clampf(look.length(), 0.0, 1.0)
		frame(o.title, "" if done else "%s: push your eyes back to his     %d of %d" % [Controls.key("move"), clampi(on + 1, 1, o.go.size()), o.go.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if town == null: _town()
		town.show(self, r.position)
		him.show(self, r.position)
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
			"bus": by.bus.stand(self, p + Vector2(lerpf(1000.0, 730.0, minf(1.0, k * 2.0)), 300), r)
			"pigeon": by.pigeon.stand(self, p + Vector2(424, 106 - 40.0 * maxf(0.0, 1.0 - k * 4.0) + sin(t * 9.0) * 2.0), r)
			"dog": by.dog.stand(self, p + Vector2(lerpf(-60.0, 170.0, minf(1.0, k * 2.5)), 366 - absf(sin(t * 9.0)) * 6.0), r)
			"donut":
				var q := p + Vector2(lerpf(-60.0, 190.0, minf(1.0, k * 1.6)), 190 + sin(t * 8.0) * 5.0)
				by.donut.stand(self, q, r)
			"saucer": # it's a hubcap
				var q := p + Vector2(720 + sin(t * 3.0) * 16.0, 74)
				draw_set_transform(q, sin(t * 5.0) * 0.2)
				by.saucer.stand(self, Vector2(0, 30))
				draw_set_transform(Vector2.ZERO)

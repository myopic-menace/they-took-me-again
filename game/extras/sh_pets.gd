class_name ShPets
extends RefCounted
## Fur The Time Being. Marlow can't think of names, so Norb names them, and they keep the name. Everybody at the tank wants one fish,
## and it's THAT one. In the shops' box: pt_named {who: name}, pt_next when there's another one to name.

const INFO := {"name": "Fur The Time Being", "sign": "FUR THE TIME BEING", "wide": 7.2, "who": "Marlow", "hours": [9, 19, "\"FED AT 8. DON'T BELIEVE THEM.\""], "stands": [7.6, 2.0, 0],
	"wall": "5a9a9a", "brick": 9, "trim": "e8803a", "floor": "b8b0a0", "floor_p": 5, "paint": "c8e0d0", "glow": "ffe0b0", "light": "f0fff0", "roof": "3a5a5a",
	"shut": "Shut. Something in there barked, and something else said \"shh\".", "poor": "You're $%d short. They'll wait for you. That one won't, he's a mayfly. He's sorry.",
	"quiet": "The fish need a minute. They've been chased around a castle.", "wants": "It's a tank. He's in there. He's behind the castle, and he's not coming OUT. I've never related to a fish before.",
	"verbs": {"sh_tank": "Catch a fish for somebody", "sh_pen": "Name somebody", "sh_shy": "Look at the tank with nobody in it", "sh_book": "See who's been named", "lr_witness": "Talk to Witness"}}
const NAMES := {"Marlow": "ffb878"}
const LOOKS := {"Marlow": {"skin": "b07850", "hair": "3a2620", "hair_style": "short", "top": "e8803a", "legs": "5a5a48", "apron": "4a8a8a", "badge": true, "tall": 1.0}}
const NEWS := {"sh_pt": {"when": ["card", 7], "in": "pudding", "thing": "sh_pt_door", "say": ["A pet shop", "Fur The Time Being. They're all in there, behind glass, WATCHING people. I'd like to know who's reporting back."], "c": "ffb878"}}
const MEDALS := {"sh_names": ["What's In A Name", "Eight of them. They all went home with somebody. They all took the NAME.", "Name eight animals at Fur The Time Being."]}
const FACTS := ["A guinea pig's not a pig, and it's not from Guinea. It's got the most successful cover story in the ANIMAL KINGDOM.", "Hamsters run five miles a night. They're not going nowhere. They're going the SAME PLACE, very thoroughly.",
	"A rabbit can see behind itself. You've never once snuck up on a rabbit. It was being POLITE.", ["@Marlow", "They talk to every animal by its first name. If it doesn't have one, they say \"friend\". It's a good SYSTEM."], ["@Marlow", "They only sell to people who look at the animal before they look at the price."]]
const HELLO := [["Marlow", "Hi! Are you here for somebody?"], ["Norb", "I'm just looking."], ["Marlow", "So are they."], ["Norb", "..."], ["Norb", "They're ALL looking."], ["Marlow", "You've got a good face. They like a hat."],
	["Marlow", "Are you any good with names? I've got a hamster I've been calling \"the hamster\" since last week, and I can feel him minding."]]
const TALK := [
	[["Marlow", "A man wanted something that wouldn't need feeding, walking or looking at."], ["Norb", "What did you sell him?"], ["Marlow", "I drew him a cat."]],
	[["Norb", "Do they know what we're saying?"], ["Marlow", "They know the word \"dinner\". The rest is just weather."], ["Norb", "That's how I get through FAMILY EVENTS."]],
	[["Marlow", "The tortoise is sixty. He's had four owners. He's outlived two of them."], ["Norb", "What does he say about it?"], ["Marlow", "Nothing yet."]],
	[["Norb", "I've got a cat at home. Well. He's got me."], ["Marlow", "What's he like?"], ["Norb", "He sits on the evidence."], ["Marlow", "All of it?"], ["Norb", "He knows which bits MATTER."]],
	[["Marlow", "A little girl came in every day for a month to see one rabbit. Didn't say a word."], ["Norb", "And then?"], ["Marlow", "Her dad came in. He said, \"I hear there's a rabbit.\" It was all packed. It had been packed since the first Monday."], ["Norb", "...Did she say something THEN?"], ["Marlow", "She said, \"He hops to the left.\" He does, too."]]]
## [id, what it is, the names on offer, who takes it home. %s is the name]
const PETS := [
	["ham", "It's a hamster. He's got one cheek full, and he's not saying what's in it.", ["Agent Cheeks", "Kevin", "The Accountant"], "\"%s\" went home with a dentist. He says they've got a lot to talk about."],
	["rab", "It's a rabbit. One of her ears is up. The other one's off duty.", ["Antenna", "Margaret", "Sideways"], "%s went home with twins. They've got an ear each."],
	["tor", "It's a tortoise. He's looking at you. He started on Wednesday.", ["Lightning", "Mr. Henderson", "Eventually"], "%s went home with a man of eighty. He said, \"At last, somebody my own AGE.\""],
	["gui", "It's a guinea pig. Her hair's going in every direction at once. She's fine about it.", ["Static", "Your Honor", "Brenda"], "%s went to the school. She's in the third grade. She's doing WELL."],
	["liz", "It's a lizard. He hasn't blinked. You've blinked four times.", ["The Witness's Brother", "Gary", "Stare Master"], "%s went home with a woman who does poker nights. She's stopped losing."],
	["kit", "It's a kitten. She's asleep in the food. She fell asleep EATING.", ["Lunch", "Professor Nap", "Doris"], "%s went to the fire station. She sleeps in a boot. Nobody's allowed to have a fire near that boot."],
	["cra", "It's a hermit crab. He's between houses.", ["Landlord", "Studio Apartment", "Walter"], "%s went home with a man who sells houses. He's moved twice."],
	["pup", "It's a puppy. He's brought you a shoe. It's YOUR shoe.", ["Detective Biscuit", "Return To Sender", "Dave"], "%s went home with the mailman. I know. They sat down and TALKED about it."]]


static func inside(p: Place, x: int, z: int) -> void:
	p.put("sh_tank", x + 2.6, z + 0.7, 0, {}, Shops.u("sh_tank", "The big tank"))
	p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.6, "c": "e8803a", "till": 1})
	p.put("sh_cages", x + 0.6, z + 4.0, 90, {}, Shops.u("sh_cages", "The cages", "They've all got a wheel, a bowl and a WINDOW. That's more than I pay for."))
	p.put("sh_pen", x + 4.2, z + 4.6, 0, {}, Shops.u("sh_pen", "Whoever's new"))
	p.put("sh_shy", x + 7.0, z + 0.6, 0, {}, Shops.u("sh_shy", "The other tank"))
	p.put("sh_book", x + 5.4, z + 0.12, 0, {}, Shops.u("sh_book", "The board of names", "", 3.4).merged({"free": true}))
	p.put("sh_food", x + 1.6, z + 6.9, 180, {}, Shops.u("sh_food", "Bags of food", "\"NOW WITH REAL CHICKEN.\" What was it BEFORE?"))


static func job() -> ShJob: return Scoop.new()


static func uses(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sh_tank": await Shops.work(s, "pt", Scoop.new(), ["They've all gone home with a fish. It's not THEIR fish. The fish are being very good about it.", "Nice netting! That one lady's happy with the wrong fish. We won't say.", "Every single one! You watched the FISH. Most people watch the net."])
		"sh_shy": await Shops.buy(s, "witness")
		"sh_pen": await _name(s)
		"sh_book":
			var l := Shops.sub("pt_named")
			if l.is_empty(): g.bark("It says \"THE HAMSTER (?)\". Marlow needs HELP.")
			else:
				var q: Array = PETS[(Shops.add("pt_read") - 1) % l.size()]
				g.bark(q[3] % l.get(q[0], "The hamster"))
		"lr_witness": g.bark(Fresh.of(["I said, \"You've got the right to remain silent.\" He WAS. That's RIGHTS.", "There was a bubble. It was one bubble. It means YES.", "I saw a fin. He knows I saw it. Neither of us said ANYTHING."]))
		_: return false
	return true


static func _name(s: Story) -> void:
	var g := s.g
	var l := Shops.sub("pt_named")
	var n := l.size()
	if n >= PETS.size():
		g.bark(Fresh.of(["There's nobody in it. They've all got homes. It's the best empty box I've ever SEEN.", "It's just straw. I named the straw. I didn't tell anybody."]))
		return
	var next := int(Shops.box().get("pt_next", 0))
	if next > int(G.seconds) and next < int(G.seconds) + 241:
		await g.talk([["Marlow", "Nobody new yet. The last one's telling everybody."]])
		return
	var q: Array = PETS[n]
	g.lock()
	await g.say("Marlow", q[1] + " Any ideas?")
	var i := await g.ask(q[2])
	i = clampi(i, 0, 2)
	l[q[0]] = q[2][i]
	Shops.box()["pt_next"] = int(G.seconds) + 240
	Sound.play("item")
	await g.say("Norb", "\"%s.\"" % q[2][i])
	await g.say("Marlow", ["Look at that. He looked up.", "That's it. That's who she IS.", "He's nodding. It might take him a minute.", "She did a little jump! That's a yes.", "He blinked! He BLINKED!", "She's purring. She's still asleep. But that's a purr.", "He's gone and picked a shell to match.", "His whole back half's saying yes."][n])
	g.hush()
	g.loose()
	g.ui.toast(q[2][i], "%d of %d named, at Fur The Time Being." % [l.size(), PETS.size()], Color("ffb878"))
	G.save()


static func medal(id: String) -> bool: return id == "sh_names" and Shops.sub("pt_named").size() >= PETS.size()
static func left() -> Array: return [["Animals to name", Shops.sub("pt_named").size(), PETS.size(), "The pen in the middle of Fur The Time Being. Give it a few minutes between them.", "There's a pet shop in town."]]


static func test(s: Story, bad: Callable) -> void:
	for i in PETS.size() + 1:
		Shops.box()["pt_next"] = 0
		s.right = i % 3
		await _name(s)
	if not medal("sh_names"): bad.call("eight names, and no medal")
	for i in 20:
		var m := Scoop.new({"out": {"pay": 0, "good": 0, "done": 0}})
		m.n = i % 4
		m.deal()
		for k in 400: m.step(0.05)
		for f: Dictionary in m.fish: if not m.TANK.grow(4).has_point(f.at): bad.call("a fish got out")
		m.free()


# ================================================================ "no, THAT one"
class Scoop extends ShJob:
	## They point at one. Then they all swim about, and they all look the same. Which one was it?
	const TANK := Rect2(40, 128, 800, 312)
	const PEOPLE := [["A little boy", "I want that one. He WAVED."], ["A man with a bowl", "That one. We've got the same eyebrows."], ["A woman in a big hat", "That's the one. Look how he holds himself."], ["A girl with a list", "That one's called Brian. He doesn't know yet."], ["Two sisters", "THAT one. We've agreed. It took an hour."], ["A tall man", "The one that's minding his own business."], ["A grandmother", "The orange one. That one there, dear."], ["A man on his lunch", "That fella. He gets it."]]
	var them: Array = []
	var fish: Array = []
	var it := 0
	var clock := 0.0
	var swim := 6.0

	func deal() -> void:
		if them.is_empty():
			them = PEOPLE.duplicate()
			them.shuffle()
		said = ""
		clock = 0.0
		swim = Settings.by(4.0, 5.0) + n * 0.8
		fish = []
		for i in 5 + n + int(not Settings.easy):
			var at := Vector2.ZERO
			for go in 60:
				at = Vector2(randf_range(110, 770), randf_range(178, 390))
				if fish.all(func(f: Dictionary) -> bool: return f.at.distance_to(at) > 84.0): break
			fish.append({"at": at, "v": Vector2.from_angle(randf() * TAU), "next": randf_range(0.4, 1.4), "way": 1.0 if randf() < 0.5 else -1.0})
		count = fish.size()
		wide = count
		it = randi() % count
		at_ = 0

	func still() -> bool: return clock > 1.8 + swim
	func fast() -> float: return Settings.by(70.0, 105.0) + n * 14.0
	func box_(i: int) -> Rect2: return Rect2(fish[i].at - Vector2(40, 28), Vector2(80, 56))

	func step(dt: float) -> void:
		super(dt)
		if ended or wait > 0.0 or still(): return
		clock += dt
		if clock < 1.8: return
		for f: Dictionary in fish:
			f.next -= dt
			if f.next <= 0.0:
				f.next = randf_range(0.6, 1.6)
				f.v = Vector2.from_angle(randf() * TAU) * Vector2(1.0, 0.7)
			for q: Dictionary in fish: # they don't bump into each other, so he never loses one behind another
				if q != f and q.at.distance_to(f.at) < 74.0: f.v = (f.v + (f.at - q.at).normalized() * 0.5).normalized()
			f.at += f.v * fast() * dt
			var r := TANK.grow_individual(-48, -40, -48, -46)
			if f.at.x < r.position.x or f.at.x > r.end.x: f.v.x = absf(f.v.x) * (1.0 if f.at.x < r.position.x else -1.0)
			if f.at.y < r.position.y or f.at.y > r.end.y: f.v.y = absf(f.v.y) * (1.0 if f.at.y < r.position.y else -1.0)
			f.at = f.at.clamp(r.position, r.end)
			if absf(f.v.x) > 0.15: f.way = signf(f.v.x)
		if still(): # left to right, so the buttons go the way they look
			var who: Dictionary = fish[it]
			fish.sort_custom(func(p: Dictionary, q: Dictionary) -> bool: return p.at.x < q.at.x)
			it = fish.find(who)
			at_ = count / 2
			Sound.play("ding", -10.0)

	func _input(e: InputEvent) -> void:
		if not still() and wait <= 0.0 and not e.is_action_pressed("g_back"): return
		if wait <= 0.0 and (e.is_action_pressed("g_up") or e.is_action_pressed("g_down")): # the nearest one that way
			var best := at_
			var far := 9999.0
			for i in count:
				var d: Vector2 = fish[i].at - fish[at_].at
				if i == at_ or signf(d.y) != (-1.0 if e.is_action_pressed("g_up") else 1.0) or absf(d.y) < 12.0: continue
				if absf(d.x) + absf(d.y) < far:
					far = absf(d.x) + absf(d.y)
					best = i
			at_ = best
			get_viewport().set_input_as_handled()
			return
		super(e)

	func choose() -> void:
		served(3 if at_ == it else 0, "\"That's HIM!\" $3." if at_ == it else ["\"He looks nice too. He's not the one.\"", "\"That's not him. That's his COUSIN.\"", "\"I'll take him. I'll never forget the other one.\""][n % 3], at_ == it)

	func one(c: Vector2, way: float, col: Color) -> void:
		draw_set_transform(c, 0, Vector2(way, 1))
		var w := sin(t * 9.0 + c.x * 0.02) * 5.0
		draw_colored_polygon(PackedVector2Array([Vector2(-18, 0), Vector2(-38, -15 + w), Vector2(-32, 0), Vector2(-38, 15 + w)]), col.darkened(0.15))
		var body := PackedVector2Array()
		for i in 18: body.append(Vector2(cos(i * TAU / 18) * 25, sin(i * TAU / 18) * 15))
		draw_colored_polygon(body, col)
		draw_colored_polygon(PackedVector2Array([Vector2(-6, -13), Vector2(6, -23), Vector2(11, -12)]), col.darkened(0.12))
		draw_circle(Vector2(14, -3), 4, Color.WHITE)
		draw_circle(Vector2(15, -3), 2, Color("1a1a20"))
		draw_set_transform(Vector2.ZERO)

	func _draw() -> void:
		if fish.is_empty(): return
		frame("\"THAT ONE\": %d of %d" % [mini(n + 1, many()), many()], ("%s: which one? %s: this one. " % [Controls.key("move"), Controls.key("use")] if still() else "Keep your eye on it. ") + "%s: stop" % Controls.key("back"))
		room("kitchen")
		var a := area.position
		var q: Array = them[n % them.size()]
		text(a + Vector2(40, 78), q[0], 21, UI.AMBER, Kit.bold)
		words(Rect2(40, 82, 640, 40), "\"%s\"" % q[1], 21, UI.TEXT, Kit.hand)
		till(Vector2(720, 78))
		var r := Rect2(a + TANK.position, TANK.size)
		draw_rect(r.grow(6), Color("2a3a44"))
		draw_rect(r, Color("2a6a8a"))
		draw_rect(Rect2(r.position, Vector2(r.size.x, 16)), Color("6ab0c8"))
		draw_rect(Rect2(r.position + Vector2(0, r.size.y - 26), Vector2(r.size.x, 26)), Color("c8b080"))
		for i in 9: for k in 4: draw_line(r.position + Vector2(50 + i * 88 + sin(t + i + k) * 4, r.size.y - 26 - k * 14), r.position + Vector2(50 + i * 88 + sin(t + i + k + 1) * 4, r.size.y - 40 - k * 14), Color("3a8a5a"), 5)
		for i in count:
			var c: Vector2 = a + fish[i].at
			if i == it and (clock < 1.8 or wait > 0.0): draw_circle(c, 44 + sin(t * 6.0) * 3, Color(UI.AMBER, 0.55))
			one(c, fish[i].way, Color("f08a3a"))
		if still(): ring(box_(at_))
		if said != "": words(Rect2(40, 452, 640, 36), said, 24, OK if fine else NO, Kit.hand)

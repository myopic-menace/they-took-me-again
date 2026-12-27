class_name ShFlowers
extends RefCounted
## Petal To The Metal: flowers and mufflers. Gunnar did mufflers for thirty years, and then his wife's shop needed somebody. Every
## flower says something, there's a book of it, and people come in knowing what they mean and not how to say it. Four dollars buys
## a bunch for somebody in town. In the shops' box: fl_holding, fl_gave {who: true}.

const INFO := {"name": "Petal To The Metal", "sign": "PETAL TO THE METAL", "wide": 8.0, "px": 0.34, "who": "Gunnar", "hours": [8, 19, "\"FLOWERS & MUFFLERS. NOT TOGETHER. (ASK.)\""], "stands": [7.6, 1.9, 0],
	"wall": "6a9a7a", "brick": 9, "trim": "c84a6a", "floor": "9a9488", "floor_p": 14, "paint": "d8e0c8", "glow": "ffe0e8", "light": "f8ffe8", "roof": "3a5a4a",
	"shut": "Shut. The flowers are all facing the window. They look like they're waiting for a bus.", "poor": "Is $%d short. Is okay. Flower waits. Flower is very patient, until Thursday.",
	"quiet": "Nobody is sorry right now. Give it ten minutes.", "wants": "It's a plant that EATS things. It's the only plant that's ever made an effort.",
	"verbs": {"sh_vases": "Say it with flowers", "sh_bunch": "Buy a bunch for somebody", "sh_trap": "Look at the one with teeth", "sh_mufflers": "Look at the mufflers", "lr_trap": "Feed Carol"}}
const NAMES := {"Gunnar": "a8e8a0"}
const LOOKS := {"Gunnar": {"skin": "e0a888", "hair": "c88a3c", "hair_style": "short", "beard": "full", "top": "4a5a6a", "legs": "3a3a40", "apron": "6ab07a", "belly": 0.4, "jowl": 0.7, "tall": 1.12}}
const NEWS := {"sh_fl": {"when": ["card", 10], "in": "pudding", "thing": "sh_fl_door", "say": ["Flowers. And mufflers", "Petal To The Metal. Every flower means something. It's a code."], "c": "a8e8a0"}}
const MEDALS := {"sh_bunches": ["In Bloom", "Eight people. Eight bunches. The whole TOWN smells like I meant it.", "Give flowers to eight people in town."]}
const FACTS := ["A sunflower's about a thousand little flowers in a trench coat.", "People used to send whole letters in flowers. One wrong petal, and you were at war.", "Tulips keep growing after they're cut. I find that very encouraging.",
	["@Gunnar", "He talks to the flowers in the morning, and the mufflers in the afternoon. The mufflers are better listeners. That's what they're for."], ["@Gunnar", "He's got the biggest hands in the county. He's never bent a stem."]]
const HELLO := [["Gunnar", "Hello. You are here for flower, or for muffler?"], ["Norb", "What's the difference?"], ["Gunnar", "One, you give when you have been loud. Other one, you get."], ["Norb", "Why do you do both?"], ["Gunnar", "Thirty years I do mufflers. My Greta does flowers. Then she has bad knee, and somebody must stand here."],
	["Gunnar", "She sits at home now. She gives orders by telephone."], ["Norb", "And do you like it?"], ["Gunnar", "Nobody has ever cried when I give them a muffler."]]
const TALK := [
	[["Gunnar", "This one is thistle. In the book, it says \"go away\"."], ["Norb", "Who buys that?"], ["Gunnar", "You would be surprised. Every Christmas."]],
	[["Norb", "Do the flowers really mean things?"], ["Gunnar", "If I give you a rose, what do you think?"], ["Norb", "...That you've got me mixed up with somebody."], ["Gunnar", "So. It means something."]],
	[["Gunnar", "Greta calls. She says, \"Did you water the ferns?\" I say yes. She says, \"I can hear you didn't.\""], ["Norb", "Can she?"], ["Gunnar", "I was holding the watering can. It was full. I think she heard the full."]],
	[["Norb", "Have you ever put a flower in a muffler?"], ["Gunnar", "One time. For a wedding."], ["Norb", "What happened?"], ["Gunnar", "When they drove away, it was very quiet, and then it was very beautiful, and then there was a cow in the road."]],
	[["Gunnar", "Man says to me, \"Flowers are waste of money. They die.\" I say, \"So does a sandwich.\""], ["Norb", "What did he say to that?"], ["Gunnar", "He bought tulips. And then he went for a sandwich."]]]
## [id, name, what it says, petals, middle]
const KINDS := [["rose", "Rose", "I love you", "d83a4a", "a02030"], ["daisy", "Daisy", "I'm sorry", "f8f8f0", "f0c030"], ["tulip", "Tulip", "Thank you", "f0a030", "d88020"], ["poppy", "Poppy", "Get some rest", "e85a3a", "2a2024"], ["lily", "Lily", "I miss you", "f4e0f0", "e0a060"],
	["sun", "Sunflower", "Well done", "f0c020", "5a3a20"], ["fern", "Fern", "Don't tell anyone", "4a8a4a", "3a6a3a"], ["thistle", "Thistle", "Go away", "9a6ac8", "5a7a4a"], ["ivy", "Ivy", "I'm watching you", "3a6a4a", "2a4a34"], ["mari", "Marigold", "You owe me", "e88a1a", "b85a10"]]
## Who he can take a bunch to, and how that goes.
const GIVE := {
	"Mom": [["Mom", "Norbert. Are these from the yard?"], ["Norb", "They're from a shop. I paid money."], ["Mom", "What did you do?"], ["Norb", "NOTHING. That's the whole point."], ["Mom", "..."], ["Mom", "I'll get the good vase, hon. I've never had anything to put in it."]],
	"Mrs. Hendershot": [["Mrs. Hendershot", "Flowers, dear? And it isn't anybody's birthday?"], ["Norb", "You can log it."], ["Mrs. Hendershot", "I've put \"ROMEO\", with a question mark."], ["Norb", "Take off the ROMEO."], ["Mrs. Hendershot", "I'll keep the question mark, dear. They're lovely."]],
	"Ms. Quill": [["Norb", "They're for the desk."], ["Ms. Quill", "Mr. Plunkett. These aren't overdue. They aren't sticky. There's nothing wrong with them."], ["Norb", "I know."], ["Ms. Quill", "I don't have a form for this."], ["Ms. Quill", "...I'll make one. I'll put it under \"N\", for \"nice\"."]],
	"Wanda": [["Wanda", "Sugar, who died?"], ["Norb", "Nobody. They're for you."], ["Wanda", "Honey, I've been handing things across this counter since I was nineteen."], ["Wanda", "You know nobody's ever handed me anything back but a plate?"], ["Norb", "...Do you want me to take a plate too?"], ["Wanda", "You sit down. You're having pie."]],
	"Dot": [["Dot", "I didn't order these."], ["Norb", "It's a gift."], ["Dot", "How much is it to put them in water?"], ["Norb", "It's YOUR water."], ["Dot", "...So it is. I'm giving myself a discount."]],
	"Sheriff Buckley": [["Sheriff Buckley", "Son, is this a bribe?"], ["Norb", "What would it be a bribe for?"], ["Sheriff Buckley", "I don't know. I've never been offered one. I always wondered what they'd look like."], ["Sheriff Buckley", "It's nice. I'm going to put it by the window, where the prisoner can see it."], ["Norb", "There ISN'T a prisoner."], ["Sheriff Buckley", "Then he won't mind if I look."]],
	"Regular Steve": [["Regular Steve", "YOU HAVE BROUGHT ME THE HEADS OF PLANTS."], ["Norb", "It's what people do."], ["Regular Steve", "WHAT HAVE THE PLANTS DONE."], ["Norb", "Nothing. It's to say you like somebody."], ["Regular Steve", "I WILL KEEP THEM NEXT TO THE LAMPS. THEY CAN TALK. ...THEY CANNOT TALK. I KNOW THAT."]],
	"Kiran": [["Kiran", "Whoa. Are these for me, or for the microwaves?"], ["Norb", "They're for you."], ["Kiran", "Nobody's ever got me flowers, man. I thought you had to be, like, in a hospital."], ["Norb", "You work in retail."], ["Kiran", "...That's so kind. That's so dark. Thank you."]],
	"Gus": [["Gus", "Flowers."], ["Norb", "Yes."], ["Gus", "Cows'll eat those."], ["Norb", "They're for YOU, Gus. Not the cows."], ["Gus", "..."], ["Gus", "I'll hold them up high, then."]],
	"Odell": [["Odell", "Welcome to... well, now. What's this?"], ["Norb", "You say hello to everybody. I thought something ought to say it back."], ["Odell", "..."], ["Odell", "Son, there's a man in Cleveland who's just going to have to wait a minute."]],
}


static func inside(p: Place, x: int, z: int) -> void:
	p.put("sh_vases", x + 2.7, z + 0.6, 0, {}, Shops.u("sh_vases", "Buckets of flowers"))
	p.put("bar", x + 7.6, z + 2.9, 0, {"w": 2.6, "c": "6ab07a", "till": 1, "wood": 1})
	p.put("sh_bunch", x + 2.0, z + 4.0, 0, {}, Shops.u("sh_bunch", "Bunches, made up"))
	p.put("sh_trap", x + 0.6, z + 6.6, 90, {}, Shops.u("sh_trap", "The one with teeth"))
	p.put("sh_mufflers", x + 0.4, z + 3.4, 90, {}, Shops.u("sh_mufflers", "Mufflers"))
	p.put("sh_ferns", x + 8.4, z + 7.0, 180, {}, Shops.u("sh_ferns", "Ferns", "There's a fern in here that's leaning on another fern. They've worked something out."))


static func holding() -> bool: return Shops.num("fl_holding") > 0


static func job() -> ShJob: return Say.new()


static func uses(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sh_vases": await Shops.work(s, "fl", Say.new(), ["You have started three fights and one feud. Is okay. They will all be back, for daisies.", "Good. Somebody is a little confused, but they are smiling.", "Every one. Greta heard. She says, \"Who is THAT?\" I say, \"A man in a robe.\" She says, \"Keep him.\""])
		"sh_bunch":
			if holding():
				g.bark("I'm already holding some. If I hold any more, I'm a parade.")
				return true
			if await Shops.pick(g, ["Gunnar", "Four dollars. Who is it for? No, do not tell me. Go and tell them."], ["Buy a bunch: $4"], "(Just smell them)") < 0: return true
			if await Shops.short(s, "fl", 4): return true
			Shops.box()["fl_holding"] = 1
			Sound.play("item")
			g.ui.toast("A bunch of flowers", "They're in the coat. Talk to somebody he knows to give them away.", Color("a8e8a0"))
			g.bark(Fresh.of(["I'm carrying flowers. In public. A man held a DOOR for me. That's never happened with a clipboard.", "They're for somebody. I'm not saying who. I don't know who."]))
			G.save()
		"sh_trap": await Shops.buy(s, "trap")
		"sh_mufflers": g.bark(Fresh.of(["He's put a ribbon on one. I asked who it was for. He said, \"A truck.\"", "\"WHISPER QUIET.\" It's hanging next to one that says \"NOT\". There's a customer for everybody."]))
		"lr_trap": g.bark(Fresh.of(["I gave Carol a crumb. She thought about it. She's thoughtful.", "She shut on my sleeve. She let go. We're setting boundaries.", "She hasn't eaten a fly in weeks. She says she's waiting for something with a story."]))
		_: return false
	return true


static func chat(s: Story, w: String) -> Array:
	if not holding() or not GIVE.has(w) or Shops.sub("fl_gave").has(w) or G.hero != "Norb": return []
	return [["Give them the flowers", func() -> void: await give(s, w)]]


static func give(s: Story, w: String) -> void:
	var g := s.g
	Shops.box().erase("fl_holding")
	Shops.sub("fl_gave")[w] = true
	Astir.nudge(w, 1)
	await g.talk(GIVE[w])
	var n := Shops.sub("fl_gave").size()
	Sound.play("good")
	if n == 8: G.points += 1
	g.ui.toast("Flowers for %s" % w, "%d of 8.%s" % [mini(8, n), " +1 Good Boy Point" if n == 8 else ""], Color("a8e8a0"))
	G.save()


static func medal(id: String) -> bool: return id == "sh_bunches" and Shops.sub("fl_gave").size() >= 8
static func left() -> Array: return [["Flowers for people", mini(8, Shops.sub("fl_gave").size()), 8, "Petal To The Metal has bunches for $4. Then talk to somebody he knows.", "There's a flower shop in town."]]


static func test(s: Story, bad: Callable) -> void:
	for w: String in GIVE:
		Shops.box()["fl_holding"] = 1
		if chat(s, w).size() != 1: bad.call("he can't give flowers to " + w)
		await give(s, w)
		if holding() or not chat(s, w).is_empty(): bad.call("%s could have two bunches" % w)
	if not medal("sh_bunches"): bad.call("all those flowers, and no medal")
	for q: Array in Say.PEOPLE: for k: String in q[2]: if not KINDS.any(func(f: Array) -> bool: return f[0] == k): bad.call("there's no flower called " + k)


static func flat(m: Control, c: Vector2, i: int, k := 1.0) -> void:
	var q: Array = KINDS[i]
	var a := Color(q[3])
	var b := Color(q[4])
	m.draw_line(c, c + Vector2(0, 44) * k, Color("4a7a3a"), 4 * k)
	match q[0]:
		"rose":
			m.draw_circle(c, 17 * k, a)
			for j in 3: m.draw_arc(c + Vector2(j - 1, j - 1) * 2 * k, (12 - j * 4) * k, j * 1.7, j * 1.7 + 4.4, 14, b, 3 * k)
		"daisy", "sun", "mari":
			var many: int = {"daisy": 9, "sun": 14, "mari": 11}[q[0]]
			for j in many: m.draw_circle(c + Vector2.from_angle(j * TAU / many) * 14 * k, (6.5 if q[0] == "daisy" else 6.0) * k, a)
			if q[0] == "mari": for j in 7: m.draw_circle(c + Vector2.from_angle(j * TAU / 7) * 7 * k, 5 * k, a.lightened(0.15))
			m.draw_circle(c, (11.0 if q[0] == "sun" else 7.0 if q[0] == "daisy" else 4.0) * k, b)
		"tulip": m.draw_colored_polygon(PackedVector2Array([c + Vector2(-14, -16) * k, c + Vector2(-6, -6) * k, c + Vector2(0, -20) * k, c + Vector2(6, -6) * k, c + Vector2(14, -16) * k, c + Vector2(13, 6) * k, c + Vector2(0, 15) * k, c + Vector2(-13, 6) * k]), a)
		"poppy":
			for j in 4: m.draw_circle(c + Vector2.from_angle(j * TAU / 4 + 0.4) * 9 * k, 12 * k, a.darkened(0.06 * (j % 2)))
			m.draw_circle(c, 6 * k, b)
		"lily":
			for j in 6: m.draw_line(c, c + Vector2.from_angle(j * TAU / 6) * 21 * k, a, 9 * k)
			for j in 3: m.draw_line(c, c + Vector2.from_angle(j * 2.1 - 1.2) * 11 * k, b, 2 * k)
		"fern":
			for j in 6: for x: float in [-1.0, 1.0]: m.draw_line(c + Vector2(0, 36 - j * 10) * k, c + Vector2(x * (20 - j * 2.6), 26 - j * 10) * k, a, 4 * k)
			m.draw_line(c + Vector2(0, 40) * k, c + Vector2(0, -20) * k, a, 3 * k)
		"thistle":
			for j in 7: m.draw_line(c + Vector2(0, 4) * k, c + Vector2.from_angle(-PI / 2 + (j - 3) * 0.24) * 22 * k, a, 4 * k)
			m.draw_circle(c + Vector2(0, 6) * k, 10 * k, b)
		"ivy": for j in 4:
			var at := c + Vector2(-9 if j % 2 else 9, 28 - j * 15) * k
			m.draw_colored_polygon(PackedVector2Array([at + Vector2(0, -11) * k, at + Vector2(10, -4) * k, at + Vector2(6, 8) * k, at + Vector2(-6, 8) * k, at + Vector2(-10, -4) * k]), a.lightened(0.1 * (j % 2)))


# ================================================================ "I don't know how to put it"
class Say extends ShJob:
	## They say it in their own words, and he picks the flowers that say the same. A wrong one says something too, and so does a missing one.
	const PEOPLE := [
		["A man with a mailbox in his trunk", "It's for my wife. I backed over it again. She's a wonderful woman, and I'd like to go on living there.", ["daisy", "rose"]],
		["A woman with a clean pie plate", "My neighbor cooked for me all week. She looks worn out. She should put her feet up.", ["tulip", "poppy"]],
		["A boy, on tiptoe", "It's for a girl in my class. She can't know it's from me. NOBODY can know. I think she's great.", ["rose", "fern"]],
		["A woman in a very good suit", "My brother-in-law's got my rake. And my drill. I'm not angry. I just want him to know that I can see his garage from here.", ["mari", "ivy"]],
		["A man with a trophy", "It's for my mother. She's eighty, and she just ran her first marathon. She lives a long way off, and the house is very quiet.", ["sun", "lily"]],
		["A man holding a parking ticket", "It's for the fella who parks in my spot. I'd like him to stop. I'd like him to be somewhere else.", ["thistle"]],
		["A woman with a cast on her arm", "My surgeon did a beautiful job. And I still haven't paid for lunch, so it's me who's grateful. That's all.", ["tulip", "sun"]],
		["A man who keeps looking behind him", "I told somebody's secret. I feel awful. And I'd like THEM to keep quiet about it now.", ["daisy", "fern"]],
		["A grandfather", "She's at college. I don't want to make a fuss. I set her place at the table on Sunday, by mistake.", ["lily", "rose"]],
		["A woman with a clipboard", "It's for the homeowners' association. I know what they're up to. And they can keep off my lawn.", ["ivy", "thistle"]],
		["A tired man", "My wife's had twins. She did all of it. I fainted. She should sleep for a year.", ["sun", "poppy", "daisy"]],
		["Somebody's boss", "He worked all weekend and he saved the whole account. He ought to go home and lie down. He's a good kid, but it's not love.", ["sun", "poppy", "tulip"]],
		["A woman with a chess clock", "I beat him in six moves. He bet me a dinner. I'd like my dinner.", ["mari"]],
		["A man with one glove", "She moved to Toledo with the other one. I think about it. The glove. I think about the glove.", ["lily"]]]
	var them: Array = []
	var picked := {}

	func teach() -> Array: return ["Every flower means something. It's written under it.", "Pick the ones that say what the customer means, up to three.", "Then tie the ribbon."]

	func box_(i: int) -> Rect2: return Rect2(36 + (i % 5) * 164, 172 + (i / 5) * 136, 152, 128)

	func deal() -> void:
		count = 10
		wide = 5
		picked = {}
		said = ""
		if them.is_empty():
			them = PEOPLE.duplicate()
			them.shuffle()

	func choose() -> void:
		var k: String = ShFlowers.KINDS[at_][0]
		if picked.has(k): picked.erase(k)
		elif picked.size() >= 3:
			said = "Three's a bunch. Four's a hedge."
			fine = false
			Sound.play("bonk", -8.0)
			return
		else: picked[k] = true
		said = ""
		Sound.play("rustle", -4.0)

	func other() -> void:
		if picked.is_empty(): return
		var want: Array = them[n % them.size()][2]
		var miss := want.filter(func(k: String) -> bool: return not picked.has(k)).size()
		var extra := picked.keys().filter(func(k: String) -> bool: return k not in want).size()
		var off := miss + extra
		var says := PackedStringArray()
		for q: Array in ShFlowers.KINDS: if picked.has(q[0]): says.append(q[2] + ".")
		var it := "The card says: \"%s\" " % " ".join(says)
		served(3 if off == 0 else 1 if off == 1 else 0, it + ("That's it. That's what I meant. $3." if off == 0 else ("It's nearly right. $1." if miss == 0 or extra == 0 else "")) if off < 2 else it + ["That's a different family.", "I can't send that.", "They'll think I've been kidnapped."].pick_random(), off == 0)

	func _draw() -> void:
		if them.is_empty(): return
		frame("SAY IT WITH FLOWERS: %d of %d" % [mini(n + 1, many()), many()], "%s: in the bunch, or out. [%s]: tie a ribbon on it. %s: stop" % [Controls.key("use"), Controls.key("next"), Controls.key("back")])
		room("kitchen")
		var a := area.position
		var q: Array = them[n % them.size()]
		text(a + Vector2(36, 84), q[0], 21, UI.AMBER, Kit.bold)
		till(Vector2(720, 84))
		words(Rect2(36, 92, 808, 70), "\"%s\"" % q[1], 22, UI.TEXT, Kit.hand)
		for i in 10:
			var r := box_(i)
			var b := Rect2(a + r.position, r.size)
			var on := picked.has(ShFlowers.KINDS[i][0])
			draw_rect(b, Color("dfe8d0") if on else Color("3a4a40"))
			ShFlowers.flat(self, b.position + Vector2(76, 28), i, 0.95)
			draw_rect(Rect2(b.position + Vector2(0, 80), Vector2(152, 48)), Color("1c241e"))
			middle(b.position + Vector2(76, 99), ShFlowers.KINDS[i][1], 17, Color.WHITE, Kit.bold)
			middle(b.position + Vector2(76, 120), "\"%s\"" % ShFlowers.KINDS[i][2], 16, Color("c8e0b8"))
			if wait > 0.0 and ShFlowers.KINDS[i][0] in q[2]: draw_rect(b, UI.AMBER, false, 5)
		ring(box_(at_))
		if said != "": words(Rect2(36, 446, 808, 46), said, 21, OK if fine else NO, Kit.hand)
		else: words(Rect2(36, 446, 808, 46), "%d in the bunch. Up to three." % picked.size() if picked else "What do they mean?", 24, UI.TEXT, Kit.hand)

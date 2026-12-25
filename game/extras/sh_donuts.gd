class_name ShDonuts
extends RefCounted
## The Hole Truth, five in the morning till noon. Dutch thinks about the hole a lot. Twelve donuts to try, three a morning, and
## people who order a dozen and change their minds halfway. In the shops' box: do_ate {donut: times}, do_named.

const INFO := {"name": "The Hole Truth", "sign": "THE HOLE TRUTH", "wide": 6.0, "who": "Dutch", "hours": [5, 12, "\"WHEN THEY'RE GONE, SO AM I.\""], "stands": [6.4, 1.7, 0],
	"wall": "e8a0a8", "brick": 9, "trim": "8a3a5a", "floor": "e0d4c0", "floor_p": 5, "paint": "f0d8c0", "paint_p": 0, "glow": "ffd0d8", "roof": "6a3a4a",
	"shut": "Shut. It's donuts, so it's only open for the part of the day I'm asleep. That's not an ACCIDENT.", "poor": "You're $%d short. I'd give you the middle for free, but I've thought about it, and there isn't one.",
	"quiet": "That's the rush over. It was four people. It's a small town.", "wants": "It's as tall as my MOTHER, and it's got sprinkles. It's not food. I asked. I asked TWICE.",
	"verbs": {"sh_case": "Look at the donuts", "sh_box": "Fill some orders", "sh_ring": "Look up at the big one", "sh_chart": "Read the chart", "lr_ring": "Look through it"}}
const NAMES := {"Dutch": "ffb0c0"}
const LOOKS := {"Dutch": {"skin": "e8b898", "hair": "e8e0d0", "hair_style": "short", "beard": "tache", "top": "f4f0e8", "legs": "4a4a5a", "apron": "e88aa0", "belly": 0.7, "tall": 1.04}}
const NEWS := {"sh_do": {"when": ["card", 4], "in": "pudding", "thing": "sh_do_door", "say": ["A donut shop", "The Hole Truth. It's only open in the MORNINGS. That's when they think I'm not looking."], "c": "ffb0c0"}}
const MEDALS := {"sh_dozen": ["The Full Dozen", "I've had all twelve. Dutch shook my hand. There was sugar on it. On BOTH hands.", "Try every donut at The Hole Truth."]}
const FACTS := ["A donut hole isn't a hole. It's the only part of the donut that ISN'T one.", "A sailor said he invented the hole, in 1847. He was sixteen. When I was sixteen I'd invented a KNOCK.", "Mathematically, a donut's the same shape as a coffee mug. That's why they get along.",
	["@Dutch", "He gets up at two in the morning to make these. That's when I go to bed. We've waved."], ["@Dutch", "He puts the sprinkles on by hand. I asked him how many. He said, \"Enough.\" That's not a NUMBER."]]
const HELLO := [["Dutch", "Morning! Before you order, let me ask you something."], ["Norb", "I'm listening."], ["Dutch", "When you eat a donut, what happens to the hole?"], ["Norb", "..."], ["Norb", "I've been waiting my whole LIFE for somebody to ask me that."],
	["Dutch", "Twenty two years I've been making them. I roll it out. I cut the middle. And I think, \"Where am I putting that?\""], ["Norb", "You sell them. In a bag. It says \"HOLES\"."], ["Dutch", "Those are the bits that were IN the holes. It's not the same."], ["Norb", "...It's NOT the same."]]
const TALK := [
	[["Dutch", "If I made one with no hole, is it a donut?"], ["Norb", "It's a bun with a SECRET."], ["Dutch", "See, my wife says \"bun\". She doesn't get to the second part."]],
	[["Norb", "Does the Sheriff come in here?"], ["Dutch", "Never. He came in once, in 1996. He looked at the case. He said, \"I'm a pie man,\" and he took his hat off to me, and he left."], ["Norb", "That took GUTS."], ["Dutch", "I've always respected it."]],
	[["Dutch", "I weigh them, before and after. With the hole, and without."], ["Norb", "And?"], ["Dutch", "Same."], ["Norb", "So the hole weighs NOTHING."], ["Dutch", "Or the scale's in on it."], ["Norb", "I LIKE you."]],
	[["Norb", "Why do you shut at noon?"], ["Dutch", "Nobody's ever been happy to see a donut at four in the afternoon."], ["Norb", "I would."], ["Dutch", "I know. I'm protecting you."]],
	[["Dutch", "My daughter's studying philosophy. She says there's no such thing as a hole. There's only the edges."], ["Norb", "What did you say?"], ["Dutch", "I said, \"Who's paying for the college?\" She said, \"Holes.\""]]]
## [id, name, the dough, what's on it, what he says]
const KINDS := [
	["plain", "The Plain", "d8a060", "d8a060", "It's just the donut. No disguise. I've never felt so TRUSTED."],
	["sugar", "Sugared", "d8a060", "f8f4ec", "I've got sugar on my coat. I look like I've been solving a very sweet CRIME."],
	["choc", "Chocolate", "c89050", "4a2818", "It's chocolate on top, and it's chocolate underneath. It's the same story from both witnesses."],
	["sprink", "Sprinkles", "d8a060", "f090b0", "Every one's a different color, and they've all landed right side up. You can't FAKE that."],
	["jelly", "Jelly", "d8a060", "c83a4a", "There's no hole. There's jelly where the hole was. It's a COVER UP. It's delicious."],
	["maple", "Maple", "c89050", "b8742a", "It tastes like Canada. Canada's been very quiet about it. They would be."],
	["coco", "Coconut", "d8a060", "f0ece0", "It's shedding. So's the cat. I'm not going to make it into a THING."],
	["blue", "Blueberry", "8a7a9a", "5a5aa8", "It's got fruit in it. I've had my fruit. I'll be good till MARCH."],
	["lemon", "Lemon", "e0b860", "f8e060", "My whole face went to the middle. It's come back now. It was nice to get AWAY."],
	["cinna", "Cinnamon", "b87840", "9a5a2a", "It's wearing a sweater. Somebody's knitted this donut a SWEATER."],
	["bacon", "Maple, with bacon", "c89050", "b84a38", "There's bacon. On a DONUT. Somebody woke up and stopped being afraid."],
	["nothing", "The Nothing", "f0ece0", "f0ece0", "It's an empty bag. It's the hole, on its own. I paid two dollars. It's the best one."],
]


static func inside(p: Place, x: int, z: int) -> void:
	p.put("sh_case", x + 6.4, z + 2.8, 0, {}, Shops.u("sh_case", "The donuts"))
	p.put("bar", x + 3.6, z + 2.8, 0, {"w": 2.0, "c": "e88aa0", "till": 1})
	p.put("sh_boxes", x + 2.0, z + 0.5, 0, {}, {"free": true})
	p.put("sh_order", x + 8.9, z + 3.0, 0, {}, Shops.u("sh_box", "Boxes for a dozen"))
	p.put("sh_ring", x + 5.0, z + 0.2, 0, {}, Shops.u("sh_ring", "The Big One", "", 4.0).merged({"free": true}))
	p.put("poster", x + 0.1, z + 3.4, 90, {"c": "f4f0e0", "tc": "5a2a3a", "t": "WHERE\nDOES\nIT GO?", "px": 0.2}, Shops.u("sh_chart", "The chart").merged({"free": true}))
	for i in 2:
		p.put("table", x + 2.0 + i * 5.6, z + 6.2, 0, {"w": 1.0, "d": 0.8, "c": "f0d8dc"})
		p.put("stool", x + 1.1 + i * 5.6, z + 6.2, 0, {"c": "e88aa0"})
		p.put("stool", x + 2.9 + i * 5.6, z + 6.2, 0, {"c": "e88aa0"})


## Three a morning, the same ones all morning. The one he hasn't had is never more than a few mornings off.
static func today() -> Array:
	var turn := int(G.seconds / 420.0)
	return [turn % 4, 4 + turn % 4, 8 + turn % 4].map(func(i: int) -> Array: return KINDS[i])


static func job() -> ShJob: return Dozen.new()


static func uses(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sh_case": await _eat(s)
		"sh_box": await Shops.work(s, "do", Dozen.new(), ["They've all gone home with somebody else's breakfast. It might do them good.", "Close enough. A donut's never really WRONG.", "Every box! You went by the holes, didn't you? That's how I do it."])
		"sh_ring": await Shops.buy(s, "ring")
		"sh_chart": g.bark(Fresh.of(["It's an arrow, going into the hole. On the other side there's a question mark. It's the most honest chart I've ever SEEN.", "Somebody's written \"COLUMBUS?\" under it. That's in MY handwriting. When did I do that?"]))
		"lr_ring": g.bark(Fresh.of(["I looked through the hole. It's the same basement. But it's FRAMED.", "I put my arm through. It came out the other side. That's one theory GONE.", "It's fiberglass. I know that now. We don't talk about how."]))
		_: return false
	return true


static func _eat(s: Story) -> void:
	var g := s.g
	var ate := Shops.sub("do_ate")
	var l := today()
	var i := await Shops.pick(g, ["Dutch", "Three kinds today. $2 each. The hole's included."], l.map(func(q: Array) -> String: return "%s%s" % [q[1], "" if ate.has(q[0]) else " (new)"]), "(Just breathe in)")
	if i < 0: return
	if await Shops.short(s, "do", 2): return
	var q: Array = l[i]
	ate[q[0]] = int(ate.get(q[0], 0)) + 1
	Sound.play("munch")
	G.nerve = 1.0
	g.bark(q[4])
	if ate[q[0]] == 1: g.ui.toast(q[1], "%d of %d donuts." % [ate.size(), KINDS.size()], Color("ffb0c0"))
	if ate.size() == KINDS.size() and not Shops.box().has("do_named"):
		Shops.box()["do_named"] = true
		G.points += 1
		await g.talk([["Dutch", "That's all twelve. Nobody's done all twelve."], ["Norb", "Not even YOU?"], ["Dutch", "I can't stand coconut."], ["Dutch", "I'm naming one after you. It's the plain. With a bite out of it."], ["Norb", "...That's what I'd have PICKED."]])
	G.save()


static func medal(id: String) -> bool: return id == "sh_dozen" and Shops.sub("do_ate").size() >= KINDS.size()
static func left() -> Array: return [["Donuts", Shops.sub("do_ate").size(), KINDS.size(), "The Hole Truth, in the morning. The three in the case keep changing.", "There's a donut shop in town. It shuts at noon."]]


static func test(s: Story, bad: Callable) -> void:
	var was: float = G.seconds
	for turn in 4:
		G.seconds = was + turn * 420.0
		for i in 3:
			s.right = i
			await _eat(s)
	G.seconds = was
	for q: Array in KINDS: Shops.sub("do_ate")[q[0]] = 1
	if not medal("sh_dozen"): bad.call("twelve donuts, and no medal")
	for i in 100:
		var m := Dozen.new({"out": {"pay": 0, "good": 0, "done": 0}})
		m.n = i % 4
		m.deal()
		var sum: int = m.want.reduce(func(a: int, b: int) -> int: return a + b, 0)
		if sum < 3 or sum > 12 or m.want.any(func(k: int) -> bool: return k < 0): bad.call("nobody'd order that: %s" % [m.want])
		m.free()


static func flat(m: Control, c: Vector2, i: int, k := 1.0) -> void:
	var q: Array = KINDS[i]
	if q[0] == "nothing": return
	if q[0] == "jelly":
		m.draw_circle(c, 24 * k, Color(q[2]))
		m.draw_circle(c, 20 * k, Color("f4e8d8"))
		m.draw_circle(c + Vector2(4, 2) * k, 7 * k, Color(q[3]))
		return
	m.draw_arc(c, 16 * k, 0, TAU, 32, Color(q[2]), 18 * k)
	m.draw_arc(c, 16 * k, 0, TAU, 32, Color(q[3]), 12 * k)
	if q[0] == "sprink": for j in 14: m.draw_line(c + Vector2.from_angle(j * 1.9) * (12 + j % 3 * 4) * k, c + Vector2.from_angle(j * 1.9 + 0.16) * (14 + j % 3 * 4) * k, Color.from_hsv(j * 0.23, 0.7, 1.0) if j % 2 else Color.WHITE, 2.5 * k)


# ================================================================ "a dozen, please. No, wait"
class Dozen extends ShJob:
	## They say it once, a bit at a time, and some of them change their minds. Then he fills the box from memory.
	const TRAYS := [0, 1, 2, 3, 4, 7] # the six that sell
	const CALLED := ["plain", "sugared", "chocolate", "with sprinkles", "jelly", "blueberry"]
	const NUMS := ["No", "One", "Two", "Three", "Four"]
	const PEOPLE := ["Somebody from the office", "A woman with a van full of kids", "A man on the phone to his wife", "A very tired nurse", "The bowling team", "A man who says he's not hungry", "A substitute teacher", "Somebody who's late"]
	const SAY := 1.5
	var them: Array = []
	var lines: Array = []
	var want: Array = []
	var got: Array = []
	var heard := 0.0
	var again := false # he's asked them to say it again

	func box_(i: int) -> Rect2: return Rect2(40 + i * 136, 336, 124, 112)

	func deal() -> void:
		order()
		while want.reduce(func(a: int, b: int) -> int: return a + b, 0) not in range(3, 13): order()

	func order() -> void:
		count = 6
		wide = 6
		if them.is_empty():
			them = PEOPLE.duplicate()
			them.shuffle()
		want = [0, 0, 0, 0, 0, 0]
		got = [0, 0, 0, 0, 0, 0]
		lines = []
		heard = 0.0
		again = false
		said = ""
		var l := range(6)
		l.shuffle()
		for i in [2, 3, 3, 4][mini(n, 3)] - int(Settings.easy and n > 1):
			want[l[i]] = randi_range(1, 3)
			lines.append("%s %s." % [NUMS[want[l[i]]], CALLED[l[i]]])
		if n in [1, 3]: # and then they think about it
			var k: int = l[0]
			var was: int = want[k]
			while want[k] == was: want[k] = randi_range(1, 4)
			lines.append("No, make that %s %s." % [(NUMS[want[k]] as String).to_lower(), CALLED[k]])
		if n >= 2:
			var k: int = l[1]
			lines.append(["Oh, and one more %s.", "And another %s. For the road."].pick_random() % CALLED[k].trim_prefix("with ") if k != 3 else "And one more with sprinkles.")
			want[k] += 1

	func talking() -> bool: return heard < lines.size() * pace() + 0.4
	func pace() -> float: return SAY * Settings.by(1.25, 1.0)

	func step(dt: float) -> void:
		if wait <= 0.0 and talking():
			var was := int(heard / pace())
			heard += dt
			if int(heard / pace()) != was and int(heard / pace()) < lines.size(): Sound.play("pick", -10.0)
		super(dt)

	func full() -> int: return got.reduce(func(a: int, b: int) -> int: return a + b, 0)

	func choose() -> void:
		if full() >= 12:
			said = "That's a dozen. The LID won't shut."
			fine = false
			Sound.play("bonk", -8.0)
			return
		got[at_] += 1
		Sound.play("pop", -6.0)

	func back_() -> void:
		if got[at_] == 0: return
		got[at_] -= 1
		Sound.play("tick")

	func other() -> void:
		if full() == 0: # nothing in it yet: that means "sorry?"
			if talking() or again: return
			again = true
			heard = 0.0
			Sound.play("clue", -8.0)
			return
		var off := 0
		for i in 6: off += absi(got[i] - want[i])
		var pay: int = [3, 2, 1][off] if off < 3 else 0
		if off == 0 and again: pay = 2
		var worst := 0
		for i in 6: if absi(got[i] - want[i]) > absi(got[worst] - want[worst]): worst = i
		var no := "\"I said %s %s. " % [(NUMS[mini(4, want[worst])] as String).to_lower(), CALLED[worst]]
		served(pay, "\"That's IT. That's all of them!\" $%d." % pay if off == 0 else no + ("Never mind. I'll eat it in the car.\" $%d." % pay if pay > 0 else "I'm writing to the MAYOR.\""), off == 0)

	func _draw() -> void:
		if want.is_empty(): return
		frame("A DOZEN, OR SO: %d of %d" % [mini(n + 1, many()), many()], ("%s: put one in. [%s]: take one out. [%s]: shut the lid" % [Controls.key("use"), Controls.key("prev"), Controls.key("next")] if full() > 0 or talking() or again else "%s: put one in. [%s]: \"Could you say that again?\"" % [Controls.key("use"), Controls.key("next")]) + ". %s: stop" % Controls.key("back"))
		room("diner")
		var a := area.position
		text(a + Vector2(40, 88), them[n % them.size()], 21, UI.AMBER, Kit.bold)
		till(Vector2(720, 88))
		if wait > 0.0: words(Rect2(40, 106, 420, 190), said, 28, OK if fine else NO, Kit.hand)
		elif talking():
			var i := int(heard / pace())
			if i < lines.size(): words(Rect2(40, 120, 420, 100), "\"%s\"" % lines[i], 32, UI.TEXT, Kit.hand)
		elif said != "": words(Rect2(40, 120, 420, 100), said, 26, NO, Kit.hand)
		else: words(Rect2(40, 120, 420, 100), "...That's it. Fill the box.", 26, UI.DIM, Kit.hand)
		var b := Rect2(a + Vector2(480, 106), Vector2(360, 208)) # the box
		draw_rect(b, Color("f0b8c4"))
		draw_rect(b.grow(-10), Color("fbf4ea"))
		var k := 0
		for i in 6:
			for j in got[i]:
				ShDonuts.flat(self, b.position + Vector2(48 + (k % 4) * 88, 44 + (k / 4) * 60), TRAYS[i], 1.0)
				k += 1
		for i in 6:
			var r := box_(i)
			var q := Rect2(a + r.position, r.size)
			draw_rect(q, Color("5a4a44"))
			draw_rect(q.grow(-6), Color("8a7a70"))
			for j in 3: ShDonuts.flat(self, q.position + Vector2(32 + j * 30, 40 + (j % 2) * 12), TRAYS[i], 0.8)
			middle(q.position + Vector2(62, 100), (CALLED[i] as String).trim_prefix("with ").capitalize(), 17, Color.WHITE, Kit.bold)
			if got[i] > 0 or wait > 0.0: middle(q.position + Vector2(62, 136), "%d" % got[i] if wait <= 0.0 else "%d of %d" % [got[i], want[i]], 20, OK if wait <= 0.0 or got[i] == want[i] else NO, Kit.bold)
		ring(box_(at_))

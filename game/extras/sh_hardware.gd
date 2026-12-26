class_name ShHardware
extends RefCounted
## Grommet & Daughter. The daughter's sixty eight. She's lost her glasses, so she can't read the drawers, and nobody who comes in
## knows what the thing's called. Norb asks what it's like, and works it out. Also: the paint sticks are free.
## In the shops' box: hw_sticks, hw_next.

const INFO := {"name": "Grommet & Daughter", "sign": "GROMMET & DAUGHTER", "wide": 7.6, "who": "Birdie", "hours": [7, 18, "\"IF IT'S AN EMERGENCY, IT CAN WAIT.\""], "stands": [7.6, 2.0, 0],
	"wall": "a85a3a", "trim": "2a4a6a", "floor": "8a6a4a", "paint": "c8b088", "paint_p": 8, "glow": "ffe0a8",
	"shut": "Shut. There's a light on over the hinges. They don't like the dark.", "poor": "That's $%d more, hon. I'd put it on a tab, but I can't read the tabs.",
	"quiet": "Nobody's broken anything for a few minutes. Give them time.", "wants": "I don't need a wall that looks like I own tools. I WANT one.",
	"verbs": {"sh_drawers": "Find things for people", "sh_paint": "Take a paint stick. They're free", "sh_pegs": "Look at the wall of tools", "sh_keys": "Look at the keys", "lr_pegs": "Straighten a tool that isn't there"}}
const NAMES := {"Birdie": "8ab8e8"}
const LOOKS := {"Birdie": {"skin": "d8a888", "hair": "b0aeae", "hair_style": "updo", "top": "3a5a8a", "pat": 16, "legs": "4a4a50", "apron": "b87838", "tall": 0.92}}
const NEWS := {"sh_hw": {"when": ["card", 6], "in": "pudding", "thing": "sh_hw_door", "say": ["A hardware store", "Grommet & Daughter. A whole store full of the SMALL parts of things."], "c": "8ab8e8"}}
const MEDALS := {"sh_sticks": ["Stick With It", "Twenty paint sticks. I don't have any paint. I've never BEEN so ready for paint.", "Take twenty free paint sticks from the hardware store."]}
const FACTS := ["A screw's just a ramp that's been wrapped around a nail. They don't put that on the box.", "They've been making nails for five thousand years, and they've never once improved the THUMB situation.",
	"Duct tape doesn't work on ducts. It works on everything else. Somebody named it to throw us off.", ["@Birdie", "The sign says \"& Daughter\". She IS the daughter. She's outlasted the ampersand."], ["@Birdie", "There are twelve hundred drawers in here. One of them's got a sandwich in it. She won't say which."]]
const HELLO := [["Birdie", "Watch the rake. What's broken?"], ["Norb", "Nothing's broken. I'm browsing."], ["Birdie", "In a hardware store? Something's broken, hon. You just haven't been told."], ["Norb", "Are you Grommet?"], ["Birdie", "I'm the daughter. I've been the daughter for sixty eight years."],
	["Birdie", "I know every drawer in that wall. I can't see one of them. My glasses are in a drawer."], ["Norb", "Which drawer?"], ["Birdie", "Well, if I could read the labels."]]
const TALK := [
	[["Birdie", "Man came in this morning. He says, \"I need a thing.\" I says, \"What's it do?\" He says, \"Well, nothing NOW.\""], ["Norb", "Did you find it?"], ["Birdie", "It was in his hand."]],
	[["Norb", "What's the most important tool a man can own?"], ["Birdie", "A bucket."], ["Norb", "I'd have said a level."], ["Birdie", "And when the level's wrong, what do you catch the water in?"]],
	[["Birdie", "Dad painted that sign the day I was born. He hadn't asked if I wanted a hardware store."], ["Norb", "Did you?"], ["Birdie", "I wanted a horse."], ["Birdie", "He built me a workbench. It had four legs. He said, \"There.\""]],
	[["Norb", "Have you got anything for a door that keeps being opened by my mother?"], ["Birdie", "I've got a bolt. $6."], ["Norb", "...She'd only knock."], ["Birdie", "That's what the last fella said. He bought a doorbell."]],
	[["Birdie", "Your mother was in. She bought a new light for the basement stairs."], ["Norb", "The stairs are dark. That's for security."], ["Birdie", "She said you'd say that. She said it's so you don't break your neck."], ["Norb", "..."], ["Norb", "What watt?"]]]
const STICKS := ["It's free. It says \"FREE\". I've looked for the catch. The catch is that now I've got a stick.", "That's %d. You never know when you'll need to stir something. Or point at it.", "%d. I'm not hoarding. Hoarding's when they COST something.", "%d sticks. If I laid them end to end, I'd have a longer stick.", "That's %d. Birdie's looking right at me. She can't see me. I waved it at her anyway. It's only manners.", "%d. I dropped one on the way home last time. A dog took it. He had a very good afternoon."]


static func inside(p: Place, x: int, z: int) -> void:
	p.put("sh_drawers", x + 2.6, z + 0.4, 0, {}, Shops.u("sh_drawers", "The wall of drawers"))
	p.put("sh_pegs", x + 0.35, z + 4.0, 90, {}, Shops.u("sh_pegs", "The wall of tools"))
	p.put("sh_paint", x + 2.0, z + 6.9, 180, {}, Shops.u("sh_paint", "Paint, and sticks"))
	p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.8, "c": "2a4a6a", "till": 1, "wood": 1})
	p.put("sh_keys", x + 7.6, z + 0.16, 0, {}, Shops.u("sh_keys", "Keys, with nothing on them", "", 3.6).merged({"free": true}))
	p.put("sh_bins", x + 4.3, z + 4.3, 0, {}, Shops.u("sh_bins", "Nails, by the pound", "Nails by the pound. Finally, somebody's treating them like cheese."))
	p.put("sh_rakes", x + 9.4, z + 6.6, 270, {}, Shops.u("sh_rakes", "Rakes", "They're all facing outward. I've seen the cartoons. I'm standing here."))


static func job() -> ShJob: return Drawers.new()


static func uses(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sh_drawers": await Shops.work(s, "hw", Drawers.new(), ["You sent them home with the wrong thing. They'll be back. They'll have broken something else.", "Not bad. My father'd have shouted at you, but not for long.", "Every one. You've got the ear for it, hon. It's never the hands. It's the ear."])
		"sh_pegs": await Shops.buy(s, "pegs")
		"sh_paint":
			if Shops.num("hw_next") > int(G.seconds) and Shops.num("hw_next") < int(G.seconds) + 91:
				g.bark(Fresh.of(["One at a time. I'm not an animal.", "I've just had one. I'm letting the pile think it's safe."]))
				return true
			Shops.box()["hw_next"] = int(G.seconds) + 90
			var n := Shops.add("hw_sticks")
			Sound.play("item")
			g.bark(STICKS[0] if n == 1 else "Twenty. That's a fence." if n == 20 else STICKS[1 + n % 5] % n)
			G.save()
		"sh_keys": g.bark(Fresh.of(["Blank keys. They don't open anything yet. They've got their whole lives ahead of them.", "Every one of these could be to MY house. Nobody's worried about it but me."]))
		"lr_pegs": g.bark(Fresh.of(["I put a hand on the hammer. It's a drawing of a hammer. It's still the best one I've owned.", "Everything's where it should be. There's nothing here. It's PERFECTLY organized.", "Dad looked at it for a long time. He said, \"Good layout.\""]))
		_: return false
	return true


static func medal(id: String) -> bool: return id == "sh_sticks" and Shops.num("hw_sticks") >= 20
static func left() -> Array: return [["Paint sticks", mini(20, Shops.num("hw_sticks")), 20, "They're by the paint, at Grommet & Daughter. One at a time.", "There's a hardware store in town."]]


static func test(s: Story, bad: Callable) -> void:
	Shops.box()["hw_sticks"] = 19
	Shops.box()["hw_next"] = 0
	await uses(s, "sh_paint")
	if not medal("sh_sticks"): bad.call("twenty sticks, and no medal")
	for a: Array in Drawers.PARTS: for b: Array in Drawers.PARTS: if a != b and a[1] == b[1]: bad.call("%s and %s are the same thing" % [a[0], b[0]])
	var asked := 0
	for i in 200: # every one can be told from the rest, and it doesn't take too long
		var m := Drawers.new({"out": {"pay": 0, "good": 0, "done": 0}})
		m.deal()
		while m.fits().size() > 1 and m.clues.size() < 7: m.ask()
		asked += m.clues.size()
		if m.fits() != [m.it]: bad.call("nobody could work out it's the " + Drawers.PARTS[m.it][0])
		m.free()
	print("SHOP hardware: ", asked / 200.0, " clues each")


# ================================================================ "it's a sort of a thing"
class Drawers extends ShJob:
	## What it's like: metal, round, a hole in it, a thread, sharp, a bit that moves, long.
	const PARTS := [["Washer", "1110000"], ["Rubber ring", "0110000"], ["Bolt", "1001001"], ["Nail", "1000101"], ["Screw", "1001101"], ["Nut", "1011000"], ["Eye bolt", "1011001"], ["Cup hook", "1001100"],
		["Spring", "1001011"], ["Hinge", "1010010"], ["Key", "1010001"], ["Cork", "0100000"], ["Peg", "0000001"], ["Wheel", "1100010"], ["Thumbtack", "1100100"], ["Clothespin", "0000011"]]
	const YES := [["It's metal. It was cold, and then it was in my shoe.", "It's a metal one. The magnet liked it."], ["It's round. If you drop it, that's your afternoon gone.", "Round. Like a very small plate."], ["It's got a hole in it. It's MEANT to have.", "You can see through it. There's a hole."], ["It's got a swirly part, going around and around.", "It twists. Like a tiny staircase."],
		["It's sharp. Ask my thumb.", "I put it in my pocket. I won't do THAT again."], ["Part of it moves.", "It moves. Not by itself. I'd have said."], ["It's longer than it is wide.", "It's long. For what it is."]]
	const NOT := [["It's not metal. The magnet didn't want to know.", "It isn't metal. I bit it."], ["It's not round. I'd have LED with round.", "It didn't roll. I waited."], ["There's no hole in it. There's one where it used to be.", "No holes. It's solid all through."], ["It's smooth. No swirls on it.", "There's nothing twisty about it. It's very plain."],
		["It's not sharp. My kid had it in his ear.", "It isn't pointy. I'd let a baby look at it."], ["Nothing on it moves. It just sits there.", "It doesn't DO anything. It's all one piece."], ["It's not long. It's sort of squat.", "It isn't long. It'd fit under a cup."]]
	const PEOPLE := ["A man with a wet sleeve", "A woman holding half a gate", "A man who's \"handy\"", "Somebody's aunt", "A boy with a note", "A man with a door", "A woman in one roller skate", "Two men, one bucket", "A very calm woman with smoke on her", "A man who's done this before", "A priest", "A woman with a drawer, but no dresser"]
	const WRONG := ["\"That's nothing LIKE it.\" It was the %s.", "He holds it up. He puts it down. It was the %s.", "\"I've got one of those. It's not that.\" It was the %s.", "\"Well, I'll TRY it.\" It won't work. It was the %s."]
	var it := 0
	var clues: Array = [] # [what it's about, the words]
	var them: Array = []

	func many() -> int: return 5
	func box_(i: int) -> Rect2: return Rect2(28 + (i % 4) * 116, 66 + (i / 4) * 104, 110, 98)

	func deal() -> void:
		count = 16
		if them.is_empty():
			them = PEOPLE.duplicate()
			them.shuffle()
		var was := it
		while it == was: it = randi() % 16
		clues = []
		said = ""
		for i in 3 if Settings.easy else 2: ask()

	func bit(i: int, k: int) -> bool: return PARTS[i][1][k] == "1"
	func fits() -> Array: return range(16).filter(func(i: int) -> bool: return clues.all(func(c: Array) -> bool: return bit(i, c[0]) == bit(it, c[0])))
	func worth() -> int: return 3 if clues.size() <= (5 if Settings.easy else 4) else 2 if clues.size() <= (6 if Settings.easy else 5) else 1

	## Somebody answering never says what he could've worked out already.
	func ask() -> void:
		var l := range(7).filter(func(k: int) -> bool: return fits().any(func(i: int) -> bool: return bit(i, k) != bit(it, k)))
		if l.is_empty(): return
		var k: int = l.pick_random()
		clues.append([k, (YES if bit(it, k) else NOT)[k].pick_random()])

	func other() -> void:
		if fits().size() <= 1:
			said = "\"That's all I know about it. It's a thing.\""
			fine = true
			Sound.play("tick")
			return
		ask()
		Sound.play("clue", -8.0)

	func choose() -> void:
		if at_ == it: served(worth(), "\"THAT'S him!\" The %s. $%d." % [(PARTS[it][0] as String).to_lower(), worth()], true)
		else: served(0, WRONG.pick_random() % (PARTS[it][0] as String).to_lower(), false)

	func part(i: int, c: Vector2) -> void:
		var s := Color("c4ccd4")
		var d := Color("6a727a")
		match i:
			0:
				draw_circle(c, 22, s)
				draw_circle(c, 9, Color("3a2c22"))
			1: draw_arc(c, 18, 0, TAU, 32, Color("26262c"), 8)
			2:
				draw_rect(Rect2(c - Vector2(30, 12), Vector2(14, 24)), s)
				draw_rect(Rect2(c - Vector2(16, 6), Vector2(46, 12)), s)
				for q in 6: draw_line(c + Vector2(4 + q * 5, -6), c + Vector2(1 + q * 5, 6), d, 2)
			3:
				draw_rect(Rect2(c - Vector2(31, 9), Vector2(5, 18)), s)
				draw_rect(Rect2(c - Vector2(26, 3), Vector2(46, 6)), s)
				draw_colored_polygon(PackedVector2Array([c + Vector2(20, -3), c + Vector2(32, 0), c + Vector2(20, 3)]), s)
			4:
				draw_colored_polygon(PackedVector2Array([c + Vector2(-30, -11), c + Vector2(-20, -4), c + Vector2(32, 0), c + Vector2(-20, 4), c + Vector2(-30, 11)]), s)
				for q in 6: draw_line(c + Vector2(-14 + q * 7, -5 + q * 0.6), c + Vector2(-17 + q * 7, 5 - q * 0.6), d, 2)
			5:
				var six := PackedVector2Array()
				for q in 6: six.append(c + Vector2.from_angle(q * TAU / 6) * 23)
				draw_colored_polygon(six, s)
				draw_circle(c, 11, Color("3a2c22"))
				for q in 3: draw_arc(c, 11 - q * 2, 0.4, 2.6, 10, d, 1.5)
			6:
				draw_arc(c - Vector2(18, 0), 11, 0, TAU, 24, s, 6)
				draw_rect(Rect2(c - Vector2(6, 4), Vector2(38, 8)), s)
				for q in 5: draw_line(c + Vector2(9 + q * 5, -4), c + Vector2(6 + q * 5, 4), d, 2)
			7:
				draw_arc(c + Vector2(6, -2), 14, -2.6, 1.7, 20, s, 6)
				draw_line(c + Vector2(-7, -8), c + Vector2(-26, 14), s, 6)
				for q in 3: draw_line(c + Vector2(-14 - q * 5, -3 + q * 6), c + Vector2(-9 - q * 5, 1 + q * 6), d, 2)
			8: for q in 7: draw_arc(c + Vector2(-24 + q * 8, 0), 12, 0, TAU, 16, s if q % 2 else d, 3)
			9:
				for x: float in [-27.0, 3.0]:
					draw_rect(Rect2(c + Vector2(x, -18), Vector2(24, 36)), s)
					for y: float in [-9.0, 9.0]: draw_circle(c + Vector2(x + 12, y), 4, Color("3a2c22"))
				draw_rect(Rect2(c - Vector2(4, 20), Vector2(8, 40)), d)
			10:
				draw_circle(c - Vector2(20, 0), 13, Color("e0b848"))
				draw_circle(c - Vector2(24, 0), 5, Color("3a2c22"))
				draw_rect(Rect2(c - Vector2(8, 4), Vector2(38, 7)), Color("e0b848"))
				for q: float in [12.0, 20.0, 27.0]: draw_rect(Rect2(c + Vector2(q, 3), Vector2(4, 8)), Color("e0b848"))
			11: 
				draw_circle(c, 19, Color("c89a68"))
				for q in 7: draw_circle(c + Vector2.from_angle(q * 2.4) * (4 + q * 1.8), 1.8, Color("7a5638"))
			12:
				draw_rect(Rect2(c - Vector2(30, 7), Vector2(60, 14)), Color("d8b078"))
				for q in 2: draw_line(c + Vector2(-28, -2 + q * 5), c + Vector2(28, -3 + q * 5), Color("a88048"), 1.5)
			13:
				draw_rect(Rect2(c - Vector2(12, 26), Vector2(24, 8)), d)
				draw_rect(Rect2(c - Vector2(3, 20), Vector2(6, 22)), s)
				draw_circle(c + Vector2(0, 6), 17, s)
				draw_circle(c + Vector2(0, 6), 10, d)
			14:
				draw_circle(c - Vector2(0, 5), 17, Color("d8483a"))
				draw_circle(c - Vector2(5, 10), 5, Color("f09a8a"))
				draw_colored_polygon(PackedVector2Array([c + Vector2(-3, 11), c + Vector2(3, 11), c + Vector2(0, 28)]), s)
			15:
				for y: float in [-1.0, 1.0]: draw_colored_polygon(PackedVector2Array([c + Vector2(-30, y * 13), c + Vector2(-30, y * 6), c + Vector2(28, y * 1), c + Vector2(28, y * 9)]), Color("d8b078"))
				draw_arc(c, 7, 0, TAU, 14, d, 3)

	func _draw() -> void:
		if clues.is_empty(): return
		frame("THE WALL OF DRAWERS: %d of %d" % [mini(n + 1, many()), many()], "%s: this one! [%s]: what ELSE is it like? %s: stop" % [Controls.key("use"), Controls.key("next"), Controls.key("back")])
		room("shop")
		var a := area.position
		draw_rect(Rect2(a + Vector2(20, 58), Vector2(480, 430)), Color("5a4030"))
		for i in 16:
			var r := box_(i)
			var q := Rect2(a + r.position, r.size)
			draw_rect(q, Color("9a7650") if i != at_ else Color("b89064"))
			draw_rect(Rect2(q.position + Vector2(12, 6), Vector2(86, 62)), Color("3a2c22"))
			part(i, q.position + Vector2(55, 37))
			middle(q.position + Vector2(55, 88), PARTS[i][0], 16, Color("241a14"), Kit.bold)
			if wait > 0.0 and i == it: draw_rect(q, UI.AMBER, false, 5)
		ring(box_(at_))
		text(a + Vector2(520, 84), them[n % them.size()], fit(Kit.bold, them[n % them.size()], 21, 340), UI.AMBER, Kit.bold)
		text(a + Vector2(520, 110), "\"I need one of those... things.\"", 18, UI.DIM)
		for i in clues.size(): words(Rect2(520, 124 + i * clampf(280.0 / clues.size(), 41, 60), 340, clampf(280.0 / clues.size(), 41, 60) - 1), "- " + clues[i][1], 21, UI.TEXT)
		if said != "": words(Rect2(520, 402, 340, 64), said, 22, OK if fine else NO, Kit.hand)
		text(a + Vector2(520, 484), "Worth $%d now" % worth(), 18, UI.DIM)
		till(Vector2(728, 484))

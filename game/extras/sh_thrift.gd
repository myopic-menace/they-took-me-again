class_name ShThrift
extends RefCounted
## Second Helpings. Bernadine sorts what the town gives away. There's a brown coat on the rack that nobody ever buys, because two
## people have been leaving each other notes in its pocket for a year. Norb reads them. He never touches the coat otherwise.
## In the shops' box: th_notes how many he's read, th_next when there's another.

const INFO := {"name": "Second Helpings", "sign": "SECOND HELPINGS", "wide": 6.8, "who": "Bernadine", "hours": [9, 18, "\"NO, YOU CAN'T HAVE IT BACK.\""], "stands": [7.7, 2.0, 0],
	"wall": "8a6a8a", "trim": "4a3a5a", "floor": "a08868", "paint": "d8c8a8", "paint_p": 8, "glow": "f8e0c0", "light": "ffe8c8", "roof": "4a4250",
	"shut": "Shut. Everything in there's been in somebody else's house. It knows how to wait.", "poor": "You're $%d short, sugar. I'd haggle, but I'd win.",
	"quiet": "That's the bags done. Somebody'll clean out a garage by tonight. Somebody always does.", "wants": "It's had one owner. He bought it in the spring, and he got up in the FALL. That's a review.",
	"verbs": {"sh_bags": "Sort the bags", "sh_coat": "Look in the coat pocket", "sh_recline": "Look at the recliner", "sh_mugs": "Read the mugs", "lr_recline": "Lean back"}}
const NAMES := {"Bernadine": "d8a8e0"}
const LOOKS := {"Bernadine": {"skin": "8a5a44", "hair": "4a3a3c", "hair_style": "bun", "top": "b8689a", "pat": 16, "legs": "4a3a5a", "glasses": "e8c040", "belly": 0.3, "tall": 0.96}}
const NEWS := {"sh_th": {"when": ["card", 9], "in": "pudding", "thing": "sh_th_door", "say": ["A thrift store", "Second Helpings. It's everything the town's ever thrown out, with a PRICE on it. It's evidence, and they're letting people BUY it."], "c": "d8a8e0"}}
const MEDALS := {"sh_coat": ["Out Of Pocket", "I read all the notes, and I put every one of them back. That's not snooping. That's being a LIBRARY.", "Read all ten notes in the brown coat at Second Helpings."]}
const FACTS := ["The first people to wear secondhand clothes were everybody. There was only the one BEAR.", "Every lost sock's got a brother somewhere, telling people he's an only CHILD.",
	["@Bernadine", "She can tell you who gave anything in here, and why. She doesn't. She just raises one EYEBROW."], ["@Bernadine", "She's never thrown out a photograph. There's a whole wall of other people's uncles. She says good morning to them."]]
const HELLO := [["Bernadine", "Come in, sugar. Are you dropping off, or picking up?"], ["Norb", "I'm investigating."], ["Bernadine", "Picking up, then."], ["Norb", "Is any of this STOLEN?"], ["Bernadine", "It's donated."], ["Norb", "And nobody's ASKED for any of it back?"],
	["Bernadine", "Sugar, your mother brings me a bag every spring."], ["Norb", "...What's in it?"], ["Bernadine", "Things you haven't noticed."]]
const TALK := [
	[["Bernadine", "A man bought a lamp on Monday. He donated it on Wednesday. He bought it again this morning."], ["Norb", "What does he want?"], ["Bernadine", "I think he likes the drive."]],
	[["Norb", "What's the oldest thing in here?"], ["Bernadine", "That's a rude question, and the answer's the toaster."]],
	[["Bernadine", "People say \"it's just stuff\". I've seen a grown man hug a waffle iron."], ["Norb", "Was it a good one?"], ["Bernadine", "It was his mother's. I gave it to him for a dollar. He'd come in to give me things."]],
	[["Norb", "I've got a lot of boxes at home. If I wanted to give one away."], ["Bernadine", "Do you?"], ["Norb", "No."], ["Bernadine", "You let me know, sugar. There's no hurry. Some folks take thirty years."]],
	[["Bernadine", "There's a brown coat on that rack. It's been here a year. Nobody'll buy it."], ["Norb", "What's wrong with it?"], ["Bernadine", "Not a thing. Folks put a hand in the pocket, and then they hang it back up."]]]
## The notes in the pocket, in order. M is one of them, and J's the other.
const NOTES := [
	["M", "Whoever tries this on next: it looks good on you. I'm just guessing. M."],
	["J", "It was too short in the arms. But thank you. Nobody'd said that in a while. J."],
	["M", "Then I hope you've got short sleeves and a nice day. M."],
	["J", "I have now. I came in for a cookie tin. I came back for the coat. J."],
	["M", "What are you cooking? M."],
	["J", "Nothing. It was for my hats. J."],
	["M", "I laughed in the store and had to pretend it was the toaster. M."],
	["J", "I was by the toaster. J."],
	["M", "Green scarf? M."],
	["J", "Green scarf. Thursday, two o'clock, by the coat. I'll be the one who isn't trying it on. J."]]
const SAID := ["There's a note. In a pocket. It's not to me. It's to WHOEVER. That's also me.", "Somebody ANSWERED. In the same pocket. It's a mail system. It's got no stamps. It's PERFECT.", "I folded it back up. Same creases. You'd never KNOW.", "It's a cookie tin NOW. It doesn't talk about the war.",
	"They're asking questions. That's good technique. I'd have asked about the coat.", "He keeps his hats in a cookie tin. That's... that would WORK.", "They were in the same ROOM. They were both in the ROOM.", "He was by the toaster. HE WAS BY THE TOASTER.", "She KNOWS. She's put it together from a SCARF. She's better than me.",
	"Thursday. I'm not going to come and look. That's THEIRS. ...I've written down that it's Thursday."]


static func inside(p: Place, x: int, z: int) -> void:
	p.put("sh_rail", x + 2.4, z + 0.8, 0, {}, Shops.u("sh_coat", "The coats"))
	p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.6, "c": "4a3a5a", "till": 1, "wood": 1})
	p.put("sh_uncles", x + 7.4, z + 0.12, 0, {}, Shops.u("sh_uncles", "Other people's uncles", "Forty photographs of men holding fish. It's the same fish. It has to be the same FISH.", 3.4).merged({"free": true}))
	p.put("sh_mugs", x + 0.4, z + 3.6, 90, {}, Shops.u("sh_mugs", "The mugs"))
	p.put("sh_recline", x + 3.9, z + 4.1, 0, {}, Shops.u("sh_recline", "The Recliner"))
	p.put("lamp", x + 5.1, z + 4.0)
	p.put("sh_bags", x + 1.6, z + 6.8, 180, {}, Shops.u("sh_bags", "Bags to sort"))
	var full := p.put("boxes", x + 9.2, z + 6.8, 0, {}, {"free": true}) # nothing in them to find, but he can't walk through them
	p.block(full.position, full.get_meta("size"), 0, full)


static func job() -> ShJob: return Sort.new()


static func uses(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sh_bags": await Shops.work(s, "th", Sort.new(), ["You've put a lamp in with the pants. Somebody's going to try it ON.", "That's a good clean pile, sugar. I'll fish the spoon out of the books.", "Not one thing out of place. You've got a gift. I'd have guessed it was the hat."])
		"sh_recline": await Shops.buy(s, "recline")
		"sh_mugs": g.bark(Fresh.of(["\"WORLD'S BEST DAD.\" There's six of them. There can't be SIX. Somebody's LYING.", "\"I HATE MONDAYS.\" It doesn't say why. It's scared to.", "This one says \"TODD\". Just \"TODD\". He gave it away. What happened, TODD?", "\"WORLD'S OKAYEST GOLFER.\" That's a man who's looked at the EVIDENCE."]))
		"sh_coat": await _coat(s)
		"lr_recline": g.bark(Fresh.of(["I leaned back. I can see the ceiling. It's been up there this whole TIME.", "It's got a lever. I'm not lazy. I'm being OPERATED.", "Whoever had this before me had very good opinions. I can feel them."]))
		_: return false
	return true


static func _coat(s: Story) -> void:
	var g := s.g
	var n := Shops.num("th_notes")
	if n >= NOTES.size():
		g.bark(Fresh.of(["The pocket's empty. That's GOOD. That's the best an empty pocket's ever been.", "It's just a coat now. It did its job. It can RETIRE."]))
		return
	var next := int(Shops.box().get("th_next", 0))
	if next > int(G.seconds) and next < int(G.seconds) + 301:
		g.bark(Fresh.of(["It's the same note. They've got to have time to ANSWER.", "Nothing new. I can't rush them. It's a very slow pocket.", "Not yet. I'm not reading it twice. All right, I've read it twice."]))
		return
	Shops.box()["th_next"] = int(G.seconds) + 300
	Shops.add("th_notes")
	Sound.play("rustle")
	g.lock()
	await g.say("A note", "\"%s\"" % NOTES[n][1])
	await g.say("Norb", SAID[n])
	if n == NOTES.size() - 1:
		await g.say("Bernadine", "You can read it, sugar. Everybody has. Why do you think nobody'll buy it?")
		await g.say("Norb", "You KNEW?")
		await g.say("Bernadine", "Who do you think keeps it on the end of the rack?")
	g.hush()
	g.loose()
	G.save()


static func medal(id: String) -> bool: return id == "sh_coat" and Shops.num("th_notes") >= NOTES.size()
static func left() -> Array: return [["Notes in the coat", Shops.num("th_notes"), NOTES.size(), "The brown coat on the rack, at Second Helpings. They need a few minutes to write back.", "There's a thrift store in town."]]


static func test(s: Story, bad: Callable) -> void:
	for i in NOTES.size() + 1:
		Shops.box()["th_next"] = 0
		await _coat(s)
	if not medal("sh_coat"): bad.call("ten notes, and no medal")
	for q: Array in Sort.THINGS: if int(q[1]) not in range(4): bad.call("there's no pile for " + q[0])


# ================================================================ four piles, and a clock
class Sort extends ShJob:
	## Something comes out of the bag. Left's clothes, up's books, right's the kitchen, and down's what nobody meant to give away.
	const PILES := [["Clothes", "g_left"], ["Books", "g_up"], ["Kitchen", "g_right"], ["Give it back", "g_down"]]
	const THINGS := [["A sweater with a duck on it", 0], ["One glove", 0], ["Very loud pants", 0], ["A bow tie", 0], ["A robe, nearly new", 0], ["A raincoat for a dog", 0], ["Bowling shoes", 0], ["A scarf, still being knitted", 0],
		["\"Pasta For One\"", 1], ["\"Know Your Moss\"", 1], ["A phone book from 1986", 1], ["\"So You've Bought A Boat\"", 1], ["A diary with nothing in it", 1], ["Half of an encyclopedia. A to M", 1], ["\"Teach Yourself Silence\"", 1], ["An atlas with Ohio torn out", 1],
		["A colander", 2], ["Fourteen spoons, tied up with string", 2], ["A gravy boat", 2], ["A waffle iron", 2], ["An egg timer that's given up", 2], ["A mug that says \"TODD\"", 2], ["A cookie tin", 2], ["A very serious ladle", 2],
		["Somebody's car keys", 3], ["A wedding ring, in a sock", 3], ["A wallet, with a man in it", 3], ["A cat. She's fine", 3], ["Somebody's homework", 3], ["A hearing aid", 3], ["The TV remote", 3], ["A lunch box. There's still lunch in it", 3]]
	var bag: Array = []
	var left_ := 3.0
	var told := 0.0

	func many() -> int: return 14
	func cheer() -> String: return "%d of %d went in the right pile."
	func rolls() -> Array: return []
	func time() -> float: return Settings.by(5.0, 3.4) - n * 0.09

	func deal() -> void:
		if bag.is_empty():
			bag = THINGS.duplicate()
			bag.shuffle()
			said = ""
		left_ = time()

	func step(dt: float) -> void:
		if ended: return
		told -= dt
		if n == 0 and t < 1.2: return # a moment to see where everything goes
		left_ -= dt
		if left_ <= 0.0: into(-1)

	func into(pile: int) -> void:
		var q: Array = bag[n % bag.size()]
		fine = pile == q[1]
		if fine: o.out.good += 1
		o.out.pay = int(o.out.good / 2)
		said = ["Good.", "That's right.", "In it goes.", "Next!"][n % 4] if fine else ("Too slow. " if pile < 0 else "") + ["It goes with the clothes.", "It goes with the books.", "It goes in the kitchen pile.", "Somebody's going to want that BACK."][q[1]]
		told = 1.4
		Sound.play("tick" if fine else "bonk", -6.0, 1.0 + (n % 5) * 0.06)
		n += 1
		o.out.done = n
		if n >= many(): end(1.0 if o.out.pay > 0 else 0.0, 0.5)
		else: deal()

	func box_(i: int) -> Rect2: return [Rect2(40, 210, 200, 120), Rect2(340, 66, 200, 100), Rect2(640, 210, 200, 120), Rect2(340, 374, 200, 100)][i]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			end(0.0)
			return
		for i in 4:
			if e.is_action_pressed(PILES[i][1]) or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT and box_(i).has_point(mouse_at(e) - area.position):
				get_viewport().set_input_as_handled()
				into(i)
				return

	func _draw() -> void:
		if bag.is_empty(): return
		frame("SORT THE BAGS: %d of %d" % [mini(n + 1, many()), many()], "%s: which pile? %s: stop" % [Controls.key("move"), Controls.key("back")])
		room("shop")
		var a := area.position
		for i in 4:
			var r := box_(i)
			var q := Rect2(a + r.position, r.size)
			var c := Color(["4a6a9a", "8a5a3a", "4a7a5a", "9a4a4a"][i])
			draw_rect(q, c.darkened(0.45))
			draw_rect(q.grow(-5), c.darkened(0.15))
			middle(q.position + Vector2(100, r.size.y / 2 + 8), PILES[i][0], 23, Color.WHITE, Kit.bold)
			var d: Vector2 = [Vector2.LEFT, Vector2.UP, Vector2.RIGHT, Vector2.DOWN][i]
			var at := a + Vector2(440, 270) + d * Vector2(178, 92)
			draw_colored_polygon(PackedVector2Array([at + d * 12, at + d.orthogonal() * 11 - d * 6, at - d.orthogonal() * 11 - d * 6]), c.lightened(0.3))
		if n < many():
			var b := Rect2(a + Vector2(290, 204), Vector2(300, 132))
			draw_rect(b, Color("f0ece0"))
			var it: String = bag[n % bag.size()][0]
			var f := fit(Kit.bold, it, 24, 270, 90)
			var h := Kit.bold.get_multiline_string_size(it, HORIZONTAL_ALIGNMENT_CENTER, 270, f).y
			draw_multiline_string(Kit.bold, b.position + Vector2(15, 60 - h / 2 + f), it, HORIZONTAL_ALIGNMENT_CENTER, 270, f, -1, Color("2a2030"))
			draw_rect(Rect2(b.position + Vector2(0, 122), Vector2(300 * clampf(left_ / time(), 0, 1), 10)), UI.AMBER if left_ > 1.0 else NO)
		if told > 0.0: words(Rect2(600, 384, 244, 80), said, 22, OK if fine else NO, Kit.hand)
		text(a + Vector2(40, 420), "Right: %d" % int(o.out.good), 21, OK, Kit.bold)
		till(Vector2(40, 450))

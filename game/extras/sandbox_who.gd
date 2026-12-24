extends RefCounted
class_name Behind
## Somebody's behind the strange things in a sandbox town. It's one of the sixteen on the calendar (daily.gd), settled by the
## town's number. Every strange thing he looks into says one thing about them, and once he's got three he can name them, at The Board.
## Then he can tell everybody, or shake on it. A few days later it starts again, and it's somebody else.
## In Extras.box("sandbox"): behind {who, signs: [which of Daily.KINDS], no: [who it wasn't], from: the day it starts}, solved [who].

## If he shakes on it: what they do for him, every morning.
const DEALS := {
	"moles": ["The moles have been in. They've left something by the washer.", "key"], "socks": ["There's a left sock on my pillow. It's a thank-you.", "sock"], "raccoons": ["The union's sent something. It's been WASHED.", "spoon"], "circus": ["There's a very small package. It's got a drum roll in it.", "whistle"],
	"gnomes": ["Something's moved. There's a present behind it.", "wingnut"], "pigeons": ["There was a tap on the window. There was a delivery.", "feather"], "geese": ["It's been thrown through the letterbox. HARD. It's from the geese.", "cookie"], "toasters": ["It popped UP. I didn't put anything in.", "candle"],
	"moon": ["There's dust on the sill, and something in the dust.", "moonpie"], "founder": ["Ezekiel's left me something. It's bronze. It's all bronze, with him.", "button"], "submarine": ["The sink gurgled, and THIS came up.", "sardines"], "league": ["There's a gift, a sash, and a rude note. That's bowlers for you.", "trophyarm"],
	"tender": ["Breakfast's come. In a bucket. With a CONTRACT.", "tender"], "post": ["It's a package. It's early. They're never EARLY. We've got an arrangement.", "voidstamp"], "future": ["I've left myself something. I'm so thoughtful, later on.", "batterydead"], "clouds": ["It fell. Out of nothing. I waved.", "nickel"]}
const TELL := ["He told the square. He told the square with a DIAGRAM.", "It's on the forum, the bulletin board, and the side of a cow."]


static func box() -> Dictionary:
	var b := Sandbox.box()
	if not b.has("behind"): _next(1)
	return b.behind


static func _next(from: int) -> void:
	var b := Sandbox.box()
	var had: Array = b.get("solved", [])
	var l: Array = Daily.WHO.map(func(q: Array) -> String: return q[0]).filter(func(k: String) -> bool: return k not in had)
	if l.is_empty(): l = Daily.WHO.map(func(q: Array) -> String: return q[0])
	b["behind"] = {"who": l[absi(("behind%d#%d" % [Sandbox.num("town"), had.size()]).hash()) % l.size()], "signs": [], "no": [], "from": from}


static func on() -> bool: return Sandbox.num("day") >= int(box().from)
static func ready() -> bool: return on() and (box().signs as Array).size() >= 3
static func signs() -> Array: return (box().signs as Array).map(func(k: Variant) -> int: return int(k))


static func fits(id: String) -> bool:
	var c := Daily.who(box().who)
	return id not in box().no and signs().all(func(k: int) -> bool: return Daily.who(id)[3][k] == c[3][k])


## He's looked into something, and there's more to it.
static func learn(s: Story, it: String) -> void:
	if not on() or signs().size() >= 4: return
	var order := [0, 1, 2, 3]
	order.sort_custom(func(a: int, b: int) -> bool: return ("%s%d" % [box().who, a]).hash() < ("%s%d" % [box().who, b]).hash())
	var k: int = order[signs().size()]
	var c := Daily.who(box().who)
	var l: Array = Daily.SIGNS[k][c[3][k]]
	await s.g.talk([["Norb", (l[absi((it + str(Sandbox.num("day"))).hash()) % l.size()] as String).replace("%s", "ground")]])
	box().signs.append(k)
	var n := signs().size()
	Sound.play("clue")
	s.g.ui.toast("Whoever's behind this: " + Daily.KINDS[k][1][c[3][k]], ["Somebody put that there. SOMEBODY'S doing this.", "That's two things I know about them.", "That's enough to go on. The Board, in the basement. Name them.", "That's everything there is. The Board. NOW."][n - 1], Color("ff8a7a"))


static func words() -> String: return "Name who's behind it" if ready() else "The Board"


## At The Board.
static func board(s: Story) -> void:
	var g := s.g
	if not on() or signs().is_empty():
		g.bark("There's nothing on it yet. It's just string. Something strange has to HAPPEN first.")
		return
	_named = ""
	await g.play(Who.new({"look": not ready()}))
	if _named == "": return
	var q := Daily.who(_named)
	if _named != box().who:
		Sound.play("bonk")
		box().no.append(_named)
		G.nerve = maxf(0.1, G.nerve - 0.2)
		g.bark(["I went and asked them. It wasn't them. They were very nice about it.", "They've got an ALIBI. They've got a laminated alibi.", "Wrong. I've had to write a card. An apology card."].pick_random())
		return
	Sound.play("slam")
	g.stage.shake = 0.4
	await s._case_talk([["Norb", q[2]], [null, "stamp"], ["Norb", "I've got them. I know. And they know I KNOW. There's a phone ringing."]])
	g.lock()
	await s.say("Norb", "It's them. They want to come to an ARRANGEMENT.")
	s.right = randi() % 2 if g.robot else -1
	var i := await g.ask(["Tell the whole town", "Shake on it"])
	s.right = -1
	g.hush()
	g.loose()
	var b := Sandbox.box()
	b.get_or_add("solved", []).append(_named)
	b["n_solved"] = Sandbox.num("n_solved") + 1
	if i == 0:
		G.cred += 10
		G.listeners += 200
		for w: String in Astir.FOLK: Astir.nudge(w, 1)
		g.ui.toast("It was %s" % q[1], "Everybody knows now. Everybody likes him a little bit more for it.", UI.AMBER)
		Sandbox.news(10, "IT WAS %s" % q[1], "Man \"told us so.\" He did. We checked.", "The strange goings-on in town have been explained, by a man in a hat, at some length. There was a diagram. It was %s all along. They have declined to comment, and have asked for their things back." % (q[1] as String).to_lower())
	else:
		b.get_or_add("deals", []).append(_named)
		G.points += 3
		g.ui.toast("We've got an understanding", "%s will leave him something, most mornings. +3 Good Boy Points." % (q[1] as String).capitalize(), UI.AMBER)
		Sandbox.news(8, "STRANGE THINGS STOP", "\"I couldn't say,\" says man, winking", "The strange goings-on in town have stopped, or have been asked to. A man in a hat was seen shaking hands with nobody, behind the diner. He has a package.")
	Sound.play("win")
	_next(Sandbox.num("day") + 2)
	G.save()


## What's been left for him in the night.
static func morning(g: Game) -> void:
	var l: Array = Sandbox.box().get("deals", [])
	if l.is_empty() or Sandbox.rng("deal").randf() > 0.75: return
	var q: Array = DEALS[l[Sandbox.num("day") % l.size()]]
	G.finds[q[1]] = int(G.finds.get(q[1], 0)) + 1
	g.ui.toast("Something's been left: " + (Loot.FINDS[q[1]][0] as String).to_lower(), q[0], Color("ffe08a"))


static var _named := ""


# ================================================================ sixteen faces, and one of them did it
class Who extends Mini:
	var at_ := 0
	var look := false

	func _init(options := {}) -> void:
		super(options)
		page_only = true

	func begin() -> void:
		look = o.get("look", false)
		for i in 16:
			if not gone(i):
				at_ = i
				break

	func auto() -> void:
		if not look: Behind._named = Behind.box().who
		end()

	func gone(i: int) -> bool:
		var id: String = Daily.WHO[i][0]
		return id in Behind.box().no or Settings.level < 2 and not Behind.fits(id)

	func card(i: int) -> Rect2: return Rect2(area.position + Vector2(20 + (i % 4) * 211, 96 + (i / 4) * 100), Vector2(204, 94))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_back") or e.is_action_pressed("g_pause") or look and Mini.pressed(e):
			get_viewport().set_input_as_handled()
			end(0.0)
			return
		if look: return
		if e.is_action_pressed("g_right"): at_ = (at_ + 1) % 16
		elif e.is_action_pressed("g_left"): at_ = (at_ + 15) % 16
		elif e.is_action_pressed("g_down"): at_ = (at_ + 4) % 16
		elif e.is_action_pressed("g_up"): at_ = (at_ + 12) % 16
		elif e.is_action_pressed("g_use"): _pick()
		elif e is InputEventMouseMotion:
			for i in 16:
				if card(i).has_point(e.position): at_ = i
			return
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT and card(at_).has_point(e.position): _pick()
		else: return
		get_viewport().set_input_as_handled()
		Sound.play("tick", -14.0)

	func _pick() -> void:
		if gone(at_):
			Sound.play("bonk", -8.0)
			return
		Behind._named = Daily.WHO[at_][0]
		end(1.0, 0.2)

	func _draw() -> void:
		frame("WHO'S BEHIND IT?", "%s: back to it" % Controls.key("use") if look else "%s: it's THEM. %s: think about it" % [Controls.key("use"), Controls.key("back")])
		var c := Daily.who(Behind.box().who)
		var bits := PackedStringArray()
		for k: int in Behind.signs(): bits.append(Daily.KINDS[k][1][c[3][k]])
		text(area.position + Vector2(24, 80), "WHAT I KNOW:  " + ",  ".join(bits) + ("" if not look else "     (%d more to go on)" % (3 - bits.size())), 21, UI.GREEN)
		for i in 16:
			var q: Array = Daily.WHO[i]
			var r := card(i)
			var on_ := i == at_ and not look
			var x := gone(i)
			draw_rect(r, Color("24352d") if on_ else Color("1b1e20"))
			draw_rect(r, UI.GREEN if on_ else UI.LINE, false, 2.0 if on_ else 1.0)
			var px := 19
			while Kit.bold.get_string_size(q[1], HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 188: px -= 1
			text(r.position + Vector2(9, 25), q[1], px, Color(UI.TEXT, 0.3) if x else UI.AMBER, Kit.bold)
			for k in 4:
				var hit: bool = k in Behind.signs() and q[3][k] == c[3][k]
				text(r.position + Vector2(9 + (k % 2) * 92, 53 + (k / 2) * 26), Daily.KINDS[k][1][q[3][k]], 18, Color(UI.GREEN if hit else UI.TEXT, 0.3 if x else 1.0))
			if x: draw_line(r.position + Vector2(6, 18), r.position + Vector2(198, 18), Color("a83028"), 3)

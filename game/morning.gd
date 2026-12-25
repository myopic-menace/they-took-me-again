class_name Morning
extends RefCounted
## What makes one Long Morning different from the next (decaf.gd): what turns up at the top of each hour, the pick-me-up he
## chooses when it's over, how it's explained the first time, and what's said at the end of it.
## Night does the work. Everything here is asked about by name: night.has("hose"), night.happening == "fog".

const HOUR := 84.0 # seconds

## [name, what it does]. Three are offered at five, six, seven and eight.
const PICKS := {
	"hose": ["The long hose", "Coffee goes half as far again."],
	"wide": ["The wide lid", "It splashes. Whoever's next to them gets it too."],
	"flask": ["A bigger thermos", "Four more cups, and they're full."],
	"double": ["Extra strong", "Nobody needs a second cup. Hardly anybody."],
	"slippers": ["Mom's slippers", "They can't hear you running. They're VERY fluffy."],
	"pillow": ["A neck pillow", "Being leaned on is only half as nice."],
	"shower": ["A cold washcloth", "You get sleepy half as fast."],
	"horn": ["An air horn", "Shoving wakes up everybody close by. Every twenty seconds."],
	"rooster": ["Somebody's rooster", "It wakes the nearest two, every half a minute."],
	"barista": ["A word with the pots", "Empty ones are hot again in half the time."],
	"jar": ["A tip jar", "Every fifth one you wake gives you a cup back."],
	"sandwich": ["Mom's fried egg sandwich", "Nod off, and you get up again. Once."]}

## [name, what to know, what he says]. One an hour, from five on, and never the same one twice in a morning.
const EVENTS := {
	"fog": ["Fog's come in", "They can't see far in it. Neither can you.", "Fog. It came in low, and it's got SLIPPERS on."],
	"bus": ["The early bus", "It's letting off eight at once. Look for it on the road.", "That's the early bus. NOBODY on it's awake. Who's DRIVING?"],
	"conga": ["A conga line", "Wake whoever's in FRONT, and you've woken all of them.", "They're holding on to each OTHER. It's a very slow CONGA."],
	"power": ["The power's out", "No streetlights. Your flashlight still works.", "Who's leaned on the FUSE BOX?"],
	"big": ["Big Gus", "He's worth five cups, and he leans like three.", "That's not a BUILDING. That's GUS."],
	"joggers": ["The running club", "They run in their sleep. Get out of the way, or get them all.", "They do it every morning. They don't have to be THERE for it."],
	"beans": ["Somebody's mixed up the pots", "The ones with the BLUE sign are decaf. They'll put you to SLEEP.", "Blue sign. BLUE SIGN. That's not coffee, that's a LULLABY."],
	"trash": ["It's trash day", "The truck keeps coming down the main street. It wakes them. It won't stop for you.", "The GARBAGE truck. Everybody out of the ROAD!"]}

const LAST := [ # over breakfast
	[["Mom", "There you are, hon! It's eggs."], ["Norb", "Mother. I've been up since FOUR. I held back the whole TOWN."], ["Mom", "That's lovely. Sit up straight."]],
	[["Mom", "Norbert! You're up before NOON!"], ["Norb", "I've seen things, Mother. I've seen the PAPERBOY."], ["Mom", "He's a nice boy. Toast?"]],
	[["Norb", "It's over. The sun's up. I'm the last man AWAKE."], ["Mom", "I've been up since six, sweetie."], ["Norb", "...You saw all that? You could have HELPED."], ["Mom", "You looked busy."]],
	[["Mom", "You've got coffee on your coat, hon."], ["Norb", "It isn't mine, Mother."], ["Mom", "Whose is it?"], ["Norb", "EVERYBODY'S."]]]

## And what might go better, by what went wrong.
const TIPS := {"empty": "You ran dry. A pot with steam on it is full. One without is still brewing.", "leaned": "Shove the ones who are leaning. It costs a little, and leaning costs a LOT.", "slow": "You get sleepy faster as it gets later. Every full pot wakes you up too.", "loud": "They hear running from a long way off. Walk when there's a crowd."}


# ================================================================ choosing

## Three he hasn't got.
static func offer(have: Array) -> Array:
	var l := PICKS.keys().filter(func(k: String) -> bool: return k not in have)
	l.shuffle()
	return l.slice(0, 3)


## Three cards, side by side.
class Pick extends Mini:
	var at_ := 1
	var l: Array = []

	func begin() -> void: l = o.l

	func auto() -> void: end(randi() % l.size())

	func card(i: int) -> Rect2: return Rect2(size.x / 2 - 432 + i * 294, size.y / 2 - 118, 276, 270)

	func _input(e: InputEvent) -> void:
		if ended or not is_visible_in_tree() or get_index() != get_parent().get_child_count() - 1: return
		if e.is_action_pressed("g_right"): at_ = (at_ + 1) % l.size()
		elif e.is_action_pressed("g_left"): at_ = (at_ + l.size() - 1) % l.size()
		elif e is InputEventMouseMotion:
			for i in l.size():
				if card(i).has_point(mouse_at(e)): at_ = i
		elif pressed(e):
			if e is InputEventMouseButton:
				if not card(at_).has_point(mouse_at(e)): return
			get_viewport().set_input_as_handled()
			Sound.play("item")
			end(at_)

	func _draw() -> void:
		grow(560.0)
		draw_rect(Rect2(-size, size * 3), Color(0, 0, 0, 0.66))
		var y := size.y / 2
		middle(Vector2(size.x / 2, y - 186), o.head, 46, UI.AMBER, Kit.title)
		middle(Vector2(size.x / 2, y - 146), "Nobody's leaning on you. Pick something up.", 23, UI.TEXT)
		for i in l.size():
			var r := card(i)
			var on := i == at_
			if on: r.position.y -= 6
			draw_rect(r, Color("1c2420") if on else Color("121416"))
			draw_rect(r, UI.GREEN if on else UI.LINE, false, 3.0 if on else 1.0)
			_icon(l[i], r.position + Vector2(r.size.x / 2, 72), on)
			middle(r.position + Vector2(r.size.x / 2, 152), PICKS[l[i]][0], 23, UI.GREEN if on else UI.TEXT, Kit.bold)
			draw_multiline_string(Kit.ui, r.position + Vector2(20, 184), PICKS[l[i]][1], HORIZONTAL_ALIGNMENT_CENTER, r.size.x - 40, 20, 4, UI.TEXT if on else UI.DIM)
		middle(Vector2(size.x / 2, y + 196), "%s Take it" % Controls.key("use"), 21, UI.DIM)

	## A small drawing of each.
	func _icon(k: String, c: Vector2, on: bool) -> void:
		var ink := Color("f0ece0") if on else Color("b8b4a8")
		var brown := Color("7a4a24")
		var red := Color("d85a4a")
		draw_circle(c, 48, Color("2a3a34") if on else Color("1c2024"))
		match k:
			"hose":
				for i in 3: draw_arc(c + Vector2(-12, 8), 10.0 + i * 7, 0, TAU, 28, Color("4aa86a"), 5)
				draw_line(c + Vector2(12, 4), c + Vector2(30, -20), Color("4aa86a"), 6)
				for i in 3: draw_circle(c + Vector2(32 + i * 3, -26 - i * 5), 3, brown)
			"wide":
				draw_rect(Rect2(c + Vector2(-13, -6), Vector2(26, 32)), ink)
				draw_rect(Rect2(c + Vector2(-32, -13), Vector2(64, 8)), red)
				for x: float in [-30, -15, 0, 15, 30]: draw_circle(c + Vector2(x, -22 - (30 - absf(x)) * 0.3), 4, brown)
			"flask":
				draw_rect(Rect2(c + Vector2(-15, -20), Vector2(30, 50)), Color("3a7a5a"))
				draw_rect(Rect2(c + Vector2(-11, -34), Vector2(22, 13)), ink)
				draw_rect(Rect2(c + Vector2(-15, -6), Vector2(30, 6)), ink)
			"double":
				for x: float in [-17, 17]:
					draw_rect(Rect2(c + Vector2(x - 13, -10), Vector2(24, 26)), ink)
					draw_rect(Rect2(c + Vector2(x - 10, -8), Vector2(18, 6)), Color("2a1408"))
					draw_arc(c + Vector2(x + 12, 3), 6, -PI / 2, PI / 2, 10, ink, 3)
			"slippers":
				for x: float in [-17, 17]:
					draw_circle(c + Vector2(x, 14), 13, Color("e8a0b8"))
					draw_rect(Rect2(c + Vector2(x - 13, -14), Vector2(26, 28)), Color("e8a0b8"))
					draw_circle(c + Vector2(x, -14), 13, Color("c87a98"))
					draw_circle(c + Vector2(x, 12), 7, ink)
			"pillow":
				draw_arc(c + Vector2(0, -2), 22, PI * 0.72, PI * 2.28, 28, Color("7a8ad8"), 17)
			"shower":
				draw_rect(Rect2(c + Vector2(-26, -18), Vector2(52, 32)), Color("8ac0e0"))
				for i in 3: draw_line(c + Vector2(-26, -10 + i * 9), c + Vector2(26, -10 + i * 9), Color("b8dcf0"), 3)
				for x: float in [-16, 2, 19]: draw_circle(c + Vector2(x, 24), 4, Color("8ac0e0"))
			"horn":
				draw_colored_polygon(PackedVector2Array([c + Vector2(-8, -16), c + Vector2(30, -32), c + Vector2(30, 6), c + Vector2(-8, -6)]), red)
				draw_rect(Rect2(c + Vector2(-20, -18), Vector2(16, 46)), ink)
			"rooster":
				draw_circle(c + Vector2(-4, 10), 19, Color("c8743a"))
				draw_circle(c + Vector2(12, -14), 11, Color("e8a04a"))
				for i in 3: draw_circle(c + Vector2(5 + i * 7, -27), 5, red)
				draw_colored_polygon(PackedVector2Array([c + Vector2(22, -17), c + Vector2(34, -12), c + Vector2(22, -8)]), Color("f0d040"))
				draw_circle(c + Vector2(14, -16), 2, Color.BLACK)
				draw_arc(c + Vector2(-24, 2), 13, PI * 0.6, PI * 1.6, 14, Color("3a7a5a"), 8)
			"barista":
				draw_colored_polygon(PackedVector2Array([c + Vector2(-17, -16), c + Vector2(17, -16), c + Vector2(24, 24), c + Vector2(-24, 24)]), brown)
				draw_rect(Rect2(c + Vector2(-19, -24), Vector2(38, 8)), ink)
				draw_arc(c + Vector2(24, 2), 12, -PI / 2, PI / 2, 12, ink, 5)
			"jar":
				draw_rect(Rect2(c + Vector2(-19, -18), Vector2(38, 44)), Color("a8c8d0", 0.5))
				draw_rect(Rect2(c + Vector2(-15, -26), Vector2(30, 8)), ink)
				for p: Vector2 in [Vector2(-8, 18), Vector2(6, 18), Vector2(-2, 9), Vector2(10, 8), Vector2(-11, 7)]: draw_circle(c + p, 6, Color("e8c050"))
			"sandwich":
				draw_rect(Rect2(c + Vector2(-28, 8), Vector2(56, 13)), Color("d8a860"))
				draw_rect(Rect2(c + Vector2(-31, 1), Vector2(62, 8)), ink)
				draw_circle(c + Vector2(0, 0), 9, Color("f0b030"))
				draw_rect(Rect2(c + Vector2(-28, -17), Vector2(56, 14)), Color("d8a860"))


# ================================================================ how it went

## The check, from the diner: what he did, what it was worth, and what the next rank wants.
class Check extends Mini.Menu:
	const RANKS := ["Pillow", "Snoozer", "Early Bird", "Barista", "Percolator", "The Night Manager", "The Bean Himself"]
	const STEP := 500

	func row_rect(i: int) -> Rect2:
		return Rect2(size.x / 2 + 45, size.y / 2 + 46 + i * 52, 340, 46)

	static func rank(score: int) -> int: return clampi(score / STEP, 0, RANKS.size() - 1)

	func _draw() -> void:
		grow(720.0)
		draw_rect(Rect2(-size, size * 3), Color(0, 0, 0, 0.88))
		if get_index() != get_parent().get_child_count() - 1: return
		var paper := Rect2(size.x / 2 - 410, size.y / 2 - 256, 390, 156 + o.lines.size() * 30 + (96 if o.got != "" else 24)) # as long as it needs to be
		draw_rect(paper, Color("f0e8d4"))
		for i in 26: draw_circle(Vector2(paper.position.x + 7.5 + i * 15, paper.end.y), 7.5, Color("f0e8d4"))
		var ink := Color("3a2a1a")
		var x := paper.position.x + 28
		var y := paper.position.y + 46
		middle(Vector2(paper.get_center().x, y), "THE GREASY COMET", 30, Color("a83232"), Kit.title)
		middle(Vector2(paper.get_center().x, y + 26), o.when, 20, ink)
		y += 66
		for q: Array in o.lines:
			text(Vector2(x, y), q[0], 21, ink)
			var n := str(q[1])
			text(Vector2(paper.end.x - 28 - Kit.bold.get_string_size(n, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x, y), n, 21, ink, Kit.bold)
			y += 30
		draw_line(Vector2(x, y - 10), Vector2(paper.end.x - 28, y - 10), ink, 2)
		y += 22
		text(Vector2(x, y), "TOTAL", 28, ink, Kit.bold)
		var all := str(o.score)
		text(Vector2(paper.end.x - 28 - Kit.bold.get_string_size(all, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x, y), all, 28, ink, Kit.bold)
		if o.got != "": draw_multiline_string(Kit.hand, Vector2(x, y + 36), o.got, HORIZONTAL_ALIGNMENT_LEFT, paper.size.x - 56, 20, 3, Color("6a5a48"))
		var c := Vector2(size.x / 2 + 215, size.y / 2 - 212)
		middle(c, head, 32, UI.TEXT, Kit.title)
		middle(c + Vector2(0, 44), "Rank: %s" % RANKS[rank(o.score)], 28, UI.AMBER, Kit.bold)
		var up := rank(o.score) + 1
		middle(c + Vector2(0, 74), "%s is %d points away." % [RANKS[up], up * STEP - int(o.score)] if up < RANKS.size() else "There's nothing above that. It's just SKY.", 20, UI.DIM)
		middle(c + Vector2(0, 112), "Your best yet!" if o.score > o.best else "Your best: %d" % o.best, 23, UI.GREEN if o.score > o.best else UI.TEXT)
		if o.tip != "": draw_multiline_string(Kit.ui, c + Vector2(-185, 150), o.tip, HORIZONTAL_ALIGNMENT_CENTER, 370, 20, 4, UI.TEXT)
		for i in rows.size():
			var r := row_rect(i)
			draw_rect(r, Color(0.54, 1.0, 0.78, 0.17) if i == at_ else Color(0.05, 0.05, 0.06, 0.8))
			draw_rect(r, UI.GREEN if i == at_ else UI.LINE, false, 1.0)
			text(r.position + Vector2(18, r.size.y / 2 + 8), rows[i][0], 24, UI.TEXT if i == at_ else UI.DIM)

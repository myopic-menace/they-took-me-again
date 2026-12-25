class_name TwoStars
extends RefCounted
## SPOILERS. Somebody's left four hundred reviews of everything in town, all of them at noon. It isn't somebody. It's a pigeon.

const CASES := [
	{"id": "stars", "from": 2, "sticker": "television", "tell": 4, "title": "Two Stars", "lead": "Somebody's been reviewing this town. EVERYTHING in it. The bench got five stars. The statue got five stars. I got TWO.",
		"stops": [
			{"at": "@Kiran", "place": "pudding", "hint": "Kiran looks after the town's web page. He'll know who's been doing it. He's at Circuit Barn.", "got": "They're all posted at noon, from the tablet on Kiran's counter. He's at LUNCH at noon. The door's propped open.",
				"talk": [["Norb", "I've been REVIEWED, Kiran. \"MAN IN HAT. Two stars.\" Who does that?"], ["Kiran", "Oh, yeah, that guy. He's done, like, four hundred. He did the MOON."], ["Norb", "What did the moon get?"], ["Kiran", "Three. \"Far.\""], ["Norb", "...That's FAIR."],
					["Kiran", "It's weird, though. They all come from the tablet on my counter. Always at noon."], ["Norb", "Who's in here at noon?"], ["Kiran", "Nobody. That's my lunch. I just prop the door open, for the breeze."]]},
			{"at": "statue", "place": "pudding", "hint": "\"STATUE. Five stars. Never moves. Good shoulders.\" It's in the square. I want to see these SHOULDERS.", "got": "Ezekiel's shoulders are worn SHINY. You'd have to be ten feet up to know that.",
				"talk": [["Norb", "\"Never moves. Good shoulders.\" I've walked past him my whole life. I've never once looked at his SHOULDERS."], ["Norb", "They're shiny. Both of them. The rest of him's green. Somebody's worn the green OFF."], ["Norb", "That's ten feet up. So he's tall. He's very, very tall, and he likes to lean on people."]]},
			{"at": "@Wanda", "place": "pudding", "hint": "\"ROOF OF DINER. Four stars. Warm in the mornings.\" Who's been on Wanda's ROOF?", "got": "Nobody's been on the diner's roof in years. But somebody leaves Wanda one STICK a day.",
				"talk": [["Norb", "Who's been up on your roof, Wanda?"], ["Wanda", "Nobody, hon. Not since the ladder got repossessed."], ["Norb", "He says it's WARM up there."], ["Wanda", "Well, it would be. That's the grill. Isn't that nice of him?"], ["Wanda", "You know what's funny? Somebody's been leaving me a stick. One a day, on the windowsill. I think it's a tip."]]},
			{"at": "@Kiran", "place": "pudding", "hint": "Go back to Kiran's tablet, and read the rest of them. All four hundred. You can tell a lot about a man by what he gives one STAR.", "got": "He hates windows. He loves dropped lunch. And he says Gerald LOOKS like him.",
				"talk": [["Kiran", "The names have come off some of these, man. It just says what he thought of them."], ["Norb", "Then I'll work out what they ARE. Scroll."]],
				"mini": "turns:stars", "then": [["Norb", "Shoulders. Sticks. Half a sandwich. He looks like GERALD."], ["Norb", "...Kiran. How wide do you prop that door?"], ["Kiran", "Like, this much. You couldn't get a person through it."]]}],
		"at": "@Kiran", "place": "pudding", "hint": "He sits on shoulders. He pays in sticks. He can get through a door that's open four inches. Tell Kiran who's been using his tablet.", "talk": [["Norb", "I know who it is, Kiran. I know why it's always NOON."]],
		"q": ["It's BRAD. He reviews everything", "It's a tiny MAN. He lives on the roof", "It's a PIGEON"], "right": 2,
		"wrong": ["Brad gives everything three, dude. He says it's balanced.", "...Like, how tiny?", ""],
		"after": [["Kiran", "A PIGEON?"], ["Norb", "You go to lunch. He comes in for the crumbs. He walks up and down on the TABLET."], ["Kiran", "Oh, dude. Oh, it's just walking. And the autocorrect's doing the rest."], ["Norb", "\"Good shoulders\" is AUTOCORRECT?"], ["Kiran", "I mean... it's really GOOD autocorrect."],
			["Norb", "Four hundred reviews, and I've been to see. There's not one of them WRONG."], ["Kiran", "So do I take it down?"], ["Norb", "No! He gave the Sheriff's lunch a FIVE. He gave me a TWO. I want to know what I've got to DO."]],
		"encore": {"mini": "turns:peck", "then": [["Norb", "\"MAN IN HAT. Five stars. Stood still. Had a cracker. Would sit on again.\""], ["Kiran", "...Sit ON?"], ["Norb", "It was only for a MINUTE."]]},
		"truth": "The toughest critic in Pudding Falls is eight inches tall, and he walks with his neck. I've never worked so hard for anybody's approval. And it went UP.",
		"end": "There was a stick on my windowsill this morning. One stick. I know what it's for. I've left it exactly where he PUT it.",
		"post": ["CRITIC GIVES TOWN THREE STARS", "\"Too many windows,\" says secret account", "A mystery reviewer has praised the town's benches, its statue and its \"dropped items\". The mayor got full marks for never once running at him. The library has asked to be visited again, and has moved the window."]},
]

const FACTS := ["A pigeon can learn to tell one painter from another. They tested it. They gave it seeds when it was right. I've got some POSTERS I'd like looked at."]


# ================================================================ what's that a review of?
class Reviews extends Turns.Desk:
	## rows: [[how many stars, what it says, [three things it could be], which, what he says when he's got it], ...]. no: when he hasn't.
	var on := 0
	var pick := 0
	var had: Array = []
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void:
		pick = o.rows[on][3]
		put()

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		if w != Vector2i.ZERO: pick = posmod(pick + w.y + w.x, 3)
		elif e is InputEventMouseMotion:
			for i in 3: if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			if hush <= 0.0: put()

	func put() -> void:
		var r: Array = o.rows[on]
		if pick != int(r[3]):
			say(o.no[slips % o.no.size()], false)
			return
		had.append(r[2][pick])
		say(r[4])
		hush = 0.9
		on += 1
		pick = 0
		if on >= o.rows.size():
			done = true
			end(marks(), 4.5)

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(500, 178 + i * 78), Vector2(344, 66))

	func stars(at: Vector2, many: int, r: float) -> void:
		for i in 5:
			var l := PackedVector2Array()
			for k in 10: l.append(at + Vector2(i * r * 2.3, 0) + Vector2(sin(k * PI / 5.0), -cos(k * PI / 5.0)) * (r if k % 2 == 0 else r * 0.45))
			draw_colored_polygon(l, Color("f0b030") if i < many else Color("c4c8cc"))

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pick     %s: that's what it is" % [Controls.key("move"), Controls.key("use")])
		draw_rect(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)), Color("4a5a62"))
		var r := Rect2(area.position + Vector2(36, 66), Vector2(440, 352)) # the tablet
		draw_rect(r.grow(8), Color("1c2024"))
		draw_rect(r, Color("f2f4f6"))
		draw_rect(Rect2(r.position, Vector2(440, 38)), Color("2f7a8a"))
		draw_string(Kit.bold, r.position + Vector2(14, 27), "PUDDING FALLS: WHAT PEOPLE THINK", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color.WHITE)
		if done:
			for i in had.size():
				stars(r.position + Vector2(28, 74 + i * 56), int(o.rows[i][0]), 11.0)
				block(Rect2(r.position + Vector2(160, 50 + i * 56), Vector2(268, 46)), had[i], 21, INK, Kit.bold)
		else:
			var q: Array = o.rows[on]
			stars(r.position + Vector2(38, 78), int(q[0]), 17.0)
			draw_rect(Rect2(r.position + Vector2(14, 110), Vector2(412, 40)), Color("d4d8dc"))
			block(Rect2(r.position + Vector2(24, 112), Vector2(392, 36)), "? ? ?", 26, Color("5a6268"), Kit.bold, true)
			block(Rect2(r.position + Vector2(20, 164), Vector2(400, 130)), q[1], 29, INK, Kit.hand)
			draw_string(Kit.bold, r.position + Vector2(20, 332), "Posted at 12:%02d" % (4 + on * 7), HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("5a6268"))
			block(Rect2(area.position + Vector2(500, 74), Vector2(344, 92)), "What's THAT a review of?", 30, Color("f4f0e0"), Kit.bold, true)
			for i in 3:
				paper(spot(i), PAPER, i == pick)
				block(spot(i).grow(-6), q[2][i], 25, INK, Kit.bold, true)
		speaks(436)


# ================================================================ one cracker, five stars
class Peck extends Turns.Desk:
	## He drops a crumb, and it gets pecked, and so does whatever's under it. bits: what gets typed for each five.
	## low: what he says for one star, two, three and four. miss: when it's gone off the edge.
	const FALL := 0.62
	var hand_ := 0.0
	var on := 0
	var crumb := -1.0 # how long it's been falling
	var from := 0.0
	var peck := -1.0
	var at_ := 0 # which key he went for
	var bird := 440.0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func wind() -> float: return [0.0, 88.0, -64.0][mini(on, 2)]

	func key_at(i: int) -> Rect2: return Rect2(area.position + Vector2(100 + i * 138, 300), Vector2(126, 92))

	func x() -> float: return 440.0 + sin(hand_) * 360.0

	func auto() -> void:
		if crumb >= 0.0 or peck >= 0.0: return
		drop()
		from = key_at(4).get_center().x - area.position.x - wind()

	func _input(e: InputEvent) -> void:
		if ended or done or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		drop()

	func drop() -> void:
		if crumb >= 0.0 or peck >= 0.0: return
		crumb = 0.0
		from = x()
		Sound.play("whoosh", -14.0, 1.4)

	func step(dt: float) -> void:
		super(dt)
		if done: return
		if crumb < 0.0 and peck < 0.0: hand_ += dt * (1.15 + on * 0.22)
		if crumb >= 0.0:
			crumb += dt
			if crumb >= FALL:
				crumb = -1.0
				peck = 0.0
				at_ = -1
				for i in 5: if absf(from + wind() - (key_at(i).get_center().x - area.position.x)) < 69.0: at_ = i
		elif peck >= 0.0:
			peck += dt
			bird = move_toward(bird, clampf(from + wind(), 40.0, 840.0), dt * 900.0)
			if peck > 0.75:
				peck = -1.0
				if at_ == 4:
					say(o.good[on])
					on += 1
					if on >= o.bits.size():
						done = true
						end(marks(), 4.5)
				elif at_ >= 0: say(o.low[at_], false)
				else: say(o.miss, false)

	func _draw() -> void:
		frame(o.title, "" if done else "%s: drop a crumb on the FIVE     %d of %d" % [Controls.key("use"), on, o.bits.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("6a8a94"))
		draw_rect(Rect2(r.position + Vector2(0, 210), Vector2(848, 166)), Color("8a6a48"))
		draw_rect(Rect2(area.position + Vector2(76, 280), Vector2(728, 136)), Color("1c2024"))
		for i in 5:
			var k := key_at(i)
			var hit := peck > 0.45 and at_ == i
			draw_rect(k, Color("f0b030") if hit else Color("f2f4f6"))
			block(k.grow(-6), str(i + 1), 50, INK, Kit.bold, true)
		var s := "MAN IN HAT. "
		for i in on: s += o.bits[i] + " "
		var q := Rect2(area.position + Vector2(180, 62), Vector2(520, 62))
		paper(q, Color("f2f4f6"))
		block(q.grow(-8), s, 24, INK, Kit.bold, true)
		if wind() != 0.0: # it's the breeze from the door
			for i in 3:
				var p := area.position + Vector2(fposmod(t * signf(wind()) * 160.0 + i * 290, 848) + 16, 176 + i * 22)
				draw_line(p, p + Vector2(46 * signf(wind()), 0), Color(1, 1, 1, 0.5), 3)
		var b := area.position + Vector2(bird, 262)
		var down := clampf(sin(clampf((peck - 0.3) / 0.45, 0.0, 1.0) * PI), 0.0, 1.0) if peck >= 0.3 else 0.0
		_bird(b, down)
		var h := area.position + Vector2(x(), 150)
		draw_line(h + Vector2(0, -14), h + Vector2(26, -40), Color("7a6a4c"), 18)
		draw_circle(h + Vector2(0, -8), 14, Color("e8c4a0"))
		if crumb < 0.0 and peck < 0.0: draw_rect(Rect2(h + Vector2(-8, 2), Vector2(16, 14)), Color("e8c070"))
		if crumb >= 0.0:
			var f := crumb / FALL
			draw_rect(Rect2(area.position + Vector2(from + wind() * f - 6, 160 + 180 * f * f), Vector2(12, 11)), Color("e8c070"))
		speaks(436)

	func _bird(p: Vector2, down: float) -> void:
		var step_ := sin(t * 9.0) * 4.0 if peck < 0.0 else 0.0
		for d: float in [-8.0, 8.0]: draw_line(p + Vector2(d, 0), p + Vector2(d + step_ * signf(d), 24), Color("e07a5a"), 4)
		draw_set_transform(p + Vector2(-4, -20), -0.15 + down * 0.5, Vector2(1.5, 1.0))
		draw_circle(Vector2.ZERO, 23, Color("8a94a4"))
		draw_set_transform(Vector2.ZERO)
		draw_colored_polygon(PackedVector2Array([p + Vector2(-30, -26), p + Vector2(-66, -14), p + Vector2(-30, -8)]), Color("6a7484"))
		var h := p + Vector2(30 + step_, -56).lerp(Vector2(26, 44), down)
		draw_line(p + Vector2(18, -26), h, Color("5a8a7a"), 17)
		draw_circle(h, 13, Color("6a7a90"))
		draw_circle(h + Vector2(4, -3), 4, Color("f0a040"))
		draw_circle(h + Vector2(4, -3), 2, INK)
		draw_colored_polygon(PackedVector2Array([h + Vector2(10, -2), h + Vector2(25, 5), h + Vector2(9, 7)]), Color("3a3a40"))

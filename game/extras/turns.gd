class_name Turns
extends RefCounted
## SPOILERS. Working it out, for a case that would only have been "walk up to it and press the button". Three small games made of
## what he's really found: cross out everybody it can't be, put what happened in the right order, and hold what somebody says up
## against what's in the file. They can't be lost, only done better or worse, and nothing's in a hurry.
##
## A stop has "mini": "turns:key", and the key's in SETS. What goes in each is written out over the class that plays it.

const SETS := {
	"elbow": {"kind": "sink", "title": "WHAT TENDERS?", "who": "Wanda", "ask": "She's going to say things. I've got three papers. One of them's got her NAME on it, more or less.",
		"papers": ["The Gulp 'n' Go sold every tender it had. Paid in quarters, and one pie.", "Four hundred bags. Empty. Not one crumb, and the sauce is still sealed.", "She patted a tender. She told it \"not yet\"."],
		"says": [["I haven't bought a tender since June, hon. I've gone right off them.", 0, "It's a very common pie, sugar. Lots of people have that pie."],
			["All right. We had a rush on. Folks came in and ate the lot.", 1, "...They were very tidy eaters."],
			["I'd never let you go without, Norbert. You know that.", -1, "There's a basket under the counter. It's had your name on it since Monday."],
			["And they're only tenders. There's nothing special about these ones.", 2, "You weren't meant to hear that. IT wasn't meant to hear that."]],
		"no": ["That's got nothing to do with it, hon. More coffee?", "You've put down the wrong paper, sugar. I'll wait.", "Read it back to yourself, hon. Slowly."]},
	"star": {"kind": "order", "title": "JULY, 1984", "ask": "Five clippings, and no times on them. What order did it happen in?",
		"cards": ["\"Just a small basket,\" she says. \"I'm not that hungry.\"", "The small basket's gone. The cook laughs. He's got forty more.", "The cook isn't laughing now. He's down to his last one.", "Out of tenders. She's looking at the fish.", "There's no fish. She tips two dollars, and asks if there's a mint."],
		"tight": {1: "He had forty. Then he had ONE. That's what they call a trend.", 2: "That's the last tender in the building. And she's still SITTING there."},
		"last": "And the next morning, there's a star on the sign."},
	"steps": {"kind": "order", "title": "STEPS FIVE TO NINE", "ask": "They've dropped the pages. What do you do first, if you're up to something?",
		"cards": ["Choose somebody who doesn't suspect a thing.", "Tell everyone except them.", "Get them to the door. Say whatever you have to.", "They're at the door. Lights off. Get down.", "Lights on. LEAP OUT. Then cut the cake."],
		"tight": {1: "Everybody knows but one. That's a CONSPIRACY. That's the actual definition.", 3: "You can't leap out with the lights off. Somebody'd lose an EYE."},
		"last": "It's got a last step. They all have CAKE."},
	"bingo": {"kind": "who", "title": "WHO ROBBED THE BINGO?", "ask": "The Sheriff's watching over my shoulder. He's breathing quite FAST.",
		"them": [["Sheriff Buckley", "Has a key. Size twelve boots. Very helpful."], ["Mrs. Hendershot", "Has a key. Size five slippers."], ["Gus", "Size twelve boots. He hasn't got a key. He hasn't got a DOOR."],
			["Wanda", "Has a key. Size twelve boots, for the freezer."], ["Kiran", "No key. Sneakers. He plays bingo online."], ["Dot", "Has a key. Size six. Hasn't left the counter since June."]],
		"facts": [["The door was locked, and nobody broke it. They had a KEY.", ["Gus", "Kiran"], "Four keys. That's a lot of keys, for a hall with nothing in it."],
			["The boot print in the glitter's a size TWELVE.", ["Mrs. Hendershot", "Dot"], "That leaves two people with very big feet and very kind faces."],
			["Reported on Monday. Stolen on Wednesday. Whoever TYPED this up knew before it happened.", ["Wanda"], "Wanda hasn't got a typewriter. I know somebody who has. I can HEAR it."]],
		"last": "The report's got one name on it. It's at the bottom. He SIGNED it."},
	"mom": {"kind": "sink", "title": "THE ONLY SUSPECT", "who": "Mom", "ask": "Three papers against one woman in an apron. She's going to SLIP.",
		"papers": ["Mrs. Hendershot's log. \"9:40 PM. Barb's light goes out.\"", "The comics are in order of how much I like them. She thinks they're all the same one.", "Bare footprints, from the bed to the washer. Size ten."],
		"says": [["I was asleep by ten, sweetie.", -1, "Ida writes it down, hon. I can always look it up, if I'm not sure."], ["I'd never touch your comics. I dusted one in 2003, and you didn't speak till supper.", -1, "It was meat loaf. You held out till the gravy."],
			["And I've got very small feet.", -1, "Size five, honey. You borrowed my slippers once. They went on your thumbs."]],
		"no": ["That doesn't say I did, hon. It says I DIDN'T. Read me the end again.", "Careful of the chart, sweetie. You're leaning on my nose.", "Take your time. I've got a pie in."]},
	"nine": {"kind": "sink", "title": "CLEVELAND'S ON THE LINE", "who": "Cleveland", "stamp": ["THAT'S TRUE", "EXPLAINED"], "true": "Say nothing. For once in my LIFE.",
		"ask": "I wrote these people four pages. Now I've got to talk them out of ME.",
		"papers": ["The flood report. \"Aisle nine. EIGHT FEET of water.\" Signed, Rhonda.", "My hearing test. \"HEARS THINGS.\" Mom had it framed.", "The rule book. \"Say WELCOME TO OODLEMART to every customer. Four hundred a day.\""],
		"says": [["Mr. Plunkett? You wrote to us. \"There is a gap, eight feet wide, and I have PACED it.\"", 0, "Eight feet of water. Eight feet of gap. ...That does add up. I like it when it adds up."],
			["Page two. \"I put my ear to the door, and I could hear BUBBLING.\"", 1, "\"Hears things.\" It's got a stamp on it. ...I'm sorry, Mr. Plunkett. I had no idea."],
			["Page three. \"The boy said they'd PRACTICED.\" What have they been practicing?", 2, "Four hundred a day. Well, you'd have to. I say it myself, in the car."],
			["So the last aisle's ten, and there are nine of them. Is that what you're telling me?", -1, "...You've gone very quiet. Then it's my list that's wrong. I'll take one off."]],
		"no": ["I don't see what that's got to do with it, sir. I'm writing down that you said it.", "That isn't what I asked. I've been on this call for ninety four seconds. I count them.", "Take your time, sir. It's Cleveland's dime."]},
	"gerald": {"kind": "who", "title": "WHO'S GERALD WATCHING?", "ask": "Everybody goes in. Even me. It has to be FAIR.",
		"them": [["Jogging Man", "Out by five every morning. Comes back. Goes out again."], ["Mrs. Hendershot", "Hardly goes out. Wouldn't wear a hat. It'd flatten her."], ["Regular Steve", "Stays in. Owns a hat. Asked me what a basement was."],
			["Norb", "Me. Innocent. I'm only in this to be fair."], ["Brad", "Never home. He films himself not being home."], ["Paperboy", "Every street in town, every morning. Twice, if it's windy."]],
		"facts": [["It's flown four times since March. He hardly ever goes OUT.", ["Jogging Man", "Brad", "Paperboy"], "Three down. All that fresh air. It's given them an ALIBI."],
			["When he does go out, he wears a HAT.", ["Mrs. Hendershot"], "A man of taste, then. I'm starting to like him."],
			["It follows him home, to a house with a BASEMENT.", ["Regular Steve"], "He's got a hat, a basement, and nowhere to be. He sounds like my kind of person."]],
		"no": {"Norb": "I can't cross out ME. I haven't been anywhere. That's my whole alibi."},
		"last": "That only leaves me. And I'm not a suspect. So it's somebody I haven't MET."},
}


static func play(which: String) -> Mini:
	var o: Dictionary = SETS.get(which, {})
	match o.get("kind", ""):
		"who": return Who.new(o)
		"order": return Order.new(o)
		"sink": return Sink.new(o)
	return Mini.new()


const PAPER := Color("efe8d2")
const INK := Color("2a2420")
const BLUE := Color("23407a")
const RED := Color("a83028")


## What all three have in common: somewhere to pin things, and what he says about it along the bottom.
class Desk extends Mini:
	var said := ""
	var good := true
	var slips := 0
	var faces := {} # held on to, or they're gone again before they're drawn
	var hush := 0.0 # nothing can be pressed while something's being shown

	func matters() -> int: return 1

	func rolls() -> Array: return ["left", "right", "up", "down"]

	func step(dt: float) -> void: hush = maxf(0.0, hush - dt)

	func say(s: String, right := true) -> void:
		said = s
		good = right
		if not right: slips += 1
		Sound.play("clue" if right else "bonk", -4.0)

	func marks() -> float: return clampf(1.0 - slips * float(o.get("each", 0.1)), 0.35, 1.0)

	## Which way he's pushed, if he has.
	func way(e: InputEvent) -> Vector2i:
		for q: Array in [["g_left", Vector2i.LEFT], ["g_right", Vector2i.RIGHT], ["g_up", Vector2i.UP], ["g_down", Vector2i.DOWN]]:
			if e.is_action_pressed(q[0]): return q[1]
		return Vector2i.ZERO

	func cork(r: Rect2) -> void:
		draw_rect(r, Color("7a5834"))
		for i in 70: draw_circle(r.position + Vector2(4 + fmod(i * 137.5, r.size.x - 8), 4 + fmod(i * 71.3, r.size.y - 8)), 2, Color(0, 0, 0, 0.12))

	func paper(r: Rect2, c := PAPER, on := false) -> void:
		draw_rect(Rect2(r.position + Vector2(4, 5), r.size), Color(0, 0, 0, 0.3))
		draw_rect(r, c)
		if on: draw_rect(r.grow(3), UI.GREEN, false, 4)

	func tack(at: Vector2) -> void:
		draw_circle(at, 7, Color("c83028"))
		draw_circle(at - Vector2(2, 2), 2.5, Color("ff9a8a"))

	## Words in a space, as big as they fit.
	func block(r: Rect2, s: String, px: int, c: Color, f: Font = null, mid := false) -> void:
		var ff := f if f else Kit.hand
		while px > 12 and ff.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, r.size.x, px).y > r.size.y: px -= 1
		var tall := ff.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, r.size.x, px).y
		var y := r.position.y + ff.get_ascent(px) + (maxf(0.0, r.size.y - tall) / 2.0 if mid else 0.0)
		draw_multiline_string(ff, Vector2(r.position.x, y), s, HORIZONTAL_ALIGNMENT_CENTER if mid else HORIZONTAL_ALIGNMENT_LEFT, r.size.x, px, -1, c)

	func speaks(y: float) -> void:
		if said != "": block(Rect2(area.position + Vector2(40, y), Vector2(800, 56)), said, 23, UI.GREEN if good else UI.AMBER, Kit.hand, true)

	func face(who: String, r: Rect2, dim := Color.WHITE) -> void:
		draw_rect(r, Color("3a4a4c"))
		if not faces.has(who): faces[who] = Art.pic("face-" + Art.FACES[who]) if Art.FACES.has(who) else null
		if faces[who] != null: draw_texture_rect(faces[who], r, false, dim)


# ================================================================ cross them out
class Who extends Desk:
	## them: [[name, what he knows about them], ...]: up to six, and they've all been painted.
	## facts: [[what he knows about whoever did it, [who that rules out], what he says when they're gone], ...]
	## no: {name: what he says if he crosses them out and it could still be them}. Otherwise one of NOPE.
	## last: what he says to whoever's left.
	const NOPE := ["No. That one could still be them. I'm not a BULLY.", "I crossed them out, and it felt wrong. I've uncrossed them.", "It fits them. I read it again. It still FITS them."]
	var pick := 0
	var n := 0 # which fact
	var out: Array = [] # crossed out
	var fresh := {} # when each was
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func left_() -> Array: return (o.facts[n][1] as Array).filter(func(w: String) -> bool: return w not in out)

	func spot(i: int) -> Rect2:
		var wide := 274.0
		var many: int = o.them.size()
		var row := i / 3
		var of := mini(3, many - row * 3)
		return Rect2(area.position + Vector2(440 - of * (wide + 10) / 2.0 + (i % 3) * (wide + 10) + 5, 132 + row * 146), Vector2(wide, 134))

	func auto() -> void:
		for i in o.them.size():
			if o.them[i][0] in left_():
				pick = i
				cross()
				return

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		var many: int = o.them.size()
		if w.x != 0: pick = posmod(pick + w.x, many)
		elif w.y != 0: pick = clampi(pick + w.y * 3, 0, many - 1) if pick / 3 + w.y in [0, (many - 1) / 3] else pick
		elif e is InputEventMouseMotion:
			for i in many: if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			if hush <= 0.0: cross()

	func cross() -> void:
		var w: String = o.them[pick][0]
		if w in out: return
		if w not in left_():
			say(o.get("no", {}).get(w, NOPE[slips % NOPE.size()]), false)
			return
		out.append(w)
		fresh[w] = t
		Sound.play("tick")
		poof(spot(pick).get_center(), "", UI.AMBER, 6)
		if not left_().is_empty():
			said = ""
			return
		say(o.facts[n][2])
		hush = 0.5
		if n + 1 < o.facts.size(): n += 1
		else:
			done = true
			for i in o.them.size(): if o.them[i][0] not in out: pick = i
			Sound.play("win")
			end(marks(), 2.8)

	func _draw() -> void:
		frame(o.title, "%s: pick     %s: cross them out" % [Controls.key("move"), Controls.key("use")])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		var top := Rect2(area.position + Vector2(60, 64), Vector2(760, 52))
		paper(top, Color("f4ecc0"))
		block(top.grow_individual(-14, -2, -14, -2), o.get("last", "") if done else o.facts[n][0], 25, RED if done else BLUE, Kit.hand, true)
		for i in o.facts.size(): draw_circle(area.position + Vector2(838, 74 + i * 18), 6, UI.GREEN if done or i < n else UI.AMBER if i == n else Color(0, 0, 0, 0.4))
		for i in o.them.size():
			var r := spot(i)
			var w: String = o.them[i][0]
			var gone := w in out
			paper(r, PAPER.darkened(0.45 if gone else 0.0), i == pick and not done)
			face(w, Rect2(r.position + Vector2(8, 8), Vector2(90, 90)), Color(0.45, 0.45, 0.45) if gone else Color.WHITE)
			block(Rect2(r.position + Vector2(8, 101), Vector2(258, 28)), w, 20, INK, Kit.bold)
			block(Rect2(r.position + Vector2(106, 8), Vector2(160, 92)), o.them[i][1], 20, INK if gone else BLUE)
			if gone:
				var k := clampf((t - float(fresh[w])) * 6.0, 0.0, 2.0)
				var a := r.position + Vector2(12, 12)
				var b := r.position + Vector2(94, 94)
				draw_line(a, a.lerp(b, minf(k, 1.0)), Color("d8301e"), 7.0)
				if k > 1.0: draw_line(Vector2(b.x, a.y), Vector2(b.x, a.y).lerp(Vector2(a.x, b.y), k - 1.0), Color("d8301e"), 7.0)
			elif done:
				draw_arc(r.position + Vector2(53, 53), 58.0, -1.4, -1.4 + TAU * 1.05 * clampf((t - float(fresh[out[-1]]) - 0.4) * 1.8, 0.0, 1.0), 40, Color("d8301e"), 6.0)
		speaks(436)


# ================================================================ in the right order
class Order extends Desk:
	## cards: what happened, first to last, up to five. Each has something in it that says where it goes.
	## ask: what he's trying to work out. last: what he says when it's right. no: [what he says when one's put somewhere, and it isn't yet]
	## tight: {which card comes first of two: what he says when those two are next to each other}, if it's worth saying.
	var pick := 0
	var held := false
	var row: Array = [] # which card's in each place
	var lit := {} # pairs he's been told about
	var done := -1.0
	var slide := {} # where each one is drawn, on its way to where it goes
	const NOPE := ["Closer. The string's gone a bit less SAGGY.", "That's an order. It isn't THE order.", "Time only goes one way. I've checked with a CLOCK."]

	func matters() -> int: return 1

	func begin() -> void:
		var many: int = o.cards.size()
		row = range(many)
		var tries := 0
		while tries < 40 and (range(many - 1).any(func(i: int) -> bool: return row[i + 1] == row[i] + 1) or tries == 0): # none of it's right to begin with
			row.shuffle()
			tries += 1
		if tries >= 40: row.reverse()

	func rolls() -> Array: return []

	func spot(i: int) -> Rect2:
		var many := row.size()
		var wide := minf(210.0, 832.0 / many - 10.0)
		return Rect2(area.position + Vector2(440 - many * (wide + 10) / 2.0 + i * (wide + 10) + 5, 146 + sin(i * 2.3) * 9.0 + 16.0 * sin(PI * (i + 0.5) / many)), Vector2(wide, 190))

	func auto() -> void:
		row.sort()
		check()

	func _input(e: InputEvent) -> void:
		if ended or done >= 0.0: return
		var w := way(e)
		var many := row.size()
		if w.x != 0:
			var to := clampi(pick + w.x, 0, many - 1)
			if held and to != pick:
				var c: int = row[pick]
				row[pick] = row[to]
				row[to] = c
				Sound.play("tick")
			pick = to
		elif e is InputEventMouseMotion:
			for i in many:
				if i != pick and spot(i).has_point(mouse_at(e)):
					if held:
						var c: int = row.pop_at(pick)
						row.insert(i, c)
					pick = i
		elif e.is_action_pressed("g_use") or e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT and e.pressed != held:
			get_viewport().set_input_as_handled()
			if hush > 0.0: return
			held = not held
			Sound.play("item" if held else "tick", -6.0)
			if not held: check()

	func check() -> void:
		var many := row.size()
		var news := ""
		var some := false
		for i in many - 1:
			if row[i + 1] != row[i] + 1 or lit.has(row[i]): continue
			lit[row[i]] = true
			some = true
			news = o.get("tight", {}).get(row[i], news)
		if range(many).all(func(i: int) -> bool: return row[i] == i):
			done = 0.0
			held = false
			say(o.get("last", "That's it. That's how it WENT."))
			Sound.play("win")
			end(marks(), 3.0)
		elif some: say(news if news != "" else "Those two go together. I can feel it in the STRING.")
		else:
			var l: Array = o.get("no", NOPE)
			said = l[slips % l.size()]
			good = false
			slips += 1

	func marks() -> float: return clampf(1.0 - maxi(0, slips - 2) * 0.08, 0.4, 1.0)

	func step(dt: float) -> void:
		super(dt)
		if done >= 0.0: done += dt
		for i in row.size():
			var to := spot(i).position + (Vector2(0, -16) if held and i == pick else Vector2.ZERO)
			slide[row[i]] = to if not slide.has(row[i]) else (slide[row[i]] as Vector2).lerp(to, 1.0 - exp(-dt * 16.0))

	func _draw() -> void:
		frame(o.title, "%s: move along     %s: %s" % [Controls.key("move"), Controls.key("use"), "pin it here" if held else "take it off the string"])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		block(Rect2(area.position + Vector2(40, 62), Vector2(800, 40)), o.get("ask", ""), 25, PAPER, Kit.hand, true)
		var many := row.size()
		if slide.size() < many: return
		var wide := spot(0).size.x
		for i in many - 1: # the string, which goes tight where it's right
			var a: Vector2 = slide[row[i]] + Vector2(wide / 2, 0)
			var b: Vector2 = slide[row[i + 1]] + Vector2(wide / 2, 0)
			var tight: bool = row[i + 1] == row[i] + 1 and (lit.has(row[i]) and not held or done >= 0.0)
			var pts := PackedVector2Array()
			for k in 13: pts.append(a.lerp(b, k / 12.0) + Vector2(0, 0.0 if tight else 30.0 * sin(PI * k / 12.0)))
			draw_polyline(pts, Color("ff5a48") if tight else Color("8a2a20"), 5.0 if tight else 3.0)
		for i in many: if not (held and i == pick): _card(i)
		_card(pick)
		text(area.position + Vector2(36, 418), "FIRST", 19, Color(PAPER, 0.75), Kit.bold)
		text(area.position + Vector2(800, 418), "LAST", 19, Color(PAPER, 0.75), Kit.bold)
		speaks(436)

	func _card(i: int) -> void:
		var c: int = row[i]
		var r := Rect2(slide[c], spot(0).size)
		if held and i == pick: draw_rect(Rect2(r.position + Vector2(10, 22), r.size), Color(0, 0, 0, 0.35))
		paper(r, [PAPER, Color("dbe6ea"), Color("f4ecc0"), Color("ecd8d0"), Color("dce8cc")][c % 5 * 2 % 5], i == pick and done < 0.0)
		block(r.grow_individual(-10, -20, -10, -8), o.cards[c], 21, BLUE)
		tack(r.position + Vector2(r.size.x / 2, 4))


# ================================================================ that isn't so
class Sink extends Desk:
	## who: who's talking. papers: what's in the file, up to three, a line each.
	## says: [[what they say, which paper shows it isn't so, or -1 if it's true, what they say to that], ...]
	## no: [what they say to the wrong paper]
	const TRUE := "That one's TRUE. Let them have it."
	var pick := 0
	var n := 0
	var back := "" # what they said to it
	var clock := 0.0
	var hit := -9.0
	var shown := 0.0 # letters of what they're saying
	var fine := false # the last one was true

	func begin() -> void: said = o.get("ask", "")

	func many() -> int: return o.papers.size() + 1

	## Whoever it is, they've only rung up.
	func _phone(r: Rect2) -> void:
		draw_rect(r, Color("3a4a4c"))
		var c := r.get_center() + Vector2(0, 26)
		var hop := absf(sin(t * 22.0)) * 5.0 * float(back == "" and shown < 60.0)
		draw_colored_polygon(PackedVector2Array([c + Vector2(-46, -34), c + Vector2(46, -34), c + Vector2(74, 48), c + Vector2(-74, 48)]), Color("a83028"))
		draw_circle(c + Vector2(0, 8), 28, PAPER)
		for i in 10: draw_circle(c + Vector2(0, 8) + Vector2.from_angle(i * TAU / 11.0 - 0.6) * 20, 4, INK)
		draw_circle(c + Vector2(0, 8), 9, Color("a83028"))
		draw_rect(Rect2(c + Vector2(-70, -62 - hop), Vector2(140, 20)), Color("8a2620"))
		for x: float in [-1.0, 1.0]: draw_rect(Rect2(c + Vector2(x * 62 - 20, -58 - hop), Vector2(40, 30)), Color("8a2620"))

	func which() -> int: return pick if pick < o.papers.size() else -1

	func auto() -> void:
		if back != "" or clock > 0.0: clock = 0.0
		else:
			pick = int(o.says[n][1]) if int(o.says[n][1]) >= 0 else o.papers.size()
			show_()

	func spot(i: int) -> Rect2:
		var wide := 832.0 / many() - 10.0
		return Rect2(area.position + Vector2(24 + i * (wide + 10), 316), Vector2(wide, 112))

	func _input(e: InputEvent) -> void:
		if ended: return
		var w := way(e)
		if w.x != 0: pick = posmod(pick + w.x, many())
		elif e is InputEventMouseMotion:
			for i in many(): if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if back != "":
				if clock < 1.2 or hush > 0.0: return
				clock = 0.0
				return
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			if shown < (o.says[n][0] as String).length(): shown = 999.0
			elif hush <= 0.0: show_()

	func show_() -> void:
		var q: Array = o.says[n]
		if which() != int(q[1]):
			var l: Array = o.get("no", ["That's got nothing to do with it."])
			say("\"%s\"" % l[slips % l.size()], false)
			hush = 0.3
			return
		fine = int(q[1]) < 0
		back = q[2]
		hit = t
		clock = 9.0
		hush = 0.9
		said = ""
		Sound.play("item" if fine else "slam")
		if not fine: poof(area.position + Vector2(520, 170), "", UI.AMBER, 16, "star")

	func step(dt: float) -> void:
		super(dt)
		shown += dt * 46.0
		if back == "": return
		clock -= dt * (6.0 if robot else 1.0)
		if clock > 0.0: return
		if n + 1 >= o.says.size():
			if not ended:
				Sound.play("win")
				end(marks(), 0.4)
			return
		n += 1
		back = ""
		clock = 0.0
		shown = 0.0
		pick = 0

	func _draw() -> void:
		frame(o.title, "%s: pick a paper     %s: %s" % [Controls.key("move"), Controls.key("use"), "go on" if back != "" else "put it on the table"])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("2e2620"))
		draw_rect(Rect2(r.position + Vector2(0, 240), Vector2(848, 136)), Color("5a4028"))
		var since := t - hit
		var shake := sin(t * 60.0) * 8.0 * clampf(0.5 - since, 0.0, 0.5) if back != "" and not fine else 0.0
		var f := Rect2(area.position + Vector2(32 + shake, 72), Vector2(212, 212))
		if Art.FACES.has(o.who): face(o.who, f)
		else: _phone(f)
		draw_rect(f, UI.LINE, false, 2)
		var b := Rect2(area.position + Vector2(268, 72), Vector2(580, 150))
		draw_rect(b, PAPER)
		draw_colored_polygon(PackedVector2Array([b.position + Vector2(1, 60), b.position + Vector2(-18, 78), b.position + Vector2(1, 92)]), PAPER)
		block(Rect2(b.position + Vector2(18, 8), Vector2(420, 26)), (o.who as String).to_upper(), 19, RED, Kit.bold)
		var words: String = back if back != "" and since > 0.8 else o.says[n][0]
		if back == "" or since > 0.8: block(Rect2(b.position + Vector2(18, 38), Vector2(544, 104)), words.left(int(shown)) if back == "" else words, 27, INK, Kit.ui)
		for i in o.says.size(): draw_circle(area.position + Vector2(282 + i * 26, 244), 8, UI.GREEN if i < n or i == n and back != "" else UI.AMBER if i == n else Color(1, 1, 1, 0.16))
		if back != "" and since < 0.8:
			var k := clampf(since / 0.14, 0.0, 1.0)
			draw_set_transform(b.get_center(), -0.09, Vector2.ONE * lerpf(2.0, 1.0, k))
			var s: String = o.get("stamp", ["FAIR ENOUGH", "THAT ISN'T SO"])[0 if fine else 1]
			var c := Color("2f6a38") if fine else RED
			draw_rect(Rect2(-190, -36, 380, 68), Color(PAPER, 0.9))
			draw_rect(Rect2(-190, -36, 380, 68), c, false, 5)
			middle(Vector2(0, 14), s, 38, c, Kit.bold)
			draw_set_transform(Vector2.ZERO)
		for i in many():
			var p := spot(i)
			var on := i == pick and back == ""
			if on: p.position.y -= 8
			if back != "" and i == pick: p.position.y -= 22.0 * clampf(since * 6.0, 0.0, 1.0)
			var last: bool = i == o.papers.size()
			paper(p, Color("dce8cc") if last else PAPER, on)
			block(p.grow_individual(-10, -10, -10, -6), o.get("true", TRUE) if last else o.papers[i], 20, Color("2f6a38") if last else BLUE, Kit.hand, last)
		speaks(436)

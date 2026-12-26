class_name QuizGames
## The rounds at quiz night (quiznight.gd). Every one's out of ten, and they all work the same way: a card, a clock, an answer, and what was right.
## The questions are in quiznight_facts.gd. `o`: q (the cards), n (which round it is), mate (who's sitting with him), at (what he's got so far).

const PAPER := Color("f4ecd8")
const INK := Color("2a2a3a")
const BLUE := Color("24305a")
const GOLD := Color("ffd86a")
const RED := Color("ff6a5a")
## The rounds: what they're called, how many cards, how long he's got for each, and what to do.
const KINDS := {
	"norb": ["True, Or Norb?", 10, 9.0, "%s: TRUE on the left, Norb on the right."],
	"near": ["Nearest Wins", 5, 22.0, "%s to slide it, %s when it's close."],
	"order": ["Put Them In Order", 3, 34.0, "%s to move along, %s picks one up, and puts it down."],
	"odd": ["Odd One Out", 5, 14.0, "%s to choose, %s for the one that doesn't belong."],
	"know": ["General Knowledge", 5, 14.0, "%s to choose, %s to answer."],
	"town": ["The Local Round", 5, 14.0, "%s to choose, %s to answer. It's all from YOUR files."],
	"look": ["The Picture Round", 5, 17.0, "%s to choose, %s to answer. It's two points if you're quick."],
	"last": ["The Last Question", 1, 22.0, "%s to choose, %s to answer."]}


static func play(kind: String, opts: Dictionary) -> Mini:
	opts["kind"] = kind
	return {"norb": TrueNorb, "near": Near, "order": Sorted}.get(kind, Four).new(opts)


## How long he gets, on this level.
static func secs(kind: String) -> float: return KINDS[kind][2] * Settings.by(1.6, 1.0)


# ================================================================ what they've all got

class Round extends Mini:
	var i := 0
	var pts := 0
	var clock := 0.0
	var full := 1.0
	var told := false # the answer's up
	var after := 0.0
	var got := 0 # what he got for this one
	var says := ""
	var tip := "" # what the other chair thinks
	var asked := false

	func begin() -> void: _deal()
	func q() -> Array: return o.q[i]
	func n() -> int: return o.q.size()
	func auto() -> void: end(1.0)
	func deal() -> void: pass
	func hint() -> String: return "" # what somebody who knows would say
	func guess() -> String: return hint() # and what somebody who doesn't would
	func about() -> String: return ""
	func lock_in() -> void: pass # there's an answer, or the clock's run out
	func move(_d: Vector2i) -> void: pass
	func point(_at: Vector2) -> void: pass
	func press() -> void: lock_in()
	func touch(_at: Vector2) -> void: press()

	func _deal() -> void:
		full = QuizGames.secs(o.kind)
		clock = full
		told = false
		tip = ""
		says = ""
		deal()

	func step(dt: float) -> void:
		if ended: return
		if told:
			after -= dt
			if after <= 0.0: _next()
			return
		var was := clock
		clock -= dt
		if clock < 4.0 and int(was) != int(clock): Sound.play("tick", -4.0)
		if clock <= 0.0:
			clock = 0.0
			lock_in()

	func _next() -> void:
		i += 1
		if i < n(): _deal()
		else:
			i -= 1
			Sound.play("win" if pts >= 6 else "ding")
			end(pts / 10.0, 0.2)

	var went: Array[bool] = [] # which ones got him something

	func mark(p: int, words: String, wait := 2.2) -> void:
		told = true
		got = p
		went.append(p > 0)
		pts += p
		says = words
		after = wait
		Sound.play("good" if p > 0 else "bad", -3.0)

	## Once a round, he can ask the other chair. They know their own subjects, and have a go at the rest.
	func ask() -> void:
		if asked or told or not o.has("mate"): return
		asked = true
		var m: Array = QuizNight.MATES[o.mate]
		var sure: bool = about() in m[1]
		var w := hint() if sure or randf() < Settings.by(0.7, 0.5) else guess()
		var line: String = m[3 if sure else 4]
		if o.mate == "Regular Steve": w = w.to_upper()
		elif not line.begins_with("%s"): # it's in the middle of a sentence
			for a: String in ["The ", "A ", "An ", "About "]: if w.begins_with(a): w = a.to_lower() + w.substr(a.length())
		tip = line % w
		Sound.play("pop")

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3 or (e is InputEventKey and e.echo and told): return
		if told:
			if pressed(e) and after < 1.5:
				after = 0.0
				get_viewport().set_input_as_handled()
			return
		if e is InputEventMouseMotion:
			point(mouse_at(e) - area.position)
			return
		if e.is_action_pressed("g_run"): ask()
		elif e.is_action_pressed("g_left"): move(Vector2i.LEFT)
		elif e.is_action_pressed("g_right"): move(Vector2i.RIGHT)
		elif e.is_action_pressed("g_up"): move(Vector2i.UP)
		elif e.is_action_pressed("g_down"): move(Vector2i.DOWN)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			if Rect2(24, 412, 160, 60).has_point(mouse_at(e) - area.position): ask()
			else: touch(mouse_at(e) - area.position)
		elif e.is_action_pressed("g_use"): press()
		else: return
		get_viewport().set_input_as_handled()

	func page() -> void:
		var k: Array = QuizGames.KINDS[o.kind]
		frame(k[0].to_upper(), "" if told else k[3] % ([Controls.key("move"), Controls.key("use")] if k[3].count("%s") == 2 else [Controls.key("move")]))
		var a := area.position
		draw_rect(Rect2(a + Vector2(2, 58), Vector2(876, 420)), QuizGames.BLUE)
		for x in 9: draw_circle(a + Vector2(40 + x * 100, 66), 5, QuizGames.GOLD if (x + int(t * 3.0)) % 3 == 0 else Color("7a6a3a"))
		draw_string(Kit.title, a + Vector2(560, 44), "%d point%s" % [pts, "" if pts == 1 else "s"] if o.kind != "last" else "for %d" % int(o.get("bet", 0)), HORIZONTAL_ALIGNMENT_RIGHT, 296, 32, UI.AMBER)
		if n() > 1: for j in n(): draw_circle(a + Vector2(440 + (j - (n() - 1) / 2.0) * 20, 34), 6, UI.AMBER if j == i else Color("3a4048") if j > i else UI.GREEN if went[j] else Color("ff6a5a"))
		var c := UI.GREEN if clock > full * 0.4 else UI.AMBER if clock > 4.0 else QuizGames.RED
		bar(a + Vector2(200, 454), 480, clock / full, c)
		if o.has("mate"): _chair()

	func card(words: String, h := 104.0, px := 28) -> void:
		var r := Rect2(area.position + Vector2(90, 80), Vector2(700, h))
		draw_rect(Rect2(r.position + Vector2(6, 7), r.size), Color(0, 0, 0, 0.35)); draw_rect(r, QuizGames.PAPER)
		var f := Kit.bold
		var sz := f.get_multiline_string_size(words, HORIZONTAL_ALIGNMENT_CENTER, 660, px)
		draw_multiline_string(f, r.position + Vector2(20, h / 2 - sz.y / 2 + f.get_ascent(px)), words, HORIZONTAL_ALIGNMENT_CENTER, 660, px, 3, QuizGames.INK)

	func verdict(y := 436.0) -> void:
		if told: middle(area.position + Vector2(440, y), says, 23, UI.GREEN if got > 0 else UI.AMBER, Kit.hand)

	func _chair() -> void: # whoever's next to him, and what they said
		var a := area.position
		var look: Dictionary = Cast.look(o.mate)
		var skin := Color(look.get("skin", "e0b090"))
		var top := Color(look.get("top", look.get("dress", "5a5a6a")))
		draw_circle(a + Vector2(54, 470), 24, top); draw_rect(Rect2(a + Vector2(30, 470), Vector2(48, 8)), top)
		draw_circle(a + Vector2(54, 436), 17, Color(look.get("hair", "4a3a30"))); draw_circle(a + Vector2(54, 440), 14, skin)
		draw_circle(a + Vector2(49, 438), 2, QuizGames.INK); draw_circle(a + Vector2(59, 438), 2, QuizGames.INK)
		if not asked: text(a + Vector2(86, 458), "%s to ask" % Controls.key("run"), 19, UI.TEXT)
		if tip != "" and not told:
			var f := Kit.ui
			var w := f.get_string_size(tip, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x + 26
			draw_rect(Rect2(a + Vector2(84, 408), Vector2(w, 32)), Color.WHITE)
			draw_colored_polygon(PackedVector2Array([a + Vector2(86, 424), a + Vector2(74, 434), a + Vector2(86, 436)]), Color.WHITE)
			text(a + Vector2(97, 431), tip, 20, QuizGames.INK)


# ================================================================ True, Or Norb?

class TrueNorb extends Round:
	var pick := -1
	var lean := 0.0

	func deal() -> void: pick = -1; lean = 0.0
	func hint() -> String: return "TRUE" if q()[1] else "NORB"
	func guess() -> String: return ["TRUE", "NORB"].pick_random()
	func about() -> String: return "norb"

	func move(d: Vector2i) -> void:
		if d.x == 0: return
		pick = 0 if d.x < 0 else 1
		lock_in()

	func press() -> void: pass
	func touch(at: Vector2) -> void:
		if at.y > 200 and at.y < 400: move(Vector2i.LEFT if at.x < 440 else Vector2i.RIGHT)

	func lock_in() -> void:
		var good: bool = pick >= 0 and (pick == 0) == q()[1]
		var words: String
		if pick < 0: words = "Too slow. It's %s." % ["true" if q()[1] else "one of MINE"]
		elif good: words = ["Told you.", "Obviously.", "I KNEW that.", "Next.", "I'm on fire."][i % 5] if q()[1] else ["I DID say that.", "How do they know I SAID that?", "That's mine. That's word for word.", "I said that on a Tuesday.", "That's from the pamphlet.", "I should've known I'd come up."][i % 6]
		else: words = ["It's true? Since WHEN?", "It's true. I've been telling people it isn't for TWENTY YEARS.", "Well, they've changed it.", "True. TRUE? I'll have to call some people.", "Huh. Good for it."][i % 5] if q()[1] else ["It SHOULD be true.", "That's not a no. That's a \"Norb\".", "They're wrong. The CARD'S wrong.", "It's false now. It was true when I said it.", "I'd have bet the hat. I'm glad I didn't bet the hat."][i % 5]
		mark(1 if good else 0, words, 1.7)

	func step(dt: float) -> void:
		super(dt)
		lean = lerpf(lean, 0.0 if pick < 0 else -1.0 if pick == 0 else 1.0, 1.0 - exp(-dt * 12.0))

	func _draw() -> void:
		page()
		card(q()[0], 120, 30)
		var a := area.position
		for j in 2:
			var r := Rect2(a + Vector2(130 + j * 330, 232), Vector2(290, 150))
			var on := pick == j
			var right: bool = told and (j == 0) == q()[1]
			draw_rect(r.grow(6 if on else 0), Color("2a7a4a") if j == 0 else Color("6a4a9a"))
			draw_rect(r.grow(6 if on else 0), QuizGames.GOLD if right else Color(1, 1, 1, 0.25), false, 6 if right else 2)
			middle(r.position + Vector2(145, 66), ["TRUE", "NORB"][j], 46, Color.WHITE, Kit.title)
			middle(r.position + Vector2(145, 112), ["It's a FACT", "He just says that"][j], 21, Color(1, 1, 1, 0.8), Kit.hand)
		verdict(424)


# ================================================================ Nearest Wins

class Near extends Round:
	var at_ := 0.0
	var held := 0.0
	var way := 0

	func deal() -> void: at_ = snappedf((q()[2] + q()[3]) / 2.0, q()[4])
	func about() -> String: return "numbers"
	func hint() -> String: return "About %d" % int(snappedf(q()[1] + (q()[3] - q()[2]) * randf_range(-0.03, 0.03), q()[4]))
	func guess() -> String: return "About %d" % int(snappedf(randf_range(q()[2], q()[3]), q()[4]))
	func move(d: Vector2i) -> void:
		if d.x == 0: return
		at_ = clampf(at_ + d.x * q()[4], q()[2], q()[3])
		Sound.play("tick", -14.0)

	func _x(at: Vector2) -> void: at_ = clampf(snappedf(remap(at.x, 110, 770, q()[2], q()[3]), q()[4]), q()[2], q()[3])
	func point(at: Vector2) -> void: if Rect2(80, 270, 720, 110).has_point(at): _x(at)
	func touch(at: Vector2) -> void:
		if Rect2(80, 270, 720, 110).has_point(at):
			_x(at)
			lock_in()

	func step(dt: float) -> void:
		super(dt)
		if told or ended or t < 0.4: return
		var x := Input.get_axis("g_left", "g_right")
		held = held + dt if absf(x) > 0.4 else 0.0
		if held > 0.35: # it gets going if he holds it
			at_ = clampf(at_ + signf(x) * (q()[3] - q()[2]) * dt * minf(0.12 + (held - 0.35) * 0.3, 0.5), q()[2], q()[3])

	func lock_in() -> void:
		at_ = snappedf(at_, q()[4])
		var off := absf(at_ - q()[1]) / float(q()[3] - q()[2])
		var p := 2 if off <= maxf(0.02, q()[4] * 1.01 / (q()[3] - q()[2])) else 1 if off <= Settings.by(0.16, 0.11) else 0
		var ans := "%d." % q()[1]
		mark(p, ans + " " + [["Nowhere near. It's a trick.", "That's what they TELL you.", "I was rounding."], ["Close. Close is a point.", "I'll take it.", "I was in the right room."], ["ON THE NOSE.", "I'm a machine.", "I didn't even look."]][p][i % 3], 2.6)

	func _draw() -> void:
		page()
		card(q()[0])
		var a := area.position
		var l := a + Vector2(110, 330)
		draw_line(l, l + Vector2(660, 0), Color("8a94c0"), 6)
		for j in 11: draw_line(l + Vector2(j * 66, -10), l + Vector2(j * 66, 10), Color("8a94c0"), 3)
		middle(l + Vector2(0, 40), str(q()[2]), 21, UI.TEXT); middle(l + Vector2(660, 40), str(q()[3]), 21, UI.TEXT)
		var x := remap(at_, q()[2], q()[3], 0, 660)
		if told:
			var r := remap(q()[1], q()[2], q()[3], 0, 660)
			draw_line(l + Vector2(r, -34), l + Vector2(r, 22), UI.GREEN, 7)
			draw_line(l + Vector2(x, 0), l + Vector2(r, 0), QuizGames.RED if got == 0 else UI.GREEN, 6)
		draw_circle(l + Vector2(x, 0), 17, QuizGames.GOLD); draw_circle(l + Vector2(x, 0), 9, QuizGames.INK)
		middle(l + Vector2(clampf(x, 30, 630), -50), str(int(snappedf(at_, q()[4]))), 50, Color.WHITE, Kit.title)
		verdict(424)


# ================================================================ Put Them In Order

class Sorted extends Round:
	var l: Array = []
	var at_ := 0
	var up := false

	func deal() -> void:
		l = q()[1].duplicate()
		while right() > 1: l.shuffle()
		at_ = 0
		up = false

	func right() -> int: return range(4).filter(func(j: int) -> bool: return l[j] == q()[1][j]).size()
	func about() -> String: return "order"
	func hint() -> String: return "%s goes at the start" % q()[1][0] if l[0] != q()[1][0] else "%s goes at the end" % q()[1][3]
	func guess() -> String: return "%s goes at the start" % q()[1].pick_random()

	## The fifth one along is "done".
	func move(d: Vector2i) -> void:
		var to := clampi(at_ + d.x, 0, 3 if up else 4)
		if d.y != 0 and not up: to = 4 if d.y > 0 else 0
		if to == at_: return
		if up: _swap(at_, to)
		at_ = to
		Sound.play("tick", -10.0)

	func _swap(x: int, y: int) -> void:
		var w: String = l[x]
		l[x] = l[y]
		l[y] = w

	func press() -> void:
		if at_ == 4: lock_in()
		else:
			up = not up
			Sound.play("pick" if up else "thud", -8.0)

	func slot(j: int) -> Rect2: return Rect2(48 + j * 198, 196, 190, 130) if j < 4 else Rect2(340, 352, 200, 46)
	func point(at: Vector2) -> void:
		for j in 5: if slot(j).has_point(at) and not (up and j == 4) and j != at_:
			if up: _swap(at_, j)
			at_ = j
	func touch(at: Vector2) -> void: if slot(at_).has_point(at): press()

	func lock_in() -> void:
		var k := right()
		var p := (4 if i == 0 else 3) if k == 4 else 1 if k == 2 else 0
		mark(p, ["%s first. I KNEW that. I knew it a second ago.", "Two out of four. That's half. %s first.", "In a row. Like ducks."][0 if k < 2 else 1 if k < 4 else 2].replace("%s", q()[1][0]), 3.4)

	func _draw() -> void:
		page()
		card(q()[0], 74, 30)
		var a := area.position
		for j in 4:
			var r := slot(j)
			r.position += a
			var on := at_ == j and not told
			if on and up: r.position.y -= 14
			var good: bool = l[j] == q()[1][j]
			draw_rect(Rect2(r.position + Vector2(5, 6), r.size), Color(0, 0, 0, 0.35))
			draw_rect(r, QuizGames.PAPER if not told else Color("bfe8c0") if good else Color("f0b8a8"))
			draw_rect(r, QuizGames.GOLD if on else Color("8a94c0"), false, 6 if on else 2)
			text(r.position + Vector2(10, 26), str(j + 1), 20, Color("5a5040"), Kit.bold)
			draw_multiline_string(Kit.bold, r.position + Vector2(8, 64), l[j], HORIZONTAL_ALIGNMENT_CENTER, 174, 22, 3, QuizGames.INK)
			if told and not good: middle(r.position + Vector2(95, 120), "goes %s" % ["1st", "2nd", "3rd", "4th"][q()[1].find(l[j])], 18, Color("a83a2a"), Kit.bold)
		if not told:
			var d := slot(4)
			d.position += a
			draw_rect(d, Color("2a7a4a")); draw_rect(d, QuizGames.GOLD if at_ == 4 else Color(1, 1, 1, 0.25), false, 5 if at_ == 4 else 2)
			middle(d.position + Vector2(100, 32), "THAT'S IT", 24, Color.WHITE, Kit.bold)
		verdict(384)


# ================================================================ and the ones with answers to choose from

class Four extends Round:
	## know, last, town: [topic, question, right, wrong ...]. odd: [the odd one, three others, why]. look: [thing, three others].
	var opts: Array = []
	var right := ""
	var pick := 0
	var peek: Peek

	func deal() -> void:
		match o.kind:
			"odd": opts = q().slice(0, 4); right = q()[0]
			"look": opts = q().duplicate(); right = q()[0]
			_: opts = q().slice(2); right = q()[2]
		opts.shuffle()
		pick = 0

	func about() -> String: return q()[0] if o.kind in ["know", "last"] else o.kind
	func hint() -> String: return name_(right)
	func guess() -> String: return name_(opts.pick_random())
	func name_(w: String) -> String: return SwapMeet.ITEMS[w][0] if o.kind == "look" else w
	func shown() -> float: return clampf((full - clock) / (full * 0.75), 0.0, 1.0)

	func move(d: Vector2i) -> void:
		pick = posmod(pick + (d.y if d.y != 0 else d.x), opts.size())
		Sound.play("tick", -10.0)

	func rect(j: int) -> Rect2:
		return Rect2(360, 88 + j * 78, 430, 64) if o.kind == "look" else Rect2(180, 200 + j * (52 if opts.size() > 3 else 62), 520, 46)

	func point(at: Vector2) -> void: for j in opts.size(): if rect(j).has_point(at): pick = j
	func touch(at: Vector2) -> void: if rect(pick).has_point(at): lock_in()

	func lock_in() -> void:
		var good: bool = clock > 0.0 and opts[pick] == right
		var p := 0 if not good else int(o.get("bet", 0)) if o.kind == "last" else 1 if o.kind == "look" and shown() > 0.6 else 2
		var words: String = ["It's in the name.", "I've got that written on my arm.", "Correct. I'm a very deep man.", "They should put ME on the card.", "I heard that from a bird.", "I read that on a cereal box. In 1992.", "That's one for the brim.", "I didn't guess. I FELT it.", "Don't look so surprised. ...I'm surprised."][i % 9] if good else ["Too slow. I was BUILDING up to it.", "That was my second one. It's always the second one.", "They changed it. Overnight.", "I want to see that in writing.", "I'll be looking that up. In a different book.", "I had it. It was on the tip of my hat.", "That's a trick. That's a trick QUESTION, with a trick answer.", "I knew the one next to it."][0 if clock <= 0.0 else 1 + i % 7]
		if o.kind == "odd": words = q()[4]
		elif o.kind == "town": words = "I was there. I solved it." if good else "I SOLVED that one. I was there."
		mark(p, words, 2.8 if o.kind == "odd" else 2.4)
		if good and p == 0: got = 1 # right is right, even for nothing

	func _draw() -> void:
		page()
		var a := area.position
		if o.kind == "look": _look()
		else: card("Which one doesn't belong?" if o.kind == "odd" else q()[1])
		for j in opts.size():
			var r := rect(j)
			r.position += a
			var on := pick == j
			var c := Color("34427a")
			if told: c = Color("2a7a4a") if opts[j] == right else Color("8a3a32") if on else Color("2a3258")
			draw_rect(r, c); draw_rect(r, QuizGames.GOLD if on else Color(1, 1, 1, 0.18), false, 4 if on else 2)
			text(r.position + Vector2(18, r.size.y / 2 + 9), name_(opts[j]), 25, Color.WHITE, Kit.bold if on else Kit.ui)
		verdict()

	## It starts right up close, and backs away.
	func _look() -> void:
		var r := Rect2(area.position + Vector2(60, 88), Vector2(270, 298))
		if not peek:
			peek = Peek.new()
			add_child(peek)
		peek.position = r.position
		peek.size = r.size
		peek.what = right
		peek.k = 1.0 if told else shown()
		draw_rect(r.grow(5), QuizGames.INK)


class Peek extends Mini:
	## The picture. It's got a frame of its own, so it doesn't spill.
	var what := ""
	var k := 0.0

	func _init(opts := {}) -> void:
		super(opts)
		set_anchors_preset(Control.PRESET_TOP_LEFT)
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		clip_contents = true

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), QuizGames.PAPER)
		if what == "": return
		var z := lerpf(15.0, 3.0, sqrt(k))
		var from := Vector2.from_angle(float(what.hash() % 628) / 100.0) * 14.0 # which corner of it
		SwapGames.icon(self, what, size / 2 - from * z * (1.0 - k), z)


# ================================================================ the scoreboard

class Board extends Mini:
	## Who's got what, after each round. At the end of it, how much he's putting on the last question.
	var pick := 1

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func auto() -> void: end(1.0)
	func bets() -> Array: return o.get("bets", [])

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5 or (e is InputEventKey and e.echo): return
		if not bets().is_empty():
			if e is InputEventMouseMotion:
				for j in bets().size(): if chip(j).has_point(mouse_at(e)): pick = j
				return
			if e.is_action_pressed("g_left"): pick = maxi(pick - 1, 0)
			elif e.is_action_pressed("g_right"): pick = mini(pick + 1, bets().size() - 1)
			elif pressed(e):
				if e is InputEventMouseButton and not chip(pick).has_point(mouse_at(e)): return
				Sound.play("stamp")
				end(bets()[pick] / 10.0)
			else: return
			Sound.play("tick", -10.0)
		elif pressed(e) or e.is_action_pressed("g_back"): end(1.0)
		else: return
		get_viewport().set_input_as_handled()

	func chip(j: int) -> Rect2: return Rect2(area.position + Vector2(186 + j * 130, 424), Vector2(118, 46))

	func _draw() -> void:
		var b := bets()
		frame(o.title, "%s: how much. %s: bet it. Wrong, and you LOSE it." % [Controls.key("move"), Controls.key("use")] if not b.is_empty() else "%s to carry on" % Controls.key("use"))
		var a := area.position
		draw_rect(Rect2(a + Vector2(2, 58), Vector2(876, 420)), Color("1e3a2e"))
		var l: Array = o.rows.duplicate() # [name, was, now, his]
		l.sort_custom(func(x: Array, y: Array) -> bool: return x[2] > y[2] or x[2] == y[2] and x[3])
		var h := 62 if b.is_empty() else 58
		for j in l.size():
			var y := 104.0 + j * h
			var k := smoothstep(0.2 + j * 0.12, 1.0 + j * 0.12, t)
			var v := lerpf(l[j][1], l[j][2], k)
			var c := UI.AMBER if l[j][3] else UI.TEXT
			if l[j][3]: draw_rect(Rect2(a + Vector2(24, y - 26), Vector2(832, h - 12)), Color(1, 1, 1, 0.08))
			text(a + Vector2(40, y + 8), "%d" % (j + 1), 28, Color("8ab09a"), Kit.bold)
			text(a + Vector2(80, y + 8), l[j][0], 26, c, Kit.hand)
			draw_rect(Rect2(a + Vector2(400, y - 14), Vector2(340 * clampf(v / 50.0, 0.0, 1.0), 26)), Color("c8b060") if l[j][3] else Color("5a8a70"))
			draw_string(Kit.title, a + Vector2(750, y + 12), "%d" % roundi(v), HORIZONTAL_ALIGNMENT_RIGHT, 92, 34, c)
		if o.has("foot") and b.is_empty(): middle(a + Vector2(440, 456), o.foot, 23, UI.GREEN, Kit.hand)
		for j in b.size():
			var r := chip(j)
			draw_rect(r, Color("8a3a32") if j == pick else Color("3a4a44")); draw_rect(r, QuizGames.GOLD if j == pick else Color(1, 1, 1, 0.2), false, 4 if j == pick else 2)
			middle(r.get_center() + Vector2(0, 9), "NOTHING" if b[j] == 0 else str(b[j]), 24, Color.WHITE, Kit.bold)

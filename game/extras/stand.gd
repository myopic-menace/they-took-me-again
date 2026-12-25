class_name SnackStand
extends RefCounted
## The snack stand, at the end of the driveway: a rush of customers, three trays, and a goose.
## Kept in Extras.box("stand"): "best" {shift: dollars}, "stars" {shift: how many he's been paid for}, "served" in all.

const SPOT := Vector3(25.0, 0, 35.0)
const HATS := [["st_paper", "The Paper Hat", "It says \"MANAGER\". I wrote it. That's how you get to BE one.", "won"]]
const MEDALS := {"st_stars": ["Small Business Owner", "It's the smallest there IS. It's got one employee, and he's always late.", "Get three stars on every shift at the snack stand."], "st_hundred": ["A Hundred Served", "It's on a sign. I had to add a zero. By HAND.", "Serve a hundred people at the snack stand."]}
## [id, name, what he says about it, how long (0 is until three walk off), things in a tray, seconds between customers at the start and the end, what one, two and three stars take, a goose]
const SHIFTS := [
	["tue", "A Quiet Tuesday", "Nobody's out. It's just me, and the wind, and the ENTIRE Peterson family.", 60.0, 3, 5.6, 4.2, [20, 34, 48], false],
	["league", "Little League", "They lost. They want sugar. There are NINETEEN of them.", 75.0, 4, 4.6, 3.3, [35, 60, 85], false],
	["bowl", "League Night", "It's bowlers. They tip in quarters. The goose knows it's League Night.", 90.0, 5, 4.2, 2.7, [45, 80, 120], true],
	["town", "Until I Drop", "Everybody. The whole town. It ends when three of them walk off, or I DO.", 0.0, 5, 4.6, 1.5, [60, 140, 250], true],
]
## [who, skin, hair, how it's done, what they're wearing, what they say when they get it, and when they don't]
const FOLK := [
	["Wanda", "e8b898", "c86a3a", "bun", "e87a9a", "Oh, that's AWFUL. Give me another.", "I'll be inside, hon. With food."],
	["Kiran", "a87850", "1c1a1e", "mop", "4a7ab8", "This is so bad it's BACK.", "I've got, like, a life."],
	["Sheriff", "d8a888", "8a6a4a", "hat", "a88a58", "I'm going to need to impound this.", "I'm walking away. Officially."],
	["Ms. Quill", "e8d0b8", "b8b4ac", "bun", "6a5a7a", "Adequate. Astonishingly.", "I have waited, and I have NOTED it."],
	["Regular Steve", "e8c8a8", "4a3a2a", "flat", "c8b48a", "IT HAS THREE LAYERS. LIKE A PERSON.", "I MUST GO AND BE SOMEWHERE."],
	["Little Brad", "f0c8a0", "f0d050", "mop", "5ab84a", "My teeth HURT. YES.", "I'm telling."],
	["Gus", "c89070", "d8d4cc", "cap", "8a4a3a", "Cow'd like that.", "I've got a cow in the truck, son."],
	["Tammy", "e8b898", "8a3a2a", "curls", "e8c848", "Now that takes me BACK.", "Break's over, hon."],
]


static func box() -> Dictionary:
	return Extras.box("stand")


static func sub(k: String) -> Dictionary:
	if not box().has(k): box()[k] = {}
	return box()[k]


static func open() -> bool:
	return Snacks.ready() and Snacks.made() >= 3


static func stars(id: String) -> int:
	var n := 0
	for q: Array in SHIFTS:
		if q[0] == id:
			for t: int in q[7]: n += int(int(sub("best").get(id, 0)) >= t)
	return n


static func all_stars() -> int:
	var n := 0
	for q: Array in SHIFTS: n += stars(q[0])
	return n


static func can(k: int) -> bool: # the next shift comes with a star on the one before
	return k == 0 or stars(SHIFTS[k - 1][0]) > 0


static func medal(id: String) -> bool:
	return all_stars() == SHIFTS.size() * 3 if id == "st_stars" else id == "st_hundred" and int(box().get("served", 0)) >= 100


static func people(p: Place) -> void:
	if p.key != "pudding" or not open() or p.things.has("st_stand"): return
	p.put("st_stand", SPOT.x, SPOT.z, 0, {}, {"id": "st_stand", "name": "The Snack Stand", "reach": 1.7})
	p._mark_paths()


const NEWS := {"stand": {"in": "pudding", "thing": "st_stand", "say": ["The Snack Stand", "It's at the end of the driveway. The world's ready. The world's got no CHOICE."], "c": "ffb070"}}


static func verb(id: String) -> String:
	return "Open for business" if id == "st_stand" else ""


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "st_paper": return false
	m.at(Vector3(0, y + 0.02, 0)).box(Vector3(0, 0.02, 0), Vector3(0.2, 0.12, 0.34), Color("f4f0e4")).box(Vector3(0, -0.02, 0), Vector3(0.23, 0.07, 0.37), Color("f4f0e4")).box(Vector3(0, -0.02, 0), Vector3(0.234, 0.02, 0.374), Color("d8383a")).at()
	return true


static func use(s: Story, id: String) -> bool:
	if id != "st_stand": return false
	var g := s.g
	g.lock()
	await g.say("Norb", Fresh.of(["Welcome to Norb's. It's not a restaurant. It's a HYPOTHESIS.", "Open for business. No refunds. No napkins. No QUESTIONS.", "We're open. I've washed everything. I've washed the SIGN.", "Snacks! Made by one man! In ONE coat!", "Form a line. If there's only one of you, form it ANYWAY."]))
	var rows: Array = []
	for k in SHIFTS.size():
		var q: Array = SHIFTS[k]
		rows.append("%s (%s)" % [q[1], ("best: $%d, %d of 3 stars" % [int(sub("best").get(q[0], 0)), stars(q[0])] if sub("best").has(q[0]) else "new") if can(k) else "needs a star on the last one"])
	var i := await g.ask(rows + ["(Closed)"])
	g.hush()
	g.loose()
	if i >= SHIFTS.size() or i < 0: return true
	if not can(i):
		g.bark("I'm not ready. I need a star first. Then I'll have a STAR.")
		return true
	g.bark(SHIFTS[i][2])
	var m := Rush.new({"shift": i})
	var k := await g.play(m)
	if k < 0.0 and m.money == 0: return true
	await paid(s, i, m.money, m.served)
	return true


static func paid(s: Story, i: int, money: int, served: int) -> void:
	var g := s.g
	var id: String = SHIFTS[i][0]
	var was := int(sub("best").get(id, 0))
	var had := int(sub("stars").get(id, 0))
	sub("best")[id] = maxi(was, money)
	box()["served"] = int(box().get("served", 0)) + served
	Traits.learn("talk", served * 0.4)
	var now := stars(id)
	if now > had:
		sub("stars")[id] = now
		G.points += now - had
		Sound.play("win")
		g.ui.toast("%d star%s: %s" % [now, "" if now == 1 else "s", SHIFTS[i][1]], "%d Good Boy Point%s, for earning your own money." % [now - had, "" if now - had == 1 else "s"], Color("ffb070"))
	elif money > was: g.ui.toast("Best yet: $%d" % money, "At the snack stand.", Color("ffb070"))
	var kept := mini(30, money / 5) # what's left once he's paid for the ingredients
	Purse.earn(g, kept, "From the snack stand, after costs.")
	g.bark(Fresh.of(["$%d. In COINS. I'm a businessman. I can hardly walk." % money, "$%d! I'm going to invest it. In chips." % money, "$%d. After costs, that's... I don't know what costs are." % money]) if money >= int(SHIFTS[i][7][0]) else Fresh.of(["$%d. The market's not ready." % money, "It's a soft launch. It was very SOFT."]))
	if all_stars() >= 6 and "st_paper" not in G.owned: await s._new_hat("st_paper")
	G.save()


## Every shift, played by three sorts of people: quick, ordinary, and new to this.
static func robot(g: Game) -> void:
	for q: Array in Snacks.RECIPES.slice(0, 3): Snacks.sub("made")[q[0]] = 1
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	if not g.place.things.has("st_stand"): push_error("ROBOT FAILED no stand")
	else:
		var at: Vector3 = g.place.things.st_stand.at + Vector3(0, 0, 1.2)
		var way := g.place.path(g.norb.position, at)
		if way.is_empty() or way[-1].distance_to(at) > 1.0: push_error("ROBOT FAILED can't walk to the stand")
	g.story.right = 0
	await use(g.story, "st_stand")
	g.story.right = -1
	for i in SHIFTS.size():
		var line := ""
		for secs: float in [1.7, 2.6, 4.2]:
			var sum := 0
			for go in 6:
				var m := Rush.new({"shift": i, "quiet": true})
				m.begin()
				sum += m.sim(secs)
				m.free()
			line += "  %.1fs an order: $%d" % [secs, sum / 6]
			if secs == 1.7 and sum / 6 < SHIFTS[i][7][2]: push_error("ROBOT FAILED three stars on %s can't be done" % SHIFTS[i][0])
			if secs == 4.2 and sum / 6 < SHIFTS[i][7][0] * 0.6: push_error("ROBOT FAILED one star on %s is too much to ask" % SHIFTS[i][0])
		print("STAND ", SHIFTS[i][0], line)
	for i in SHIFTS.size(): await paid(g.story, i, 999, 30)
	if "st_paper" not in G.owned or not medal("st_stars") or not medal("st_hundred"): push_error("ROBOT FAILED no reward at the stand")


# ================================================================ somebody, drawn flat
static func bust(m: CanvasItem, at: Vector2, k: float, q: Array, mood := 0.0) -> void:
	var skin := Color(q[1])
	var hair := Color(q[2])
	var top := Color(q[4])
	m.draw_colored_polygon(PackedVector2Array([at + Vector2(-34, 46) * k, at + Vector2(-26, 14) * k, at + Vector2(26, 14) * k, at + Vector2(34, 46) * k]), top)
	m.draw_rect(Rect2(at + Vector2(-7, 4) * k, Vector2(14, 14) * k), skin.darkened(0.12))
	if q[3] == "curls": for i in 9: m.draw_circle(at + Vector2.from_angle(PI + i * PI / 8.0) * 25 * k + Vector2(0, -12) * k, 10 * k, hair)
	if q[3] == "bun": m.draw_circle(at + Vector2(0, -46) * k, 10 * k, hair)
	m.draw_circle(at + Vector2(0, -14) * k, 23 * k, skin)
	if q[3] in ["bun", "mop", "flat"]:
		var l := PackedVector2Array()
		for i in 13: l.append(at + Vector2(0, -14) * k + Vector2.from_angle(PI + i * PI / 12.0) * 25 * k)
		for i in 7: l.append(at + Vector2(18 - i * 6, (-22 if q[3] != "mop" else -18 - 6 * (i % 2))) * k)
		m.draw_colored_polygon(l, hair)
	elif q[3] in ["hat", "cap"]:
		m.draw_rect(Rect2(at + Vector2(-20, -46) * k, Vector2(40, 20) * k), Color("7a5a34") if q[3] == "hat" else Color("3a7a4a"))
		m.draw_line(at + Vector2(-36 if q[3] == "hat" else -20, -26) * k, at + Vector2(36, -26) * k, Color("6a4a2a") if q[3] == "hat" else Color("2a5a3a"), 6 * k)
	for x: float in [-8.0, 8.0]:
		m.draw_circle(at + Vector2(x, -14) * k, 3.2 * k, Color("1c1a1e"))
		if mood < -0.3: m.draw_line(at + Vector2(x * 1.6, -23) * k, at + Vector2(x * 0.5, -19) * k, Color("1c1a1e"), 2.5 * k)
	if mood >= 0.3: m.draw_arc(at + Vector2(0, -8) * k, 8 * k, 0.3, PI - 0.3, 10, Color("1c1a1e"), 2.5 * k)
	elif mood < -0.3: m.draw_arc(at + Vector2(0, 2) * k, 8 * k, PI + 0.4, TAU - 0.4, 10, Color("1c1a1e"), 2.5 * k)
	else: m.draw_line(at + Vector2(-6, -3) * k, at + Vector2(6, -3) * k, Color("1c1a1e"), 2.5 * k)


# ================================================================ the rush
class Rush extends Mini:
	## One from each tray makes a cup. Whoever wanted that cup gets it, wherever they are in the line.
	var q: Array = []
	var line: Array = [] # {who, want [i, i, i], left, all, usual, said}
	var cup: Array = [-1, -1, -1]
	var tray := 0
	var at_ := [1, 1, 1]
	var clock := 0.0
	var next := 0.6
	var money := 0
	var served := 0
	var streak := 0
	var gone := 0
	var usuals := {} # who: what they had last time
	var goose := -1.0 # how long it's still got something
	var goose_has := [0, 0]
	var goose_next := 16.0
	var said := ""
	var said_t := 0.0
	var pay: Array = [] # money floating off
	var over_ := false
	var menu: Array = [] # drinks he's worked out at the laboratory that these trays can make: [name, [i, i, i]]

	func begin() -> void:
		q = SnackStand.SHIFTS[o.shift]
		for r: Array in Snacks.RECIPES:
			if not Snacks.sub("made").has(r[0]): continue
			var l: Array = []
			for i in 3: for k in int(q[4]): if shelf(i)[k][0] == r[2 + i]: l.append(k)
			if l.size() == 3: menu.append([r[1], l])
		for i in 3: at_[i] = int(q[4]) / 2

	func noise(n: String, db := 0.0) -> void:
		if not o.has("quiet"): Sound.play(n, db)

	func shelf(i: int) -> Array: return [Snacks.SODAS, Snacks.DIPS, Snacks.CRUNCH][i]

	func auto() -> void:
		money = 25
		served = 6
		end(1.0)

	func along() -> float: return clampf(clock / (q[3] if q[3] > 0.0 else 150.0), 0.0, 1.0)

	func arrive() -> void:
		var free_: Array = range(SnackStand.FOLK.size()).filter(func(i: int) -> bool: return line.all(func(c: Dictionary) -> bool: return c.who != i))
		if free_.is_empty(): return
		var who: int = free_.pick_random()
		var want: Array = []
		for i in 3: want.append(randi() % int(q[4]))
		var usual: bool = usuals.has(who) and randf() < 0.6
		if usual: want = usuals[who]
		var name_ := "" # asks for it by name, and pays more for it
		if not usual and not menu.is_empty() and randf() < 0.28:
			var m: Array = menu.pick_random()
			name_ = m[0]
			want = m[1]
		usuals[who] = want
		var all := lerpf(17.0, 11.5, along()) * Blade.by(1.35, 1.0)
		line.append({"who": who, "want": want, "left": all, "all": all, "usual": usual, "name": name_, "t": 0.0})
		noise("ding", -14.0)

	func step(dt: float) -> void:
		if ended or over_: return
		clock += dt
		said_t -= dt
		for p: Dictionary in pay: p.t += dt
		pay = pay.filter(func(p: Dictionary) -> bool: return p.t < 1.2)
		if q[3] > 0.0 and clock >= q[3] and line.is_empty():
			finish("CLOSED. I've got no more CUPS.")
			return
		next -= dt
		if next <= 0.0 and line.size() < 5 and (q[3] <= 0.0 or clock < q[3]):
			arrive()
			next = lerpf(q[5], q[6], along()) * randf_range(0.8, 1.2)
		for c: Dictionary in line.duplicate():
			c.left -= dt
			c.t += dt
			if c.left <= 0.0:
				line.erase(c)
				gone += 1
				streak = 0
				say(SnackStand.FOLK[c.who][6])
				noise("bad", -6.0)
				if q[3] <= 0.0 and gone >= 3:
					finish("That's three. I'm CLOSED. I'm emotionally closed.")
					return
		if q[8]:
			if goose > 0.0: goose -= dt
			else:
				goose_next -= dt
				if goose_next <= 0.0:
					goose = 5.0
					goose_next = randf_range(12.0, 20.0)
					goose_has = [randi() % 3, randi() % int(q[4])]
					if cup[goose_has[0]] == goose_has[1]: cup[goose_has[0]] = -1
					say("The goose has the %s!" % shelf(goose_has[0])[goose_has[1]][1])
					noise("honk", -4.0)

	func finish(s: String) -> void:
		over_ = true
		say(s)
		said_t = 9.0
		noise("ding")
		if not o.has("quiet"): end(1.0, 1.6)

	func say(s: String) -> void:
		said = s
		said_t = 2.4

	func stolen(i: int, k: int) -> bool: return goose > 0.0 and goose_has[0] == i and goose_has[1] == k

	func put(i: int, k: int) -> void:
		if stolen(i, k):
			say("Give it BACK.")
			noise("honk", -6.0)
			return
		cup[i] = k
		noise("splash" if i == 0 else ("pop" if i == 1 else "munch"), -10.0)
		if -1 in cup:
			tray = cup.find(-1)
			return
		for c: Dictionary in line:
			if c.want == cup:
				var tip := 1 + int(ceilf(2.0 * c.left / c.all)) + mini(streak / 4, 3) + int(c.usual) + 2 * int(c.name != "")
				money += tip
				served += 1
				streak += 1
				pay.append({"t": 0.0, "n": tip, "x": spot(line.find(c)).get_center().x})
				line.erase(c)
				say(SnackStand.FOLK[c.who][5])
				noise("good", -4.0)
				cup = [-1, -1, -1]
				tray = 0
				return
		streak = 0
		say("Nobody ordered that. I'll have it.")
		noise("bonk", -6.0)
		cup = [-1, -1, -1]
		tray = 0

	## Somebody who takes this long over a cup, right through. How much they'd make.
	func sim(secs: float) -> int:
		var wait := secs
		var t_ := 0.0
		while not over_ and t_ < 400.0:
			step(0.05)
			t_ += 0.05
			wait -= 0.05
			if wait <= 0.0 and not line.is_empty() and not over_:
				var c: Dictionary = line[0]
				if goose > 0.0 and c.want[goose_has[0]] == goose_has[1]:
					if line.size() < 2 or line[1].want[goose_has[0]] == goose_has[1]: continue
					c = line[1]
				var w: Array = c.want.duplicate()
				for i in 3: put(i, w[i])
				wait = secs
		return money

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(24 + i * 134, 62), Vector2(126, 196))

	func cell(i: int, k: int) -> Rect2:
		var n := int(q[4])
		var w := (264.0 - (n - 1) * 5.0) / n
		return Rect2(area.position + Vector2(24 + i * 284 + k * (w + 5.0), 372), Vector2(w, 88))

	func rolls() -> Array: return ["left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or over_: return
		if e is InputEventMouseMotion or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT):
			for i in 3:
				for k in int(q[4]):
					if cell(i, k).has_point(mouse_at(e)):
						tray = i
						at_[i] = k
						if e is InputEventMouseButton: put(i, k)
			return
		var n := int(q[4])
		if e.is_action_pressed("g_right"): at_[tray] = (at_[tray] + 1) % n
		elif e.is_action_pressed("g_left"): at_[tray] = (at_[tray] + n - 1) % n
		elif e.is_action_pressed("g_use") or e.is_action_pressed("g_down"): put(tray, at_[tray])
		elif e.is_action_pressed("g_up"): # take the last one back out
			for i in [2, 1, 0]:
				if cup[i] >= 0:
					cup[i] = -1
					tray = i
					break
		elif e.is_action_pressed("g_back"):
			finish("CLOSED.")
		else: return
		get_viewport().set_input_as_handled()

	func icon(p: Vector2, i: int, k: int, big := 1.0) -> void:
		var c := Color(shelf(i)[k][2])
		if i == 0:
			draw_rect(Rect2(p - Vector2(8, 13) * big, Vector2(16, 26) * big), c)
			draw_rect(Rect2(p - Vector2(8, 15) * big, Vector2(16, 3) * big), Color("b8bec4"))
			draw_rect(Rect2(p - Vector2(8, 4) * big, Vector2(16, 6) * big), c.lightened(0.45))
		elif i == 1:
			draw_rect(Rect2(p - Vector2(12, 1) * big, Vector2(24, 14) * big), Color("d8d4c8"))
			draw_circle(p - Vector2(0, 2) * big, 11 * big, c)
		else:
			match k: # each its own shape, so that it isn't only the color
				0: draw_colored_polygon(PackedVector2Array([p + Vector2(-13, 9) * big, p + Vector2(13, 9) * big, p + Vector2(0, -13) * big]), c)
				1: for j in 3: draw_circle(p + Vector2(j * 9 - 9, 5 * (j % 2) - 2) * big, 7 * big, c)
				2:
					for j in 2: draw_arc(p + Vector2(j * 12 - 6, -2) * big, 7 * big, 0, TAU, 14, c, 4 * big)
					draw_line(p + Vector2(-8, 4) * big, p + Vector2(8, 11) * big, c, 4 * big)
				3:
					draw_circle(p, 12 * big, c)
					draw_circle(p, 8 * big, c.lightened(0.35))
				_: for j in 4: draw_line(p + Vector2(j * 6 - 9, -11) * big, p + Vector2(j * 6 - 9, 11) * big, c.lightened(0.12 * (j % 2)), 5 * big)

	func _draw() -> void:
		if q.is_empty(): return
		var a := area.position
		frame("THE SNACK STAND: " + (q[1] as String).to_upper(), "%s: left and right to pick, up to take one out. %s: in it goes. %s: close up" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		draw_rect(Rect2(a + Vector2(22, 56), Vector2(836, 210)), Color("5a86a8"))
		draw_rect(Rect2(a + Vector2(22, 206), Vector2(836, 60)), Color("6a9a50"))
		for i in 12: draw_colored_polygon(PackedVector2Array([a + Vector2(22 + i * 69.7, 56), a + Vector2(22 + (i + 1) * 69.7, 56), a + Vector2(22 + (i + 0.5) * 69.7, 74)]), Color("d8484a") if i % 2 else Color("f0ece0"))
		for i in line.size():
			var c: Dictionary = line[i]
			var r := spot(i)
			var slide := maxf(0.0, 0.35 - c.t) * 300.0
			var left: float = c.left / c.all
			var who: Array = SnackStand.FOLK[c.who]
			SnackStand.bust(self, r.position + Vector2(63 + slide, 152 + absf(sin(t * 9.0)) * (5 if left < 0.3 else 0)), 0.95, who, left * 2.0 - 1.0)
			draw_rect(Rect2(r.position + Vector2(3 + slide, 20), Vector2(120, 62)), Color("f4f0e4"))
			draw_colored_polygon(PackedVector2Array([r.position + Vector2(54 + slide, 81), r.position + Vector2(72 + slide, 81), r.position + Vector2(63 + slide, 92)]), Color("f4f0e4"))
			if c.usual and c.t < 4.5:
				middle(r.position + Vector2(63 + slide, 46), "\"The usual.\"", 18, Color("2a2420"), Kit.hand)
				middle(r.position + Vector2(63 + slide, 68), "?  ?  ?", 19, Color("8a8478"), Kit.bold)
			elif c.name != "" and c.t < 4.5: draw_multiline_string(Kit.hand, r.position + Vector2(8 + slide, 46 if Kit.hand.get_string_size(c.name, HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x > 106 else 56), c.name, HORIZONTAL_ALIGNMENT_CENTER, 110, 17, 2, Color("8a2f2a"))
			else: for j in 3: icon(r.position + Vector2(24 + j * 39 + slide, 51), j, c.want[j], 1.15)
			draw_rect(Rect2(r.position + Vector2(8, 188), Vector2(110, 8)), Color(0, 0, 0, 0.5))
			draw_rect(Rect2(r.position + Vector2(8, 188), Vector2(110 * left, 8)), Color("5ad87a").lerp(Color("ff5a4a"), 1.0 - left))
		# his side
		draw_rect(Rect2(a + Vector2(22, 266), Vector2(836, 12)), Color("9a7448"))
		draw_rect(Rect2(a + Vector2(22, 278), Vector2(836, 86)), Color("7a5638"))
		var mid := a + Vector2(440, 322)
		for i in 3:
			var p := mid + Vector2(i * 62 - 62, 0)
			draw_rect(Rect2(p - Vector2(26, 28), Vector2(52, 56)), Color(0, 0, 0, 0.35))
			draw_rect(Rect2(p - Vector2(26, 28), Vector2(52, 56)), UI.GREEN if tray == i else Color("a8845a"), false, 2)
			if cup[i] >= 0: icon(p, i, cup[i], 1.5)
		text(a + Vector2(40, 316), "$%d" % money, 40, UI.AMBER, Kit.title)
		text(a + Vector2(42, 346), "Streak %d" % streak if streak > 1 else "", 20, UI.GREEN)
		var info := "%d s" % maxi(0, ceili(q[3] - clock)) if q[3] > 0.0 else "%d walked off" % gone
		var w := Kit.bold.get_string_size(info, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x
		if clock < 7.0 and not menu.is_empty(): middle(a + Vector2(440, 484 if said_t <= 0.0 else 9999), "They can ask for your own recipes by name. Those pay $2 more.", 20, UI.DIM)
		text(a + Vector2(842 - w, 316), info, 28, UI.TEXT, Kit.bold)
		var need: Array = q[7].filter(func(n: int) -> bool: return n > money)
		var words := "Next star: $%d" % need[0] if not need.is_empty() else "Three stars!"
		text(a + Vector2(842 - Kit.ui.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 19).x, 346), words, 19, Color("d8c8b0"))
		for i in 3:
			for k in int(q[4]):
				var r := cell(i, k)
				var on: bool = tray == i and at_[i] == k
				draw_rect(r, Color("24352d") if on else Color("1b1e20"))
				draw_rect(r, UI.GREEN if on else (UI.LINE if tray != i else Color("5a6a60")), false, 3 if on else 1)
				if stolen(i, k):
					middle(r.get_center() + Vector2(0, -4), "GOOSE", mini(20, int(r.size.x / 3.0)), Color("ff8a7a"), Kit.bold)
					middle(r.get_center() + Vector2(0, 20), "%d" % ceili(goose), 18, UI.DIM)
				else:
					icon(r.position + Vector2(r.size.x / 2, 34), i, k, 1.7)
					var short: String = {"fizz": "Fizz", "cola": "Cola", "grape": "Grape", "ginger": "Ginger", "swamp": "Lake", "ranch": "Ranch", "queso": "Queso", "onion": "Onion", "gravy": "Gravy", "fluff": "Fluff", "chips": "Chips", "puffs": "Puffs", "pretzel": "Pretzel", "pickle": "Pickle", "jerky": "Jerky"}[shelf(i)[k][0]]
					middle(r.position + Vector2(r.size.x / 2, 79), short, 16 if q[4] < 5 else 14, UI.TEXT if on else UI.DIM)
		for p: Dictionary in pay: middle(Vector2(p.x, a.y + 200 - p.t * 70), "+$%d" % p.n, 30, Color(1, 0.85, 0.3, 1.2 - p.t), Kit.title)
		if said_t > 0.0: middle(a + Vector2(440, 484), said, 23, UI.AMBER, Kit.hand)


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "st_stand": return false
	m.size = Vector3(1.9, 1.2, 0.8)
	var wood := Color("a8845a")
	m.box(Vector3(0, 0.5, 0), Vector3(1.8, 1.0, 0.6), wood, 1).box(Vector3(0, 1.03, 0.04), Vector3(1.96, 0.06, 0.78), wood.lightened(0.15), 1)
	m.box(Vector3(0, 0.52, 0.31), Vector3(1.3, 0.5, 0.02), Color("f4f0e4")).say(Vector3(0, 0.6, 0.325), Vector3.ZERO, "NORB'S SNACKS", 0.16, Color("a83a32"), "hand").say(Vector3(0, 0.4, 0.325), Vector3.ZERO, "THEY'RE SCIENCE", 0.1, Color("3a342c"), "hand")
	for x: float in [-0.88, 0.88]: m.bar(Vector3(x, 1.05, -0.22), Vector3(x, 2.15, -0.22), 0.03, wood.darkened(0.2))
	for i in 8: m.at(Vector3(-0.86 + i * 0.246, 2.14, 0.08), Vector3(16, 0, 0)).box(Vector3.ZERO, Vector3(0.246, 0.03, 0.82), Color("d8484a") if i % 2 else Color("f4f0e4")).at()
	for i in 4: m.cyl(Vector3(-0.72 + i * 0.13, 1.06, -0.1), 0.045, 0.045, 0.16, Color(Snacks.SODAS[i][2]))
	for i in 3: m.cyl(Vector3(-0.05 + i * 0.19, 1.06, 0.0), 0.07, 0.08, 0.08, Color("e8e4d8")).cyl(Vector3(-0.05 + i * 0.19, 1.14, 0.0), 0.07, 0.05, 0.02, Color(Snacks.DIPS[i][2]))
	m.soft(Vector3(0.68, 1.2, 0), Vector3(0.2, 0.28, 0.12), 0.04, Color("e8c860"))
	m.light(Vector3(0, 1.8, 0.5), Color("ffd8a0"), 0.7, 2.6)
	return true

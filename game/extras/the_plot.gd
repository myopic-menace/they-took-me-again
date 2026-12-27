class_name ThePlot
extends RefCounted
## SPOILERS. There's a headstone in the graveyard that says N. PLUNKETT, HE WAS RIGHT ABOUT, and nothing after it. It's a seating chart. Mrs. Pruitt's
## bought plots for her whole kindergarten class, and he's up front, where she can see him. What he was right about is up to the two of them.
## Extras.box("plot"): says (what's on the stone, once they've agreed).

const STONE := [-83.4, 206.6]
const CRATE := [-46.6, 173.7] # outside Rest Assured, clear of the door
const PLAN := [-86.4, 207.9]

const CASES := [
	{"id": "plot", "from": 3, "sticker": "key", "tell": 2, "turn": 21, "title": "Row One", "lead": "There's a new stone in the graveyard. It's got my NAME on it. I've checked myself over, and I'm fine.",
		"stops": [
			{"at": "tq_stone", "place": "pudding", "hint": "The graveyard's next to the church. Down Whisk Lane, past the high school, and over Pickle Street. It's a new stone, on the east side. It'll be the one I DON'T like.", "got": "\"N. PLUNKETT. HE WAS RIGHT ABOUT\" ...and then nothing. The date's been left BLANK, too.",
				"talk": [["Norb", "\"N. PLUNKETT.\" It could be another one. There could be a Nigel."], ["Norb", "..."], ["Norb", "There's a little HAT carved on it."], ["Norb", "\"HE WAS RIGHT ABOUT.\" And then it stops. About what? They've left it BLANK!"],
					["Norb", "There's a tag on it, like a ham. \"REST ASSURED, Pickle Street.\" So somebody had this delivered."]]},
			{"at": "tq_crate", "place": "pudding", "hint": "Rest Assured is on Pickle Street, just east of the graveyard, over Whisk Lane. I'm not going in. I'll look at what they've put out front.", "got": "It's one of TWENTY THREE. They were paid for at the group rate. And there's a gold star on the bill.",
				"talk": [["Norb", "It's the crate it came in. The bill's still stapled to it."], ["Norb", "\"TWENTY THREE STONES, TWENTY THREE PLOTS. GROUP RATE.\" Twenty three! It's not only ME!"],
					["Norb", "\"PAID, $5 a month.\" That's twelve YEARS of fives. Somebody's been planning this since I was twenty two."], ["Norb", "There's a gold star stuck on it. They're PLEASED with themselves."], ["Norb", "\"For the layout, see the stake, by the first stone.\" I walked right PAST it."]]},
			{"at": "tq_plan", "place": "pudding", "hint": "Back to the graveyard. There's a stake in the ground, right by the stone, with a drawing on it. I'll read it, and I'll stand to ONE side.", "got": "Four rows, with names, all facing the same way. I'm in the first one. \"Up front. NOT next to Craig.\"",
				"talk": [["Norb", "It's a plan. Twenty three little boxes, in four rows. They're all facing the same way."], ["Norb", "They've all got first names on them. I KNOW some of these. That one ate paste."], ["Norb", "\"NORBERT: up front. Not next to Craig.\""],
					["Norb", "And there's one box out at the front, on its own, facing all the others."], ["Norb", "\"No running. No gum. Coats on the hooks.\" WHAT hooks?"], ["Norb", "...Whoever this is, they've got very nice handwriting."]]}],
		"at": "@Mrs. Pruitt", "place": "pudding", "hint": "Gold stars. Perfect handwriting. And somebody who knows not to put me next to Craig. She's on Maple Street, a little way west of our house. Ask Mrs. Pruitt what she's done.",
		"talk": [["Mrs. Pruitt", "You've got mud on your knees, Norbert."], ["Norb", "I've been READING, Mrs. Pruitt. Outdoors. In a row."], ["Mrs. Pruitt", "Oh, good. Has yours come?"]],
		"q": ["It's a LIST. They're getting rid of us, in order", "It's a CLUB. We've all been signed up", "It's a SEATING CHART. We're your whole CLASS"], "right": 2,
		"wrong": ["In order of what, dear? I did try alphabetical. It put you next to Craig.", "You didn't care for clubs. You started one, and you wouldn't let anybody in.", ""],
		"after": [["Mrs. Pruitt", "I like to have it done early."], ["Norb", "You've bought GRAVES! For your kindergarten class!"], ["Mrs. Pruitt", "There was a group rate."], ["Norb", "We're thirty FOUR!"], ["Mrs. Pruitt", "And I still wouldn't let you pick your own seats."],
			["Norb", "Why's mine here first?"], ["Mrs. Pruitt", "You were always early, dear. You used to be there before I was. You had a list."], ["Norb", "And why am I up front?"], ["Mrs. Pruitt", "Where I can see you."],
			["Mrs. Pruitt", "I waited all year for you to take a nap, Norbert. You never took one."], ["Mrs. Pruitt", "I thought, well. He'll have to eventually."], ["Norb", "..."], ["Norb", "And what's \"HE WAS RIGHT ABOUT\"? It just STOPS!"], ["Mrs. Pruitt", "I left you some room. I'm still grading."]],
		"encore": {"mini": "turns:right", "then": [["Mrs. Pruitt", "There. I'll call the man. It's $2 a letter."], ["Norb", "And where's Craig?"], ["Mrs. Pruitt", "Back row. By the window."], ["Norb", "There AREN'T any windows, Mrs. Pruitt!"], ["Mrs. Pruitt", "Don't run, dear."]]},
		"truth": "Nobody's after me. It's a seating chart. I've got a good spot, up front, near the gate. I'll be able to see everybody who comes in.",
		"end": "I told Mom. She said, \"That's nice, hon. Who are you next to?\" I said, the girl who ate paste. She said, \"Oh, she's a dentist now.\"",
		"post": ["LOCAL MAN ALIVE", "\"I'm fine,\" he tells several people", "A Maple Street man would like it known that he's in good health, whatever anybody's read in the graveyard. The stone was bought early, by a retired teacher. She says there are twenty two more on the way, and nobody's to run."]},
]

const FACTS := ["A headstone's the only thing they'll carve your name on without asking you to SPELL it.", ["@Mrs. Pruitt", "She's got twenty three graves and a whistle."]]


static func at() -> int: return int(G.cases.get("plot", 0)) if G.hero == "Norb" else 0
static func says() -> String: return str(Extras.box("plot").get("says", ""))
static func out(p: Place) -> bool: return p.key == "pudding" and G.hero == "Norb" and Streets.out("graveyard") and Parks.has_(p, "rest")


static func people(p: Place) -> void:
	if not out(p) or p.things.has("tq_stone") or at() >= 0 and not Cases.is_open("plot"): return
	_stone(p)
	if at() < 0: p.put("tq_stone", STONE[0] - 2.6, STONE[1] - 4.4, 0, {"t": "MRS.\nPRUITT", "line": "EYES ON ME, PLEASE"}, {"id": "tq_stone2", "name": "The one at the front", "look": "\"MRS. PRUITT. EYES ON ME, PLEASE.\" I stood up straight. I didn't MEAN to."})
	if at() < 0: return
	p.put("tq_plan", PLAN[0], PLAN[1], 0, {}, {"id": "tq_plan", "name": "A drawing, on a stake", "look": "Somebody's drawn a little hat on mine. And a frown."})
	p.put("tq_crate", CRATE[0], CRATE[1], 12, {}, {"id": "tq_crate", "name": "A long crate", "look": "\"THIS WAY UP.\" I should HOPE so."})


static func _stone(p: Place) -> void:
	p.remove("tq_stone")
	p.put("tq_stone", STONE[0], STONE[1], 0, {"t": "N.\nPLUNKETT", "line": "HE WAS RIGHT ABOUT", "says": says(), "hat": 1}, {"id": "tq_stone", "name": "My headstone" if at() < 0 else "A new headstone",
		"look": ("\"HE WAS RIGHT ABOUT %s.\" It's in STONE now. They can't edit it." % says()) if says() != "" else "It's very nicely done. I HATE it."})


static var _wait := 0.0


static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0: return
	_wait = 1.0
	if g.busy > 0 or g.norb == null or not out(g.place): return
	if not g.place.things.has("tq_stone"): people(g.place)
	elif at() < 0 and g.place.things.has("tq_plan") and _far(g, STONE) and _far(g, CRATE):
		for id: String in ["tq_plan", "tq_crate", "tq_stone"]: g.place.remove(id)
		people(g.place)


static func _far(g: Game, q: Array) -> bool: return g.norb.position.distance_to(Vector3(q[0], 0, q[1])) > 30.0


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"tq_stone":
			var c := Color("b4aea0")
			m.size = Vector3(1.5, 1.0, 0.4)
			m.box(Vector3(0, 0.08, 0), Vector3(1.6, 0.16, 0.5), c.darkened(0.15), 13)
			m.box(Vector3(0, 0.72, 0), Vector3(1.36, 1.14, 0.24), c, 13).cyl(Vector3(0, 1.28, -0.0), 0.0, 0.0, 0.01, c)
			m.box(Vector3(0, 1.34, 0), Vector3(1.0, 0.14, 0.24), c, 13)
			var l: PackedStringArray = str(o.get("t", "")).split("\n")
			for i in l.size(): m.say(Vector3(0, 1.14 - i * 0.2, 0.13), Vector3.ZERO, l[i], 0.19 if l[i].length() < 9 else 0.16, Color("3a3630"))
			m.say(Vector3(0, 0.7, 0.13), Vector3.ZERO, str(o.get("line", "")), 0.1, Color("4a463e"))
			if str(o.get("says", "")) != "": m.say(Vector3(0, 0.5, 0.13), Vector3.ZERO, o.says, 0.14 if (o.says as String).length() < 12 else 0.105, Color("3a3630"))
			elif o.has("hat"): m.box(Vector3(0, 0.46, 0.125), Vector3(0.9, 0.2, 0.01), c.lightened(0.12)) # there's room left
			if o.has("hat"): m.box(Vector3(0, 1.345, 0.13), Vector3(0.34, 0.025, 0.02), Color("4a463e")).box(Vector3(0, 1.39, 0.125), Vector3(0.18, 0.08, 0.02), Color("4a463e"))
		"tq_plan":
			m.size = Vector3(0.7, 1.0, 0.15)
			m.bar(Vector3(0, 0, -0.03), Vector3(0, 0.95, -0.03), 0.035, Color("a8794a"))
			m.box(Vector3(0, 0.92, 0), Vector3(0.84, 0.6, 0.03), Color("e8eef4"), 0, 0.03)
			for i in 23: # four rows, and he's in the first
				m.box(Vector3(-0.3 + (i % 6) * 0.12, 1.02 - i / 6 * 0.1, 0.018), Vector3(0.09, 0.07, 0.005), Color("a83028") if i == 1 else Color("23407a"))
			m.box(Vector3(0, 1.14, 0.018), Vector3(0.12, 0.07, 0.005), Color("4a8a3a"))
		"tq_crate":
			m.size = Vector3(1.7, 0.6, 0.8)
			m.box(Vector3(0, 0.26, 0), Vector3(1.7, 0.52, 0.8), Color("b08a58"), 1)
			for x: float in [-0.7, 0.0, 0.7]: m.box(Vector3(x, 0.26, 0.41), Vector3(0.1, 0.54, 0.03), Color("8a6638"))
			for i in 9: m.bar(Vector3(-0.7 + i * 0.17, 0.52, sin(i * 2.1) * 0.25), Vector3(-0.6 + i * 0.17, 0.6, cos(i * 1.7) * 0.3), 0.016, Color("e0c878"), 0, 0.02) # straw
			m.box(Vector3(0.36, 0.3, 0.43), Vector3(0.36, 0.28, 0.01), Color("f4efe2"), 0, 0.04)
			m.say(Vector3(0.36, 0.33, 0.44), Vector3.ZERO, "PAID", 0.12, Color("a83028"))
		_: return false
	return true


# ================================================================ what he was right about
class Right extends Turns.Desk:
	## Mrs. Pruitt has a look at each, and she says no to most of them. says: [what he was right about, what she says, whether it'll do].
	var pick := 0
	var tried := {}
	var last := ""
	var chose := ""
	var carved := 0.0

	func begin() -> void: said = o.get("ask", "")
	func marks() -> float: return 1.0 # there isn't a wrong way to do it

	func auto() -> void:
		for i in o.says.size(): if o.says[i][2]: pick = i
		try_()

	func _input(e: InputEvent) -> void:
		if ended or chose != "": return
		var w := way(e)
		if w != Vector2i.ZERO: pick = posmod(pick + w.x + w.y * 2, o.says.size())
		elif e is InputEventMouseMotion:
			for i in o.says.size(): if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			try_()

	func try_() -> void:
		if chose != "": return
		var q: Array = o.says[pick]
		tried[pick] = true
		last = q[0]
		said = "Mrs. Pruitt: \"%s\"" % q[1]
		good = q[2]
		Sound.play("clue" if q[2] else "paper", -4.0)
		if not q[2]: return
		chose = q[0]
		Extras.box("plot")["says"] = chose
		end(1.0, 4.5)

	func step(dt: float) -> void:
		super(dt)
		if chose != "": carved += dt * 9.0

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(400 + (i % 2) * 230, 72 + i / 2 * 88), Vector2(216, 74))

	var yard: Scenery

	func _yard() -> void:
		yard = Scenery.new(self, Vector2(848, 376), 292, {"tilt": 11.0, "sky": Looker.sky(Color("9ab4b0"))})
		yard.ground(Looker.ground(Color("5e7c46")), 6, 9.0)
		for i in 9: yard.prop("pine" if i % 3 else "tree", 20 + i * 104 + (i % 2) * 30, 246 + (i * 7) % 12, {}, i * 40.0, 0.8)
		for i in 34: yard.m.bar(yard.floor_at(-10 + i * 26, 262), yard.floor_at(-10 + i * 26, 262) + Vector3(0, 0.62, 0), 0.02, Color("2e3238"), 0, 0, 5)
		yard.m.bar(yard.floor_at(-10, 262) + Vector3(0, 0.5, 0), yard.floor_at(860, 262) + Vector3(0, 0.5, 0), 0.025, Color("2e3238"))
		for i in 8: # the neighbors
			var at := yard.floor_at(380 + i * 62, 282 + (i * 13) % 26)
			var c: Color = [Color("a8a498"), Color("8e8c88"), Color("b8b0a0")][i % 3]
			yard.m.box(at + Vector3(0, 0.26, 0), Vector3(0.44, 0.52, 0.14), c).at(at + Vector3(0, 0.52, -0.07), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.22, 0.22, 0.14, c, 0, 0, 16).at()
		var c := Color("bcb6a8")
		yard.m.box(yard.wall_at(194, 224, 1.0), Vector3(4.0, 2.86, 0.36), c, 13).at(yard.wall_at(194, 124, 0.82), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 1.52, 1.52, 0.36, c, 13, 0, 40).at()
		yard.m.box(yard.wall_at(194, 330, 1.05), Vector3(4.5, 0.36, 0.7), c.darkened(0.15), 13)
		yard.m.box(yard.wall_at(194, 58, 1.2), Vector3(0.8, 0.36, 0.05), Color("34302c")).box(yard.wall_at(194, 74, 1.2), Vector3(1.36, 0.1, 0.06), Color("34302c")) # a hat
		for q: Array in [[372, 340], [396, 346], [30, 344]]: yard.prop("tuft", q[0], q[1])

	func _draw() -> void:
		frame(o.title, "" if chose != "" else "%s: pick     %s: ask her" % [Controls.key("move"), Controls.key("use")])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		var s := Rect2(r.position + Vector2(44, 46), Vector2(300, 284))
		if yard == null: _yard()
		yard.show(self, r.position)
		middle(s.position + Vector2(150, 84), "N. PLUNKETT", fit(Kit.bold, "N. PLUNKETT", 40, 270), INK, Kit.bold)
		middle(s.position + Vector2(150, 122), "HE WAS RIGHT ABOUT", 24, INK, Kit.bold)
		var w := last if chose == "" else chose.substr(0, int(carved))
		if w != "": block(Rect2(s.position + Vector2(16, 140), Vector2(268, 90)), w, 36, INK if chose != "" else Color("8a8478"), Kit.bold, true)
		else: draw_rect(Rect2(s.position + Vector2(40, 160), Vector2(220, 46)), Color(1, 1, 1, 0.16))
		for i in o.says.size():
			var c := spot(i)
			if i == pick and chose == "": draw_rect(c.grow(5), UI.GREEN, false, 4.0)
			paper(c, PAPER if not tried.has(i) or o.says[i][2] else Color("a8a090"))
			block(c.grow(-10), o.says[i][0], 24, INK if not tried.has(i) or o.says[i][2] else Color("5a5448"), Kit.bold, true)
		speaks(436)

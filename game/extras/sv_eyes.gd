class_name SvEyes
extends RefCounted
## Better One Or Two: the eye doctor. Dr. Iris has got a new machine and nobody to practice on. Norb looks through two lenses and says
## which is clearer, or that they're the same. The words on the chart go on from one to the next, and he has feelings about that.
## In the services' box: ey_chart.

const INFO := {"name": "Better One Or Two", "sign": "BETTER ONE OR TWO", "wide": 7.6, "who": "Dr. Iris", "hours": [9, 17, "\"IF YOU CAN READ THIS, WE CAN STILL HELP.\""], "stands": [7.2, 2.2, 0],
	"wall": "5a8aa0", "brick": 9, "trim": "f0e8d8", "ink": "2a4a5a", "floor": "b8b0a0", "floor_p": 5, "paint": "c8dce0", "light": "f0f8ff", "roof": "3a4a54",
	"shut": "Shut. There's a chart in the window. I can read all of it. It says \"SHUT\".", "poor": "You're $%d short. I can see that from here.",
	"quiet": "Rest them for a few minutes. Look at something far away. Not THAT far.",
	"verbs": {"sv_chair": "Let her test the machine on him", "sv_chart": "Read the chart", "sv_frames": "Try on glasses", "sv_bigeye": "Look at the big eye"}}
const NAMES := {"Dr. Iris": "8ad8f0"}
const LOOKS := {"Dr. Iris": {"skin": "8a5c40", "hair": "2a2024", "hair_style": "bun", "top": "f0f0f4", "legs": "3a4a5a", "glasses": "e8b030", "tall": 0.97}}
const NEWS := {"sv_ey": {"when": ["card", 8], "in": "pudding", "thing": "sv_ey_door", "say": ["An eye doctor", "Better One Or Two. She'll pay me to LOOK at things. I've been doing it for free."], "c": "8ad8f0"}}
const FACTS := ["Your eye sees everything upside down. Your brain turns it over and says NOTHING about it.", "Everybody's got a blind spot. Yours is about nine inches to the left of whatever you're so SURE about.", "Carrots don't help you see in the dark. That was made up in a war. I ate them for a YEAR.",
	["@Dr. Iris", "She's got a big eye on the counter that comes apart. I got it back together. There was a piece LEFT."], ["@Dr. Iris", "\"Better one, or two?\" It's the only test where they let the ANSWERS argue."]]
const HELLO := [["Dr. Iris", "Come in, come in. Can you see me all right?"], ["Norb", "I can see EVERYTHING. That's the whole trouble."], ["Dr. Iris", "Then you're just who I need. I've bought a new machine, and everybody who comes in already has an appointment with the old one."],
	["Norb", "What does it do?"], ["Dr. Iris", "It shows you a thing two ways and asks which one's clearer."], ["Norb", "I've wanted that machine since I was NINE."], ["Dr. Iris", "I'll pay a dollar an answer. Two for the hard ones."]]
const TALK := [
	[["Norb", "What's the smallest line on the chart?"], ["Dr. Iris", "The printer's address."], ["Norb", "Akron."], ["Dr. Iris", "...That's a different eye TEST. That's one I'd have to take."]],
	[["Dr. Iris", "Your mother was in. She said, \"I see fine, hon, it's Norbert who squints.\""], ["Norb", "I don't squint. I FOCUS."], ["Dr. Iris", "At what?"], ["Norb", "I'll know when it's clearer."]],
	[["Dr. Iris", "The Sheriff failed his test. He read the whole chart, perfectly."], ["Norb", "Then how'd he FAIL?"], ["Dr. Iris", "He was in the parking lot. He was reading the back of a truck."]],
	[["Norb", "Do people ever lie to you?"], ["Dr. Iris", "Every day. \"I can see it, I just don't want to say it.\""], ["Norb", "That's how I feel about MOST things."]],
	[["Dr. Iris", "A man asked me for glasses that make him look smart."], ["Norb", "Did you HAVE any?"], ["Dr. Iris", "I sold him the ones he had on. I cleaned them first. Forty dollars."]]]
## What the chart says, a word at a time.
const CHARTS := [["THE", "CHART", "KNOWS", "YOU ARE", "READING", "IT"], ["NOBODY", "EVER", "ASKS", "THE", "CHART", "ANYTHING"], ["PLEASE", "TELL HER", "I CAN", "ONLY", "SPELL", "SO MUCH"], ["FIVE", "MORE", "OF THESE", "THEN", "WE GET", "LUNCH"], ["E", "IS NOT", "THE ONLY", "LETTER", "WITH", "FEELINGS"]]
const AFTER := ["\"THE CHART KNOWS YOU ARE READING IT.\" I KNEW it. I've always read them POLITELY.", "\"NOBODY EVER ASKS THE CHART ANYTHING.\" How ARE you? ...It doesn't have an \"F\" for \"fine\".", "\"I CAN ONLY SPELL SO MUCH.\" It's doing its BEST.", "\"THEN WE GET LUNCH.\" The chart gets LUNCH?", "I've had this wrong for years. I thought E was the HAPPY one."]


static func inside(p: Place, x: int, z: int) -> void:
	p.put("sv_chart", x + 1.7, z + 0.12, 0, {}, Services.u("sv_chart", "The chart", "", 2.0).merged({"free": true}))
	p.put("sv_chair", x + 1.9, z + 3.6, 180, {}, Services.u("sv_chair", "The new machine"))
	p.put("bar", x + 7.2, z + 3.2, 0, {"w": 2.8, "c": "5a8aa0", "till": 1, "wood": 1})
	p.put("sv_bigeye", x + 4.7, z + 1.0, 0, {}, Services.u("sv_bigeye", "A very big eye"))
	p.put("sv_frames", x + 0.4, z + 5.6, 90, {}, Services.u("sv_frames", "Glasses, on faces"))
	p.put("waitbench", x + 8.2, z + 7.2, 180, {}, Services.u("sv_eybench", "The chairs", "There's a big print magazine, and a small print magazine. It's the same magazine. That's how she KNOWS."))


static func job() -> ShJob: return Lenses.new()


static func uses(s: Story, id: String) -> bool:
	match id:
		"sv_chair":
			var m := Lenses.new()
			var c := Services.num("ey_chart") % CHARTS.size()
			m.chart = c
			var had: float = float(Services.box().get("next_ey", 0.0))
			await Services.work(s, "ey", m, ["Well. That tells me a lot about the machine. I think it was on backwards.", "Good. You've got one eye that's an optimist, and one that isn't.", "Every single one. I'd like to put your eyes in the window. Not like that."], "For looking at things, professionally.")
			if float(Services.box().get("next_ey", 0.0)) != had:
				Services.add("ey_chart")
				s.g.bark(AFTER[c])
		"sv_chart": Services.mull(s, "chart", ["E. F P. T O Z. It's not a word YET.", "The bottom line says \"MADE IN AKRON\". It's the smallest writing in the room. So that's what they don't want READ.", "I closed one eye. I closed the other one. The chart moved. It went LEFT."])
		"sv_frames": Services.mull(s, "frames", ["I tried a pair on. I looked like somebody who RETURNS things.", "Round ones. I looked wise. I said, \"Hmm.\" It WORKED.", "These ones have no glass in them. They're the most honest pair here. They're not promising ANYTHING."])
		"sv_bigeye": Services.mull(s, "bigeye", ["It's an eye the size of a melon. It comes apart. I looked in it. It was looking OUT.", "There's a piece marked \"C\". I put it back. There's a hole marked \"D\". I'm not saying anything.", "We looked at each other for a while. It won. It doesn't have a LID."])
		_: return false
	return true


static func test(_s: Story, bad: Callable) -> void:
	for l: Array in CHARTS: if l.size() != 6: bad.call("a chart's the wrong length")
	var same := 0
	for i in 300:
		var m := Lenses.new({"out": {"pay": 0, "good": 0, "done": 0}})
		m.n = i % 6
		m.deal()
		var a := m.blur[0]
		var b := m.blur[1]
		if a == b: same += 1
		elif absf(a - b) < 0.9: bad.call("two lenses nobody could tell apart: %.1f and %.1f" % [a, b])
		m.free()
	if same < 20 or same > 130: bad.call("%d of 300 are the same" % same)


# ================================================================ "better one... or two?"
class Lenses extends ShJob:
	const HARD := [4.2, 3.4, 2.8, 2.2, 1.8, 1.5] # how far apart they are
	const YES := ["\"Mm-hm.\" She writes something down.", "\"Good. That's what I'd have said.\"", "\"Mm.\" That's a GOOD \"mm\".", "\"Correct. Don't tell the other eye.\""]
	const NOT := ["\"Mm.\" She writes for a long time. It was %s.", "\"Are you sure? ...No, no. It's fine.\" It was %s.", "\"Interesting.\" That's never GOOD. It was %s."]
	const ASKS := ["\"Better one...\nor two?\"", "\"And now?\nOne... or two?\"", "\"Take your time.\nOne, or two?\"", "\"How about...\nthese?\"", "\"Nearly done.\nOne? Or two?\"", "\"Last one.\nIt's a nasty one.\""]
	var chart := 0
	var blur: Array[float] = [0.0, 0.0]

	func many() -> int: return 6
	func box_(i: int) -> Rect2: return Rect2(40, 76, 300, 300) if i == 0 else Rect2(540, 76, 300, 300) if i == 1 else Rect2(350, 396, 180, 54)
	func right() -> int: return 2 if blur[0] == blur[1] else 0 if blur[0] < blur[1] else 1

	func deal() -> void:
		count = 3
		wide = 3
		at_ = 2
		said = ""
		var lo := randf_range(1.0, 2.2)
		var gap: float = HARD[mini(n, 5)] * Settings.by(1.35, 1.0)
		var l := [lo, lo] if n > 0 and randf() < 0.24 else [lo, lo + maxf(gap, 1.0)]
		l.shuffle()
		blur.assign(l)

	## Laid out one, same, two, whatever they're numbered.
	func _input(e: InputEvent) -> void:
		if not ended and t >= 0.2 and wait <= 0.0:
			var to := -1
			if e.is_action_pressed("g_left"): to = 0 if at_ != 1 else 2
			elif e.is_action_pressed("g_right"): to = 1 if at_ != 0 else 2
			elif e.is_action_pressed("g_down"): to = 2
			elif e.is_action_pressed("g_up"): return
			if to >= 0:
				at_ = to
				get_viewport().set_input_as_handled()
				return
		super(e)

	func choose() -> void:
		var hard := n >= 4
		if at_ == right(): served(2 if hard else 1, YES.pick_random(), true)
		else: served(0, NOT.pick_random() % ["one", "two", "the same. They were both the same"][right()], false)

	func smear(c: Vector2, s: String, px: int, r: float) -> void:
		var f := Kit.bold
		var at := c - Vector2(f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x / 2, -px * 0.34)
		for ring_ in 3: for i in 8:
			draw_string(f, at + Vector2.from_angle(i * TAU / 8 + ring_ * 0.4) * r * (ring_ + 1) / 1.6, s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, Color(0.08, 0.08, 0.1, 0.085))

	func _draw() -> void:
		frame("BETTER ONE, OR TWO? %d of %d" % [mini(n + 1, many()), many()], "%s: that one! %s: stop" % [Controls.key("use"), Controls.key("back")])
		var a := area.position
		var word: String = SvEyes.CHARTS[chart][mini(n, 5)]
		for i in 2:
			var c := a + box_(i).get_center()
			draw_circle(c, 150, Color("4a5a64") if at_ != i else UI.GREEN)
			draw_circle(c, 143, Color("22282c"))
			draw_circle(c, 132, Color("f4f0e4"))
			var px := 50
			while Kit.bold.get_string_size(word, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 226.0: px -= 1
			smear(c - Vector2(0, 6), word, px, blur[i])
			smear(c + Vector2(0, 52), "E F P T O Z", 20, blur[i])
			draw_arc(c - Vector2(38, 38), 74, PI * 0.95, PI * 1.35, 16, Color(1, 1, 1, 0.8), 7)
			if wait > 0.0 and right() == i: draw_arc(c, 146, 0, TAU, 48, UI.AMBER, 7)
			middle(a + box_(i).position + Vector2(150, 326), ["ONE", "TWO"][i], 26, UI.AMBER, Kit.bold)
		var q := box_(2)
		draw_rect(Rect2(a + q.position, q.size), Color("2a3238") if at_ != 2 else Color("3a4a44"))
		middle(a + q.get_center() + Vector2(0, 8), "THE SAME", 22, UI.TEXT, Kit.bold)
		if at_ == 2: ring(q)
		if wait > 0.0 and right() == 2: draw_rect(Rect2(a + q.position, q.size), UI.AMBER, false, 5)
		var l: PackedStringArray = ASKS[mini(n, 5)].split("\n")
		for i in l.size(): middle(a + Vector2(440, 196 + i * 26), l[i], 20, UI.TEXT)
		if said != "": middle(a + Vector2(440, 482), said, 21, OK if fine else NO, Kit.hand)
		text(a + Vector2(40, 484), "So far:", 18, UI.DIM)
		var so_far := " ".join(PackedStringArray(SvEyes.CHARTS[chart].slice(0, mini(n + 1, 6))))
		if said == "": text(a + Vector2(100, 484), so_far, 18, UI.TEXT)
		till(Vector2(728, 484))

class_name SvVet
extends RefCounted
## Paws & Effect. Dr. Pawlowski's good with animals and slow with her hands, so somebody has to keep them happy meanwhile. The same thing
## means something else from each of them: a dog's tail and a cat's tail don't speak the same language. In the services' box: nothing of its own.

const INFO := {"name": "Paws & Effect", "sign": "PAWS & EFFECT", "wide": 6.6, "who": "Dr. Pawlowski", "hours": [8, 18, "\"WALK IN. OR BE CARRIED.\""], "stands": [7.4, 4.0, 0],
	"wall": "7a9a5a", "brick": 9, "trim": "d87a3a", "floor": "a8b0a4", "floor_p": 5, "paint": "e0dcc0", "light": "fff8e8", "roof": "4a5a3a",
	"back": ["SHH", 2, ["Something on the other side sneezed. It was a very SMALL sneeze, from very high UP.", "It says \"SHH\". Something in there's asleep. It's SNORING. It's got more than one NOSE.", "I put my ear to it. Something put its ear to the other side."]],
	"shut": "Shut. There's a sign: \"IF IT'S AN EMERGENCY, HOWL.\" I don't think it's for people.", "poor": "You're $%d short. That's all right. So's the ferret.",
	"quiet": "That's everybody, for now. They've all gone home to be told they were brave.",
	"verbs": {"sv_table": "Hold somebody still", "sv_scale": "Get on the scale", "sv_vtwait": "See who's waiting", "sv_vtposter": "Read the poster"}}
const NAMES := {"Dr. Pawlowski": "b8e08a"}
const LOOKS := {"Dr. Pawlowski": {"skin": "e0b090", "hair": "d8d0c0", "hair_style": "pony", "top": "6ab0a0", "legs": "4a6a70", "belly": 0.3, "tall": 1.08}}
const NEWS := {"sv_vt": {"when": ["card", 14], "in": "pudding", "thing": "sv_vt_door", "say": ["A vet", "Paws & Effect. They need somebody the animals will TRUST. I've got one of those faces. I've got mustard on it, but still."], "c": "b8e08a"}}
const FACTS := ["A dog gets a cone so that he can't make it worse. I just get TOLD. I'd sooner have the cone.", "A goat's eyes are sideways. So it can see you coming, and going, and THINKING about it.", "Goats get lonely. It's been measured. They won't say with WHAT.",
	["@Dr. Pawlowski", "Her name's Pawlowski, and she's a vet. She says she never noticed. Nobody never NOTICES."], ["@Dr. Pawlowski", "She's been bitten by nine kinds of animal, and one kind of parent."]]
const HELLO := [["Dr. Pawlowski", "Shh. There's a hen asleep. What've you got?"], ["Norb", "Nothing. I'm not a PATIENT."], ["Dr. Pawlowski", "Have you got two hands?"], ["Norb", "That's a very personal question."], ["Dr. Pawlowski", "I can listen to a heart, or I can keep the animal calm. I can't do both. My last helper was allergic."],
	["Norb", "To WHAT?"], ["Dr. Pawlowski", "To helping. Three dollars for each one that goes home happy. They'll tell you what they want. You've just got to know who's talking."]]
const TALK := [
	[["Norb", "What's the hardest animal?"], ["Dr. Pawlowski", "Tortoise. You can't tell if you've finished."]],
	[["Dr. Pawlowski", "A lady brought in a parrot who'd stopped talking."], ["Norb", "What was wrong with him?"], ["Dr. Pawlowski", "Nothing. He'd finished."]],
	[["Norb", "Could an animal tell you if it came from somewhere ELSE?"], ["Dr. Pawlowski", "They all do. It's the first thing on the form."]],
	[["Dr. Pawlowski", "Man phoned. He says, \"My dog's eaten a clock.\" I says, \"When?\""], ["Norb", "And?"], ["Dr. Pawlowski", "He says, \"I can't tell NOW.\""]],
	[["Norb", "Do they ever thank you?"], ["Dr. Pawlowski", "A goat ate my thank you card once. While I was reading it. I think it was from him."]]]
const ANSWERS := ["Say its name", "Look away", "Scratch its back", "Offer a snack"] # up, right, down, left
## Who's on the table: [name, what it is, what it does, and which of those it's after].
const PATIENTS := [
	["Duchess", "cat", [["Her tail's swishing.", 1], ["She blinked, very slowly.", 0], ["She's leaning on your arm.", 2], ["Her ears are up.", 3]]],
	["Biscuit", "dog", [["His tail's wagging.", 2], ["He's showing you his paw.", 3], ["He's tilted his head.", 0], ["He's gone very stiff.", 1]]],
	["Henrietta", "hen", [["She's fluffed right up.", 1], ["She's pecking your sleeve.", 3], ["She said \"bok?\"", 0], ["She's sitting down.", 2]]],
	["Speedy", "tortoise", [["His head's gone in.", 1], ["His neck's coming out.", 2], ["He's taken a step.", 0], ["His mouth's open.", 3]]],
	["Milton", "goat", [["He's put his head down.", 1], ["He's eating your button.", 3], ["He's yelled.", 0], ["His tail's up.", 2]]],
	["Captain", "parrot", [["He's fluffed right up.", 2], ["He said \"HELLO\".", 0], ["He's walking sideways.", 1], ["He's biting the table.", 3]]]]


static func inside(p: Place, x: int, z: int) -> void:
	p.put("sv_table", x + 4.6, z + 4.6, 0, {}, Services.u("sv_table", "The table"))
	p.put("bar", x + 7.6, z + 5.2, 0, {"w": 2.2, "c": "d87a3a", "wood": 1})
	p.put("sv_vtwait", x + 1.4, z + 7.1, 180, {}, Services.u("sv_vtwait", "Who's waiting"))
	p.put("sv_scale", x + 0.7, z + 4.6, 90, {}, Services.u("sv_scale", "A big scale"))
	p.put("poster", x + 6.0, z + 3.06, 0, {"c": "5a7a8a", "t": "KNOW YOUR\nGOAT", "px": 0.13}, Services.u("sv_vtposter", "A poster", "", 1.9).merged({"free": true}))


static func job() -> ShJob: return Still.new()


static func uses(s: Story, id: String) -> bool:
	match id:
		"sv_table": await Services.work(s, "vt", Still.new(), ["They're fine. They're all up on the filing cabinet, but they're fine.", "Good hands. A bit of hurt pride, and most of that was yours.", "Not a scratch on you. Do you know how long it's been since I said that to somebody?"], "For bedside manners.")
		"sv_scale": Services.mull(s, "scale", ["It says I'm a \"LARGE BREED\". I am. I'm proud of it.", "I stood on it with one foot. I'm half a pony.", "It goes up to a cow. I've got room to GROW."])
		"sv_vtwait": Services.mull(s, "vtwait", ["There's something in the middle box. It's looking at me through one hole. I moved. It changed HOLES.", "One of them's purring. One of them's growling. It's the same one.", "\"THIS WAY UP.\" The arrow's pointing at the floor. Whoever's in there disagrees, QUIETLY."])
		"sv_vtposter": Services.mull(s, "vtposter", ["\"KNOW YOUR GOAT.\" There's a diagram. It's got a front, a back, and a warning.", "The bottom corner's been eaten. It's the part about CHEWING."])
		_: return false
	return true


static func test(_s: Story, bad: Callable) -> void:
	for q: Array in PATIENTS:
		var l: Array = q[2].map(func(w: Array) -> int: return w[1])
		l.sort()
		if l != [0, 1, 2, 3]: bad.call(q[0] + " doesn't want one of each")


# ================================================================ one hand on somebody
class Still extends ShJob:
	const OOPS := ["No. NO. That's the opposite.", "That's what a DOG would want.", "They all think I'M the patient.", "Wrong. There's fur on the ceiling."]
	const ACTS := ["g_up", "g_right", "g_down", "g_left"]
	var them: Array = []
	var card := true # still reading what they're like
	var turn := 0
	var tell := -1
	var left_ := 1.0
	var upset := 0
	var pause := 0.0
	var good_ := false
	var hop := 0.0

	func many() -> int: return 3
	func each() -> int: return 6
	func rolls() -> Array: return []
	func who() -> Array: return PATIENTS[them[mini(n, them.size() - 1)]]
	func box_(i: int) -> Rect2: return [Rect2(320, 66, 240, 50), Rect2(616, 220, 240, 50), Rect2(320, 404, 240, 50), Rect2(24, 220, 240, 50)][i]

	func deal() -> void:
		if them.is_empty():
			them = range(PATIENTS.size())
			them.shuffle()
		card = true
		turn = 0
		upset = 0
		said = ""
		tell = -1

	func ask() -> void:
		var was := tell
		while tell == was: tell = randi() % 4
		left_ = 1.0
		pause = 0.0

	func secs() -> float: return Settings.by(6.0, 3.8) - turn * Settings.by(0.1, 0.22)

	func answer(i: int) -> void:
		good_ = i == int(who()[2][tell][1])
		pause = 0.55 if good_ else 1.3
		hop = 1.0
		if good_: Sound.play("good" if turn == each() - 1 else "tick", -8.0)
		else:
			upset += 1
			said = "Too slow. There was a MOMENT, and it's gone." if i < 0 else OOPS.pick_random()
			Sound.play("bonk", -8.0)

	func step(dt: float) -> void:
		super(dt)
		hop = move_toward(hop, 0.0, dt * 2.5)
		if ended or wait > 0.0 or card: return
		if pause > 0.0:
			pause -= dt
			if pause > 0.0: return
			said = ""
			turn += 1
			if upset >= 3: served(0, "%s is behind the filing cabinet now." % who()[0], false)
			elif turn >= each(): served(3 - upset, "All done. %s goes home %s. $%d." % [who()[0], ["happy", "mostly happy", "thinking about it"][upset], 3 - upset], upset == 0)
			else: ask()
			return
		left_ -= dt / secs()
		if left_ <= 0.0: answer(-1)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			end(0.0)
			return
		if wait > 0.0:
			super(e)
			return
		if card:
			if pressed(e):
				card = false
				ask()
				get_viewport().set_input_as_handled()
			return
		if pause > 0.0: return
		for i in 4:
			if e.is_action_pressed(ACTS[i]) or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT and box_(i).has_point(mouse_at(e) - area.position):
				answer(i)
				get_viewport().set_input_as_handled()
				return

	func oval(c: Vector2, r: Vector2, col: Color) -> void:
		var l := PackedVector2Array()
		for i in 28: l.append(c + Vector2(cos(i * TAU / 28) * r.x, sin(i * TAU / 28) * r.y))
		draw_colored_polygon(l, col)

	func eyes(c: Vector2, gap: float, r := 6.0) -> void:
		for x: float in [-gap, gap]:
			draw_circle(c + Vector2(x, 0), r, Color.WHITE)
			draw_circle(c + Vector2(x + (0.0 if upset else 1.0), 1), r * (0.35 if upset > 1 else 0.55), Color("1a1a1e"))
			if upset: draw_line(c + Vector2(x * 1.7, -r - 5), c + Vector2(x * 0.5, -r - 1), Color("1a1a1e"), 3)

	func animal(kind: String, c: Vector2) -> void:
		c.y -= absf(sin(hop * PI)) * 12.0
		c.x += sin(t * 42.0) * upset * 0.8
		var tail := sin(t * (4.0 + upset * 3.0)) * 12.0
		match kind:
			"cat":
				var k := Color("b8a8c0")
				draw_polyline(PackedVector2Array([c + Vector2(48, 30), c + Vector2(84, 14), c + Vector2(80 + tail, -34)]), k.darkened(0.1), 13)
				oval(c + Vector2(4, 26), Vector2(56, 40), k)
				for x: float in [-1.0, 1.0]: draw_colored_polygon(PackedVector2Array([c + Vector2(-22 + x * 34, -36), c + Vector2(-22 + x * 30, -76), c + Vector2(-22 + x * 8, -56)]), k)
				oval(c + Vector2(-22, -28), Vector2(38, 32), k.lightened(0.08))
				eyes(c + Vector2(-22, -32), 14, 7)
				draw_circle(c + Vector2(-22, -18), 4, Color("e08a9a"))
				for x: float in [-1.0, 1.0]: for y: float in [-3.0, 3.0]: draw_line(c + Vector2(-22 + x * 12, -16 + y), c + Vector2(-22 + x * 44, -18 + y * 3), Color.WHITE, 1.5)
			"dog":
				var k := Color("c8925a")
				draw_line(c + Vector2(50, 14), c + Vector2(78 + tail, -20), k, 12)
				oval(c + Vector2(6, 26), Vector2(60, 40), k)
				oval(c + Vector2(-24, -26), Vector2(38, 36), k.lightened(0.08))
				for x: float in [-1.0, 1.0]: oval(c + Vector2(-24 + x * 38, -20), Vector2(12, 28), k.darkened(0.3))
				eyes(c + Vector2(-24, -36), 14)
				oval(c + Vector2(-24, -12), Vector2(20, 15), Color("f0dcc0"))
				oval(c + Vector2(-24, -20), Vector2(9, 6), Color("1a1a1e"))
				if upset == 0: oval(c + Vector2(-20, 3), Vector2(6, 9), Color("e87a8a"))
			"hen":
				var k := Color("d8d0c4")
				for i in 3: oval(c + Vector2(56 + i * 6, -10 - i * 12 + tail * 0.3), Vector2(16, 9), Color("8a5a3a"))
				oval(c + Vector2(6, 16), Vector2(62, 46), k)
				oval(c + Vector2(16, 18), Vector2(32, 22), k.darkened(0.12))
				oval(c + Vector2(-34, -34), Vector2(24, 26), k.lightened(0.1))
				for i in 3: draw_circle(c + Vector2(-46 + i * 11, -62), 8, Color("d83a34"))
				draw_colored_polygon(PackedVector2Array([c + Vector2(-54, -38), c + Vector2(-76, -30), c + Vector2(-54, -24)]), Color("e8a030"))
				draw_circle(c + Vector2(-50, -18), 7, Color("d83a34"))
				eyes(c + Vector2(-36, -40), 9, 6)
			"tortoise":
				var k := Color("9aa860")
				for x: float in [-34.0, 34.0]: oval(c + Vector2(x, 54), Vector2(14, 13), k)
				var out := -72.0 if upset < 2 else -46.0
				draw_line(c + Vector2(-34, 24), c + Vector2(out, 8), k, 22)
				oval(c + Vector2(out, 4), Vector2(22, 18), k.lightened(0.08))
				eyes(c + Vector2(out - 2, -2), 8, 5)
				oval(c + Vector2(4, 14), Vector2(62, 46), Color("6a5a34"))
				for q: Vector2 in [Vector2(4, 0), Vector2(-26, 14), Vector2(34, 14), Vector2(4, 32)]: oval(c + q, Vector2(15, 11), Color("8a7a48"))
			"goat":
				var k := Color("e4e0d8")
				for x: float in [-26.0, -6.0, 24.0, 42.0]: draw_line(c + Vector2(x, 30), c + Vector2(x, 66), k.darkened(0.15), 9)
				draw_line(c + Vector2(56, 0), c + Vector2(70, -16 + tail * 0.4), k, 11)
				oval(c + Vector2(8, 16), Vector2(56, 32), k)
				for x: float in [-1.0, 1.0]:
					draw_arc(c + Vector2(-36 + x * 16, -56), 18, PI * 1.0, PI * 1.6, 12, Color("8a7a60"), 8)
					oval(c + Vector2(-36 + x * 32, -30), Vector2(15, 7), k.darkened(0.12))
				oval(c + Vector2(-36, -26), Vector2(23, 34), k.lightened(0.05))
				for x: float in [-12.0, 12.0]:
					draw_circle(c + Vector2(-36 + x, -34), 7, Color("e8c84a"))
					draw_rect(Rect2(c + Vector2(-41 + x, -36), Vector2(10, 4)), Color("1a1a1e"))
				draw_colored_polygon(PackedVector2Array([c + Vector2(-44, 4), c + Vector2(-28, 4), c + Vector2(-36, 28)]), k.darkened(0.1))
			"parrot":
				var k := Color("3aa85a")
				for i in 3: draw_line(c + Vector2(14, 40), c + Vector2(28 + i * 9 + tail * 0.3, 78), Color(["d83a34", "3a6ad8", "e8c84a"][i]), 9)
				oval(c + Vector2(4, 14), Vector2(38, 48), k)
				oval(c + Vector2(20, 16), Vector2(20, 36), Color("3a6ad8"))
				oval(c + Vector2(-6, -40), Vector2(32, 30), Color("d83a34"))
				oval(c + Vector2(-10, -40), Vector2(20, 14), Color("f4f0e4"))
				eyes(c + Vector2(-10, -42), 9, 6)
				draw_colored_polygon(PackedVector2Array([c + Vector2(-32, -44), c + Vector2(-50, -20), c + Vector2(-24, -22)]), Color("3a3438"))

	func _draw() -> void:
		if them.is_empty(): return
		frame("HOLD STILL: %d of %d" % [mini(n + 1, many()), many()], ("%s: ready! %s: stop" % [Controls.key("use"), Controls.key("back")]) if card else "Do what it's asking for! %s: stop" % Controls.key("back"))
		var a := area.position
		var q := who()
		var c := a + (Vector2(210, 286) if card else Vector2(440, 270))
		draw_rect(Rect2(c + Vector2(-120, 70), Vector2(240, 14)), Color("8a9aa0"))
		animal(q[1], c)
		if card:
			middle(c + Vector2(0, -130), "%s, a %s" % [q[0], q[1]], 28, UI.AMBER, Kit.bold)
			text(a + Vector2(420, 112), "What it means, from a %s:" % q[1], 21, UI.TEXT, Kit.bold)
			for i in 4:
				text(a + Vector2(420, 160 + i * 68), q[2][i][0], 21, UI.TEXT)
				text(a + Vector2(440, 187 + i * 68), ANSWERS[q[2][i][1]], 21, UI.GREEN, Kit.bold)
			text(a + Vector2(420, 452), "It's not the same for the next one.", 18, UI.DIM)
			till(Vector2(728, 484))
			return
		for i in 4:
			var r := Rect2(a + box_(i).position, box_(i).size)
			var on := pause > 0.0 and i == int(q[2][maxi(tell, 0)][1])
			draw_rect(r, Color("2a3036"))
			draw_rect(r, UI.AMBER if on else UI.LINE, false, 4.0 if on else 1.5)
			middle(r.get_center() + Vector2(0, 7), ANSWERS[i], 21, UI.TEXT, Kit.bold)
			var d: Vector2 = [Vector2.UP, Vector2.RIGHT, Vector2.DOWN, Vector2.LEFT][i]
			var tip: Vector2 = r.get_center() - d * (Vector2(136, 42) if i % 2 else Vector2(0, 34)) - d * 6.0
			draw_colored_polygon(PackedVector2Array([tip + d * 9, tip + d.orthogonal() * 9 - d * 5, tip - d.orthogonal() * 9 - d * 5]), UI.DIM)
		if tell >= 0 and wait <= 0.0:
			middle(a + Vector2(440, 174), q[2][tell][0], 25, UI.AMBER, Kit.bold)
			bar(a + Vector2(340, 372), 200, left_, OK if left_ > 0.35 else NO)
		if said != "": middle(a + Vector2(440, 482), said, 21, OK if fine and wait > 0.0 else NO, Kit.hand)
		for i in 3:
			draw_circle(a + Vector2(44 + i * 32, 476), 11, Color("5a2a2a") if i < upset else OK)
			if i < upset: draw_line(a + Vector2(37 + i * 32, 469), a + Vector2(51 + i * 32, 483), NO, 3)
		if said == "": middle(a + Vector2(440, 482), "%d more to go" % (each() - turn), 18, UI.DIM)
		till(Vector2(728, 484))

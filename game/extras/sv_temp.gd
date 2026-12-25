class_name SvTemp
extends RefCounted
## For Now: the temp agency. Whoever's behind the desk is a temp, and it's their first day, and tomorrow it's somebody else's. They send
## Norb out for an afternoon at a time to somewhere that has a lot of paper. The last rule on the wall beats the ones before it.
## In the services' box: tm_sent (how many afternoons), tm_to (where the next one is).

const INFO := {"name": "For Now", "sign": "FOR NOW", "wide": 4.6, "who": ["Muriel", "Terry", "Tess", "Chet"], "hours": [8, 17, "\"NOTHING IS FOREVER. ASK ABOUT TUESDAYS.\""], "stands": [7.2, 2.4, 0],
	"wall": "9a94a8", "brick": 9, "trim": "5a4a8a", "floor": "7a7a8a", "floor_p": 4, "paint": "dcd8e4", "light": "eef0ff", "roof": "4a4858",
	"shut": "Shut. The sign says \"BACK SOON\". It doesn't say WHO.", "poor": "You're $%d short. I think. It's my first day.",
	"quiet": "There's nothing in the tray. Is there meant to be something in the tray? It's my first day.",
	"verbs": {"sv_slips": "Take an afternoon's work", "sv_tmchairs": "Look at the chairs", "sv_tmplant": "Look at the plant", "sv_tmwall": "Employee of the month"}}
const NAMES := {"Muriel": "c8b8f0", "Terry": "c8b8f0", "Tess": "c8b8f0", "Chet": "c8b8f0"}
const LOOKS := {"Muriel": {"skin": "e8c0a8", "hair": "e0dcd8", "hair_style": "bun", "top": "8a6aa8", "legs": "4a4450", "glasses": "8a3a5a", "tall": 0.9}, "Terry": {"skin": "a87450", "hair": "2a2220", "hair_style": "short", "beard": "tache", "top": "e8e8ec", "tie": "5a4a8a", "legs": "3a3a48", "tall": 1.03},
	"Tess": {"skin": "e4b090", "hair": "e0b850", "hair_style": "long", "top": "5a8ab0", "legs": "3a3a48", "tall": 0.99}, "Chet": {"skin": "d8a888", "hair": "8a5a3a", "hair_style": "spike", "top": "c8b8a0", "tie": "a83a3a", "legs": "5a5048", "belly": 0.5, "tall": 0.97}}
const NEWS := {"sv_tm": {"when": ["card", 16], "in": "pudding", "thing": "sv_tm_door", "say": ["A temp agency", "For Now. It's a job, but only for an AFTERNOON. That's the right amount of job."], "c": "c8b8f0"}}
const FACTS := ["Somebody invented the paper clip, and everybody else just went ALONG with it.", ["@Muriel", "It's her first day. She was very good at it."], ["@Terry", "It's his first day. The mug says \"TERRY\". So does the one under it. How many Terrys have there BEEN?"], ["@Tess", "It's her first day. She found the light switch. She's MANAGEMENT material."], ["@Chet", "It's his first day. He asked me where the bathroom was. I KNEW. That's power."]]
const HELLO := [["*", "Hello! Welcome to For Now. It's my first day."], ["Norb", "Who was here YESTERDAY?"], ["*", "I don't know. They left a note. It says, \"Good luck. It was my first day.\""], ["Norb", "...So who RUNS it?"], ["*", "I think it's a temp."],
	["*", "Would you like some work? It's only an afternoon. Somebody's got paper, and the paper's in the wrong trays."], ["Norb", "I don't have a job. On PRINCIPLE."], ["*", "It's not a job. It says here it's an \"assignment\"."], ["Norb", "...Go ON."]]
const TALK := [
	[["Norb", "What happens at five o'clock?"], ["*", "I go home."], ["Norb", "And who comes back?"], ["*", "...Oh. Nobody's said."]],
	[["*", "There's a form for quitting. I found forty of them. They're all blank."], ["Norb", "They left before they could FILL them in."]],
	[["*", "A man called. He wants somebody to stand next to him at a wedding."], ["Norb", "To do WHAT?"], ["*", "To be shorter."]],
	[["Norb", "Is there anything PERMANENT here?"], ["*", "The marker. I found out on the whiteboard."]],
	[["*", "I've been here since eight. I'm the longest serving member of staff."], ["Norb", "How does it FEEL?"], ["*", "Lonely, at the top. The chair's nice."]]]
## Where the paper is: [the place, what the three trays are for, how it went].
const OFFICES := [
	["The Bureau of Lost Umbrellas", ["WET", "INSIDE OUT", "DRY"], "There were nine hundred umbrellas. It rained on the way home. I didn't say ANYTHING."],
	["The Department of Benches", ["SIT", "LEAN", "DON'T"], "They're putting one more in, somewhere. I know where. I've signed a THING."],
	["Pudding Power & Light, Lost Socks", ["LEFT", "UNKNOWN", "RIGHT"], "It's an electric company. It's got a sock department. Nobody there thinks it's STRANGE."],
	["The Office of Small Bridges", ["OVER", "UNDER", "NEITHER"], "\"Neither\" was the biggest pile. I don't want to talk about it."],
	["The County Echo Registry", ["LOUD", "LOUD", "LOUD"], "I asked where to sign out. Somebody said, \"OUT.\" There was nobody THERE."],
	["The Committee on Committees", ["YES", "LATER", "NO"], "They're forming a group to look into it. They asked if I was free. I'm never FREE."]]


static func inside(p: Place, x: int, z: int) -> void:
	p.put("bar", x + 7.2, z + 3.4, 0, {"w": 3.0, "c": "5a4a8a", "wood": 1})
	p.put("nowserving", x + 7.2, z + 0.1, 0, {"t": "YOU?"}, {"free": true})
	p.put("sv_slips", x + 2.6, z + 0.5, 0, {}, Services.u("sv_slips", "The wall of slips"))
	p.put("sv_tmwall", x + 0.1, z + 3.4, 90, {}, Services.u("sv_tmwall", "Employee of the month", "", 1.9).merged({"free": true}))
	p.put("sv_tmchairs", x + 2.2, z + 6.9, 180, {}, Services.u("sv_tmchairs", "Four chairs"))
	p.put("plant", x + 9.4, z + 6.9, 0, {}, Services.u("sv_tmplant", "The plant"))
	p.put("filing", x + 4.9, z + 0.5, 0)


static func job() -> ShJob: return Trays.new()


static func uses(s: Story, id: String) -> bool:
	match id:
		"sv_slips":
			var m := Trays.new()
			var k := Services.num("tm_sent") % OFFICES.size()
			m.office = k
			var had: float = float(Services.box().get("next_tm", 0.0))
			await Services.work(s, "tm", m, ["They called. They asked if you were a joke. I said it's my first day.", "They called. They said \"adequate\". I wrote it on the wall!", "They called. They want to know if you'd like to stay. FOREVER. I said that's not really what we do."], "For one afternoon.")
			if float(Services.box().get("next_tm", 0.0)) != had:
				Services.add("tm_sent")
				s.g.bark(OFFICES[k][2])
		"sv_tmchairs": Services.mull(s, "tmchairs", ["Four chairs. None of them match. They were only meant to be here till FRIDAY.", "I sat down. I felt like I should be going somewhere. That's a very good chair, for what they DO here.", "There's a coat on this one. It's got a name tag in it. It says \"HELLO, I'M\"."])
		"sv_tmplant": Services.mull(s, "tmplant", ["It's plastic. It's been here longer than anybody. It ought to be in CHARGE.", "Somebody's been watering it. It's PLASTIC. It's wet, plastic, and very loved."])
		"sv_tmwall": Services.mull(s, "tmwall", ["\"EMPLOYEE OF THE MONTH.\" It's a mirror. ...It's an HONOR. I'd like to thank my mother.", "It's a mirror. I've won AGAIN. I'm starting to think it's fixed."])
		_: return false
	return true


static func test(_s: Story, bad: Callable) -> void:
	var seen := {}
	for i in 40:
		var m := Trays.new({"out": {"pay": 0, "good": 0, "done": 0}})
		m.begin()
		for k in m.many():
			m.n = k
			m.deal()
			seen["%d %d" % [m.rules(), m.right()]] = true
			if m.changes(k) and m.right() != m.TRAY[m.rules() - 1]: bad.call("a new rule, and nothing to try it on")
		m.free()
	for r in [1, 2, 3, 4]: for y in 3: if not seen.has("%d %d" % [r, y]): bad.call("nothing goes in tray %d with %d rules" % [y, r])


# ================================================================ in, out, and the other one
class Trays extends ShJob:
	const COLORS := [["WHITE", "f0ece0"], ["BLUE", "a8c8e8"], ["PINK", "f0b8c8"]]
	const ACTS := ["g_left", "g_up", "g_right"]
	const MORE := ["", "A STAMP on it", "A COFFEE RING on it", "UPSIDE DOWN"]
	const FROM := [0, 5, 10, 14] # which paper brings in the next rule
	var office := 0
	var by_color := [0, 1, 2] # which tray each color goes in
	var TRAY := [0, 0, 0, 0] # and each of the rules after that
	var paper := {}
	var pause := 0.0
	var hit := false
	var went := 0
	var left_ := 1.0

	func many() -> int: return 18
	func rolls() -> Array: return []
	func box_(i: int) -> Rect2: return Rect2(30 + i * 150, 66, 136, 62)
	func rules() -> int: return FROM.filter(func(k: int) -> bool: return n >= k).size()
	func changes(k: int) -> bool: return k > 0 and k in FROM

	func begin() -> void:
		by_color.shuffle()
		for i in range(1, 4): TRAY[i] = randi() % 3 if i == 1 else (TRAY[i - 1] + 1 + randi() % 2) % 3 # not the same as the one it beats
		deal()

	func has(k: int) -> bool: return bool(paper.get(["", "stamp", "ring", "over"][k], false))

	func right() -> int:
		for k in range(rules() - 1, 0, -1): if has(k): return TRAY[k]
		return by_color[paper.color]

	## One that's just got its rule always has something to do with it. What there isn't a rule for yet does turn up. It doesn't matter.
	func deal() -> void:
		var r := rules()
		paper = {"color": randi() % 3, "stamp": randf() < 0.36, "ring": r > 1 and randf() < 0.34, "over": r > 3 and randf() < 0.3, "tilt": randf_range(-4.0, 4.0), "n": randi() % 900 + 100}
		if changes(n): paper[["", "stamp", "ring", "over"][r - 1]] = true
		if changes(n): for k in range(r, 4): paper[["", "stamp", "ring", "over"][k]] = false
		left_ = 1.0
		pause = 0.0
		said = ""

	func secs() -> float: return Settings.by(7.0, 4.4) * (1.6 if changes(n) or n == 0 else 1.0)

	func put_(i: int) -> void:
		hit = i == right()
		went = maxi(i, 0)
		o.out.good += int(hit)
		o.out.pay = int(o.out.good) / 3
		pause = 0.4 if hit else 1.4
		Sound.play("paper" if hit else "bonk", -8.0)
		if not hit: said = ("Too slow. " if i < 0 else "") + "That was one for %s." % name_(right())

	func name_(i: int) -> String: return "%s, %s" % [["left", "up", "right"][i], SvTemp.OFFICES[office][1][i]]

	func auto() -> void:
		o.out.merge({"pay": 5, "good": many() - 2, "done": many()}, true)
		end()

	func step(dt: float) -> void:
		if ended: return
		if pause > 0.0:
			pause -= dt
			if pause > 0.0: return
			n += 1
			o.out.done = n
			if n >= many():
				n = many() - 1
				end(1.0 if o.out.good * 2 > many() else 0.0)
			else: deal()
			return
		left_ -= dt / secs()
		if left_ <= 0.0: put_(-1)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			end(0.0)
			return
		if pause > 0.0: return
		for i in 3:
			if e.is_action_pressed(ACTS[i]) or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT and box_(i).has_point(mouse_at(e) - area.position):
				put_(i)
				get_viewport().set_input_as_handled()
				return

	func _draw() -> void:
		if paper.is_empty(): return
		frame("AN AFTERNOON'S WORK: %d of %d" % [mini(n + 1, many()), many()], "Left, up or right: which tray? %s: stop" % Controls.key("back"))
		var a := area.position
		for i in 3:
			var r := Rect2(a + box_(i).position, box_(i).size)
			draw_rect(r, Color("3a3448"))
			var on := pause > 0.0 and i == right()
			draw_rect(r, (OK if hit else UI.AMBER) if on else UI.LINE, false, 4.0 if on else 1.5)
			middle(r.position + Vector2(68, 26), SvTemp.OFFICES[office][1][i], 19, UI.TEXT, Kit.bold)
			middle(r.position + Vector2(68, 51), ["(left)", "(up)", "(right)"][i], 17, UI.DIM)
		# the paper
		var c := a + Vector2(248, 318)
		if pause > 0.0 and hit: c = c.lerp(a + box_(went).get_center(), 1.0 - pause / 0.4)
		var k := 1.0 - 0.75 * (1.0 - pause / 0.4) if pause > 0.0 and hit else 1.0
		draw_set_transform(c, deg_to_rad(paper.tilt + (180.0 if paper.over else 0.0)), Vector2(k, k))
		draw_rect(Rect2(-86, -112, 180, 232), Color(0, 0, 0, 0.35))
		draw_rect(Rect2(-90, -116, 180, 232), Color(COLORS[paper.color][1]))
		var ink := Color("4a4650")
		draw_string(Kit.bold, Vector2(-74, -84), "FORM %d" % paper.n, HORIZONTAL_ALIGNMENT_LEFT, -1, 24, ink)
		for i in 9: draw_line(Vector2(-74, -58 + i * 18), Vector2(72 - (i * 37 + int(paper.n)) % 40, -58 + i * 18), Color(ink, 0.45), 3)
		if paper.ring:
			draw_arc(Vector2(-34, 58), 33, 0.3, TAU, 32, Color("8a5a34"), 6)
			draw_circle(Vector2(8, 96), 4, Color("8a5a34"))
		if paper.stamp:
			draw_rect(Rect2(0, -38, 82, 40), Color("c83a3a"), false, 4)
			draw_string(Kit.bold, Vector2(9, -10), "PAID?", HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("c83a3a"))
		draw_set_transform(Vector2.ZERO)
		if pause <= 0.0: bar(a + Vector2(148, 452), 200, left_, OK if left_ > 0.35 else NO)
		# the rules
		text(a + Vector2(500, 88), SvTemp.OFFICES[office][0], 20 if SvTemp.OFFICES[office][0].length() < 32 else 18, UI.AMBER, Kit.bold)
		for i in 3:
			draw_rect(Rect2(a + Vector2(500, 108 + i * 32), Vector2(24, 24)), Color(COLORS[i][1]))
			text(a + Vector2(536, 127 + i * 32), "%s goes %s" % [COLORS[i][0], name_(by_color[i])], 18, UI.TEXT)
		for i in range(1, rules()):
			var y := 218 + (i - 1) * 62
			var new := changes(n) and i == rules() - 1
			if new: draw_rect(Rect2(a + Vector2(490, y - 6), Vector2(370, 58)), Color("3a3a24"))
			text(a + Vector2(500, y + 17), ("NEW: " if new else "BUT: ") + MORE[i], 19, UI.AMBER, Kit.bold)
			text(a + Vector2(500, y + 42), "goes %s, whatever else it is" % name_(TRAY[i]), 18, UI.TEXT)
		if rules() > 2: text(a + Vector2(500, 424), "The lowest one that fits is the one that counts.", 17, UI.DIM)
		if said != "": text(a + Vector2(500, 456), said, 19, NO)
		text(a + Vector2(500, 484), "Right so far: %d" % int(o.out.good), 18, UI.DIM)
		till(Vector2(728, 484))

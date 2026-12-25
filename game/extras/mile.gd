class_name Mile
extends RefCounted
## The treadmill's been a coat rack since he moved it, and it's got 0.4 miles on it. He can do a tenth of a mile a day (a page of
## the pad in today.gd, supper to supper). There's something to say about every tenth of the first one, and Mom hears about it through the floor.
##
## Extras.box("mile"): "n" tenths he's done himself, "day" the page he last went on it

const KEEPS := ["mile"]
const MEDALS := {"ml_one": ["One Whole Mile", "It's five thousand two hundred and eighty feet. Both of them were mine.", "Get the treadmill up to one mile."]}
const HATS := [["ml_band", "The Sweatband", "It goes under the hat. That's what makes me a DUAL athlete.", "won"]]
const FACTS := ["A treadmill was a punishment, once. They'd put you on it for stealing. Now it's thirty dollars a month, and you have to bring a towel.",
	["basement", "A mile's a thousand Roman steps. They had shorter legs, and more to run AWAY from."], "You burn more energy thinking about running than you'd think. I've thought about it since 1996."]
const START := 4 # tenths, from moving it
const SAID := {5: "Zero point five. I'm halfway. To something.", 6: "Point six. I've got a stitch. I'm going to give it a name.", 7: "Point seven. My legs have started talking to each other.",
	8: "Point eight. If this thing were outdoors, I'd be at the BANK by now.", 9: "Point nine. I can see it from here. It's a number, but I can SEE it.", 10: ""}
const LATER := ["That's another tenth. I'm practically at the porch.", "I'd like it noted that I didn't hold on. Much.", "I went a tenth of a mile, and I'm still here. Explain that.", "The belt squeaks on my left foot. It's on the RIGHT's side.", "That's going on the board. Under \"SIGHTINGS\"."]
const TODAY := ["I've been. The legs want it in writing before they go again.", "Once a day. That's what the box said. The box is where I keep my scarves.", "It's cooling down. We both are."]
const WHOLE := [["Norb", "One. One point zero."], ["Mom", "[From upstairs.] Norbert? Has the washer stopped?"], ["Norb", "That was ME, Mother!"], ["Mom", "What was, hon?"], ["Norb", "I've gone a MILE!"], ["Mom", "...Well, come back in time for supper!"]]


static func box() -> Dictionary: return Extras.box("mile")
static func num(k: String) -> int: return int(box().get(k, 0))
static func ready() -> bool: return Today.ready() and Today.num("day") > 0
static func fresh() -> bool: return ready() and num("day") != Today.num("day")
static func total() -> String: return "%.1f" % ((START + num("n")) / 10.0)
static func medal(_id: String) -> bool: return START + num("n") >= 10
static func left() -> Array: return [["Tenths of a mile, indoors", mini(START + num("n"), 10), 10, "There's a treadmill under the coats. One tenth a day.", "There's a treadmill in the basement. It's got coats on it."]] if ready() else []
static func verb(id: String) -> String: return "Go a tenth of a mile" if id == "treadmill" and G.place == "basement" and fresh() and Game.me.story.cases_open() else ""


static func use(s: Story, id: String) -> bool:
	if id != "treadmill" or G.place != "basement" or not ready() or not s.cases_open(): return false
	var g := s.g
	if not fresh():
		g.bark("Lifetime total: %s miles. %s" % [total(), TODAY[num("n") % TODAY.size()]])
		return true
	if G.fizz < 0.3:
		g.bark("Not on an empty tank. I'll have a soda first. Athletes call that loading.")
		return true
	var m := Belt.new({"n": START + num("n")})
	if await g.play(m) < 0.5: return true
	box().merge({"n": num("n") + 1, "day": Today.num("day")}, true)
	G.fizz = maxf(0.1, G.fizz - 0.2)
	G.nerve = 1.0
	var t := START + num("n")
	if t == 10:
		await Workshop.say(s, WHOLE)
		G.points += 1
		await s._new_hat("ml_band")
	else: g.bark(SAID.get(t, LATER[t % LATER.size()]))
	Medals.give(g)
	Today.look(g)
	G.save()
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "ml_band": return false
	m.cyl(Vector3(0, y - 0.05, 0), 0.215, 0.215, 0.075, Color("d84a4a"), 10, 0, 18).cyl(Vector3(0, y - 0.025, 0), 0.218, 0.218, 0.022, Color("f4f0e6"), 10, 0, 18)
	return true


class Belt extends Mini:
	## Left, right, left, right. Not fast: in time. It speeds up a little when he's steady, and the last few steps are downhill.
	const FAR := 26 # steps in a tenth of a mile, the way he does it
	var steps := 0
	var foot := 0 # which one's next
	var due := 0.0 # till the next step ought to land
	var gap := 0.62
	var back := 0.0 # how far down the belt he's drifted, 0 to 1
	var hop := 0.0
	var said := ""
	var said_t := 0.0
	var falls := 0 # it's more forgiving each time it's put him down
	const LINES := {8: "\"That's eight. I'm in the ZONE. It's a small zone.\"", 14: "\"The coats are watching. They're IMPRESSED.\"", 20: "\"Is that me BREATHING? It sounds like a man with a plan.\""}

	func begin() -> void: due = gap

	func auto() -> void:
		if due < 0.05: _tread(foot)

	func wide() -> float: return Settings.by(0.24, 0.17) * (1.5 if o.get("help", false) else 1.0) * (1.0 + 0.2 * mini(falls, 4))

	func step(dt: float) -> void:
		due -= dt
		hop = maxf(0.0, hop - dt * 4.0)
		said_t -= dt
		if due < -wide() - 0.05: # he's missed one: the belt takes him back a bit
			_slip(0.13)
			due += gap
			foot = 1 - foot
		if back >= 1.0:
			falls += 1
			back = 0.45 # off the end, and on again. It costs him a few steps, not the day
			steps = maxi(0, steps - 5)
			Sound.play("thud")
			_say("\"I've been put DOWN. Gently. By a MACHINE.\"")

	func _say(t_: String) -> void:
		said = t_
		said_t = 2.6

	func _slip(k: float) -> void:
		back = minf(1.0, back + k)
		Sound.play("squeak", -8.0)

	func _tread(which: int) -> void:
		if which == foot and absf(due) <= wide():
			steps += 1
			hop = 1.0
			back = maxf(0.0, back - 0.05)
			Sound.play("step" if absf(due) > 0.07 else "tick", -4.0)
			gap = lerpf(0.62, 0.44, float(steps) / FAR)
			due += gap
			foot = 1 - foot
			if LINES.has(steps): _say(LINES[steps])
			if steps >= FAR:
				Sound.play("ding")
				end(1.0)
		else: _slip(0.07)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3 or robot: return
		if e.is_action_pressed("g_left"): _tread(0)
		elif e.is_action_pressed("g_right"): _tread(1)
		elif e.is_action_pressed("g_use"): _tread(foot) # one button does, too
		elif e.is_action_pressed("g_back"): end(0.0)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("LIFETIME TOTAL: %.2f MILES" % (float(o.get("n", 4)) / 10.0 + 0.1 * steps / FAR), "[%s] left foot, right foot, as each one lands      [%s] gets off" % [Controls.key("move"), Controls.key("back")])
		var c := area.get_center()
		var y := area.end.y - 170.0
		draw_rect(Rect2(area.position.x + 90, y, area.size.x - 180, 26), Color("2a2c30")) # the belt
		var run := fposmod(t * 160.0, 60.0)
		for i in 14:
			var x := area.position.x + 90 + i * 60.0 - run
			if x > area.position.x + 90 and x < area.end.x - 100: draw_rect(Rect2(x, y + 2, 8, 22), Color("3c3f45"))
		draw_rect(Rect2(area.end.x - 130, y - 210, 14, 216), Color("8a9096"))
		draw_rect(Rect2(area.end.x - 200, y - 226, 92, 34), Color("3a3e46"))
		text(Vector2(area.end.x - 192, y - 201), "%.2f" % (float(o.get("n", 4)) / 10.0 + 0.1 * steps / FAR), 24, UI.GREEN)
		var at := Vector2(lerpf(area.end.x - 250, area.position.x + 170, back), y - 6 - sin(hop * PI) * 9.0)
		_him(at)
		var L := Vector2(area.position.x + 130, area.position.y + 150) # the two feet, and a ring that shrinks to the one that's next
		for i in 2:
			var p := L + Vector2(i * 140, 0)
			var next: bool = i == foot
			draw_circle(p, 38, Color("2c3a34") if next else Color("22252a"))
			draw_arc(p, 38, 0, TAU, 40, UI.GREEN if next else UI.LINE, 3.0)
			middle(p + Vector2(0, 8), ["LEFT", "RIGHT"][i], 19, UI.TEXT if next else UI.DIM)
			if next: draw_arc(p, 38 + maxf(0.0, due) * 70.0, 0, TAU, 40, UI.AMBER if absf(due) > wide() else UI.GREEN, 4.0)
		var bar := Rect2(area.position.x + 90, area.end.y - 112, area.size.x - 180, 12)
		draw_rect(bar, Color("26282c"))
		draw_rect(Rect2(bar.position, Vector2(bar.size.x * steps / FAR, 12)), UI.GREEN)
		if said_t > 0.0: middle(Vector2(c.x, area.end.y - 62), said, 23, UI.AMBER)

	func _him(p: Vector2) -> void: # from the side: a coat, a hat, a beard and two sandals
		var sway := sin(t * 5.0) * 2.0
		for i in 2:
			var k := sin(hop * PI) * (1.0 if i == foot else -1.0) * 26.0
			draw_line(p + Vector2(0, -52), p + Vector2(k, -4), Color("8a8272"), 13.0)
			draw_rect(Rect2(p + Vector2(k - 9, -8), Vector2(30, 8)), Color("7a5436"))
		draw_colored_polygon(PackedVector2Array([p + Vector2(-30, -146), p + Vector2(26, -146), p + Vector2(40, -40), p + Vector2(-46 + sway, -36)]), Color("2c2c34"))
		draw_circle(p + Vector2(4, -168), 24, Color("7a4a2a")) # hair, then the face in front of it
		draw_circle(p + Vector2(9, -166), 22, Color("e8b89a"))
		draw_colored_polygon(PackedVector2Array([p + Vector2(0, -160), p + Vector2(31, -159), p + Vector2(34, -146), p + Vector2(24, -134), p + Vector2(8, -138)]), Color("a8683a"))
		draw_circle(p + Vector2(32, -166), 5, Color("e8b89a"))
		draw_rect(Rect2(p + Vector2(-28, -190), Vector2(72, 6)), Color("26262c"))
		draw_rect(Rect2(p + Vector2(-16, -212), Vector2(42, 22)), Color("26262c"))
		draw_rect(Rect2(p + Vector2(-16, -197), Vector2(42, 6)), Color("b83a4a"))
		draw_rect(Rect2(p + Vector2(15, -178), Vector2(15, 11)), Color("1c1c22"), false, 2.5)
		draw_line(p + Vector2(15, -174), p + Vector2(-4, -175), Color("1c1c22"), 2.5)
		draw_line(p + Vector2(4, -128), p + Vector2(34 + sin(t * 10.0) * 5.0, -100), Color("22222a"), 13.0)


static func play(_w: String) -> Mini:
	var m := Belt.new({"n": 6})
	m.ready.connect(func() -> void:
		m.steps = 14
		m.back = 0.3
		m.due = 0.35
		m._say(Belt.LINES[14]))
	return m


static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED the treadmill: " + w)
	var s := g.story
	await g.go("basement", "room", 45.0, true)
	g.ui.fade(0.0, 0.0)
	for off: float in [0.06, 0.12, 0.3]: # somebody steady, somebody ordinary, and somebody who can't count
		seed(5)
		var m := Belt.new({"n": 4})
		m.begin()
		m.t = 1.0
		var secs := 0.0
		var aim := randf_range(-off, off)
		while m.steps < Belt.FAR - 1 and secs < 200.0:
			m.step(0.02)
			secs += 0.02
			if m.due <= aim:
				m._tread(m.foot)
				aim = randf_range(-off, off)
		print("MILE off by up to %.2f: %.0f seconds" % [off, secs])
		if secs > (45.0 if off < 0.2 else 90.0): bad.call("it takes a man %d seconds" % secs)
		m.free()
	for n in 8:
		Today.box()["day"] = 200 + n
		G.fizz = 1.0
		if Extras.verb("treadmill") != "Go a tenth of a mile": bad.call("it doesn't offer")
		await s.use("treadmill")
		await s.use("treadmill")
		if num("n") != n + 1: bad.call("%d tenths, not %d" % [num("n"), n + 1])
	if "ml_band" not in G.owned or not medal("ml_one"): bad.call("nothing for a mile")

class_name WvLanes
extends RefCounted
## Open bowling at Pudding Lanes, once Norb's had to bowl for the story. Lanes 9 to 12, and there's something about every one of them:
## 10 leans, the alley cat lives on 11, and the lights are out on 12. How it ends: docs/spoilers/visits-SPOILERS.md.
##
## Extras.box("wv_lanes"): at (how many lanes he's beaten), best (the most in three frames), told.

const MEDALS := {"wv_lanes": ["Every Lane There Is", "I beat lanes 9, 10, 11 and 12. The cat's asked for a rematch.", "Beat the house on all four lanes at Pudding Lanes. The balls are on the rack."]}
const NEWS := {"wv_lanes": {"when": ["after", 999], "in": "pudding", "thing": "balls", "say": ["Pudding Lanes has open bowling", "Lanes 9 to 12, a dollar for the shoes. I've got UNFINISHED business with those pins."], "c": "ff9ad0"}}
const FACTS := ["Bowling lanes are oiled every morning. In a pattern. They won't tell you WHICH pattern.", "A bowling pin only has to lean seven and a half degrees to fall over. I've leaned more than that at a wedding."]
## The sign over it, what there is to beat, and what he says the first time he sees it.
const LANES := [["LANE 9", 20, "Lane 9. It's flat, it's lit and there's nothing on it. I don't TRUST it."],
	["LANE 10", 19, "Lane 10. \"LEANS A BIT. SORRY.\" Which way? They've left that out."],
	["LANE 11", 18, "Lane 11. The alley cat's on it. He was here first. He's got a small mat."],
	["LANE 12", 19, "Lane 12. The light's out. The pins glow. Who makes pins that glow?"]]


static func box() -> Dictionary: return Extras.box("wv_lanes")
static func num(k: String) -> int: return int(box().get(k, 0))
static func open_() -> bool: return Game.me != null and Game.me.story.at_least("after")
static func medal(id: String) -> bool: return id == "wv_lanes" and num("at") >= LANES.size()
static func left() -> Array: return [["Lanes at Pudding Lanes", num("at"), LANES.size(), "The rack of balls at Pudding Lanes.", "There's open bowling at Pudding Lanes."]] if open_() else []
static func verb(id: String) -> String: return "Bowl: $1" if id == "balls" and open_() and G.looked.has("balls") else ""


static func use(s: Story, id: String) -> bool:
	if id != "balls" or G.hero != "Norb" or not open_() or not G.looked.has("balls"): return false
	var g := s.g
	var k := num("at")
	if k >= LANES.size():
		var q := await g.ask(["Lane 9", "Lane 10, which leans", "Lane 11, with the cat", "Lane 12, in the dark"])
		if q < 0: return true
		k = q
	if not Purse.spend(1):
		g.bark("It's a dollar for the shoes. I've got the feet. I haven't got the dollar.")
		return true
	if not box().has("saw%d" % k):
		box()["saw%d" % k] = true
		await g.talk([["Norb", LANES[k][2]]])
	var m := Lane.new({"lane": k, "title": LANES[k][0], "who": "HOUSE", "ball": "3a9a5a" if medal("wv_lanes") else "7a3aa0"})
	m.set_meta("once", true)
	var how := await g.play(m)
	if m.quit: return true
	var first := k == num("at")
	if m.mine > num("best"): box()["best"] = m.mine
	if how < 0.9:
		G.save()
		g.bark(Fresh.of(["The house won. The house doesn't even have arms.", "I'll get it. I know where it lives.", "I was reading the lane. It's a slow reader.", "Close. I've written down what the third pin did."]))
		return true
	if first: box()["at"] = k + 1
	Purse.earn(g, 4 if first else 2, "He beat the house on %s, %d to %d." % [LANES[k][0].capitalize().to_lower(), m.mine, m.his])
	if first and k == LANES.size() - 1:
		G.save()
		Sound.play("win", -6.0)
		await g.talk([["Norb", "There's a ball on the rack that wasn't there before. It's green. It says \"NORB\"."], ["Norb", "It's got three finger holes. Somebody measured."], ["Norb", "...And there's a tag, in pencil. \"PAID FOR, 1989. HOLD UNTIL HE'S BIG ENOUGH.\""], ["Norb", "I'm thirty four. ...It fits."]])
	elif first: g.bark(["That's 9. There's a 10. It's got a SIGN on it.", "I leaned, and it leaned. We met in the middle. Next is 11.", "The cat's shaken my hand. Well, he sat on it. That leaves 12."][k])
	else: g.bark(Fresh.of(["%d. I'd like that in writing." % m.mine, "They all went down. It's nothing personal.", "That's how it's done. I don't know HOW it's done, but that's how."]))
	G.save()
	return true


static func robot(g: Game) -> void:
	var s := g.story
	await g.go("pudding", "bowl")
	G.looked["balls"] = true
	Purse.earn(g, 20)
	for i in 5: await s.use("balls")
	if not medal("wv_lanes"): push_error("ROBOT FAILED: four lanes, and he's beaten %d" % num("at"))
	for k in LANES.size(): # with a fair aim every lane can be beaten, and no ball stays out there for good
		var won := 0
		var all := 0
		for go in 60:
			var m := Lane.new({"lane": k})
			m.begin()
			m.deaf = true
			var n := 0
			var want := 0.0
			var hard := 0.0
			while not m.over_ and n < 6000:
				n += 1
				m.t += 0.02
				m.step(0.02)
				if m.state != 0 or want == 0.0: want = randf_range(-0.11, 0.11) + (-0.07 if k == 1 else 0.0)
				if m.state != 1: hard = randf_range(0.3, 0.97)
				if m.state == 0 and absf(m.aim - want) < 0.02 and (k != 2 or absf(m.cat) > 40.0): m.press()
				elif m.state == 1 and absf(m.power - hard) < 0.06: m.press()
			if not m.over_:
				push_error("ROBOT FAILED: a ball that never comes back, on %s" % LANES[k][0])
				return
			if m.mine > m.his: won += 1
			all += m.mine
			m.free()
		print("wv_lanes: %s went well %d times of 60, and %.1f pins" % [LANES[k][0], won, all / 60.0])
		if won < 15 or won == 60: push_error("ROBOT FAILED: %s isn't a fair game" % LANES[k][0])


# ================================================================ a lane
class Lane extends Mini.Bowl:
	const HEAVY := 0.17
	var lane := 0
	var cat := 60.0 # where he is, from side to side
	var cat_y := -20.0
	var batted := 0.0
	var deaf := false
	var over_ := false
	var quit := false

	func matters() -> int: return 0
	func to_beat() -> int: return int(WvLanes.LANES[lane][1]) - int(Settings.by(4, 0))

	func begin() -> void:
		lane = clampi(int(o.get("lane", 0)), 0, 3)
		super()

	## These are heavier than the ones on league night, or everything's a strike.
	func _hit(p: Array, v: Vector2) -> void: super(p, v * HEAVY)

	func auto() -> void:
		mine = 27
		his = to_beat()
		end(1.0)

	func press() -> void:
		if state == 0: state = 1
		elif state == 1:
			state = 2
			wait = 0.0
			vel = Vector2(sin(aim), -cos(aim)) * (260 + power * 330)
			spin = (1.0 - power) * randf_range(-34, 34)

	func _input(e: InputEvent) -> void:
		if not ended and t > 0.2 and e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			quit = true
			end(0.0)
		else: super(e)

	func step(dt: float) -> void:
		if ended or over_: return
		batted = maxf(0.0, batted - dt)
		if lane == 2 and batted <= 0.0: cat = sin(t * 0.62) * 84.0
		if state == 2 and absf(ball.x) < 112.0 and ball.y > -150.0:
			if lane == 1: vel.x += 62.0 * dt * vel.length() / 420.0 # it leans, to the right
			if lane == 2 and batted <= 0.0 and ball.distance_to(Vector2(cat, cat_y)) < 44.0:
				batted = 1.4
				vel.x += 230.0 * (1.0 if ball.x >= cat else -1.0)
				if not deaf: Sound.play("bonk", -10.0)
		if turn >= 2 and state == 3 and wait + dt > 1.7:
			over_ = true
			his = to_beat()
			if not deaf: end(1.0 if mine > his else 0.5)
			return
		super(dt)
		his = roundi(to_beat() * minf(3.0, turn + (1 if state == 3 else 0)) / 3.0)

	func _draw() -> void:
		super()
		out_at("%s Leave" % Controls.key("back"))
		var o_ := Vector2(area.get_center().x, area.position.y + 292)
		if lane == 1: # a spirit level
			var at := area.position + Vector2(640, 110)
			draw_rect(Rect2(at, Vector2(190, 34)), Color("c8a030"))
			draw_rect(Rect2(at + Vector2(55, 6), Vector2(80, 22)), Color("b8e88a"))
			draw_circle(at + Vector2(70, 17), 9, Color("e8ffd0"))
			for x: float in [80.0, 110.0]: draw_line(at + Vector2(x, 6), at + Vector2(x, 28), Color("3a4a2a"), 2.0)
			draw_rect(Rect2(at + Vector2(0, 38), Vector2(190, 28)), Color("121416"))
			middle(at + Vector2(95, 58), "Leans to the right", 19, UI.TEXT)
		if lane == 2: _cat(o_ + Vector2(cat, cat_y))
		if lane == 3:
			var r := Rect2(o_.x - 150, area.position.y + 56, 300, 440)
			draw_rect(r, Color(0.02, 0.02, 0.05, 0.93))
			draw_rect(Rect2(o_.x - 60, area.position.y + 48, 120, 9), Color("121416"))
			for p: Array in pins:
				var q: Vector2 = o_ + p[0]
				if q.y < area.position.y + 58 or absf(p[0].x) > 138: continue
				draw_circle(q, 15, Color(0.4, 1.0, 0.6, 0.16))
				draw_circle(q, 9 if p[2] else 6, Color("a8ffc0") if p[2] else Color("4a8a60"))
			if o_.y + ball.y > area.position.y + 78:
				draw_circle(o_ + ball, 28, Color(0.7, 0.4, 1.0, 0.18))
				draw_arc(o_ + ball, 21, 0, TAU, 26, Color("b88af0"), 3.0)
			if state == 0: # just enough to go by
				for i in 3: draw_circle(o_ + ball + Vector2(sin(aim), -cos(aim)) * (40 + i * 24), 4, Color(1, 1, 1, 0.55 - i * 0.14))
			if said != "": shout(Vector2(o_.x, area.get_center().y - 12), said, 30, Color.WHITE, Kit.title)

	func _cat(c: Vector2) -> void:
		var up := -14.0 if batted > 1.1 else 0.0
		c.y += up
		draw_circle(c + Vector2(2, 14 - up), 22, Color(0, 0, 0, 0.25))
		var fur := Color("8a7a68")
		draw_arc(c + Vector2(24, 4), 14, -PI * 0.5 + sin(t * 2.0) * 0.4, PI * 0.6, 12, fur.darkened(0.15), 7.0)
		draw_circle(c + Vector2(4, 4), 20, fur)
		draw_circle(c + Vector2(-13, -7), 14, fur.lightened(0.08))
		for x: float in [-21.0, -7.0]: draw_colored_polygon(PackedVector2Array([c + Vector2(x - 6, -16), c + Vector2(x, -29), c + Vector2(x + 6, -16)]), fur)
		for x: float in [-18.0, -9.0]: draw_circle(c + Vector2(x, -8), 2.4, Color("d8e86a"))
		if batted > 0.0: shout(c + Vector2(0, -40), "Mrp.", 20, Color("ffe6b0"))

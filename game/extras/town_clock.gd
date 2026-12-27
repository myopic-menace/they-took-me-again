class_name TownClock
extends RefCounted
## SPOILERS. The bus is twenty seven minutes early, every day. Every clock in town agrees with every other clock, and that's the trouble.

const CASES := [
	{"id": "clocks", "from": 3, "sticker": "toaster", "tell": 3, "title": "What Time Is It?", "lead": "I missed the bus. I was at the stop at 4:10, and every clock in town said 4:10. The driver says it was 4:37. Somebody's got twenty seven minutes of mine.",
		"stops": [
			{"at": "@Dot", "place": "pudding", "hint": "Dot can see the bus stop from the Gulp 'n' Go. Ask her what TIME it left, and how she knows.", "got": "The bus is 27 minutes early. Every day. Dot sets her clock by Wanda's sign.",
				"talk": [["Dot", "The bus is always early. Twenty seven minutes. My dad used to write to them about it."], ["Norb", "The same twenty seven? Every day?"], ["Dot", "You could set your clock by it."], ["Norb", "DO you?"], ["Dot", "No. It's early."], ["Norb", "There's a whole clock STORE, Dot."], ["Dot", "Ansel's are always a little different, hon. We don't like to say anything."], ["Dot", "I set mine by Wanda. When her PIE sign goes out, it's ten."]]},
			{"at": "@Wanda", "place": "pudding", "hint": "Wanda's PIE sign goes out at ten. Who told Wanda it was ten?", "got": "Wanda puts the PIE sign out when Dale comes in for pie. That's how she knows it's ten.",
				"talk": [["Norb", "How do you know when it's ten o'clock?"], ["Wanda", "Dale comes in for his pie, hon. Ten on the dot."], ["Norb", "And how do you know it's on the dot?"], ["Wanda", "Because that's when he comes in."], ["Norb", "..."], ["Norb", "I had a chair like that once. It was only being held up by the table."]]},
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "Dale's the clock, then. So who winds Dale? He's on Maple Street.", "got": "Dale goes for pie when the gnomes are wet. Mrs. Hendershot waters them at 9:50.",
				"talk": [["Norb", "What time do you go for pie?"], ["Sheriff Buckley", "Ten."], ["Norb", "You don't have a WATCH, Dale."], ["Sheriff Buckley", "Don't need one, son. When Mrs. Hendershot's gnomes are wet, it's ten to ten. She's never been late in her life."], ["Norb", "So the whole town's running on a woman with a hose."], ["Sheriff Buckley", "It's a good hose."]]},
			{"at": "idalog", "place": "pudding", "hint": "It all goes back to Mrs. Hendershot. She'll have it written down. The log's on the desk, in her back room.", "got": "\"7:00. LIGHT'S ON. SET THE CLOCK.\" It doesn't say whose light.",
				"talk": [["Norb", "Every page starts the same way. \"7:00. LIGHT'S ON. SET THE CLOCK.\" Every day, back to 1994."], ["Norb", "She doesn't look at the clock to see when the light's on. She looks at the LIGHT, to see what to do with the clock."]],
				"mini": "turns:clockchain", "then": [["Norb", "It's one light. It goes on, and the whole town goes off after it, like dominoes."], ["Norb", "So who's running this place? Who's got his hand on the switch?"]]}],
		"at": "@Mrs. Hendershot", "place": "pudding", "hint": "One light runs this whole town. She can see it from her window. Go and ask her whose it is.", "talk": [["Norb", "Whose light is it, Ida? The one you set the clock by?"], ["Mrs. Hendershot", "Don't you know, dear?"]],
		"q": ["City hall's. It's the GOVERNMENT", "The sun. Somebody's moved the sun", "It's MINE. It's when I check the SKY"], "right": 2,
		"wrong": ["They open at eleven, dear. If it isn't raining.", "I can't see the sun from here. There's a house in the way. It's yours.", ""],
		"after": [["Mrs. Hendershot", "Seven o'clock, every morning, since you were nine. I put the kettle on, and I set the clock."], ["Norb", "I only get up to check the sky, Ida. Then I go back to bed till two."], ["Mrs. Hendershot", "Yes, dear. I've got that down too."], ["Norb", "And it's not SEVEN! The alarm goes off at seven! I press SNOOZE!"], ["Mrs. Hendershot", "How many times, dear?"], ["Norb", "Three. It's nine minutes. Three nines are..."], ["Norb", "..."], ["Norb", "The bus isn't early."],
			["Mrs. Hendershot", "You had the flu in 2009. We all had lunch at four."], ["Norb", "I thought that was an ECLIPSE!"], ["Mrs. Hendershot", "Nobody minded. Everybody looked very rested."], ["Norb", "I'll do it on the FIRST ring. Tomorrow. I'll put it right."], ["Mrs. Hendershot", "Oh, please don't. We'd all be twenty seven minutes early. Nobody here would know what to do with it."]],
		"encore": {"mini": "turns:clocks", "then": [["Norb", "They all went off at once. It was like a cuckoo clock with a BAKERY in it."], ["Mrs. Hendershot", "Right on time, dear. As ever."]]},
		"truth": "It isn't seven o'clock in Pudding Falls until I say it is. I've been running this whole town since I was nine. I've been doing it from bed.",
		"end": "I set my watch by the bus now. I'm the only man in town who knows what time it is, and I have to wait twenty seven minutes for lunch.",
		"post": ["TOWN IS 27 MINUTES LATE", "Residents vote to stay there", "A motion to join the rest of the state was put to the council last night at eight. It was 8:27. Members said they could see the arguments for being on time, but that it seemed very early."]},
]

const FACTS := ["Before the railroads, every town had its own time. You could leave at noon, and get there at ten to. They took that away from us in 1883. On a Sunday.",
	["morning", "It's seven o'clock. Don't look it up."]]


# ================================================================ seven o'clock
class SevenOClock extends Turns.Desk:
	## It rings, he presses snooze. Three times, and then the light, and the town goes off after it.
	## town: [[who, what they do about it], ...]. dreams: what he thinks in between. early, slow: when he's got it wrong.
	const TIMES := ["7:00", "7:09", "7:18", "7:27"]
	var ring := 0
	var wait := 1.6 # till it goes off
	var going := 0.0 # how long it's been ringing
	var lit := -1.0 # since the light went on
	var gone := 0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void: if going > 0.2: press()

	func _input(e: InputEvent) -> void:
		if ended or done or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		press()

	func press() -> void:
		if lit >= 0.0 or hush > 0.0: return
		if going <= 0.0:
			say(o.early, false)
			hush = 0.6
			return
		going = 0.0
		ring += 1
		if ring >= TIMES.size():
			lit = 0.0
			said = ""
			Sound.play("clunk", -2.0)
			return
		wait = 2.6
		say(o.dreams[ring - 1])

	func step(dt: float) -> void:
		super(dt)
		if lit >= 0.0:
			lit += dt
			if gone < o.town.size() and lit > 0.7 + gone * 0.85:
				gone += 1
				Sound.play(["fizz", "splash", "door", "bell", "ding"][gone - 1], -7.0)
			if not done and gone >= o.town.size() and lit > 0.7 + gone * 0.85 + 0.5:
				done = true
				say(o.last)
				end(marks(), 4.0)
			return
		if going > 0.0:
			if int(going * 5.0) != int((going + dt) * 5.0): Sound.play("ring", -14.0, 1.4)
			going += dt
			if going > 3.2:
				say(o.slow, false)
				going = 0.01
		else:
			wait -= dt
			if wait <= 0.0: going = 0.01

	var rooms: Array[Scenery] = []

	func _room(on: bool) -> void:
		var o := {"dim": 0.62} if on else {"dim": 0.3, "night": true}
		var s := Scenery.new(self, Vector2(400, 376), 300, o)
		s.wall(Color("a89a78") if on else Color("6a6c88"), 8, Color("6a4a34")).ground(Color("7a5a40"), 1)
		s.panel(Rect2(150, 60, 110, 110), Color("e8e0cc"), 0, 0.05).panel(Rect2(158, 68, 94, 94), Color("2a3458"), 0, 0.07, 0.1)
		s.panel(Rect2(286, 70, 76, 96), Color("c8b088"), 0, 0.03)
		for i in 3: s.panel(Rect2(296, 80 + i * 26, 56 - i * 9, 14), [Color("e8e0cc"), Color("d86a5a"), Color("8ab0c0")][i], 0, 0.05)
		s.m.bar(s.wall_at(200, -4, 0.7), s.wall_at(200, 30, 0.7), 0.012, Color("2a2a30")).ball(s.wall_at(200, 40, 0.7), Vector3.ONE * 0.13, Color("fff0b0") if on else Color("8a8a94"), 0, 1.6 if on else 0.0)
		s.m.box(s.wall_at(22, 236, 0.5), Vector3(0.12, 1.7, 1.1), Color("5a3a28"), 1).soft(s.wall_at(80, 226, 0.45), Vector3(0.9, 0.5, 0.7), 0.16, Color("e8e4dc"), 15)
		s.prop("rug", 250, 344, {}, 0.0, 0.8)
		rooms.append(s)
		s = Scenery.new(self, Vector2(400, 376), 300, o.merged({"clear": true}))
		s.m.box(s.wall_at(145, 296, 0.9), Vector3(3.2, 0.3, 1.2), Color("5a3a28"), 1).soft(s.wall_at(148, 262, 0.9), Vector3(3.1, 0.62, 1.24), 0.16, Color("c04a3a"), 16).box(s.wall_at(262, 288, 1.4), Vector3(0.12, 1.1, 0.12), Color("5a3a28"), 1)
		s.m.box(s.wall_at(330, 306, 0.8), Vector3(1.4, 0.8, 0.7), Color("6a4a34"), 1).box(s.wall_at(330, 274, 0.8), Vector3(1.55, 0.07, 0.8), Color("8a6444"), 1).box(s.wall_at(330, 296, 1.17), Vector3(1.2, 0.3, 0.04), Color("7a5a40"), 1)
		rooms.append(s)

	func _draw() -> void:
		frame(o.title, "" if lit >= 0.0 else "%s: %s     when it rings" % [Controls.key("use"), "the LIGHT" if ring == 3 else "snooze"])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(400, 376)) # his room
		var on := lit >= 0.0
		if rooms.is_empty(): for q in 2: _room(q == 1)
		rooms[int(on) * 2].show(self, r.position)
		var up := 0.0 if not on else minf(1.0, lit * 2.0)
		Dolls.bust(self, "Norb", r.position + Vector2(82, 204 - up * 34), 24.0, {"tint": Color.WHITE if on else Color(0.34, 0.37, 0.56), "lids": 0.0 if on else 1.0, "tip": -0.14 * (1.0 - up), "clip": r})
		rooms[int(on) * 2 + 1].show(self, r.position)
		if not on and going <= 0.0 and fmod(t, 1.6) < 1.0: draw_string(Kit.hand, r.position + Vector2(128, 160), "zzz", HORIZONTAL_ALIGNMENT_LEFT, -1, 30, Color("a8b2d0"))
		var k := Rect2(r.position + Vector2(272, 220), Vector2(116, 56)) # the clock
		if going > 0.0: k.position += Vector2(sin(t * 60.0) * 3.0, 0)
		draw_rect(k, Color("3a1a1a"))
		draw_rect(k.grow(4), UI.AMBER if going > 0.0 else Color("5a3a34"), false, 4)
		block(k.grow(-4), TIMES[mini(ring, 3)], 38, Color("ff6a4a"), Kit.bold, true)
		if going > 0.0: block(Rect2(k.position + Vector2(-20, -52), Vector2(156, 40)), "RING!", 34, UI.AMBER, Kit.bold, true)
		for i in 3: # how many he's had
			draw_circle(r.position + Vector2(300 + i * 26, 296), 8, UI.GREEN if i < ring else Color("4a4454"))
		for i in o.town.size(): # and who's waiting for him
			var q := Rect2(area.position + Vector2(432, 54 + i * 76), Vector2(432, 72))
			var up_: bool = i < gone
			draw_rect(q, Color("e8d8a0") if up_ else Color("232a3e"))
			face(o.town[i][0], Rect2(q.position + Vector2(6, 6), Vector2(60, 60)), Color.WHITE if up_ else Color(0.32, 0.36, 0.5))
			var w: String = o.town[i][1] if up_ else (o.town[i][2] if going <= 0.0 and ring > 0 and (ring - 1 + i) % 3 == 0 else "...")
			block(Rect2(q.position + Vector2(80, 6), Vector2(342, 60)), w, 22, INK if up_ else Color("a8b0cc"), Kit.hand if up_ else null, true)
		speaks(436)

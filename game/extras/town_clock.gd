class_name TownClock
extends RefCounted
## SPOILERS. The bus is twenty seven minutes early, every day. Every clock in town agrees with every other clock, and that's the trouble.

const CASES := [
	{"id": "clocks", "from": 3, "sticker": "toaster", "tell": 3, "title": "What Time Is It?", "lead": "I missed the bus. I was at the stop at 4:10, and every clock in town said 4:10. The driver says it was 4:37. Somebody's got twenty seven minutes of mine.",
		"stops": [
			{"at": "@Dot", "place": "pudding", "hint": "Dot can see the bus stop from the Gulp 'n' Go. Ask her what TIME it left, and how she knows.", "got": "The bus is 27 minutes early. Every day. Dot sets her clock by Wanda's sign.",
				"talk": [["Dot", "The bus is always early. Twenty seven minutes. My dad used to write to them about it."], ["Norb", "The same twenty seven? Every day?"], ["Dot", "You could set your clock by it."], ["Norb", "DO you?"], ["Dot", "No. It's early."], ["Norb", "There's a whole clock STORE, Dot."], ["Dot", "Ansel's are always a little different, hon. We don't like to say anything."], ["Dot", "I set mine by Wanda. When she flips her sign to open, it's ten."]]},
			{"at": "@Wanda", "place": "pudding", "hint": "Wanda's sign goes to OPEN at ten. Who told Wanda it was ten?", "got": "Wanda flips the sign when Dale comes in for pie. That's how she knows it's ten.",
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

	func _draw() -> void:
		frame(o.title, "" if lit >= 0.0 else "%s: %s     when it rings" % [Controls.key("use"), "the LIGHT" if ring == 3 else "snooze"])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(400, 376)) # his room
		var on := lit >= 0.0
		draw_rect(r, Color("8a7a58") if on else Color("1a2030"))
		draw_rect(Rect2(r.position + Vector2(0, 300), Vector2(400, 76)), Color("6a4a34") if on else Color("141824"))
		draw_rect(Rect2(r.position + Vector2(20, 214), Vector2(250, 100)), Color("c04a3a") if on else Color("3a2436")) # him, under it
		var up := 0.0 if not on else minf(1.0, lit * 2.0)
		draw_circle(r.position + Vector2(70, 206 - up * 26), 27, Color("e8c4a0") if on else Color("5a5464"))
		draw_circle(r.position + Vector2(74, 220 - up * 26), 20, Color("6a4a30") if on else Color("2c2834"))
		draw_rect(Rect2(r.position + Vector2(38, 184 - up * 26), Vector2(64, 5)), Color("3a3430") if on else Color("0e1018"))
		draw_rect(Rect2(r.position + Vector2(50, 164 - up * 26), Vector2(40, 21)), Color("3a3430") if on else Color("0e1018"))
		if not on and going <= 0.0 and fmod(t, 1.6) < 1.0: draw_string(Kit.hand, r.position + Vector2(112, 170), "zzz", HORIZONTAL_ALIGNMENT_LEFT, -1, 30, Color("8a94b0"))
		draw_line(r.position + Vector2(200, 0), r.position + Vector2(200, 46), Color("5a5464"), 3)
		draw_circle(r.position + Vector2(200, 58), 15, Color("fff0b0") if on else Color("4a4a56"))
		for x: float in [66.0, 84.0]: # and his eyes, one way or the other
			var y := r.position + Vector2(x, 204 - up * 26)
			if on:
				draw_circle(y, 5, Color.WHITE)
				draw_circle(y + Vector2(1, 1), 2.4, INK)
			else: draw_line(y - Vector2(5, 0), y + Vector2(5, 0), Color("2c2834"), 2)
		draw_rect(Rect2(r.position + Vector2(278, 278), Vector2(104, 60)), Color("5a4030") if on else Color("1e1a28"))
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

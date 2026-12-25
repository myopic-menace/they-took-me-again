class_name ShClocks
extends RefCounted
## About Time. Ansel mends clocks, and he's never once been on time. People ring up and tell him what time to set theirs to, and none
## of them can just say it. In the shops' box: ck_late how many of his reasons Norb's heard.

const INFO := {"name": "About Time", "sign": "ABOUT TIME", "wide": 5.6, "who": "Ansel", "hours": [10, 17, "\"OR SO.\""], "stands": [7.6, 2.0, 0],
	"wall": "6a5a48", "trim": "2a5a4a", "floor": "7a5a3e", "paint": "a8b8a0", "paint_p": 8, "glow": "e8f0c8", "light": "fff0d0", "roof": "3a4a44",
	"shut": "Shut. I can hear them all ticking in there. They're not together. They're ARGUING.", "poor": "That's $%d short. I can wait. I'm famous for it.",
	"quiet": "They're all wound. Now we wait. That's most of the job.", "wants": "It's seven feet tall, and it's WRONG. Once every hour. On PURPOSE. I've got to have it.",
	"verbs": {"sh_bench": "Set some clocks", "sh_wall": "Work out what time it is", "sh_tall": "Look at the tall one", "sh_card": "Ask why he was late", "lr_granddad": "Ask it the time"}}
const NAMES := {"Ansel": "a8d8b0"}
const LOOKS := {"Ansel": {"skin": "e0b898", "hair": "b8b0a8", "hair_style": "short", "top": "5a7a5a", "pat": 13, "legs": "4a4038", "glasses": "c8ccd4", "apron": "4a3a30", "beard": "tache", "tall": 0.98}}
const NEWS := {"sh_ck": {"when": ["card", 11], "in": "pudding", "thing": "sh_ck_door", "say": ["A clock shop", "About Time. There's sixty clocks in the window, and they all say something DIFFERENT. Somebody in there knows what time it REALLY is."], "c": "a8d8b0"}}
const MEDALS := {"sh_late": ["Better Late", "I've heard all twelve reasons. Every one of them's true. I CHECKED.", "Ask Ansel why he was late until he runs out of reasons."]}
const FACTS := ["If you're one minute slow, you're right once every two YEARS. Broken clocks do better. Think about who you TRUST.", "A clock's got a face and two hands, and in all these years nobody's ever asked it how it's DOING.",
	"Railroads made up time zones. Before that it was whatever time you SAID it was.", ["@Ansel", "He's fixed every clock in town. He doesn't wear a watch. He says it'd be like a baker wearing a LOAF."], ["@Ansel", "He was born two weeks late. He says he's been trying to make it up ever since."]]
const HELLO := [["Ansel", "Sorry, sorry. I'm here. What time is it?"], ["Norb", "You've got SIXTY CLOCKS."], ["Ansel", "Yes. That's the trouble with it."], ["Norb", "Which one's right?"], ["Ansel", "Oh, they're all right. They're just right about different things."], ["Norb", "..."], ["Norb", "I need a chair. Is that one RIGHT?"]]
const TALK := [
	[["Norb", "Do you ever get one fixed, and it breaks again?"], ["Ansel", "A clock doesn't break. It gets tired of being looked at."]],
	[["Ansel", "The city hall clock's mine. I set it by the train."], ["Norb", "The train set its clock by city HALL."], ["Ansel", "Did it?"], ["Norb", "So who's it coming from?"], ["Ansel", "Oh, dear."]],
	[["Ansel", "A woman wanted hers to run slow. She said she wasn't done with the afternoon."], ["Norb", "What did you do?"], ["Ansel", "I took ten minutes off the front. She sent me a pie."]],
	[["Norb", "Daylight saving. Where does the hour GO?"], ["Ansel", "I keep it in the back."], ["Norb", "I KNEW it."], ["Ansel", "That was a joke, son."], ["Norb", "That's what they'd TELL you to say."]],
	[["Ansel", "My father wound every clock in here on a Sunday. It took him till Monday."], ["Norb", "And then?"], ["Ansel", "Then it was nearly Sunday."]]]
const LATE := ["I left early. I got so far ahead of myself that I had to wait for me.", "The clock by my bed said six. It's said six since April. I like it.", "I stopped for a turtle. He was crossing. We went at his pace.", "I was on time. Then I came back for my hat.", "There was a very good cloud.",
	"I met a man who asked me the time. I said, \"How long have you got?\" He had an hour.", "I got here at ten. I couldn't find the key. It was in the door. I'd been in for an hour.", "My wife said, \"You'll be late.\" I didn't like to make a liar of her.", "I wound the rooster. He's not one of mine. He's a real rooster. It took a while.",
	"I came the pretty way. There isn't one. I had to look.", "I dreamed I was here already. I'd done half the day.", "I'm not late. I've been thinking about it, and I'm just very early for tomorrow."]
const LATE_NORB := ["That's... that ADDS UP.", "I've got one like that.", "You did the right thing.", "I'd have gone back for the hat TWICE.", "What kind of cloud? ...No. You're right. You had to be THERE."]


static func inside(p: Place, x: int, z: int) -> void:
	p.put("sh_wall", x + 2.6, z + 0.12, 0, {}, Shops.u("sh_wall", "Sixty clocks", "", 3.4).merged({"free": true}))
	p.put("sh_tall", x + 0.5, z + 4.2, 90, {}, Shops.u("sh_tall", "The tall one"))
	p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.6, "c": "2a5a4a", "till": 1, "wood": 1})
	p.put("sh_card", x + 7.6, z + 0.12, 0, {}, Shops.u("sh_card", "\"BACK IN 5 MINUTES\"", "", 3.4).merged({"free": true}))
	p.put("sh_bench", x + 3.6, z + 4.6, 0, {}, Shops.u("sh_bench", "The bench"))
	p.put("sh_cuckoo", x + 0.12, z + 6.4, 90, {}, Shops.u("sh_cuckoo", "A cuckoo clock", "I waited for the cuckoo. He looked out. He went back IN. He's seen something.", 2.0).merged({"free": true}))


static func job() -> ShJob: return Hands.new()


static func uses(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sh_bench": await Shops.work(s, "ck", Hands.new(), ["Well, they're all going. They're not going to the same PLACE.", "That's close. Close is all time ever is.", "All on the dot! I've never seen that. I don't think I LIKE it."])
		"sh_tall": await Shops.buy(s, "granddad")
		"sh_wall": g.bark(Fresh.of(["Twelve of them say it's %s. They've all agreed. I wasn't CONSULTED." % Shops.clock(float(1 + int(G.hour + 4.0) % 11)), "There's one going backwards. It's not wrong. It's going to MEET us.", "I've averaged them. It's %s. It's right! It's right, and nobody KNOWS." % Shops.clock(floorf(clampf(G.hour, 1.0, 23.0))), "They all ticked at once. Just the one time. They've noticed me."]))
		"sh_card":
			if not g.place.folk.has("Ansel"):
				g.bark("\"BACK IN 5 MINUTES.\" He's not in. I'll give him SIX.")
				return true
			var n := Shops.num("ck_late")
			await g.talk([["Norb", Fresh.of(["You were late this morning.", "The sign says five minutes. It's been up since I got here.", "Where WERE you?", "I've been here since nine. I've been ON TIME, with nobody to see it."])], ["Ansel", LATE[n % LATE.size()]], ["Norb", LATE_NORB[n % LATE_NORB.size()]]] + ([["Ansel", "That's all of them, son. I'll have to be late again tomorrow."]] if n == LATE.size() - 1 else []))
			Shops.add("ck_late")
			G.save()
		"lr_granddad": g.bark(Fresh.of(["It struck thirteen. I said, \"THANK you.\"", "It says it's ten past. It won't say ten past WHAT. That's all you'll get out of it.", "Mother came down. She said, \"Was that thirteen?\" I said, \"You COUNTED.\""]))
		_: return false
	return true


static func medal(id: String) -> bool: return id == "sh_late" and Shops.num("ck_late") >= LATE.size()
static func left() -> Array: return [["Reasons he was late", mini(LATE.size(), Shops.num("ck_late")), LATE.size(), "There's a card on the wall behind Ansel, at About Time.", "There's a clock shop in town."]]


static func test(_s: Story, bad: Callable) -> void:
	Shops.box()["ck_late"] = LATE.size()
	if not medal("sh_late"): bad.call("twelve reasons, and no medal")
	for q: Array in Hands.SAYS:
		if q[2] % 5 != 0 or q[2] < 0 or q[2] >= 720: bad.call("nobody can set a clock to " + q[0])


# ================================================================ "when the big one's on the four"
class Hands extends ShJob:
	## [what they say, minutes past twelve]. The first ones say it nearly straight.
	const SAYS := [
		["A woman in a hurry", "Quarter to three. That's when the school lets out.", 165], ["A baker", "Ten past four. In the morning. It doesn't matter to the clock.", 250], ["A man with a whistle", "Six thirty. The whistle's for something else.", 390], ["Somebody's landlord", "Twenty to nine. That's when I start knocking.", 520], ["A polite boy", "Five past one, please. I'd like lunch to be over.", 65],
		["A man in a tie", "I've got a meeting at two. Set it for ten minutes before, so I'm early.", 110], ["The same man", "I've got a meeting at four. Set it for ten minutes after, so it's over.", 250], ["A woman with a cake", "It goes in at five. It takes forty minutes. Set it for when it comes OUT.", 340], ["A tired father", "She has to be asleep by eight. It takes her an hour and a half. When do I START?", 390], ["A bus driver", "I leave at seven. I'm always a quarter of an hour late. When do I really leave?", 435],
		["A man up to his elbows in paint", "The two hands point the same way. It's just past one.", 65], ["A very old lady", "The little one's straight down. The big one's straight up. That's when I have my sherry.", 360], ["A girl with a kite", "Noon. But an hour and ten minutes AFTER that.", 70], ["A retired sailor", "Four hours before midnight. Give or take. Don't take.", 480], ["A piano teacher", "Her lesson's at three, and it's half an hour. It FEELS like two hours. Set it for when it feels like it's over.", 300],
		["A man who won't sit down", "My show's at nine. It's on for half an hour. I only like the last five minutes.", 565], ["A woman with twins", "One of them wakes up at five. The other one's twenty minutes later. When do I get up?", 300], ["A magician", "Think of ten. Take away one hour. Take away five minutes. Is THIS your time?", 535]]
	var them: Array = []
	var at := 0 # minutes past twelve
	var from := 0

	func many() -> int: return 4

	func deal() -> void:
		said = ""
		if them.is_empty():
			var easy_ := SAYS.slice(0, 5)
			var hard := SAYS.slice(5)
			easy_.shuffle()
			hard.shuffle()
			them = [easy_[0]] + hard.slice(0, 3) if not Settings.easy else easy_.slice(0, 2) + hard.slice(0, 2)
		at = (randi() % 12) * 60
		if at == int(them[n][2]) / 60 * 60: at = (at + 180) % 720

	func rolls() -> Array: return ["up", "down", "left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if wait <= 0.0 and not e.is_action_pressed("g_back"):
			var by := 0
			if e.is_action_pressed("g_right"): by = 5
			elif e.is_action_pressed("g_left"): by = -5
			elif e.is_action_pressed("g_up"): by = 60
			elif e.is_action_pressed("g_down"): by = -60
			elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
				var v: Vector2 = mouse_at(e) - area.position - Vector2(230, 282)
				if v.length() < 190.0 and v.length() > 20.0:
					var a := fposmod(v.angle() + PI / 2, TAU)
					if v.length() < 90.0: by = (roundi(a / TAU * 12.0) % 12) * 60 + at % 60 - at
					else: by = (roundi(a / TAU * 12.0) % 12) * 5 - at % 60
				elif Rect2(480, 330, 360, 60).has_point(mouse_at(e) - area.position):
					choose()
					get_viewport().set_input_as_handled()
					return
			if by != 0:
				at = posmod(at + by, 720)
				Sound.play("tick", -8.0)
				get_viewport().set_input_as_handled()
				return
		super(e)

	func choose() -> void:
		var off := absi(at - int(them[n][2]))
		off = mini(off, 720 - off)
		var it := "%d:%02d" % [12 if int(them[n][2]) < 60 else int(them[n][2]) / 60, int(them[n][2]) % 60]
		served(3 if off == 0 else 1 if off <= 15 else 0, "\"On the dot!\" $3." if off == 0 else "\"It's nearly %s. So was I.\" $1." % it if off <= 15 else "\"That's %s? It's not even the same DAY.\"" % it, off == 0)
		Sound.play("chime", -8.0)

	func _draw() -> void:
		if them.is_empty(): return
		frame("SET THE CLOCKS: %d of %d" % [mini(n + 1, many()), many()], "%s: turn the hands. %s: start it. %s: stop" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		room("shop")
		var a := area.position
		var c := a + Vector2(230, 282)
		draw_circle(c, 196, Color("5a4030"))
		draw_circle(c, 180, Color("f4eedc"))
		for i in 60: draw_line(c + Vector2.from_angle(i * TAU / 60) * (172 if i % 5 else 162), c + Vector2.from_angle(i * TAU / 60) * 178, Color("3a2c22"), 2 if i % 5 else 5)
		for i in 12: middle(c + Vector2.from_angle(i * TAU / 12 - PI / 2) * 138 + Vector2(0, 10), str(12 if i == 0 else i), 30, Color("3a2c22"), Kit.bold)
		draw_line(c, c + Vector2.from_angle(at / 720.0 * TAU - PI / 2) * 82, Color("2a5a4a"), 14)
		draw_line(c, c + Vector2.from_angle((at % 60) / 60.0 * TAU - PI / 2) * 130, Color("2a2030"), 7)
		draw_circle(c, 11, Color("b8482f"))
		if wait > 0.0 and not fine: draw_line(c, c + Vector2.from_angle(int(them[mini(n, 3)][2]) / 720.0 * TAU - PI / 2) * 82, Color(UI.AMBER, 0.8), 5)
		var q: Array = them[mini(n, them.size() - 1)]
		text(a + Vector2(480, 110), q[0], 22, UI.AMBER, Kit.bold)
		words(Rect2(480, 124, 360, 150), "\"%s\"" % q[1], 25, UI.TEXT, Kit.hand)
		text(a + Vector2(480, 300), "Left and right: the big hand. Up and down: the little one.", 17, UI.DIM)
		if said != "": words(Rect2(480, 334, 360, 96), said, 25, OK if fine else NO, Kit.hand)
		till(Vector2(720, 460))

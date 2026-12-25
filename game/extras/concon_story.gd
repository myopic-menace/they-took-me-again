class_name ConWeekend
extends RefCounted
## The three days themselves: Friday's line, Saturday's floor, Saturday night with a roll of tape, and Sunday's stage. The hall is concon.gd.

const TRENT := "Trent"
const KYLE := "Kyle"
const OTHER := "Other Kyle"
const CANE := "Kyle With A Cane"
const DAY := [["cc_nach", "Get nachos to your seat", "The panel's in Ballroom B. I'm not going in there UNFED.", "cc_nachos"], ["cc_comm", "Ask Captain Quasar a question", "Ballroom B. There's a microphone. I've got it all written DOWN.", "cc_mic"], ["cc_quizzed", "Beat Trent at the Quasar Quiz", "In the Hall of Quasar. The exhibits have got the ANSWERS on them. Nobody else reads the signs.", "cc_quiz"]]

var c: ConCon
var s: Story
var g: Game:
	get: return s.g


static func steps(st: Story) -> Array: return ConWeekend.new(st)._steps()


func _init(story: Story) -> void:
	s = story
	c = ConCon.new(story)


func say(who: String, words: String) -> void: await s.say(who, words)


func talk(l: Array) -> void: await c.talk(l)


## He's ahead by this many.
func up() -> int:
	var n := 0
	for k: String in ["cc_w_comm", "cc_w_quiz", "cc_w_nach"]: n += 1 if G.did(k) else 0
	return n


func mark(flag: String, won: bool) -> void:
	if won: G.flags["cc_w_" + flag] = true


func _steps() -> Array:
	return [
	{"id": "cc_line", "aside": true, "no_cases": true, "place": "concon", "spot": "back", "turn": 90.0, "hour": 8.0, "title": ["PUDDING COUNTY EXPO HALL. FRIDAY, 8 AM.", "ConCon"], "goal": "Get in the line", "sub": "It goes around the building. It goes around the building, and then it goes around ITSELF.", "at": func() -> String: return "@Walt" if not G.did("cc_lined") else "@Deb",
		"need": ["cc_lined", "cc_badge"], "goals": [["cc_lined", "Get in the line", "Walt's at the back of it. The back's the only bit that's easy to FIND."], ["cc_badge", "Get a badge", "In through the blue doors. There's a DESK. There'll be a system."]],
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.9)
			g.cam(Vector3(18.0, 0, 39.0), 15.0)
			await g.wait(1.6)
			await say("Norb", "Look at it. There's got to be three hundred people. It's got its own WEATHER.")
			await say("Norb", "There's a dinosaur. There's a knight. There's Steve, and he's just come as STEVE.")
			await say("Norb", "And every one of them's hiding something. Nobody dresses like that if they're HAPPY.")
			g.hush()
			g.cam_back()
			g.loose(),
		"on": c.folk({
			"@Walt": func() -> void:
				if G.did("cc_lined"):
					await talk([["Walt", "Go on in, Norm. I'll save your spot. I'd save it anyway. I like doing it."]])
					return
				await talk([["Norb", "Is this the line?"], ["Walt", "This is the line for the line."], ["Norb", "What's the line for the line FOR?"], ["Walt", "So the line doesn't get too long."], ["Norb", "..."], ["Norb", "That's the smartest thing I've ever HEARD."], ["Walt", "Two rules. If there's a gap, you fill it. And you don't let anybody cut in."], ["Walt", "It's all we've got, son. It's a gap, and it's an order."]])
				var k := await c.event("line")
				await talk([["Walt", "I've stood behind a lot of men. That was some of the finest standing I've seen." if k >= 0.65 else "You let a few in. That's all right. My wife was a few."], [null, "door"], ["Linda", "That's you, sweetheart! You're at the front of the back!"], ["Norb", "I did it. I've been in a LINE. I was GOOD at it."]])
				g.lock()
				await g.ui.fade(1.0, 0.4)
				g.norb.position = Vector3(33.0, 0, 38.0)
				g.place.enter(g.norb.position)
				await g.ui.fade(0.0, 0.5)
				g.loose()
				s.done("cc_lined"),
			"@Linda": func() -> void: await c.natter("Linda"),
			"@Deb": func() -> void:
				if not G.did("cc_lined"):
					await talk([["Deb", "Did you come in the FRONT? There's a line, honey. There's a line for the line."]])
					return
				if G.did("cc_badge"):
					await c.natter("Deb")
					return
				await talk([["Deb", "Name?"], ["Norb", "Norbert Plunkett. With two T's. One of them's silent, and I won't say WHICH."], [null, "stamp"], ["Deb", "There you go, Norm."], ["Norb", "It's NORB."], ["Deb", "It's printed, honey."], ["Norb", "Can you print it AGAIN?"], ["Deb", "Course I can. There's a line."], ["Norb", "..."], ["Norb", "Fine. I'll be undercover. Nobody'd ever suspect a NORM."]])
				g.ui.toast("New badge: NORM", "\"HELLO, I'M NORM. ASK ME ABOUT: \" and then nothing. They ran out of room.", UI.AMBER)
				s.done("cc_badge"),
			"cc_bus": func() -> void: g.bark("The shuttle's gone. It's just a sign with a view.")}),
		"after": func() -> void: await g.ui.fade(1.0, 0.3)},

	{"id": "cc_friday", "aside": true, "no_cases": true, "place": "concon", "spot": "lobby", "turn": 0.0, "hour": 11.0, "goal": "Fill a tote", "sub": "There's a table. It says FREE. I've gone a bit light headed.", "at": func() -> String: return "cc_tote" if not G.did("cc_toted") else "@Trent", "need": ["cc_toted", "cc_bet"],
		"goals": [["cc_toted", "Fill a tote", "There's a table on the floor. It says FREE. I've gone a bit light headed."], ["cc_bet", "Somebody said something about your hat", "Four men. Four HATS. They're in the Hall of Quasar, and they're smirking.", "@Trent"]],
		"run": func() -> void:
			g.ui.fade(0.0, 0.6)
			await talk([["Doug", "Hey! Norm! First time?"], ["Norb", "How does he know my... Yes. Yes. I'm Norm. I like SPORTS."], ["Doug", "Me neither! Free stuff's at the back! And the other thing's behind the curtain, if you need it."], ["Norb", "WHAT other thing?"], ["Doug", "You'll know when you need it."]]),
		"on": c.folk({
			"cc_tote": func() -> void:
				if G.did("cc_toted"):
					g.bark("I've got a tote. It's got a tote in it.")
					return
				await talk([["Swag Lady", "One bag each. Whatever fits, you keep."], ["Norb", "WHATEVER fits?"], ["Swag Lady", "...You've done this before."], ["Norb", "I've packed a refrigerator, ma'am. I've packed it with the DOOR shut."]])
				var k := await c.event("tote")
				await talk([["Swag Lady", "I've never seen the bottom of this table. There's a drawing on it." if k >= 0.9 else "That's a good bag. That's a bag with some give in it."], ["Norb", "Thirteen pens. None of them work. That's not a pen, that's a RELATIONSHIP."], [KYLE, "Nice fedora."], ["Norb", "..."], ["Norb", "WHO said that?"]])
				s.done("cc_toted"),
			"@Trent": func() -> void:
				if G.did("cc_toted"): await _bet()
				else: await talk([[TRENT, "One moment. We're admiring a glove."]])}),
		"after": func() -> void: await g.ui.fade(1.0, 0.5)},

	{"id": "cc_saturday", "aside": true, "no_cases": true, "place": "concon", "spot": "floor", "turn": 0.0, "hour": 10.0, "title": ["SATURDAY, 10 AM. IT'S LOUDER.", "The Fedoration"], "goal": DAY[0][1], "sub": DAY[0][2], "goals": DAY, "need": ["cc_nach", "cc_comm", "cc_quizzed"],
		"at": func() -> String:
			for q: Array in DAY:
				if not G.did(q[0]): return q[3]
			return "cc_quiz",
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await talk([["Kiran", "Morning, Norm. You talk in your sleep."], ["Norb", "What did I SAY?"], ["Kiran", "\"Trilby.\" About every ninety seconds. Steve wrote them down."], ["Norb", "There's a curtain, behind the comics. They go in LOUD. They come out QUIET. I logged nine of them yesterday. The knight went in TWICE."], ["Kiran", "That's just the, uh. You should go in, man."], ["Norb", "That's what they'd WANT. Later. When it's dark."], ["Norb", "First, nachos. The panel. The Quiz. If I beat Trent at everything ELSE, he'll be soft by Sunday."]]),
		"on": c.folk({
			"cc_nachos": _nachos, "cc_mic": _mic, "cc_quiz": _quiz,
			"@Trent": func() -> void:
				if G.did("cc_quizzed"): await c.natter(TRENT)
				else: await talk([[TRENT, "The buzzers are warm, Norm. I warmed them."]])}),
		"after": func() -> void:
			await talk([["Norb", "That's %d out of three. And tomorrow, it's the costumes." % up()], ["Norb", "..."], ["Norb", "I haven't GOT a costume."]])
			await g.ui.fade(1.0, 0.5)},

	{"id": "cc_night", "aside": true, "no_cases": true, "place": "concon", "spot": "floor", "turn": 0.0, "hour": 23.0, "title": ["SATURDAY, 11 PM. THEY'VE GONE HOME.", "Some Assembly Required"], "goal": ConCon.SCRAPS[0][1], "sub": ConCon.SCRAPS[0][2], "goals": ConCon.SCRAPS, "need": ["cc_got_cone", "cc_got_foil", "cc_got_box", "cc_got_hoover"],
		"at": func() -> String:
			for q: Array in ConCon.SCRAPS:
				if not G.did(q[0]): return q[3]
			return "cc_cones",
		"run": func() -> void:
			g.ui.fade(0.0, 0.9)
			await talk([["Norb", "Trent's had his costume since MARCH. I've got till ten o'clock tomorrow, and a coat."], ["Norb", "But they've left everything out. It's a whole hall of bits."], ["Norb", "It isn't stealing. It's a SCAVENGER hunt. I just haven't told anybody."]]),
		"on": {
			"cc_cones": func() -> void: await _scrap("cc_got_cone", [["Norb", "A cone. A safety vest. And a CARROT. Somebody's going home without a carrot."]], "Something orange"),
			"cc_nachos": func() -> void: await _scrap("cc_got_foil", [["Norb", "Seven yards of tinfoil. It's been near the cheese. It's been SEASONED."], ["Norb", "And a colander. They must be draining the... I don't want to know what they're draining."]], "Something shiny"),
			"cc_heap": func() -> void: await _scrap("cc_got_box", [["Norb", "Boxes. A tube. There's a pair of wings in here, made out of a REFRIGERATOR carton."], ["Norb", "\"SORRY. THEY WERE TOO WIDE FOR THE BUS.\" ...They'll never be too wide for ME."],
				["Norb", "And there's the CURTAIN. Nobody's guarding it."], [null, "rustle"], ["Norb", "..."], ["Norb", "It's a lamp, six chairs, and a blanket. There's a sign. \"TOO LOUD? SIT DOWN. YOU DON'T HAVE TO BE ANYBODY IN HERE.\""],
				["Norb", "The knight's asleep in the corner. He's got his helmet on his knee. He looks like somebody's UNCLE."], ["Norb", "I kept a LOG on these people."], ["Norb", "I'll sit down. One minute. For the investigation."], [func() -> void:
					await g.ui.fade(1.0, 0.6 if not g.robot else 0.01)
					await g.wait(0.6)
					await g.ui.fade(0.0, 0.6 if not g.robot else 0.01)], ["Norb", "That was forty minutes. Don't tell Trent."]], "Something brown"),
			"cc_hoover": func() -> void: await _scrap("cc_got_hoover", [["Norb", "Easy. Easy, boy. I'm not going to plug you IN."], [null, "vacuum"], ["Norb", "He wasn't plugged in. He WASN'T plugged IN!"], [null, "honk"], ["Norb", "...Good boy. You can be the back."]], "Something that hums")},
		"after": func() -> void: await g.ui.fade(1.0, 0.4)},

	{"id": "cc_sew", "aside": true, "no_cases": true, "place": "concon", "spot": "room", "turn": 0.0, "hour": 23.6, "goal": "Make a costume", "sub": "Tape. Scissors. Glue. And three pages of notes I found in three people's BAGS.", "at": "cc_sew", "need": ["cc_sewn"],
		"run": func() -> void:
			g.ui.fade(0.0, 0.7)
			await talk([["Regular Steve", "HELLO NORM. I AM NOT ASLEEP. I AM NEVER ASLEEP."], ["Norb", "Steve, if you had to be somebody else, for a DAY, who would you be?"], ["Regular Steve", "..."], ["Regular Steve", "THIS IS GOING VERY WELL, THANK YOU."], ["Kiran", "Some of us are trying to lie on a floor."]]),
		"on": {
			"@Regular Steve": func() -> void: await talk([["Regular Steve", "I HAVE LOOKED AT YOUR PLAN. IT HAS MANY ARROWS."]]),
			"@Kiran": func() -> void: await talk([["Kiran", "It's nearly midnight, Norm."], ["Norb", "You KNOW my name's not Norm."], ["Kiran", "It suits you."]]),
			"cc_sew": func() -> void:
				await talk([["Norb", "Reginald. Ms. Quill. Some Kid. They've each written down what they like."], ["Norb", "It all fits TOGETHER. There's one costume in there that keeps all three of them happy. There's only ONE."]])
				var k := await c.event("costume")
				G.choices["cc_suit"] = k
				await talk([["Norb", "Look at it. LOOK at it."], ["Kiran", "What is it?"], ["Norb", "It's what they WANT, Kiran."] if k > 0.5 else ["Norb", "It's what there was TAPE for, Kiran."], ["Kiran", "...I like the bit at the back."]])
				s.done("cc_sewn")},
		"after": func() -> void: await g.ui.fade(1.0, 0.5)},

	{"id": "cc_sunday", "aside": true, "no_cases": true, "place": "concon", "spot": "lobby", "turn": 90.0, "hour": 10.0, "title": ["SUNDAY, 10 AM.", "Best In Show"], "goal": "Get to the Main Stage", "sub": "Through the lobby. Everybody's in there. There's some kind of HOLD UP at the door.", "at": func() -> String: return "cc_mega" if not G.did("cc_jam") else "cc_runway", "need": ["cc_jam", "cc_walked"],
		"goals": [["cc_jam", "Get to the Main Stage", "Through the lobby. There's something stuck in the DOOR."], ["cc_walked", "Walk the runway", "It's a small road, for clothes. I can do a small ROAD."]],
		"cast": func() -> void:
			if G.place != "concon": return
			if not G.did("cc_jam"):
				if not g.place.things.has("cc_mega"):
					g.place.put("cc_mega", 42.0, 32.0, 90, {}, Places.u("cc_mega", "Something stuck in the door", "", {"reach": 2.4}))
					g.place._mark_paths()
				_put(KYLE, 39.6, 30.4, 90)
				_put(OTHER, 38.8, 31.6, 90, "panic")
				_put(CANE, 39.6, 33.4, 60, "point"),
		"on": c.folk({"cc_mega": _jam, "cc_runway": func() -> void:
				if G.did("cc_jam"): await _contest()
				else: g.bark("Not without a way IN."),
			"@Kyle": func() -> void: await talk([[KYLE, "He said it'd fit. He MEASURED it. He measured it lying down."]]),
			"@Other Kyle": func() -> void: await talk([[OTHER, "I told him. I said \"Trent, it's got SHOULDERS.\""]]),
			"@Kyle With A Cane": func() -> void: await talk([[CANE, "I've been pointing at the problem for ten minutes. It isn't helping. It's never not helped BEFORE."]])}),
		"run": func() -> void:
			g.norb.wear(ConCon.suit())
			g.ui.fade(0.0, 0.8)
			await talk([["Norb", "Seven pounds of tape. One vacuum. I can't turn my HEAD."], [null, "creak"], [TRENT, "Don't push. DON'T push. Which one of you's pushing?"]]),
		"after": func() -> void: await g.ui.fade(1.0, 0.7)},

	{"id": "cc_home", "aside": true, "no_cases": true, "place": "concon", "spot": "lobby", "turn": 180.0, "hour": 19.0, "title": ["SUNDAY, 7 PM. THEY'RE ROLLING UP THE CARPET.", "Same Time Next Year"], "goal": "Go home", "sub": "It's over. Everybody's got jobs. The shuttle's outside.", "at": "cc_bus", "need": ["cc_home"],
		"cast": func() -> void:
			if G.place != "concon": return
			for n: String in g.place.folk.keys(): g.place.drop(n)
			_put("Deb", 30.0, 32.4, 90)
			_put("Linda", 31.2, 40.0, 40, "sit")
			_put("Walt", 29.6, 38.9, 90)
			_put("Doug", 28.0, 38.9, 90)
			_put("Wing Lady", 26.2, 38.9, 90)
			_put("The Dinosaur", 24.2, 38.9, 90)
			_put(KYLE, 22.4, 38.9, 90)
			_put(OTHER, 21.0, 38.9, 90)
			_put(TRENT, 19.2, 38.9, 90),
		"run": func() -> void:
			g.norb.wear(Game.norb_look())
			g.ui.fade(0.0, 0.9)
			await talk([["Deb", "We're shut, Norm. It's a carpet sale tomorrow."], ["Norb", "I know. I'm just... I left something."], ["Deb", "What did you leave?"], ["Norb", "..."], ["Norb", "I'm still thinking."]]),
		"on": c.folk({"cc_bus": _home,
			"@Trent": func() -> void: await talk([[TRENT, "I'm not in line. I'm just standing behind a man."]]),
			"@Linda": func() -> void: await talk([["Linda", "It's next year's, sweetheart. Doors in fifty one weeks."]])}),
		"after": func() -> void:
			ConCon.box()["open"] = true
			g.ui.toast("ConCon's staying open", "They can't get anybody to leave. There's a sign by the bus stop, in town.", UI.AMBER)
			await g.ui.fade(1.0, 0.6)
			G.flags["resume_spot"] = "busstop"
			s.come_back()},
	]


func _put(who: String, x: float, z: float, turn := 0.0, pose := "stand") -> void: g.place.person(who, x, z, turn, pose)


# ================================================================ friday

func _bet() -> void:
	await talk([[TRENT, "Gentlemen. Look at this. It's a man in a fedora."], ["Norb", "It's a TRILBY."], [KYLE, "It's a fedora."], [OTHER, "It's a fedora."], [CANE, "It's got the brim."], ["Norb", "It's got a SHORT brim! It's got a short brim, turned UP at the back! That's what a trilby IS!"],
		[TRENT, "We are the Fedoration, Norm. We've got a newsletter. We think we'd know."], ["Norb", "There's a whole BOOK about it! I WROTE it! It's on a forum!"], [TRENT, "..."], [TRENT, "You're TruthHound_88."], ["Norb", "...No. I'm Norm."], [TRENT, "I've been arguing with TruthHound_88 since 2011. He once replied to me at four in the morning, on CHRISTMAS."]])
	g.lock()
	s.right = 0
	var i := await g.ask(["He sounds very WISE", "You were WRONG on Christmas", "Never heard of him"])
	s.right = -1
	g.hush()
	g.loose()
	await talk([[TRENT, ["He's insufferable. I look for his name every single day.", "...I KNEW it. Only one man types like that. Only one man TALKS like that.", "You'd hate him. You'd have so much to talk about."][i]],
		[TRENT, "Sunday. The costume contest. Your best against mine."], ["Norb", "And if I win?"], [TRENT, "Then I'll stand on that stage, at that microphone, and I'll say it's a \"trilby\"."], ["Norb", "And if YOU win?"], [TRENT, "Then you'll say the other word."], ["Norb", "..."], ["Norb", "In front of PEOPLE?"], [null, "thunder"], ["Norb", "...That was a man with a sheet of metal. Fine. FINE. You're ON."]])
	s.done("cc_bet")


# ================================================================ saturday

func _nachos() -> void:
	if G.did("cc_nach"):
		g.bark("I've had nachos. I'm still WEARING nachos.")
		return
	await talk([["Nacho Man", "Large nachos. You eating them here?"], ["Norb", "No. I've got a seat. It's on the other side."], ["Nacho Man", "The other side of the HALL? On a SATURDAY?"], ["Nacho Man", "..."], ["Nacho Man", "I'll do you extra cheese, brother. Go with God."], [KYLE, "I'm getting mine there too. I'm going around the EDGE."]])
	var k := await c.event("nachos")
	mark("nach", k >= 0.55)
	if k >= 0.55: await talk([["Norb", "They made it. MOST of them made it. I had to leave one behind. He told me to."], [KYLE, "I went around the edge. There's no nachos left on the EDGE side of my shirt. I'm wearing the whole tray."]])
	else: await talk([["Norb", "One chip. I've got one chip, and a piece of somebody's tail."], [KYLE, "I went around the edge. It's quicker around the edge. ...You want some of mine?"], ["Norb", "..."], ["Norb", "Yes, please."]])
	s.done("cc_nach")


func _mic() -> void:
	if G.did("cc_comm"):
		g.bark("I've said what I came to SAY. There's a second part. It's longer.")
		return
	if not G.did("cc_nach"):
		g.bark("I'm not doing this on an empty STOMACH.")
		return
	await talk([["Ms. Quill", "We've got time for one question. A question's a sentence that goes up at the end."], ["Norb", "That's me. I've got one. It's really more of a..."], ["Ms. Quill", "Don't."], ["Hal Brandt", "Is he holding a FOLDER?"], ["Ms. Quill", "I'll be making notes, sir. When I look up, I'd like you to have finished."]])
	var k := await c.event("comment")
	mark("comm", k >= 0.65)
	if k >= 0.65: await talk([["Hal Brandt", "..."], ["Hal Brandt", "Forty years. Nobody's ever noticed the door."], ["Norb", "I've got it on TAPE. I've got it on three tapes."], ["Hal Brandt", "It was a mistake, son. I was tired. But I like yours better. Colander, write that down. I've got a second hand."], ["Lieutenant Colander", "Beep."], ["Norb", "I'm in the SHOW. I'm in the actual SHOW!"]])
	else: await talk([["Ms. Quill", "Thank you, sir. Sit down, sir."], ["Hal Brandt", "What was the end of it?"], ["Ms. Quill", "There isn't one, Mr. Brandt. I've seen the folder."], ["Hal Brandt", "...Leave the folder."], ["Norb", "He wants my FOLDER!"]])
	s.done("cc_comm")


func _quiz() -> void:
	if G.did("cc_quizzed"):
		g.bark("It's done. I've still got the FEELING in my thumb.")
		return
	if not (G.did("cc_nach") and G.did("cc_comm")):
		g.bark("The Quiz isn't till after the panel. I'll go and read the SIGNS.")
		return
	var n := ConCon.known().size()
	g.lock()
	s.right = 0
	await say(TRENT, "Ready, Norm? I'd tell you to study. But it's a bit late for a whole CHILDHOOD.")
	await say("Norb", "I've read %d of the exhibits. That leaves me knowing HALF of what I need, about most of it." % (n / 2) if n < 12 else "I've read every sign in this room, Trent. I've read the FIRE EXIT.")
	var i := await g.ask(["I was BORN ready", "Let me read a few more signs"])
	s.right = -1
	g.hush()
	g.loose()
	if i == 1: return
	var k := await c.event("quiz")
	mark("quiz", k >= 0.6)
	if k >= 0.6: await talk([[TRENT, "..."], [TRENT, "The kazoo. I ALWAYS say theremin. I say it in the shower."], ["Norb", "It's a common mistake. For a FEDORA man."], [TRENT, "I haven't enjoyed anything this much since you were wrong about crease depth."], ["Norb", "I was NEVER wrong about crease depth."]])
	else: await talk([[TRENT, "And that's the Quiz."], ["Norb", "My buzzer was BROKEN."], [TRENT, "That was your name badge, Norm. You were pressing your name badge."], [TRENT, "...You knew the one about the gravy, though. Nobody ever knows the gravy."]])
	s.done("cc_quizzed")


# ================================================================ saturday night

func _scrap(flag: String, l: Array, name_: String) -> void:
	if G.did(flag):
		g.bark("I've had the best bits.")
		return
	await talk(l)
	Sound.play("item")
	g.ui.toast(name_, "", UI.GREEN)
	s.done(flag)


# ================================================================ sunday

func _jam() -> void:
	if G.did("cc_jam"): return
	await talk([["Norb", "Trent? Is that YOU in there?"], [TRENT, "It's MEGATRENT. Eleven feet of hand cut foam. It lights up. It's got a second hat, for the hat."], [TRENT, "...It doesn't go through doors."], [KYLE, "They're going to call our names. If he's not on that stage in four minutes, he's out."], ["Norb", "And then I'd WIN."], [TRENT, "Then you'd win."]])
	g.lock()
	s.right = 0
	var i := await g.ask(["Everybody grab a SHOULDER", "Say \"trilby\", and I'll pull", "There's a side door. For NORMS"])
	s.right = -1
	g.hush()
	g.loose()
	G.choices["cc_jam"] = i
	match i:
		0: await talk([["Norb", "I'm not winning because of a DOOR. Kyle, take the left. Kyle, take the right. Kyle... point."], [CANE, "With PLEASURE."]])
		1: await talk([[TRENT, "Never."], ["Norb", "...Good. I'd have thought less of you. Kyles! PULL!"]])
		2: await talk([["Norb", "It says \"STAFF\". I've got the badge. I've got the..."], [TRENT, "It's all right, Norm. Go on. I'd only have stood there. I only built it so I'd have something to come IN."], ["Norb", "..."], ["Norb", "Oh, for... KYLES! Everybody PULL!"]])
	await g.play(Mini.Timing.new({"title": "PULL", "yes": "He MOVED!", "no": "That was his EAR.", "rounds": [["\"On three. Is it ON three, or AFTER three?\"", 0.2, 0.9], ["\"Breathe in, Trent.\" \"I'm made of FOAM.\"", 0.16, 1.15], ["\"Everybody think THIN.\"", 0.13, 1.35]]}))
	g.lock()
	Sound.play("pop")
	Sound.play("boom", -6.0)
	g.stage.shake = 0.5
	g.place.remove("cc_mega")
	g.place._mark_paths()
	for q: Array in [[TRENT, 46.4, 32.6, 270, "sit"], [KYLE, 44.6, 33.6, 60, "stand"], [OTHER, 45.2, 30.8, 120, "stand"], [CANE, 43.8, 34.6, 60, "point"]]: _put(q[0], q[1], q[2], q[3], q[4])
	g.loose()
	await talk([[TRENT, "..."], [KYLE, "Trent. The arms came off."], [OTHER, "The legs came off."], [CANE, "The hat's all right."], [TRENT, "Since March. I did the knees on my LUNCH breaks."], ["Norb", "..."], ["Norb", "I've got tape."], [TRENT, "What?"], ["Norb", "I've got SO much tape, Trent. Hold still."]])
	s.done("cc_jam")


func _contest() -> void:
	if G.did("cc_walked"): return
	g.lock()
	g.cam(Vector3(51.0, 0, 31.6), 9.5)
	g.norb.position = Vector3(53.4, 0, 32.6)
	g.norb.turn(0.0)
	await say("Ms. Quill", "Next. He's come as... it just says \"YES\".")
	await say("Some Kid", "Has it got lasers?")
	await say("Norb", "It's got a CARROT." if int(ConCon.box().get("wore", [0, 0, 0, 0])[2]) == 1 else "It's got ME in it.")
	g.hush()
	g.loose()
	var k := await c.event("runway")
	var suit := float(G.choices.get("cc_suit", 0.5))
	var mine := k * 0.65 + suit * 0.35
	var won := mine >= 0.6
	G.choices["cc_won"] = 1 if won else 0
	g.lock()
	var p := g.place.person(TRENT, 51.0, 30.8, 0, "arms")
	g.cam(Vector3(51.0, 0, 31.6), 9.0)
	await say("Ms. Quill", "And... a great deal of foam. With a man showing through.")
	await say("Some Kid", "It's got a hat on its hat.")
	await say("Reginald", "Hold my cane. Hold ALL of my canes.")
	Sound.play("cheer")
	await g.wait(0.8)
	await say("Ms. Quill", "The judges have conferred. One of them's asked for juice.")
	await say("Ms. Quill", "In first place... is Norm." if won else "In first place... is Megatrent. In second, on a technicality, is Norm.")
	if won:
		await say("Norb", "I WON. I won at being LOOKED at!")
		await say(TRENT, "A bet's a bet. Give me the microphone.")
		await say(TRENT, "Ladies. Gentlemen. Emperors. This man's hat... is not a fedora. It's a tr... It's a tril...")
		await say("Norb", "Look at him. He's gone GRAY.")
	else:
		await say(TRENT, "I WON. With four pieces, and somebody else's TAPE!")
		await say("Norb", "...A bet's a bet. Where's the microphone.")
		await say("Norb", "Everybody. My name's... Norm. And this hat, that I'm wearing, on my head. It's a fed... It's a fedo...")
		await say(TRENT, "Look at him. He's coming apart at the FOIL.")
	s.right = 0
	if won:
		var i := await g.ask(["\"It's a HAT. He's got a HAT on.\"", "Let him finish"])
		s.right = -1
		if i == 0: await say("Norb", "It's a HAT, everybody! It's just a really good HAT! Thank you! Tip your nacho man!")
		else:
			await say(TRENT, "...a trilb.")
			await say("Norb", "I'll take it. That's NINETY percent of a trilby.")
	else:
		s.right = -1
		await say(TRENT, "Give me that. It's a HAT, everybody. He's wearing a HAT. Leave him alone.")
		await say("Norb", "...You didn't have to do that.")
	await say(TRENT, "If we ever settled it, Norm... what would I do in the MORNINGS?")
	await say("Norb", "...")
	await say("Norb", "Crease depth. Thursday. Bring your SOURCES.")
	await say(TRENT, "Oh, I'll bring SOURCES.")
	Sound.play("cheer")
	p.pose = "cheer"
	await g.wait(0.9)
	g.hush()
	g.cam_back()
	g.loose()
	s.done("cc_walked")


func _home() -> void:
	await talk([["Norb", "Well. That's that. Back to the basement."], ["Norb", "..."], ["Norb", "Linda? What are you all doing?"], ["Linda", "It's next year's line, sweetheart. You want to get in early."], ["Norb", "It's fifty one WEEKS away."], ["Walt", "Fifty one weeks, two days. We're not animals. We go home. We just like to see the shape of it."],
		["Doug", "There's a gap here, Norm. Next to me."], ["Norb", "...Is there?"], [TRENT, "He's not cutting in. I was HERE. There's a system."], ["Norb", "The line starts BACK THERE, Trent."]])
	g.lock()
	await g.walk(g.norb, Vector3(17.6, 0, 38.9), 2.4, 90)
	g.cam(Vector3(24.0, 0, 39.0), 13.0)
	await g.wait(0.8)
	await say(TRENT, "...You've gone to the back.")
	await say("Norb", "That's where the line STARTS, Trent.")
	await say(TRENT, "...")
	await say(TRENT, "It's a very nice fedora, Norm.")
	await say("Norb", "TRILBY.")
	await g.wait(0.7)
	g.hush()
	g.cam_back()
	g.loose()
	s.done("cc_home")


# ================================================================ the robot

static func robot(g: Game) -> void:
	var st := g.story
	G.flags["files"] = true
	G.chapter = 7
	G.looked.erase("cc_t_Deb")
	# every small game, let run by itself for a while and then given up on: it has to end
	for q: Array in ConGames.LIST:
		var m := ConGames.play(q[0], {"known": ["ship"]})
		g.ui.over.add_child(m)
		var over := [false]
		m.over.connect(func(_s: float) -> void: over[0] = true)
		m.area = Rect2(200, 130, 880, 540)
		for i in 9000:
			if m.ended: break
			m.t += 0.05
			m.step(0.05)
		if not m.ended and q[0] not in ["costume", "nachos"]: push_error("ROBOT FAILED: %s never ends" % q[0])
		m.queue_free()
	for i in 40: # every costume can be worked out, and every bag can be filled
		var w := ConGames.Costume.new()
		w.begin()
		var fits := 0
		for k in 256: fits += 1 if w.rules.all(func(r: Array) -> bool: return r[2].call([k % 4, k / 4 % 4, k / 16 % 4, k / 64])) else 0
		if fits != 1 or w.rules.size() > 6: push_error("ROBOT FAILED: a costume with %d answers and %d notes" % [fits, w.rules.size()])
		w.free()
		var b := ConGames.Tote.new()
		b.begin()
		if b.bits.reduce(func(n: int, q: Dictionary) -> int: return n + q.cells.size(), 0) != 36 or b.bits.size() > 9: push_error("ROBOT FAILED: a bag of %d things" % b.bits.size())
		b.free()
	ConCon.box()["open"] = true
	await g.go("pudding", "busstop")
	if not g.place.things.has("cc_flyer"): push_error("ROBOT FAILED: no way back to ConCon")
	await st.use("cc_flyer")
	if G.place != "concon": push_error("ROBOT FAILED: the shuttle went to " + G.place)
	for id: String in g.place.things.keys():
		if id.begins_with("cc_") and id not in ["cc_bus", "cc_board", "cc_flyer"] and not id.begins_with("cc_front") and not id.begins_with("cc_d"): await st.use(id)
	for who: String in ConCon.TALK:
		if not g.place.folk.has(who): push_error("ROBOT FAILED: nobody called " + who)
		else: for i in ConCon.TALK[who].size(): await st.use("@" + who)
	for i in ConCon.LADDER.size(): await st.use("cc_board")
	if "cc_norm" not in G.owned and not Loot.words("cc_norm").is_empty(): push_error("ROBOT FAILED: beat everybody, and no hat")
	for q: Array in ConGames.LIST:
		if ConCon.best(q[0]) < 0.9: ConCon.box().best[q[0]] = 1.0
	for i in 3: await st.use("cc_board")
	if not ConCon.medal("cc_reign"): push_error("ROBOT FAILED: three defenses, and no medal")
	for i in 3:
		for who: String in ConCon.TALK: await st.use("@" + who)
	for who: String in ConBook.PAGES:
		if who not in ConBook.got(): push_error("ROBOT FAILED: %s wouldn't sign: %s" % [who, ConBook.needs(who)])
	if not ConCon.medal("cc_book"): push_error("ROBOT FAILED: a full book, and no medal")
	await g.play(ConBook.Book.new())
	await st.use("cc_bus")
	if G.place != "pudding": push_error("ROBOT FAILED: he can't get home")

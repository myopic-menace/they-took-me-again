class_name EtNight
extends RefCounted
## The places that are at their best after dark: the bar, the pool hall, the picture house, the restaurant with the list, the
## motel, and the bed and breakfast. In eats' box: br_tale, po_done {rack: times}, po_at, mo_seen, mo_clean {film: times},
## fa_on (the day he was put on the list), fa_been, bb_n.

static var ALL := {"br": Bar, "po": Pool, "mo": Pictures, "fa": Fancy, "mt": Motel, "bb": Doilies}
const NAMES := {"Hattie": "e8b070", "Amos": "b8c890", "Chalky": "8ac0f0", "Slim": "d0a8e8", "Imogen": "ffa0b0", "Anton": "e8e4d0", "Cal": "a8d8c0", "Mrs. Crimm": "f0c8e0"}
const LOOKS := {
	"Hattie": {"skin": "8a5c40", "hair": "6a6664", "hair_style": "updo", "top": "5a2a34", "legs": "2a2628", "apron": "2a2628", "belly": 0.3, "jowl": 0.5, "tall": 1.0},
	"Amos": {"skin": "e0b090", "hair": "d8d4cc", "hair_style": "ring", "beard": "full", "top": "5a6a4a", "pat": 16, "legs": "4a4438", "belly": 0.7, "hat": "cap", "hat_c": "4a5a3a", "tall": 0.97},
	"Chalky": {"skin": "c89070", "hair": "f0ece4", "hair_style": "messy", "beard": "tache", "top": "2a4a6a", "legs": "2a2a34", "glasses": "2a2a2a", "tall": 1.02},
	"Slim": {"skin": "7a5038", "hair": "1e1a1c", "hair_style": "short", "top": "6a4a7a", "legs": "2a2a30", "belly": 1.0, "jowl": 1.0, "tall": 1.08},
	"Imogen": {"skin": "ecc8b4", "hair": "a8361c", "hair_style": "waves", "top": "8a1a2a", "legs": "1e1a20", "tie": "c8a040", "tall": 0.96},
	"Anton": {"skin": "e4bca4", "hair": "2a2426", "hair_style": "short", "beard": "tache", "top": "1c1a20", "legs": "1c1a20", "tie": "e8e4dc", "tall": 1.08},
	"Cal": {"skin": "b8805c", "hair": "221c1e", "hair_style": "waves", "top": "4a8a7a", "pat": 16, "legs": "4a4a5a", "tall": 1.0},
	"Mrs. Crimm": {"skin": "e8c4b0", "hair": "c8c4d0", "hair_style": "bun", "dress": "a878a0", "pat": 4, "glasses": "c8a040", "apron": "f8f4ec", "belly": 0.3, "jowl": 0.4, "tall": 0.86}}
const FACTS := ["Pool balls used to be made of elephant. People complained. Mostly the elephants.", "\"Last call\" is the most honest thing anybody says all night.", "In the first movie theaters they thought the train was going to come out. They were right to be ready.", "A motel's a motor and a hotel. That means a hotel's a MOTEL with no way out.",
	"The green on a pool table is meant to be grass. It was croquet. It rained. They came inside, and they never went back.", "A maitre d' is a \"master of\". That's all it says. Master of what? He won't tell you.",
	["@Hattie", "She can carry six glasses in one hand. I can carry one hat."], ["@Chalky", "He's called Chalky because of the chalk. I'd thought there'd be more to it. There isn't."], ["@Imogen", "She's seen every film a hundred times, and only ever the last ten minutes. She's all endings."], ["@Cal", "He says nobody's ever stolen a towel. He's STARTED to take it personally."], ["@Mrs. Crimm", "There's a doily under everything in here. I lifted one up. There was another one under it."]]


# ================================================================ The Last Drop
class Bar:
	const INFO := {"name": "The Last Drop", "sign": "THE LAST DROP", "wide": 5.8, "d": 10, "who": "Hattie", "hours": [16, 26, "\"WE KNOW WHERE YOU LIVE. WE'LL WALK YOU.\""], "stands": [6.0, 4.4, 0], "too": [["Amos", [2.6, 6.0, 120], 17, 26]],
		"back": {"d": 3, "at": 1, "name": "The cellar door", "t": "BARRELS", "says": ["\"BARRELS.\" I put my ear on it. It's just dripping. It's called The Last Drop. They're COUNTING them.", "It's shut. It's cold. There's a draft. No, that's what's IN there. That's what it's called."]},
		"wall": "4a3a34", "trim": "3a1a1e", "ink": "f0c870", "floor": "4a3428", "paint": "6a3a34", "paint_p": 1, "roof": "2a2426", "light": "ffb060", "bright": 1.0, "glow": "ffb060",
		"shut": "Shut till four. There's a light on. It's the one that says \"SHUT\".", "poor": "You're $%d short, baby. The water's free. So's the listening.",
		"quiet": "", "verbs": {"et_bottles": "Order a drink", "et_tunes": "Look at the jukebox", "et_stool": "Look at the empty stool"}}
	const HELLO := [["Hattie", "Evening. What'll it be?"], ["Norb", "A milk. In a dirty glass."], ["Hattie", "..."], ["Norb", "...Could you CLEAN the glass?"], ["Hattie", "I like you. Sit anywhere. Not there, that's Amos's elbow."], ["Norb", "Do people tell you things, in here?"], ["Hattie", "Baby, people tell me everything."],
		["Norb", "I run a forum. It's the same, but nobody BUYS anything."]]
	const TALK := [
		[["Norb", "What's the strangest thing you've ever heard?"], ["Hattie", "\"I'll just have the one.\""]],
		[["Hattie", "You've got the face of a man who doesn't get out."], ["Norb", "I'm out now."], ["Hattie", "That's the face."]],
		[["Norb", "How do you know when somebody's had enough?"], ["Hattie", "They start telling me I should open a bar."]],
		[["Hattie", "My grandmother opened this place on the day it was allowed again."], ["Norb", "What did she do the day before?"], ["Hattie", "Same thing, baby. Quieter."]]]
	## Amos's got one story, and it's long. A piece of it at a time, one a night.
	const TALE := [
		[["Amos", "I was forty years on the ferry. Did I ever tell you about the ferry?"], ["Norb", "There isn't a ferry."], ["Amos", "Not NOW there isn't."], ["Amos", "That's the story. Come back tomorrow. I'm slow, but I'm thorough."]],
		[["Amos", "So. It went from this side of the falls to the other side. Thirteen cents."], ["Norb", "THIRTEEN?"], ["Amos", "Twelve for you, and one for the goat."], ["Norb", "What goat?"], ["Amos", "...I'm getting ahead of myself."]],
		[["Amos", "The goat had a ticket. Every day. Same time. On its own."], ["Norb", "Where was it going?"], ["Amos", "I asked. It's a goat."], ["Norb", "And it came back?"], ["Amos", "Every night, on the six fifteen. Wearing a scarf."]],
		[["Amos", "One day, no goat."], ["Norb", "..."], ["Amos", "I held the boat. Twenty minutes. Forty people on it. Nobody said a word. They all looked at the hill."], ["Norb", "And then?"], ["Amos", "And then it's late, son, and that's my glass."]],
		[["Amos", "She came over the hill at a run. No scarf. There was a little one behind her."], ["Norb", "A little goat?"], ["Amos", "A little goat. It was wearing it."], ["Norb", "..."], ["Norb", "...Did it GET there?"], ["Amos", "Got there Tuesday. It had its hoof on the rail the whole way."]],
		[["Norb", "What happened to the ferry?"], ["Amos", "They built the bridge. You could walk it, for nothing. Last trip, there were three of us on it. Me, and two goats."], ["Norb", "Did you charge them?"], ["Amos", "Thirteen cents."], ["Amos", "Then I gave them the change. One, for the goat."], ["Norb", "..."], ["Norb", "I believe every WORD of that. I'd like that written down."]]]
	const THEIRS := {"Amos": TALE}
	const DRINKS := [["Milk", 1, "It's milk. In a bar. I've never felt so dangerous."], ["Ginger ale", 2, "I had it neat. It went up my nose. I told her it was emotion."], ["\"The usual\"", 2, "I don't HAVE a usual. She made me one anyway. It's got a cherry in it. I've got a usual."]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("et_shelves", x + 6.0, z + 3.25, 0, {}, {})
		p.put("bar", x + 6.0, z + 5.6, 0, {"w": 6.0, "c": "5a3020", "wood": 1, "p": 1, "till": 1})
		p.put("et_bottles", x + 5.0, z + 5.6, 0, {}, Eats.hung("et_bottles", "The bar"))
		for i in 5: p.put("stool", x + 3.8 + i * 1.1, z + 6.7, 0, {"c": "6a2a2a"}, {"free": true} if i != 4 else Eats.hung("et_stool", "An empty stool"))
		p.put("jukebox", x + 0.6, z + 8.4, 90, {}, Eats.u("et_tunes", "Jukebox"))
		p.put("booth", x + 8.2, z + 8.4, 90, {"c": "4a2024"})
		p.put("bulb", x + 3.0, z + 8.0, 0, {"lc": "ff9a50", "e": 0.9, "r": 5.0}, {"free": true})

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"et_bottles":
				var i := await Eats.pick(g, ["Hattie", "What'll it be, baby?" + Bites.have()], DRINKS.map(func(q: Array) -> String: return Bites.row(q[0], q[1])), "(Just lean on it)")
				if i < 0 or await Eats.short(s, "br", DRINKS[i][1]): return true
				Eats.had(g, DRINKS[i][2], "fizz", DRINKS[i][1])
			"et_tunes": g.bark(Fresh.of(["Every song on it's about leaving. Everybody here's been sitting down since 1980.", "\"OUT OF ORDER.\" Under it: \"SO AM I. M.\" Amos is a poet.", "Somebody's paid for the same song nine times. It's still going. It's got a very long SAD bit."]))
			"et_stool": g.bark(Fresh.of(["There's a little brass plate on it. \"CLEM. NEVER MISSED A WEDNESDAY.\" It's worn smooth.", "Nobody sits there. Nobody says why. I took my hat off to it."]))
		return true

	## One piece a night. After that he starts again: it's a good story.
	static func tale(s: Story) -> void:
		if int(Eats.box().get("br_day", -1)) == Eats.day():
			await s.g.talk([["Amos", "That's all of it for tonight. I've got to leave you wanting more. It's how you get a drink bought."]])
			return
		Eats.box()["br_day"] = Eats.day()
		var n := Eats.add("br_tale")
		await s.g.talk(TALE[(n - 1) % TALE.size()])
		if n == TALE.size(): s.g.ui.toast("One, for the goat", "He's heard all of Amos's story.", Color("b8c890"))
		G.save()

	static func test(s: Story, bad: Callable) -> void:
		for i in TALE.size() + 1:
			Eats.add("day")
			await tale(s)
		if Eats.num("br_tale") < TALE.size(): bad.call("Amos lost his place")


# ================================================================ Behind the Eight
class Pool:
	const INFO := {"name": "Behind the Eight", "sign": "BEHIND THE EIGHT", "wide": 6.8, "px": 0.34, "d": 10, "who": "Chalky", "hours": [15, 25, "\"NO MONEY ON THE TABLE. IT STAINS.\""], "stands": [1.7, 4.0, 90], "too": [["Slim", [7.6, 4.0, 200], 18, 25]],
		"wall": "2a4a4a", "trim": "1a2a4a", "ink": "ffe8a0", "floor": "3a3a40", "floor_p": 4, "paint": "3a5a5a", "roof": "2a2a30", "light": "ffe0a0", "bright": 1.1, "glow": "8ac0f0",
		"shut": "Shut till three. I can hear one ball rolling. It's been rolling since I GOT here.", "poor": "You're $%d short, kid.",
		"quiet": "Let me set the table, kid. You can't rush a table.",
		"verbs": {"et_table": "Try Chalky's table", "et_cues": "Look at the cues", "et_photo": "Look at the photograph"}}
	const HELLO := [["Chalky", "You play?"], ["Norb", "I've played it on a computer."], ["Chalky", "What's it like?"], ["Norb", "There's no chalk."], ["Chalky", "Then you haven't played it."], ["Norb", "It's only angles. Everything's angles. I've got a wall of them at home, with string."], ["Chalky", "Ha! All right, String. I'll set one up, you knock it down."]]
	const TALK := [
		[["Chalky", "I lost this place once. In a game."], ["Norb", "How did you get it back?"], ["Chalky", "The fella took one look at the roof, and he gave it back the same night."]],
		[["Norb", "Who's the best you've ever seen?"], ["Chalky", "A lady in a raincoat. Came in one night, ran nine tables, had half a ginger ale, and went home."], ["Norb", "...What was her name?"], ["Chalky", "Didn't say. She paid in quarters."], ["Norb", "..."], ["Norb", "QUARTERS. That's somebody with a laundry schedule."]],
		[["Chalky", "Don't hit it hard. Everybody hits it hard. You want to ask it."], ["Norb", "Ask it WHAT?"], ["Chalky", "If it'd mind."]],
		[["Norb", "Why's one of the balls got TEETH marks?"], ["Chalky", "Slim lost. He's a big fella. He gets hungry."]]]
	const THEIRS := {"Slim": [
		[["Slim", "I'm not playing. I'm watching."], ["Norb", "There's nobody playing."], ["Slim", "I'm early."]],
		[["Norb", "Why do they call you slim?"], ["Slim", "It was that or \"Chances\"."]],
		[["Slim", "You know what I like about this place? Nobody asks you how you are."], ["Norb", "How ARE you?"], ["Slim", "..."], ["Slim", "I'm pretty good. Huh."]]]}

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("et_table", x + 5.0, z + 5.6, 0, {}, Eats.u("et_table", "Chalky's table", "", 2.3))
		p.put("et_table", x + 5.0, z + 2.0, 0, {"cloth": "7a2a3a"}, {})
		p.put("et_cues", x + 0.1, z + 6.8, 90, {}, Eats.hung("et_cues", "Cues"))
		p.put("picture", x + 8.4, z + 0.1, 0, {"w": 0.9, "h": 0.6}, Eats.hung("et_photo", "A photograph"))
		p.put("clubtable", x + 1.0, z + 1.2)
		p.put("stool", x + 9.2, z + 7.4)
		p.put("stool", x + 9.2, z + 8.4)
		p.put("et_shade", x + 5.0, z + 5.6, 0, {}, {"free": true, "y": 2.0})
		p.put("et_shade", x + 5.0, z + 2.0, 0, {}, {"free": true, "y": 2.0})

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"et_table": await play(s)
			"et_cues": g.bark(Fresh.of(["They're all a bit bent. He says it's the floor. The floor's a bit bent, too. So they come out straight.", "One of them's got a name on it. \"BRENDA\". It's got its own hook."]))
			"et_photo": g.bark(Fresh.of(["It's a team. 1974. They're all looking at the camera. The ball isn't. The ball's looking at the pocket.", "There's one of them with his head cut out. It's just a hole. Chalky says that was the frame. I'm not ruling out the frame."]))
		return true

	static func play(s: Story) -> void:
		var g := s.g
		var racks := EtGames.Pool.RACKS
		var done := Eats.sub("po_done")
		var l := range(racks.size()).filter(func(i: int) -> bool: return not done.has(str(i)))
		var i: int = l[0] if not l.is_empty() else Eats.num("po_at") % racks.size()
		var out := {"won": false, "shot": false}
		var again := await Eats.pick(g, ["Chalky", "This one's called %s. %s." % [racks[i][0], "One shot" if racks[i][3] == 1 else "%d shots" % racks[i][3]]], ["Pick up a cue"], "(Chalk it, and put it back)")
		if again < 0: return
		await g.play(EtGames.Pool.new({"rack": i, "out": out}))
		if not out.shot: return
		if not out.won:
			await g.talk([["Chalky", Fresh.of(["You asked it wrong. Set it up again?", "Close. The table's still there, kid. So am I.", "That's how you learn. That, and doing it four hundred times."])]])
			return
		Eats.add("po_at")
		var new := not done.has(str(i))
		Eats.got(g, "po_done", str(i), racks[i][0], racks.size(), "tables cleared")
		if new: Purse.earn(g, 4, "Chalky pays up. It's from the jar. It's all in quarters.")
		await g.talk([["Chalky", racks[i][4]]])
		if new and done.size() == racks.size():
			G.points += 1
			await g.talk([["Chalky", "That's all of them, String. I don't have any more."], ["Norb", "You could make some up."], ["Chalky", "You make one. I'll put your name on it."], ["Norb", "..."], ["Norb", "It'll need more string."]])
		G.save()

	static func test(s: Story, bad: Callable) -> void:
		for i in EtGames.Pool.RACKS.size():
			var m := EtGames.Pool.new({"rack": i, "out": {}})
			m.set_up()
			for q: Array in EtGames.Pool.KNOWN[i]:
				m.hit(q[0], q[1])
				var n := 0
				while m.rolling and n < 5000:
					m.roll()
					n += 1
				m.settle()
			if not m.cleared(): bad.call("that table can't be cleared: " + EtGames.Pool.RACKS[i][0])
			m.free()
			s.right = 0
			await play(s)


# ================================================================ The Bijou-ish
class Pictures:
	const INFO := {"name": "The Bijou-ish", "d": 10, "who": "Imogen", "hours": [13, 25, "\"TWO THIRTY, SEVEN, AND WHEN WE FEEL LIKE IT.\""], "stands": [2.4, 7.4, 0],
		"wall": "5a2a3a", "trim": "c8a040", "floor": "6a1a2a", "floor_p": 4, "paint": "8a4a50", "paint_p": 8, "roof": "2a2028", "light": "ffc890", "bright": 1.0,
		"shut": "\"NEXT SHOWING: LATER.\" That's the most suspense I've had all year.", "poor": "You're $%d short, darling. You can stand out here and listen. It's mostly violins.",
		"quiet": "We're rewinding, darling. It's very old. It likes a rest.",
		"verbs": {"et_ticket": "Buy a ticket", "et_poster": "See what's on", "et_corn": "Look at the popcorn"}}
	const HELLO := [["Imogen", "Welcome to The Bijou-ish."], ["Norb", "There's already a Bijou. It's up the hill."], ["Imogen", "Yes, darling. That's why we're ish."], ["Norb", "What's the difference?"], ["Imogen", "They've got one film, and they've had it since 1961. We've got four. We've had them since 1962."],
		["Norb", "That's nearly a RIVALRY."], ["Imogen", "One thing. The popcorn's loud, and Row C is louder. Eat when the film's making a noise. When it goes quiet, darling, so do you."]]
	const TALK := [
		[["Norb", "Who's always in ROW C?"], ["Imogen", "The Hushers. They've got season tickets. I don't believe they like films."]],
		[["Imogen", "I wanted to be in the pictures."], ["Norb", "What happened?"], ["Imogen", "I'm in this one. I'm the hand that shuts the curtain. Every night. Two shows."], ["Norb", "...It's a very good hand."]],
		[["Norb", "Do people ever cry?"], ["Imogen", "Only at the prices, darling."]]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.room("et_mo", "The screen", x, z, 10, 6, Color("2a1a24"), 4, Color("3a2030"), 8)
		p.gap(x + 4, z + 6, 0, 2)
		p.put("up_screen", x + 5.0, z + 0.1, 0, {}, {"free": true})
		for r in 2: for q: float in [2.2, 7.8]: p.put("pew", x + q, z + 2.9 + r * 1.3, 180)
		p.put("bar", x + 2.4, z + 8.2, 0, {"w": 1.8, "c": "8a1a2a", "till": 1}, Eats.u("et_ticket", "Tickets"))
		p.put("up_popcorn", x + 8.8, z + 7.0, 0, {}, Eats.u("et_corn", "Popcorn machine"))
		p.put("poster", x + 0.1, z + 8.6, 90, {"c": "1c2440", "tc": "ffe0a0", "t": "NOW\nSHOWING:\nIT\nVARIES", "px": 0.16}, Eats.hung("et_poster", "What's on"))
		p.put("et_marquee", x + 5.0, z + 10.1, 0, {}, {"free": true}).set_meta("wall", true) # it goes when he's inside

	static func on() -> int:
		var clean := Eats.sub("mo_clean")
		var l := range(EtGames.Hush.FILMS.size()).filter(func(i: int) -> bool: return not clean.has(str(i)))
		return (Eats.day() + Eats.num("mo_n")) % EtGames.Hush.FILMS.size() if l.is_empty() else l[Eats.num("mo_n") % l.size()]

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"et_ticket": await _go_in(s)
			"et_poster": g.bark("\"%s\" %s" % [EtGames.Hush.FILMS[on()].name, EtGames.Hush.FILMS[on()].says])
			"et_corn": g.bark(Fresh.of(["It comes in a bag. The bag's made of the loudest paper there is. Somebody chose that. Somebody HATED us.", "Small, medium and large. They're all the same bag. The large one's full."]))
		return true

	static func _go_in(s: Story) -> void:
		var g := s.g
		if not await Eats.rested(s, "mo"): return
		var f: Dictionary = EtGames.Hush.FILMS[on()]
		var i := await Eats.pick(g, ["Imogen", "It's \"%s\". $3, and the popcorn's included. Unfortunately." % f.name], ["One, please: $3"], "(It might be GOOD, though)")
		if i < 0 or await Eats.short(s, "mo", 3): return
		var out := {"ate": 0.0, "shh": 0, "done": false}
		var which := on()
		await g.play(EtGames.Hush.new({"film": which, "out": out}))
		if not out.done:
			Purse.earn(g, 3, "Imogen gave him his money back. She said she'd wanted to leave, too.")
			return
		Eats.rest("mo")
		Eats.add("mo_n")
		G.nerve = 1.0
		G.fizz = minf(1.0, G.fizz + Bites.fizz(3) * float(out.ate)) # as much as he had of the popcorn
		await g.talk(f.end)
		if out.ate >= 1.0 and out.shh == 0:
			if Eats.got(g, "mo_clean", str(which), f.name, EtGames.Hush.FILMS.size(), "films without a \"shh\""): await g.talk([["Imogen", "A whole bag. And nobody turned around. Darling, I've worked here for nineteen years."]])
		elif out.shh >= 3: await g.talk([["Imogen", "They've asked me to speak to you. So I'm speaking to you. Hello, darling."]])
		elif out.ate < 1.0: await g.talk([["Imogen", "You've left some."], ["Norb", "I was being polite."], ["Imogen", "I heard. I mean, I didn't."]])
		G.save()

	static func test(s: Story, bad: Callable) -> void:
		for i in EtGames.Hush.FILMS.size() + 1:
			Eats.box().erase("next_mo")
			s.right = 0
			await _go_in(s)
		for f: Dictionary in EtGames.Hush.FILMS: # there has to be time to eat it all, even on the hardest
			var loud: float = f.bits.reduce(func(a: float, q: Array) -> float: return a + (q[0] if q[1] else 0.0), 0.0)
			if loud < EtGames.Hush.BAG * 1.25: bad.call("there isn't time for the popcorn in " + f.name)


# ================================================================ Le Spoon
class Fancy:
	const INFO := {"name": "Le Spoon", "sign": "Le Spoon", "wide": 3.6, "d": 10, "who": "Anton", "hours": [17, 24, "\"BY ARRANGEMENT. NOT WITH YOU.\""], "stands": [4.0, 7.6, 0],
		"wall": "e8e0d0", "brick": 13, "trim": "2a2a30", "ink": "e8d8a0", "floor": "e0dcd4", "floor_p": 14, "paint": "3a4038", "roof": "3a3a40", "light": "fff0d0",
		"shut": "Shut. There's a menu in the window. There aren't any PRICES on it. That's the price.", "poor": "Monsieur is $%d short. We shall say no more about it. We shall say it to each other, later.",
		"quiet": "", "verbs": {"et_list": "Ask for a table", "et_coats": "Look at the coats", "et_fmenu": "Read the menu"}}
	const HELLO := [["Anton", "Good evening. Monsieur has a reservation?"], ["Norb", "I've got LOTS of reservations. I've got them about the carpet."], ["Anton", "..."], ["Anton", "We are full, monsieur."], ["Norb", "I can't hear anybody."], ["Anton", "They are very well brought up."]]
	const TALK := [
		[["Norb", "Is that a real accent?"], ["Anton", "It is really mine, monsieur. I have paid for it."]],
		[["Anton", "Monsieur is wearing a robe."], ["Norb", "It's a coat."], ["Anton", "It has a cord."], ["Norb", "So does the phone."]],
		[["Norb", "Do you ever go to the Comet?"], ["Anton", "...Thursdays. After midnight. By the back."], ["Norb", "What do you have?"], ["Anton", "The tenders, monsieur. If you repeat this, I shall say that you were never tall."]]]
	const WAITS := 4 # days on the list

	static func waits() -> int: return clampi(WAITS - (Eats.day() - int(Eats.box().get("fa_on", Eats.day()))), 0, WAITS)
	static func his() -> bool: return Eats.box().has("fa_on") and waits() == 0

	## The dining room: there's no seeing into it till he's got a table.
	static func ready(p: Place) -> void:
		if Eats.num("fa_been") > 0: p.unlock("et_fa_in")
		else: p.lock("et_fa_in", "\"DINERS ONLY.\" There's a tiny, tiny violin. I've been told there's a list.")

	static func inside(p: Place, x: int, z: int) -> void:
		p.room("et_fa", "The dining room", x, z, 10, 5, Color("6a2a34"), 4, Color("4a5048"), 17)
		p.door(x + 7, z + 5, 0, {"id": "et_fa_in", "name": "The dining room", "c": "2a2a30", "lock": "\"DINERS ONLY.\""})
		for q: Array in [[2.0, 1.8], [5.0, 1.8], [8.2, 1.8], [2.0, 3.8], [5.0, 3.8]]: p.put("clubtable", x + q[0], z + q[1])
		p.put("et_podium", x + 4.0, z + 8.4, 0, {}, Eats.u("et_list", "The list", "", 1.9))
		p.put("coatrow", x + 1.4, z + 5.5, 0, {}, Eats.u("et_coats", "Coats"))
		p.put("et_menu", x + 0.1, z + 8.0, 90, {"t": "la pea", "c": "2a2a30", "w": 1.9}, Eats.hung("et_fmenu", "The menu"))
		p.put("plant", x + 9.2, z + 5.8)
		p.put("up_rope", x + 8.6, z + 8.6, 0, {}, {})

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"et_list": await _table(s)
			"et_coats": g.bark(Fresh.of(["Six coats, and I've never seen six people. Somebody's paying for those hooks.", "One of these has got a name in it. \"PROPERTY OF LE SPOON\". They're the restaurant's OWN coats. They're for show."]))
			"et_fmenu": g.bark(Fresh.of(["\"A pea.\" \"Another pea, in memory of the first.\" \"Foam.\" ...Foam of what?", "\"Chicken, considered.\" They didn't COOK it. They just thought about it."]))
		return true

	static func _table(s: Story) -> void:
		var g := s.g
		var b := Eats.box()
		if not b.has("fa_on"):
			if await Eats.pick(g, ["Anton", "I could put monsieur on the list. It is long."], ["Go on the list"], "(He's got a tender at HOME)") < 0: return
			b["fa_on"] = Eats.day()
			await g.talk([["Anton", "It is done. Monsieur is number four hundred and fourteen."], ["Norb", "How long's THAT?"], ["Anton", "Some of them are dead, monsieur. A few days."]])
			G.save()
			return
		if not his():
			await g.talk([["Anton", ["Tomorrow, monsieur. I can hardly believe it myself.", "Monsieur is number thirty eight. There was a scandal.", "Monsieur is number one hundred and six. Somebody chose Italian.", "Monsieur is number four hundred and thirteen. It moves."][clampi(waits() - 1, 0, 3)]]])
			return
		var first := Eats.num("fa_been") == 0
		if await Eats.pick(g, ["Anton", "Monsieur's table is ready. It is $20." if first else "The usual table, monsieur? It is $20."], ["Have dinner: $20"], "(Twenty DOLLARS)") < 0 or await Eats.short(s, "fa", 20): return
		Eats.add("fa_been")
		ready(g.place)
		Bites.give(g, 20)
		Sound.play("ding", -6.0)
		if not first:
			await g.talk([["Anton", ["Tonight, a carrot. It has been told about you.", "Tonight, a soup. It is in the spoon. That is all of it.", "Tonight, chicken. In strips. In a crumb. ...The chef has been going out, on Thursdays."][Eats.num("fa_been") % 3]], ["Norb", ["It's nodding at me.", "It was over so fast. I miss it already.", "...That's a tender. That's a tender on a big WHITE PLATE."][Eats.num("fa_been") % 3]]])
			G.save()
			return
		await g.talk([["Anton", "For the first course, a pea."], ["Norb", "ONE?"], ["Anton", "It is a very good one."], ["Norb", "..."], ["Norb", "It IS a very good one."],
			["Anton", "For the second course, a warm plate."], ["Norb", "What's ON it?"], ["Anton", "The warmth, monsieur."], ["Norb", "...I'm not even angry. My hands feel wonderful."],
			["Anton", "And from the chef, with his compliments."], ["Norb", "..."], ["Norb", "That's a chicken tender."], ["Anton", "He saw monsieur through the little window. He said, \"Finally, an honest man.\""], ["Norb", "..."], ["Norb", "I'm going to need a minute."]])
		G.points += 1
		g.ui.toast("A regular at Le Spoon", "The dining room's open to him now. Anton still sighs.", Color("e8e4d0"))
		G.save()

	static func before_test(p: Place) -> void: ready(p)

	static func test(s: Story, bad: Callable) -> void:
		s.right = 0
		Eats.box().erase("fa_on")
		await _table(s)
		for i in WAITS:
			if his(): bad.call("he got a table too soon")
			await _table(s)
			Eats.add("day")
		for i in 3: await _table(s)
		if Eats.num("fa_been") < 1: bad.call("he never got his table")
		if s.g.place.doors.any(func(d: Dictionary) -> bool: return d.id == "et_fa_in" and d.lock != ""): bad.call("the dining room's still shut")


# ================================================================ The Second Wind
class Motel:
	const INFO := {"name": "The Second Wind", "w": 24, "front": 7, "who": "Cal", "hours": [14, 34, "\"RING THE BELL. THEN WAIT. THEN RING IT NICELY.\""], "stands": [20.6, 1.7, 0],
		"wall": "c8b088", "brick": 9, "trim": "2a7a70", "floor": "7a6a50", "floor_p": 4, "paint": "a8c0b0", "roof": "7a4a34", "light": "ffe0b0",
		"shut": "\"OFFICE SHUT. OUT CATCHING MY BREATH.\" It's in the name.", "poor": "You're $%d short, man. You want to just sit for a bit? Sitting's free.",
		"quiet": "", "verbs": {"et_rooms": "Look at the board", "et_postcards": "Read a postcard", "et_ice": "Get some ice"}}
	const HELLO := [["Cal", "Hey, man. Need a room?"], ["Norb", "I live in this town."], ["Cal", "Yeah. We get a lot of that."], ["Norb", "What do they DO here?"], ["Cal", "They lie on a bed that nobody they know has ever sat on. Then they go home, and they're nicer."], ["Norb", "..."], ["Norb", "That's the first thing anybody's said all day that I couldn't argue with."]]
	const TALK := [
		[["Norb", "What time's checkout?"], ["Cal", "Whenever, man. There's a place out on the highway that's really strict about it."]],
		[["Cal", "The ice machine's been making the same noise since I started."], ["Norb", "What noise?"], ["Cal", "Like it's about to say something."]],
		[["Norb", "Have you ever had anybody famous?"], ["Cal", "A guy who looked like a guy. We put up a plaque. It says \"A GUY\"."]],
		[["Cal", "Sometimes I put the \"NO\" on, on the sign. Even when it's empty."], ["Norb", "WHY?"], ["Cal", "It gives the rooms a night off, man."]]]
	const DOORS := [["1", ["\"No, thank you! We've got towels!\"", "\"We've still got towels!\""]], ["2", ["\"Is that you, Paulette?\"", "\"...You don't sound like Paulette.\""]], ["3", ["(Somebody's practicing the trombone. They stop. They wait for me to go.)", "(One very quiet \"parp\".)"]], ["4", ["\"I'm asleep.\"", "\"I'm STILL asleep.\""]]]
	const CARDS := ["\"Dear Mom. We got as far as Pudding Falls. The falls are nice. Dad says they're smaller than in the brochure. Dad's smaller than in the brochure.\" It was never sent.", "\"Wish you were here. Then I could be there.\" That's not a postcard. That's a MATH problem.", "It's a picture of the motel. In the picture there's somebody in the window. They're holding this postcard."]

	static func inside(p: Place, x: int, z: int) -> void:
		var w := x - 17 # the rooms are all to the west of the office
		Closed.building(p, "et_mt_rooms", Rect2i(w, z, 17, 8), {"c": "c8b088", "p": 9, "rc": "7a4a34", "roof": "flat", "windows": [[w + 2, z + 8, 0, 2], [w + 6, z + 8, 0, 2], [w + 10, z + 8, 0, 2], [w + 14, z + 8, 0, 2]],
			"doors": range(4).map(func(i: int) -> Array: return [w + 1 + i * 4, z + 8, 0, "et_room%d" % (i + 1), {"name": "Room %d" % (i + 1), "c": "2a7a70", "t": str(i + 1), "tb": "f0e8d0", "verb": "Knock", "answer": DOORS[i][1]}])})
		p.put("bar", x + 3.6, z + 2.9, 0, {"w": 3.0, "c": "8a6a48", "wood": 1, "p": 1})
		p.put("sh_keys", x + 3.4, z + 0.1, 0, {}, Eats.hung("et_rooms", "The board", "", 3.6))
		p.put("et_cards", x + 0.8, z + 5.2, 90, {}, Eats.u("et_postcards", "Postcards"))
		p.put("armchair", x + 5.9, z + 5.6, 270, {"c": "5a7a6a"})
		p.put("plant", x + 6.3, z + 0.7)
		p.put("icebox", w + 16.4, z + 8.9, 0, {}, Eats.u("et_ice", "Ice"))
		for i in 3: p.put("lawnchair", w + 3.6 + i * 4.0, z + 8.8, 0)

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"et_rooms": g.bark(Fresh.of(["One, two, three, four. Every one's out. There's four rooms, and there's FORTY hooks. He's an optimist.", "There's a hook marked \"13\". There's a little note on it. \"Nice try.\""]))
			"et_postcards": g.bark(CARDS[(Eats.add("mt_card") - 1) % CARDS.size()])
			"et_ice":
				Sound.play("rustle")
				g.bark(Fresh.of(["I got some ice. I didn't have anything to put it in. I'm holding it. We're both worse off.", "It's going to say something. It's going to... no. It's THINKING about it."]))
		return true

	static func test(s: Story, _bad: Callable) -> void: for i in 4: await s.use("et_room%d" % (i + 1))


# ================================================================ Doilies
class Doilies:
	const INFO := {"name": "Doilies", "sign": "DOILIES", "wide": 4.0, "who": "Mrs. Crimm", "hours": [7, 21, "\"BED. BREAKFAST. BOTH, IF YOU LIKE.\""], "stands": [6.6, 4.6, 0],
		"back": {"d": 3, "at": 1, "name": "The stairs", "t": "GUESTS", "says": ["\"GUESTS.\" That's upstairs. There's a lot of lace. It goes up into the dark.", "Somebody's walking around up there. In slippers. I can hear how clean it is."]},
		"wall": "e8d8e0", "brick": 9, "trim": "8a5a80", "floor": "8a6048", "paint": "e0d0d8", "paint_p": 8, "roof": "6a5068", "light": "ffe8d8",
		"shut": "\"GUESTS ARE ASLEEP. SO IS EVERYBODY NICE.\" That was aimed.", "poor": "You're $%d short, dear. I won't tell a soul. Except at bridge.",
		"quiet": "", "verbs": {"et_tea": "Have some tea", "et_doily": "Count the doilies", "et_gbook": "Read the guest book"}}
	const HELLO := [["Mrs. Crimm", "Wipe your feet, dear."], ["Norb", "I did."], ["Mrs. Crimm", "Now wipe the mat."], ["Norb", "..."], ["Mrs. Crimm", "There. Welcome to Doilies. I made them all myself."], ["Norb", "How MANY are there?"], ["Mrs. Crimm", "Do you know, nobody's ever got the same number twice."], ["Norb", "That's not possible. They're doilies."], ["Mrs. Crimm", "Count them, dear. I'll put the kettle on."]]
	const TALK := [
		[["Mrs. Crimm", "Mrs. Hendershot came for tea. She counted two hundred and nine."], ["Norb", "She'd be right."], ["Mrs. Crimm", "Then she counted again, dear. She hasn't been back."]],
		[["Norb", "What do you put UNDER a doily?"], ["Mrs. Crimm", "A table, dear. Or a smaller doily."]],
		[["Mrs. Crimm", "Mr. Crimm used to say there were too many."], ["Norb", "What happened to Mr. CRIMM?"], ["Mrs. Crimm", "He's in the garden, dear."], ["Norb", "..."], ["Mrs. Crimm", "He's doing the beans."]]]
	const COUNTS := [214, 209, 214, 231, 198, 7]
	const SAYS := ["%d. I did it with a finger on each one. That's the number.", "%d. There's five gone. Nobody's LEFT the room.", "%d. They're back. They've got doily written all over them.", "%d. I looked away for a second. She's got a needle in that apron.", "%d. I did it with a pencil this time. She offered me a sharpener.", "%d. There's %d. There's only... they're standing BEHIND each other. I'd sit down, but there's one on the chair."]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("et_tea", x + 6.6, z + 5.8, 0, {}, Eats.u("et_tea", "The tea table"))
		p.put("et_doilies", x + 4.5, z + 3.15, 0, {}, Eats.hung("et_doily", "Doilies", "", 2.2))
		p.put("guestbook", x + 9.2, z + 6.6, 270, {}, Eats.u("et_gbook", "Guest book"))
		p.put("armchair", x + 1.0, z + 6.6, 90, {"c": "c8a0c0"})
		p.put("rug", x + 3.0, z + 6.4, 0, {"c": "a878a0"})
		p.put("dresser", x + 9.0, z + 3.6, 0, {"lamp": 1})
		p.put("clock", x + 7.8, z + 3.1, 0, {}, {"free": true})

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"et_tea":
				if await Eats.pick(g, ["Mrs. Crimm", "There's a cookie with it, dear." + Bites.have()], [Bites.row("Have tea", 2)], "(His hands are too BIG for that cup)") < 0 or await Eats.short(s, "bb", 2): return true
				Eats.had(g, ["The cup's got a handle for one finger. I didn't know which one. I went with the middle, and she tutted.", "It's got milk in it, and it's in a cup, on a saucer, on a doily. It's a very well SUPPORTED drink.", "She asked if I was courting. I said, \"On the FORUM.\" She gave me another cookie."].pick_random(), "fizz", 2)
			"et_doily":
				var i := (Eats.add("bb_n") - 1) % COUNTS.size()
				var words: String = SAYS[i]
				g.bark(words % ([COUNTS[i]] if i < 5 else [COUNTS[i], COUNTS[i]]))
			"et_gbook": g.bark(Fresh.of(["\"Lovely. Very clean. We counted 190.\" \"Charming! 226.\" \"We came for one night. 304. We can't stop.\" They're still UP there.", "\"The bed had a doily. I had a doily. In the morning I was a little bit starched.\" Four stars."]))
		return true

	static func test(s: Story, _bad: Callable) -> void: for i in 6: await uses(s, "et_doily")

class_name EtDay
extends RefCounted
## The places that are open in the day: pizza, coffee, ice cream, bread, noodles, soda, and the yard with the burger stand and
## the taco truck in it. In eats' box: pz_won, pz_at, gr_best, ic_had, ch_gave, so_had, bu_had, ta_heat, ba_day.

static var ALL := {"pz": Pizza, "gr": Coffee, "ic": Cones, "ba": Bread, "ch": Noodles, "so": Soda, "bu": Yard}
const NAMES := {"Paulie": "ff9a7a", "Juniper": "c8e09a", "Flo": "ffb8d8", "Otto": "f0d09a", "Vivian": "ff8a8a", "Fitz": "9ae8f0", "Bunny": "ffc84a", "Juan": "8ae0a0"}
const LOOKS := {
	"Paulie": {"skin": "d8a484", "hair": "2a2224", "hair_style": "short", "beard": "tache", "top": "f0ece4", "legs": "3a3a44", "apron": "c8382e", "belly": 0.6, "jowl": 0.8, "tall": 1.0},
	"Juniper": {"skin": "9a6a4c", "hair": "241a1e", "hair_style": "bun", "top": "5a7a5a", "legs": "3a3430", "apron": "3a2e28", "glasses": "2a2a2a", "jowl": 0.4, "tall": 0.98},
	"Flo": {"skin": "e4b8a0", "hair": "e8e4e0", "hair_style": "curlers", "dress": "f0a8c8", "apron": "f8f4ec", "belly": 0.3, "jowl": 0.5, "tall": 0.88},
	"Otto": {"skin": "d89a70", "hair": "c8964c", "hair_style": "ring", "beard": "full", "top": "f0ece0", "legs": "7a7468", "apron": "e8dcc0", "belly": 0.8, "jowl": 0.6, "tall": 1.04},
	"Vivian": {"skin": "e0b490", "hair": "1c1a1e", "hair_style": "long", "top": "7a2a34", "legs": "2a2a30", "glasses": "a88a5a", "tall": 0.94},
	"Fitz": {"skin": "8a5c40", "hair": "2a2020", "hair_style": "short", "top": "f4f4f0", "legs": "2a3a4a", "tie": "2aa0b0", "hat": "cap", "hat_c": "f4f4f0", "tall": 1.03},
	"Bunny": {"skin": "e8b898", "hair": "c84c1c", "hair_style": "updo", "top": "e8b830", "legs": "3a3a44", "apron": "a83028", "belly": 0.4, "tall": 0.95},
	"Juan": {"skin": "b07a54", "hair": "221c1c", "hair_style": "short", "beard": "tache", "top": "2a7a5a", "legs": "3a3a44", "apron": "f0ece0", "tall": 1.0}}
const FACTS := ["The first pizza delivery was to a queen. She didn't tip. It's not in the books. I'm READING between them.", "Coffee was discovered by goats. A goatherd saw them dancing. We've been chasing those goats ever since.", "Fortune cookies are from California. The cookie never said it wasn't. Nobody asked the cookie.",
	"A baker's dozen is thirteen because of the law. You could be fined for a light loaf. Bread used to be serious.", "A crouton's just bread that's been told it can't go home.", "Brain freeze has got a real name. It's twenty six letters long. By the time you've said it, it's gone.",
	["@Paulie", "He tells everybody two true things and a lie. My whole FORUM can't manage that ratio."], ["@Juniper", "She writes the names wrong on purpose. I've got a cup at home that says \"NOR\". Nor what?"], ["@Otto", "He talks to the dough. The dough rises. I'm only saying what I saw."],
	["@Vivian", "She writes all the fortunes herself. She's never read her own. I'd want to know."], ["@Fitz", "He's got a hat that's only for paper. No. It's a paper hat. It's only for him."], ["@Juan", "The truck's never got parking tickets. The Sheriff has a \"tab\". It's all connected. By salsa."]]
## The four words that get him something that isn't on the board at Bun Intended, and who lets on.
const TIPS := {
	"Juan": [["Juan", "You eat next door too, my friend? It's OK. I'm not hurt."], ["Norb", "I'm keeping an eye on BOTH of you."], ["Juan", "Then ask her for one \"on the roof\". She'll know. You didn't hear it from the truck."]],
	"Juniper": [["Juniper", "Do you ever go to Bunny's? The burger stand?"], ["Norb", "I've been SEEN there."], ["Juniper", "Say \"make it weep\". Just that. Then stand back a little."]],
	"Amos": [["Amos", "I had a burger once. Changed me."], ["Norb", "Changed you HOW?"], ["Amos", "I ordered it \"like Thursday\". Go to Bunny. Say it just like that. Don't smile."]],
	"Chalky": [["Chalky", "After closing, I get a burger. There's a word."], ["Norb", "A PASSWORD?"], ["Chalky", "\"Gone fishing.\" She'll look left. Then she'll look right. Then you eat."]]}


# ================================================================ Slice of Lies
class Pizza:
	const INFO := {"name": "Slice of Lies", "sign": "SLICE OF LIES", "wide": 6.0, "who": "Paulie", "hours": [11, 23, "\"EVERYTHING ON THIS SIGN IS TRUE.\""], "stands": [6.6, 1.6, 0],
		"wall": "a8483a", "trim": "2a5a3a", "floor": "d8c8b0", "floor_p": 5, "paint": "e8d0b0", "paint_p": 8, "roof": "4a2a28",
		"shut": "Shut. \"BACK AT NOON.\" One of those three words is a lie. That's how he GETS you.", "poor": "You're $%d short, pal. And that one's true.",
		"quiet": "Let me think up another one. Good lies take time. The bad ones, you just say.",
		"verbs": {"et_oven": "Look into the oven", "et_slice": "Get a slice", "et_wall": "Read the wall"}}
	const HELLO := [["Paulie", "Welcome! We've been here since 1911. We've got forty kinds. I'm wearing a wig."], ["Norb", "..."], ["Norb", "It's not the wig."], ["Paulie", "Ooh. Which one, then?"], ["Norb", "There's six kinds on the board. I COUNTED them."],
		["Paulie", "He's good! Two true things and a lie. That's how we say hello here."], ["Norb", "So it IS a wig."], ["Paulie", "Come back any time. Catch me out, and the slice is on the house."]]
	const TALK := [
		[["Paulie", "My grandfather started this place with a dollar and a lemon."], ["Norb", "What was the lemon for?"], ["Paulie", "See, you're supposed to ask about the dollar."]],
		[["Norb", "Don't people get tired of it?"], ["Paulie", "My wife hasn't believed me since our wedding."], ["Norb", "What did you say at the wedding?"], ["Paulie", "\"I do.\" She's still checking."]],
		[["Paulie", "A guy came in from the health department. I told him we were very clean, we'd never had a mouse, and I was the Pope."], ["Norb", "And he believed you?"], ["Paulie", "He asked for a blessing."]],
		[["Norb", "You'd do well on the forum."], ["Paulie", "What do they do there?"], ["Norb", "It's like this. But with one true thing."]]]
	## [two that are true, one that isn't, what he says once it's out]
	const ROUNDS := [
		["There's a town in Alaska that had a cat for a mayor.", "Venus spins backward. Nobody told it.", "A goldfish only remembers for three seconds.", "They remember for months. That fish in the bank knows what I said about the bank."],
		["In Switzerland it's against the law to keep just ONE guinea pig.", "A group of hippos is called a bloat.", "If you touch a baby bird, its mother won't take it back.", "She doesn't mind. She'd take it back in a hat. ...I had it in a hat."],
		["The man who invented the pop up ad has said he's sorry.", "A lot of pugs is called a grumble.", "Carrots help you see in the dark.", "That was a story, in the war, to hide the radar. They hid a machine behind a carrot."],
		["The first man over the line in an Olympic marathon had gone eleven miles in a car.", "There were still mammoths around when the pyramids went up.", "Napoleon was the shortest man in his army.", "He was average. The English drew him small. That's how they win."],
		["One man had the hiccups for sixty eight years.", "There's a forest in Utah that's all one tree.", "You lose most of your heat out of the top of your head.", "It's no more than anywhere else. I've got other reasons for the hat. But that hurt."],
		["There's a museum in Massachusetts that only takes BAD paintings.", "Maine is the only state with one syllable.", "You've got to wait an hour after lunch before you go swimming.", "You don't. I've been waiting since 1996."],
		["A blue whale's tongue weighs as much as an elephant.", "There are earthquakes on the Moon.", "Chameleons change color to match the wall behind them.", "It's their mood. It's a lizard with its feelings on the outside. I couldn't live like that."],
		["There's a flight in Scotland that takes about a minute and a half.", "It takes about two years to grow a pineapple.", "Mice love cheese.", "They'd sooner have peanut butter. We've been getting it wrong for a thousand years, and they've been too POLITE to say."],
		["There's a lake in Australia that's bright pink.", "There are more ways to shuffle a deck of cards than there are atoms in the Earth.", "Sugar makes children run around.", "They TESTED it. It's the party. It's the balloons. I had a whole bag of it, and I went to sleep."],
		["There's a basketball court on top of the Supreme Court.", "One man got hit by lightning seven times.", "If you go out with wet hair, you'll catch a cold.", "It's germs. It was never the hair. I've got to go home and tell somebody that, and I'm not looking FORWARD to it."]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("bar", x + 6.4, z + 2.8, 0, {"w": 3.0, "c": "2a5a3a", "p": 8, "till": 1})
		p.put("et_oven", x + 2.6, z + 0.9, 0, {}, Eats.u("et_oven", "The oven", "", 2.0))
		p.put("et_pies", x + 3.9, z + 2.8, 0, {}, Eats.u("et_slice", "Slices"))
		p.put("poster", x + 0.1, z + 4.2, 90, {"c": "f0e8d0", "tc": "8a2a20", "t": "TRUE.\nTRUE.\nNOT\nTRUE.", "px": 0.2}, Eats.hung("et_wall", "The wall"))
		for i in 2: p.put("booth", x + 1.8 + i * 6.2, z + 6.0, 90, {"c": "8a2a28"})
		p.put("et_cloth", x + 5.0, z + 0.1, 0, {}, {"free": true})

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"et_slice": await _slice(s)
			"et_oven": g.bark(Fresh.of(["It's nine hundred degrees in there. The pizza's in it for ninety seconds. That's all it needs to know.", "There's a little door, and a fire, and it's all brick. If I was a wizard, that's where I'd be."]))
			"et_wall": g.bark(Fresh.of(["\"TRUE. TRUE. NOT TRUE.\" But the third one's true. So it's... I'm going to need another wall.", "Under it, very small: \"THIS POSTER IS UPSIDE DOWN.\" It isn't. I turned my head anyway."]))
		return true

	static func _slice(s: Story) -> void:
		var g := s.g
		var i := await Eats.pick(g, ["Paulie", "Three dollars a slice. Or catch me in a lie, and it's free." + Bites.have()], ["Catch him in a lie", Bites.row("Buy a slice", 3)], "(Just look at them)")
		if i < 0: return
		if i == 1:
			if await Eats.short(s, "pz", 3): return
			Eats.had(g, ["It's pointy at one end, and it folds. It's the only food with an ARROW on it.", "The cheese won't let go. I'm the same with most things.", "It's hot. It's too hot. I've had some anyway. That's called courage."].pick_random(), "munch", 3)
			return
		if not await Eats.rested(s, "pz"): return
		var r: Array = ROUNDS[Eats.num("pz_at") % ROUNDS.size()]
		var l := [0, 1, 2]
		l.shuffle()
		g.lock()
		await g.say("Paulie", "Three things. One of them's a lie. Ready?")
		var said := l.map(func(k: int) -> String: return r[k])
		var a := await g.ask(said)
		var right: bool = a >= 0 and l[a] == 2
		Sound.play("win" if right else "bonk", -6.0)
		if right: await g.say("Paulie", Fresh.of(["Ahh! He's got me! Take a slice.", "You'd be no fun to be married to. Take a slice.", "That's the one! How'd you know? Take a slice."]))
		else: await g.say("Paulie", "That one's true! Look it up. The lie was, \"%s\"" % r[2])
		await g.say("Norb", r[3])
		g.hush()
		g.loose()
		Eats.add("pz_at")
		Eats.rest("pz")
		if right:
			Eats.had(g, "It tastes better when it's evidence.", "munch", 3)
			var n := Eats.add("pz_won")
			if n == 5: g.ui.toast("Five lies", "Paulie's put his picture over the register. It says \"DON'T PLAY THIS MAN\".", Color("ff9a7a"))
		G.save()

	static func test(s: Story, bad: Callable) -> void:
		for i in ROUNDS.size():
			Eats.box().erase("next_pz")
			s.right = 0
			await _slice(s)
		if Eats.num("pz_at") < ROUNDS.size(): bad.call("he ran out of lies")


# ================================================================ Grounds for Suspicion
class Coffee:
	const INFO := {"name": "Grounds for Suspicion", "sign": "GROUNDS FOR SUSPICION", "wide": 8.0, "px": 0.33, "who": "Juniper", "hours": [6, 19, "\"YOUR NAME WILL BE CLOSE.\""], "stands": [5.6, 1.6, 0],
		"wall": "5a4a40", "trim": "3a5a48", "floor": "8a6a4c", "paint": "c8b89a", "roof": "3a302c", "light": "ffe0b0",
		"shut": "Shut. I can still smell it. It's coming through the walls. That's how they keep you awake at home.", "poor": "That's $%d short, sorry. I could give you a cup with your name on it. Just the cup.",
		"quiet": "It's gone quiet. Everybody's had theirs. You can hear them, all down the street. Typing.",
		"verbs": {"et_machine": "Order something", "et_cups": "Hand out the cups", "et_corkboard": "Read the board"}}
	const HELLO := [["Juniper", "Hi! What can I get you, and what's the name?"], ["Norb", "I'm not giving you my name."], ["Juniper", "It's only for the cup."], ["Norb", "That's what they'd put it on."], ["Juniper", "OK. I'll write \"Man\"."],
		["Norb", "...That's very discreet. Thank you."], ["Juniper", "Order for Dan?"], ["Norb", "..."], ["Norb", "I'm Dan."]]
	const TALK := [
		[["Norb", "Do you get them wrong on purpose?"], ["Juniper", "I used to be a court reporter. I got every word right for sixteen years."], ["Norb", "And?"], ["Juniper", "And now I don't have to."]],
		[["Juniper", "There's a man who's been on that laptop since we opened."], ["Norb", "What's he writing?"], ["Juniper", "It's a screenplay about a man in a coffee shop."], ["Norb", "How does it end?"], ["Juniper", "He's waiting to see."]],
		[["Norb", "Is there any decaf in here?"], ["Juniper", "Behind that door. It's under a sheet."], ["Norb", "Good. Keep it there."]],
		[["Juniper", "Your mother came in. I wrote \"Mob\"."], ["Norb", "What did she say?"], ["Juniper", "She said, \"Close enough, dear,\" and she tipped."]]]
	const DRINKS := [["Black coffee", 2, "It's black, it's bitter, and it's been up all night. It's like drinking a mirror."], ["A very long one, with foam", 4, "It's mostly foam. It's a hat. It's a drink with a HAT on."], ["Hot chocolate, no questions", 3, "It's got a marshmallow in it. It's melting. It looks very calm about it."]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("bar", x + 5.6, z + 2.8, 0, {"w": 3.2, "c": "3a5a48", "wood": 1, "till": 1})
		p.put("et_machine", x + 3.2, z + 2.8, 0, {}, Eats.u("et_machine", "The machine"))
		p.put("et_cups", x + 8.2, z + 2.8, 0, {}, Eats.u("et_cups", "Cups, with names on them"))
		p.put("cork", x + 0.1, z + 4.6, 90, {}, Eats.hung("et_corkboard", "The board"))
		p.put("armchair", x + 1.6, z + 6.4, 60, {"c": "7a5a3a"})
		p.put("table", x + 7.8, z + 5.8, 0, {"w": 1.0, "d": 0.8})
		p.put("chair", x + 8.8, z + 5.8, 270)
		p.put("plant", x + 0.7, z + 0.7)
		p.put("et_menu", x + 5.6, z + 0.1, 0, {"t": "ASK LESS", "c": "26302a"}, {"free": true})

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"et_machine":
				var i := await Eats.pick(g, ["Juniper", "What'll it be, Norm?" + Bites.have()], DRINKS.map(func(q: Array) -> String: return Bites.row(q[0], q[1])), "(Stand in the smell)")
				if i < 0 or await Eats.short(s, "gr", DRINKS[i][1]): return true
				Eats.had(g, DRINKS[i][2], "fizz", DRINKS[i][1])
			"et_cups": await _shift(s, EtGames.Cups.new())
			"et_corkboard": g.bark(Fresh.of(["\"LOST: ONE GLOVE. FOUND: ONE GLOVE.\" They're next to each other. Different handwriting. I'm not getting involved.", "\"DRUMMER WANTED.\" \"QUIET ROOM WANTED.\" Same phone number. That's a man at war.", "\"BOOK CLUB. THIS MONTH: ANY BOOK.\" They've given up. I could LEAD these people."]))
		return true

	static func _shift(s: Story, m: ShJob) -> void:
		if not await Eats.rested(s, "gr"):
			m.free()
			return
		var out := {"pay": 0, "good": 0, "done": 0}
		m.o["out"] = out
		await s.g.play(m)
		if out.done == 0: return
		s.g.fair_pay(out, m.many())
		Eats.rest("gr")
		if out.pay > 0: Purse.earn(s.g, out.pay, "Grounds for Suspicion. %d of %d got the right cup." % [out.good, m.many()])
		var well := 2 if out.good >= m.many() else 1 if out.pay > 0 else 0
		if well == 2: Eats.add("gr_best")
		await s.g.talk([["Juniper", ["They've all swapped names. Honestly, some of them look better.", "That's most of them. The rest can be somebody else today.", "Every cup! You can READ me. That's a little bit frightening."][well]]])
		G.save()

	static func test(s: Story, bad: Callable) -> void:
		var had := {}
		for q: Array in EtGames.Cups.CUPS:
			if q[1] in q[2] or q[2].size() != 3: bad.call("that's not four people: " + q[0])
			if had.has(q[0]): bad.call("two cups say " + q[0])
			had[q[0]] = true
		Eats.box().erase("next_gr")
		await _shift(s, EtGames.Cups.new())


# ================================================================ The Big Lick
class Cones:
	const INFO := {"name": "The Big Lick", "sign": "THE BIG LICK", "wide": 5.4, "who": "Flo", "hours": [11, 21, "\"ALL YEAR. YES, ALL YEAR.\""], "stands": [5.6, 1.6, 0],
		"wall": "f0c8d8", "brick": 9, "trim": "3a8a9a", "floor": "f0ece4", "floor_p": 5, "paint": "c8e8e4", "roof": "7a5a6a", "light": "f8f4ff",
		"shut": "Shut. Good. They'll sell you ice cream in JANUARY, but not now. Somebody's got a schedule.", "poor": "You're $%d short, sweetheart. You've had ten free ones. I've been keeping count.",
		"quiet": "Let them thaw a minute, sweetheart.",
		"verbs": {"et_tubs": "Get some ice cream", "et_bell": "Ring the bell"}}
	const HELLO := [["Flo", "Hello, sweetheart! Would you like to try one?"], ["Norb", "What does it cost?"], ["Flo", "To try? Nothing."], ["Norb", "Nothing's nothing."], ["Flo", "It's a tiny spoon, sweetheart."], ["Norb", "..."], ["Norb", "How many tiny spoons are there?"],
		["Flo", "Ten flavors, ten spoons. I've never had anybody do all ten. They get embarrassed."], ["Norb", "I don't."]]
	const TALK := [
		[["Flo", "People say, \"Ice cream, in this weather?\" I say, \"What's the weather got to do with it?\""], ["Norb", "Everything. It melts."], ["Flo", "So does everybody, sweetheart."]],
		[["Norb", "What's the most popular one?"], ["Flo", "Vanilla."], ["Norb", "And who's having the lavender?"], ["Flo", "People on dates."]],
		[["Flo", "I've had this scoop forty years. My mother gave it to me."], ["Norb", "That's lovely."], ["Flo", "She said, \"You've got the arm for it.\" She never said anything else nice. It was enough."]]]
	const FLAVORS := [["Vanilla", "It's not plain. It's a flower. Everybody's been calling a flower plain."], ["Chocolate", "I know what this is. I've always known. Hello, old friend."], ["Mint, with bits", "I've brushed my teeth AND had dessert. I've beaten the system."], ["Rum and raisin", "There's a raisin in it. It's had a better night than I have."], ["Lavender", "It tastes like my mother's drawer. I mean that as a compliment."],
		["Butter pecan", "Butter's in the name. They're not even hiding it. That's honest work."], ["Bubble gum", "It's pink, it's got gum in it, and I don't know when to stop. That's a trap."], ["Salted caramel", "Somebody spilled something, and they were too proud to say so. And here we are."], ["Sweet corn", "It's corn. It's cold corn. Gus would have to go and stand outside."], ["Blue", "Just \"Blue\". I asked her what flavor it is. She said, \"Blue.\" She held my gaze."]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("et_tubs", x + 5.6, z + 2.8, 0, {}, Eats.u("et_tubs", "The flavors", "", 2.2))
		p.put("et_cones", x + 8.2, z + 2.8, 0)
		p.put("et_bell", x + 0.1, z + 4.6, 90, {}, Eats.hung("et_bell", "A bell"))
		p.put("et_menu", x + 5.6, z + 0.1, 0, {"t": "SCOOPS", "c": "d8688a"}, {"free": true})
		for i in 2:
			p.put("table", x + 2.0 + i * 5.8, z + 6.2, 0, {"w": 0.9, "d": 0.8, "c": "f8f4ec"})
			p.put("stool", x + 1.1 + i * 5.8, z + 6.2, 0, {"c": "f0a8c8"})
			p.put("stool", x + 2.9 + i * 5.8, z + 6.2, 0, {"c": "3a8a9a"})

	static func uses(s: Story, id: String) -> bool:
		if id == "et_tubs": await _spoon(s)
		else:
			Sound.play("bell", -6.0)
			s.g.bark(Fresh.of(["\"RING IF YOU'RE HAPPY.\" I rang it a bit. I rang it to a CERTAIN EXTENT.", "Everybody in here clapped. It was one person. It was Flo. It still counts."]))
		return true

	static func _spoon(s: Story) -> void:
		var g := s.g
		var n := mini(Eats.num("ic_had"), 10)
		if n < 10:
			var i := await Eats.pick(g, ["Flo", ["What would you like to try, sweetheart?", "Another one? Of course.", "And another! You're thorough.", "I'll just get you a clean spoon.", "You could HAVE one, you know. In a cone.", "There's nobody behind you. Take your time.", "Seven. I'm not counting. It's seven.", "My wrist's going, sweetheart.", "The sign says \"two tastes each\". It's a small sign. I'm not saying anything.", "It's the last one. I'm nervous."][n]], ["Try the %s" % FLAVORS[n][0].to_lower() if n < 9 else "Try the blue"], "(That's enough, for one man)")
			if i < 0: return
			Eats.add("ic_had")
			Eats.had(g, FLAVORS[n][1])
			if n == 9:
				g.ui.toast("Ten tiny spoons", "He's tried them all. He's paid for none of them.", Color("ffb8d8"))
				await g.talk([["Flo", "That's all ten. Which one's your favorite?"], ["Norb", "..."], ["Norb", "I'd have to try them again."], ["Flo", "It's three dollars a cone, sweetheart."]])
			G.save()
			return
		var at := Eats.day() % 8
		var l := [FLAVORS[at], FLAVORS[at + 1], FLAVORS[at + 2]]
		var i := await Eats.pick(g, ["Flo", "A whole cone, this time." + Bites.have()], l.map(func(q: Array) -> String: return Bites.row(q[0], 3)), "(Look at the tiny spoons)")
		if i < 0 or await Eats.short(s, "ic", 3): return
		Eats.had(g, ["I've got it all down one side. It's fine. It's a side I don't use.", "It's a race, a cone. It's me against the sun. I'm winning.", "I bit it. With my front teeth. I saw my whole childhood.", l[i][1]].pick_random(), "munch", 3)

	static func test(s: Story, bad: Callable) -> void:
		for i in 12:
			s.right = 0
			await _spoon(s)
		if Eats.num("ic_had") != 10: bad.call("she ran out of spoons")


# ================================================================ Loaf at First Sight
class Bread:
	const INFO := {"name": "Loaf at First Sight", "sign": "LOAF AT FIRST SIGHT", "wide": 7.4, "px": 0.33, "who": "Otto", "hours": [5, 15, "\"UNTIL IT IS GONE.\""], "stands": [6.6, 4.6, 0],
		"back": {"d": 3, "at": 2, "name": "The kitchen door", "t": "SHH", "says": ["\"NO ENTRY. IT IS RISING.\" It smells wonderful. I'm not going in. I'm just STANDING here.", "There's something breathing in there. Slowly. That's Bertram."]},
		"wall": "d8b888", "trim": "6a4428", "floor": "c0a078", "paint": "f0e0c0", "roof": "6a5040", "light": "ffe4b8",
		"shut": "It's all gone. He bakes it, and we eat it, and he does it again. Somebody should give that man a statue.", "poor": "It is $%d too little. I am sorry. The flour, it also has a family.",
		"quiet": "It is resting. So am I.",
		"verbs": {"et_loaves": "Buy some bread", "et_flour": "Look at the flour"}}
	const HELLO := [["Otto", "Shh."], ["Norb", "What?"], ["Otto", "Bertram is rising."], ["Norb", "Who's Bertram?"], ["Otto", "He is the starter. For the sourdough. He is one hundred and nine."], ["Norb", "He's a HUNDRED AND NINE?"], ["Otto", "My great grandmother carried him over the sea in a hat."],
		["Norb", "..."], ["Norb", "What kind of hat?"]]
	const TALK := [
		[["Norb", "How's Bertram?"], ["Otto", "He doubled in the night."], ["Norb", "Is that good?"], ["Otto", "For bread, yes. For anything else, you call somebody."]],
		[["Otto", "When I go on vacation, my sister comes to feed him."], ["Norb", "How long have you been on vacation?"], ["Otto", "One time. In 1998. He sulked. We had flat bread until May."]],
		[["Norb", "Can I see him?"], ["Otto", "No."], ["Norb", "Can he see ME?"], ["Otto", "..."], ["Otto", "He knows when the door opens."]],
		[["Otto", "You smell the bread, you feel at home. It is chemistry."], ["Norb", "It's a trick."], ["Otto", "Yes. It is a nice trick."], ["Norb", "...It's a VERY nice trick."]]]
	const LOAVES := [["Sourdough", "That's a piece of Bertram. He's a hundred and nine, and he's crunchy."], ["Rye", "It's heavy. It's a serious bread. You couldn't tell a joke near this bread."], ["A long one", "It's as long as my arm. I carried it like a sword. A child saluted me. I saluted back."], ["Cinnamon loaf", "It's got a spiral in it. All the way down. I followed it. I ate my way to the middle."], ["Rolls", "There's twelve. They were holding on to each other. I had to pull them apart. I said sorry."], ["Cornbread", "It isn't really bread. It isn't really cake. It's never had to choose. I envy it."], ["Yesterday's", "It's yesterday's. It's a dollar off. It's bread with experience."]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("et_loaves", x + 8.0, z + 3.4, 0, {}, {})
		p.put("bar", x + 6.4, z + 5.6, 0, {"w": 2.4, "c": "8a5a34", "wood": 1, "till": 1})
		p.put("et_loafcase", x + 4.3, z + 5.6, 0, {}, Eats.u("et_loaves", "The bread"))
		p.put("sack", x + 0.8, z + 4.4, 0, {}, Eats.u("et_flour", "Flour"))
		p.put("sack", x + 0.8, z + 5.4, 30)
		p.put("et_menu", x + 5.6, z + 3.1, 0, {"t": "BREAD", "c": "6a4428"}, {"free": true})

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		if id == "et_flour":
			g.bark(Fresh.of(["It's a sack of flour. I patted it. There's a hand on it now. It'll be there LONGER than me.", "Fifty pounds. I lifted one corner. I put the corner back."]))
			return true
		var q: Array = LOAVES[Eats.day() % LOAVES.size()]
		if int(Eats.box().get("ba_day", -1)) == Eats.day():
			await g.talk([["Otto", "You have had yours. One loaf, one man, one day."]])
			return true
		var i := await Eats.pick(g, ["Otto", "Today it is %s." % (q[0] as String).to_lower() + Bites.have()], [Bites.row("Eat it on the way home", 2), "Take it home for Mom: $2"], "(Just smell it)")
		if i < 0 or await Eats.short(s, "ba", 2): return true
		Eats.box()["ba_day"] = Eats.day()
		if i == 0: Eats.had(g, q[1], "munch", 2)
		else:
			var n := Eats.add("ba_mom")
			Sound.play("item")
			G.nerve = 1.0
			g.bark(["It's in the coat. It's warm. It's like carrying a very quiet friend.", "She'll say, \"You shouldn't have.\" She'll have the butter out already.", "I left it on the kitchen table, with a note. The note says \"BREAD\"."][mini(n - 1, 2)])
			if n == 3: await g.talk([["Otto", "Your mother, she telephoned."], ["Norb", "What did she want?"], ["Otto", "She said I should tell you that she likes the bread. And that you are a good boy."], ["Norb", "..."], ["Norb", "She could've told me."], ["Otto", "She said you'd say that."]])
		G.save()
		return true

	static func test(s: Story, bad: Callable) -> void:
		for i in 8:
			Eats.add("day")
			s.right = i % 2
			await uses(s, "et_loaves")
		if Eats.num("ba_mom") < 3: bad.call("Mom never got her bread")


# ================================================================ Lucky Noodle
class Noodles:
	const INFO := {"name": "Lucky Noodle", "sign": "LUCKY NOODLE", "wide": 5.6, "who": "Vivian", "hours": [11, 22, "\"YOU WILL COME BACK. IT'S NOT A PREDICTION.\""], "stands": [6.4, 1.6, 0],
		"wall": "8a2a30", "trim": "c89a3a", "ink": "2a1414", "floor": "6a4438", "paint": "d8b890", "roof": "2a3a38", "light": "ffd0a0",
		"shut": "Shut. I had a feeling it would be. She's so good.", "poor": "You're $%d short. I could have told you that before you came in.",
		"quiet": "They've all got their fortunes. Now we wait. That's the part I like.",
		"verbs": {"et_wok": "Order some noodles", "et_cookies": "Write a fortune", "et_fish": "Look at the fish"}}
	const HELLO := [["Vivian", "Table for one?"], ["Norb", "How did you know?"], ["Vivian", "There's one of you."], ["Norb", "..."], ["Norb", "Are you the one who writes the fortunes?"], ["Vivian", "Thirty a night. I've run out of nice things that might happen to people."],
		["Norb", "I'm full of things that might happen."], ["Vivian", "I can see that. There's a pencil by the cookies. Keep it short, and don't mention anybody's death."]]
	const TALK := [
		[["Vivian", "I wrote \"A stranger will knock\" once. The mailman's been a hero ever since."], ["Norb", "You've got power."], ["Vivian", "I've got a very small printer."]],
		[["Norb", "What does YOUR cookie say?"], ["Vivian", "I don't open mine."], ["Norb", "I'd have to know."], ["Vivian", "That's why you get two."]],
		[["Vivian", "My son says we should put it all on an app."], ["Norb", "You can't eat an app."], ["Vivian", "That's what I said. He said, \"Not yet.\""]],
		[["Norb", "Where's the kitchen?"], ["Vivian", "Behind the curtain. My husband's in there. He's shy."], ["Norb", "How long's he been in there?"], ["Vivian", "Since the review."]]]
	const DISHES := [["The long noodle", 4, "It's one noodle. It's the whole bowl. I couldn't stop. There wasn't anywhere TO stop."], ["Dumplings, six", 4, "There's something folded up inside every one. It's like getting six letters."], ["Soup, for thinking", 3, "It's clear. I can see right to the bottom. I wish everything was this soup."]]
	const COOKIES := ["\"YOU ARE BEING WATCHED. BY SOMEBODY WHO THINKS YOU'RE DOING FINE.\" ...Oh.", "\"THE ANSWER IS IN THE OTHER COAT.\" I've only got ONE coat. I've got one coat. ...Which one's the other coat?", "\"CALL YOUR MOTHER.\" She's upstairs. I'll shout.", "\"A SMALL THING WILL TURN OUT TO BE LARGE.\" That's my whole forum. That's the motto.", "\"HELP. I AM VERY WELL. PLEASE SEND NOBODY.\" ...That's EXACTLY what they'd make you write.",
		"\"YOUR LUCKY NUMBERS ARE 4.\" That's one number. That's a lot of pressure on four.", "\"YOU WERE RIGHT ABOUT ONE OF THEM.\" WHICH ONE? VIVIAN! WHICH ONE?", "\"NOTHING WILL HAPPEN TODAY.\" I've never been so frightened."]
	## Somebody who's coming in, and three things he could give them: [who, [what it says, how that went], ...]
	const THEM := [
		["A man who's afraid of his new boss", ["BE BRAVE. ASK.", "He asked. His boss was afraid of him. They're bowling together now."], ["TAKE THE STAIRS.", "He took the stairs. The elevator got stuck for six hours, with the boss in it. He slid sandwiches under the door. He's been promoted."], ["IT'S THE SHOES.", "He changed his shoes. Nothing happened. But they're very good shoes."]],
		["A woman who can't pick a paint color", ["THE SECOND ONE.", "She'd only written down one. She had to think of another. It's orange. The whole street's cheered up."], ["LEAVE IT.", "She left it. It was a relief. She sat on the porch, in front of the wall, and had a lemonade."], ["ASK A CHILD.", "The child said \"DINOSAUR\". She came in to show me. The dinosaur's in the kitchen now. It's got the good wall."]],
		["Two people who aren't speaking", ["SHE KNOWS.", "They both got the same one. They both apologized. For DIFFERENT things."], ["PASS THE SOY SAUCE.", "He passed it. She said thank you. It took off from there."], ["ONE OF YOU HAS SOMETHING ON YOUR CHIN.", "They both did. They laughed so hard that I had to move table four."]],
		["A boy with a spelling test", ["I BEFORE E.", "He got nine out of ten. The one he missed was \"weird\". That's hardly his fault."], ["YOU KNOW THIS.", "He did know it. He got ten. He's had it framed. The fortune, not the test."], ["SIT NEAR THE WINDOW.", "He saw a hawk. He got four out of ten. He says it was worth it."]],
		["A man who's lost his keys", ["THEY'RE IN THE DOOR.", "They were in the door. He thinks I'm a witch. He left a very big tip."], ["YOU DON'T NEED THEM.", "He walked home. He's walked every day since. He's lost ten pounds, and the car."], ["ASK THE DOG.", "He asked the dog. The dog looked at the couch. They were in the couch."]],
		["The new librarian's helper", ["READ THE LAST PAGE FIRST.", "Ms. Quill found out. There were words. Quiet ones. They were worse."], ["SHH.", "He laughed out loud, in here, at a fortune that says \"SHH\". He's going to do well."], ["PAGE NINETY FOUR.", "He's looked at page ninety four of everything. He found forty dollars."]],
		["Somebody who hasn't smiled since March", ["LOOK UP.", "She did. There's a balloon stuck on my ceiling. It's been there since a party. She laughed till she had to lie down."], ["NOBODY'S LOOKING. GO ON.", "I wasn't looking. But I heard it."], ["YOUR EGG ROLL IS UPSIDE DOWN.", "She turned it over. She thought about it. Then she smiled. You can't tell, with egg rolls."]],
		["A man who says he doesn't believe in these", ["YES YOU DO.", "He went white. He comes in every Thursday now. He says it's for the soup."], ["THAT'S ALL RIGHT.", "He folded it up, and he put it in his wallet. I saw him."], ["THIS ONE'S FOR THE MAN BEHIND YOU.", "He gave it to the man behind him. They're brothers. They'd lost touch in 1987."]]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("bar", x + 6.2, z + 2.8, 0, {"w": 3.0, "c": "6a1a20", "wood": 1, "till": 1})
		p.put("et_wok", x + 3.4, z + 2.8, 0, {}, Eats.u("et_wok", "Noodles"))
		p.put("et_cookies", x + 8.6, z + 2.8, 0, {}, Eats.u("et_cookies", "Fortune cookies"))
		p.put("fishtank", x + 0.8, z + 1.2, 90, {}, Eats.u("et_fish", "Fish"))
		p.put("curtain", x + 8.8, z + 0.12, 0, {"c": "8a2a30"}, {"free": true})
		for i in 3: p.put("et_lantern", x + 1.6 + i * 3.4, z + 5.2, 0, {}, {"free": true, "y": 2.1})
		for i in 2:
			p.put("table", x + 2.2 + i * 5.8, z + 6.2, 0, {"w": 1.2, "d": 0.9, "c": "4a2420"})
			p.put("chair", x + 1.2 + i * 5.8, z + 6.2, 90)
			p.put("chair", x + 3.2 + i * 5.8, z + 6.2, 270)

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"et_wok":
				var i := await Eats.pick(g, ["Vivian", "You'll have the long noodle. But I'll read you the others." + Bites.have()], DISHES.map(func(q: Array) -> String: return Bites.row(q[0], q[1])), "(Say it's too SOON)")
				if i < 0 or await Eats.short(s, "ch", DISHES[i][1]): return true
				Eats.had(g, DISHES[i][2], "munch", DISHES[i][1])
				await g.talk([["Vivian", "And your cookie."], ["Norb", COOKIES[(Eats.add("ch_ate") - 1) % COOKIES.size()]]])
				G.save()
			"et_cookies": await _write(s)
			"et_fish": g.bark(Fresh.of(["There's five of them. They all turned around at once. They've had a meeting.", "One of them's got a little castle. He never goes in. He just wants people to know he's GOT it."]))
		return true

	static func _write(s: Story) -> void:
		var g := s.g
		var n := Eats.num("ch_wrote")
		if not await Eats.rested(s, "ch"): return
		var last := int(Eats.box().get("ch_gave", -1))
		if last >= 0 and n > 0: # what came of the last one
			var was: Array = THEM[(n - 1) % THEM.size()]
			await g.talk([["Vivian", "You remember. %s." % was[0]], ["Norb", "What happened?"], ["Vivian", was[last + 1][1]], ["Norb", ["I did that. With a pencil.", "I'm shaping LIVES in here.", "That's better than I meant it to be."][n % 3]]])
			Eats.box()["ch_gave"] = -1
		var q: Array = THEM[n % THEM.size()]
		var i := await Eats.pick(g, ["Vivian", "Somebody's coming in at seven. %s. What should it say?" % q[0]], [1, 2, 3].map(func(k: int) -> String: return "\"%s\"" % q[k][0]), "(It's too much POWER)")
		if i < 0: return
		Eats.box()["ch_gave"] = i
		Eats.add("ch_wrote")
		Eats.rest("ch")
		Sound.play("paper")
		Purse.earn(g, 3, "A dollar a word, Vivian says. She stopped counting at three.")
		await g.talk([["Vivian", "Good. I'll bake it. Come back and I'll tell you how it went."]])
		G.save()

	static func test(s: Story, bad: Callable) -> void:
		for i in THEM.size() + 1:
			Eats.box().erase("next_ch")
			s.right = i % 3
			await _write(s)
		if Eats.num("ch_wrote") < THEM.size(): bad.call("nobody got a fortune")


# ================================================================ Fizzy's
class Soda:
	const INFO := {"name": "Fizzy's", "sign": "FIZZY'S", "wide": 4.6, "px": 0.44, "who": "Fitz", "hours": [10, 22, "\"IT'S ALWAYS 1955 SOMEWHERE.\""], "stands": [5.0, 1.6, 0],
		"wall": "8ad0d0", "brick": 9, "trim": "c83a3a", "floor": "e8e4dc", "floor_p": 5, "paint": "f0f4ec", "roof": "3a5a60", "light": "f4fcff",
		"shut": "Shut. It's gone flat. The whole building.", "poor": "Golly, you're $%d short, mister! I'd let you wash glasses, but I like washing glasses.",
		"quiet": "Just letting the bubbles settle, mister!",
		"verbs": {"et_taps": "Mix a soda", "et_straws": "Look at the straws", "et_box": "Play the jukebox"}}
	const HELLO := [["Fitz", "Well, hey there, mister! What'll it be?"], ["Norb", "What year is it in here?"], ["Fitz", "It's this year, mister! It's just very clean."], ["Norb", "Nobody's this happy."], ["Fitz", "I get asked that a lot. I like soda, and I get to make it. That's all there is."],
		["Norb", "..."], ["Norb", "I'm going to need to think about that at home."], ["Fitz", "Six syrups, two squirts! Mix any two. I write them all down."]]
	const TALK := [
		[["Norb", "What's your angle?"], ["Fitz", "About forty five degrees, mister. Any steeper, and it's all foam."]],
		[["Fitz", "My granddad ran this counter. He proposed to my grandma right there. On that stool."], ["Norb", "What did she say?"], ["Fitz", "She said, \"Get off the stool, Fitz.\" Then she said yes."]],
		[["Norb", "Doesn't anything ever get you down?"], ["Fitz", "Diet."], ["Norb", "..."], ["Fitz", "I don't like to talk about it, mister."]]]
	const SYRUPS := ["Cherry", "Lime", "Vanilla", "Root", "Orange", "Celery"]
	const COLORS := ["c82a3a", "7ac83a", "f0e4c0", "5a3420", "f08a2a", "b8d8a0"]
	## By the two syrups in it, the lower number first: [what it's called, what he says]
	const MIXES := {
		"01": ["The Traffic Light", "It's red, it's green. I stopped AND went."], "02": ["The Bow Tie", "It's a very well dressed drink. I sat up straight for it."], "03": ["The Barn Door", "Cherry and root. It tastes like a farm with a secret."], "04": ["The Sunset", "It's the only one I like. It's in a GLASS, where I can keep an eye on it."], "05": ["The Mistake", "Cherry and celery. They're not speaking. They're in the same glass, and they're not speaking."],
		"12": ["The Key", "Lime and vanilla. It's a pie. I've DRUNK a pie."], "13": ["The Swamp", "It's green and it's brown. Something moved. It was my own reflection."], "14": ["The Citrus Dispute", "They both think they're in charge."], "15": ["The Lawn", "I've had it mowed. In my mouth."],
		"23": ["The Cloud In The Cellar", "It's soft at the top, and it's dark underneath. That's my house."], "24": ["The Ice Cream Truck", "I can hear a little tune. It's in my head. It's getting closer."], "25": ["The Waiting Room", "Vanilla and celery. It's very calm. Somebody'll be with me shortly."],
		"34": ["The Rusty Nail", "That's gone right through my hat. I felt it WAVE on the way out."], "35": ["The Old Man", "It called me \"son\". It told me about a train."], "45": ["The Health Inspector", "It's orange, it's got celery in it, and I feel judged."]}

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("bar", x + 3.0, z + 2.8, 0, {"w": 3.0, "c": "c83a3a", "p": 5})
		p.put("et_taps", x + 5.2, z + 2.8, 0, {}, Eats.u("et_taps", "The taps"))
		p.put("bar", x + 7.4, z + 2.8, 0, {"w": 2.8, "c": "c83a3a", "p": 5, "till": 1})
		p.put("et_straws", x + 2.4, z + 2.8, 0, {}, Eats.hung("et_straws", "Straws"))
		for i in 6: p.put("stool", x + 1.8 + i * 1.3, z + 4.0, 0, {"c": "c83a3a"} if i % 2 else {"c": "3aa0a8"}, {"free": true})
		p.put("jukebox", x + 0.6, z + 6.2, 90, {}, Eats.u("et_box", "Jukebox"))
		p.put("booth", x + 8.2, z + 6.2, 90, {"c": "3aa0a8"})
		p.put("et_menu", x + 5.0, z + 0.1, 0, {"t": "SQUIRTS", "c": "c83a3a"}, {"free": true})

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"et_taps": await _mix(s)
			"et_straws": g.bark(Fresh.of(["Paper straws. You've got about four minutes. It's the only drink with a deadline.", "They're all bendy. Every one. They've all been THROUGH something."]))
			"et_box":
				Sound.play("ding", -6.0)
				g.bark(Fresh.of(["It's a song about a car. The next one's about a car, too. They were very worried about cars.", "Everybody in this song's called \"Baby\". It must've been chaos."]))
		return true

	static func key(a: int, b: int) -> String: return "%d%d" % [mini(a, b), maxi(a, b)]

	static func _mix(s: Story) -> void:
		var g := s.g
		var had := Eats.sub("so_had")
		var left_ := func(i: int) -> int: return range(6).filter(func(j: int) -> bool: return j != i and not had.has(key(i, j))).size()
		var a := await Eats.pick(g, ["Fitz", "$2, mister, Fizz +%d%%! What's the first squirt?" % roundi(Bites.fizz(2) * 100.0) + Bites.have()], range(6).map(func(i: int) -> String: return SYRUPS[i] + (" (%d new)" % left_.call(i) if left_.call(i) > 0 else "")), "(Watch the bubbles)")
		if a < 0: return
		var l := range(6).filter(func(j: int) -> bool: return j != a)
		var b := await Eats.pick(g, ["Fitz", "%s! And the second?" % SYRUPS[a]], l.map(func(j: int) -> String: return SYRUPS[j] + ("" if had.has(key(a, j)) else " (new)")), "(Lose his NERVE)")
		if b < 0 or await Eats.short(s, "so", 2): return
		var k := key(a, l[b])
		Eats.had(g, MIXES[k][1], "fizz", 2)
		if not Eats.got(g, "so_had", k, MIXES[k][0], MIXES.size(), "sodas"): return
		if had.size() == MIXES.size():
			G.points += 1
			await g.talk([["Fitz", "Mister! That's all fifteen!"], ["Norb", "I know. I can feel them. They're all talking."], ["Fitz", "Granddad always said somebody would. He left a hat for whoever it was."], ["Norb", "What kind of hat?"], ["Fitz", "Paper, mister."], ["Norb", "...I've got a hat. But you tell him it was close."]])
		G.save()

	static func test(s: Story, bad: Callable) -> void:
		for a in 6:
			for b in range(a + 1, 6):
				if not MIXES.has(key(a, b)): bad.call("nobody knows what's in %d and %d" % [a, b])
				Eats.sub("so_had")[key(a, b)] = 1
		Eats.sub("so_had").erase("01")
		Eats.sub("so_had").erase("02")
		s.right = 0
		await _mix(s)
		Eats.sub("so_had")["02"] = 1


# ================================================================ Bun Intended and Juan Way, in one yard
class Yard:
	const INFO := {"name": "Bun Intended", "yard": true, "w": 12, "d": 9, "who": "Bunny", "hours": [11, 26, "\"SORRY. NOT SORRY. BUN.\""], "stands": [3.0, 2.0, 0], "hang": [0.9, 3.72], "too": [["Juan", [9.0, 3.4, 0], 11, 22]],
		"shut": "", "poor": "You're $%d short, hon. No bun intended.", "quiet": "",
		"verbs": {"et_grill": "Order a burger", "et_truck": "Order a taco", "et_salsa": "Try the salsa"}}
	const HELLO := [["Bunny", "Welcome to Bun Intended! What can I get you?"], ["Norb", "Is that a joke?"], ["Bunny", "It's a bun."], ["Norb", "..."], ["Bunny", "There's the burger, there's the other burger, and there's what's not on the board."], ["Norb", "What's not on the board?"], ["Bunny", "You'd have to know what to say, hon."],
		["Norb", "Who knows what to say?"], ["Bunny", "People who've been talked to a few times. By people who like them."]]
	const TALK := [
		[["Bunny", "Lettuce be honest, hon. It's a slow day."], ["Norb", "I'm not going to laugh."], ["Bunny", "I relish the challenge."], ["Norb", "...That was two."]],
		[["Norb", "Aren't you and Juan rivals?"], ["Bunny", "He borrows my onions, I borrow his limes. It's a very bitter feud."]],
		[["Bunny", "My ex husband's a vegetarian."], ["Norb", "Is that why..."], ["Bunny", "It was the puns, hon."]]]
	const THEIRS := {"Juan": [
		[["Juan", "Hello, my friend! You found me!"], ["Norb", "You're always here."], ["Juan", "Yes. But it's a truck. I like people to feel lucky."]],
		[["Norb", "Why's it called Juan Way?"], ["Juan", "Because I am Juan, and that is a one way street."], ["Norb", "It ISN'T one."], ["Juan", "Not the way I drive."]],
		[["Norb", "Does the truck still go?"], ["Juan", "Every night, at ten. I drive it home, and I park it, and I go in the house, and I miss it."]]]}
	## [the words, what they get him, what he says]
	const SECRET := {"Juan": ["On the roof", "It's the same burger, but she's put it on top of the bun. There's no top bun. It's just out there, in the open."], "Juniper": ["Make it weep", "It's all onion. It's onion the whole way down. I'm not crying. I'm being cleaned."],
		"Amos": ["Like Thursday", "It's got no onions, no pickle, no sauce, and she handed it over without a word. That IS like Thursday."], "Chalky": ["Gone fishing", "It's a fish. It's been a fish the entire time. She winked. I'm in something."]}
	const HEAT := ["One. It's a tomato. It's a tomato that's had a nice day.", "Two. There's something at the back. It's knocking. It's being POLITE about it.", "Three. My hat's got warm. From the inside.", "Four. I can hear colors. I can only hear the one. It's red.", "Five. I said a word. I don't know what LANGUAGE it was. Juan did. He took his cap off.", "Six. I've met my grandfather. He said it wasn't my time. He said to try a lime.", "Seven. ...It's gone quiet. I can see the whole town. It's all connected. It's all connected. ...And then I had some milk."]

	static func inside(p: Place, x: int, z: int) -> void:
		p.ground(x, z, 12, 9, Color("8a8276"), 12)
		p.put("et_stand", x + 3.0, z + 1.0, 0, {}, {})
		p.put("et_grill", x + 3.0, z + 3.2, 0, {}, Eats.u("et_grill", "Bun Intended", "", 2.2))
		p.put("et_truck", x + 9.0, z + 1.5, 0, {}, {})
		p.put("et_taco", x + 8.4, z + 4.4, 0, {}, Eats.u("et_truck", "Juan Way", "", 1.8))
		p.put("et_salsas", x + 10.4, z + 4.4, 0, {}, Eats.u("et_salsa", "Seven salsas", "", 1.5))
		p.put("et_picnic", x + 3.0, z + 6.6, 0, {}, {})
		p.put("et_picnic", x + 9.0, z + 6.6, 0, {}, {})
		p.put("stringlights", x + 6.0, z + 5.4, 0, {"w": 11.0}, {"free": true})
		p.spots["et_bu"] = Vector3(x + 6.0, 0, z + 8.4)
		p.spots["et_bu_in"] = Vector3(x + 6.0, 0, z + 5.4)

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"et_grill": await _burger(s)
			"et_truck":
				if not g.place.folk.has("Juan"):
					g.bark("He's gone home. The counter's still here. It's leaning toward the door.")
					return true
				var i := await Eats.pick(g, ["Juan", "What's your way, my friend?" + Bites.have()], ["Chicken", "Potato", "\"Whatever's good\""].map(func(t: String) -> String: return Bites.row(t, 2)), "(Ask him for a minute)")
				if i < 0: return true
				if not Purse.spend(2):
					await g.talk([["Juan", "You're a little short. It's OK. Come back when you're tall."]])
					return true
				Eats.had(g, ["It's chicken. It's a tender that's been to college.", "It's a potato, in corn. It's two vegetables, holding hands.", "I don't know what was in it. I didn't ask. It was the happiest I've been standing up."][i], "munch", 2)
			"et_salsa":
				var n := Eats.num("ta_heat")
				if n >= HEAT.size():
					g.bark(Fresh.of(["I go straight to Seven now. It says \"HELLO, NORB\".", "I had a bit of One. It was like seeing an old school photo."]))
					return true
				if await Eats.pick(g, ["Norb", "There's seven. They go up."], ["Try number %d" % (n + 1)], "(Not without a WILL)") < 0: return true
				Eats.add("ta_heat")
				Eats.had(g, HEAT[n], "fizz" if n > 3 else "munch")
				if n == 6: g.ui.toast("Seven", "Juan's written his name on the truck. It's low down.", Color("8ae0a0"))
				G.save()
		return true

	static func _burger(s: Story) -> void:
		var g := s.g
		if not g.place.folk.has("Bunny"):
			g.bark("There's nobody here. There's a sign. \"BACK SOON. DON'T GO BACON MY HEART.\"")
			return
		var told := Eats.sub("tips").keys()
		var l := [Bites.row("The burger", 3), Bites.row("The other burger", 3)] + told.map(func(k: String) -> String: return Bites.row("\"%s\"" % SECRET[k][0], 4))
		var i := await Eats.pick(g, ["Bunny", "What'll it be, hon?" + Bites.have()], l, "(Think about buns)")
		if i < 0 or await Eats.short(s, "bu", 3 if i < 2 else 4): return
		if i < 2:
			Eats.had(g, ["It's a burger. It knows it's a burger. There's a lot of PEACE in that.", "It's the other one. I had them both, once. I couldn't tell them apart. Nobody can. That's the joke."][i], "munch", 3)
			return
		var who_: String = told[i - 2]
		await g.talk([["Norb", "...\"%s.\"" % SECRET[who_][0]], ["Bunny", Fresh.of(["(She looks left. She looks right.)", "...Who told you that?", "Well, well. Coming up, hon."])]])
		Eats.had(g, SECRET[who_][1], "munch", 4)
		Eats.got(g, "bu_had", who_, SECRET[who_][0], SECRET.size(), "that aren't on the board")

	static func test(s: Story, bad: Callable) -> void:
		for i in 9:
			s.right = 0
			await uses(s, "et_salsa")
		if Eats.num("ta_heat") != 7: bad.call("there's an eighth salsa")
		for k: String in SECRET: Eats.sub("tips")[k] = true
		for i in 4:
			s.right = 2 + i
			await _burger(s)

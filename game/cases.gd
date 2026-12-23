class_name Cases
## SPOILERS. The other things they don't want you to know: small town mysteries to solve between abductions.
## Each case is a few stops in order, then a question with one right answer. `end` is the bit that does not
## fit, and every one of them is a piece of the last case.

const LIST := [
	{"id": "pie", "title": "The Fortieth Pie", "lead": "Wanda bakes forty pies a night. Every morning there are thirty nine.",
		"stops": [
			{"at": "@Wanda", "hint": "Ask Wanda at The Greasy Comet. Out the front door, south on Spoon Lane, then west.", "talk": [
				["Norb", "Wanda. I came as fast as I could without running."], ["Wanda", "Forty pies I bake, hon. Every morning, thirty nine. Eleven weeks."],
				["Norb", "Who has keys to this place?"], ["Wanda", "We don't lock it. It's a diner."], ["Norb", "Then everyone's a suspect. Nobody leave town."], ["Wanda", "Nobody's ever left town, sugar."]]},
			{"at": "dinerfridge", "hint": "Search the fridge in the diner kitchen, behind the counter.", "talk": [
				["Norb", "Thirty eight, thirty nine... forty. All here. So he hasn't struck yet today."], ["Norb", "One's got a tag on it. \"HOLD FOR N.P.\" N.P... National Pastry. This goes HIGH."],
				["Norb", "And on the floor, a trail. Sugar. Crust. And a very small star. Off a uniform."]]},
			{"at": "copcoffee", "hint": "Follow the star. The Sheriff's office is on Maple Street, east of the library.", "talk": [
				["Norb", "Decaf. A napkin. A fork, hidden in a pencil cup. Oh, you're GOOD, Dale."], ["Sheriff Buckley", "Can I help you, Norbert?"], ["Norb", "Just admiring your... cup. Is that cherry on your badge?"], ["Sheriff Buckley", "It's evidence."]]}],
		"at": "@Wanda", "hint": "Tell Wanda who did it.", "talk": [["Wanda", "Well? Who's been eating my pie?"]],
		"q": ["The Sheriff", "Brad", "Big Pastry"], "right": 0,
		"wrong": ["", "Brad only eats things he's filmed, hon. Try again.", "Sugar, I AM Big Pastry."],
		"after": [["Wanda", "Oh, I know it's Dale."], ["Norb", "You KNOW?"], ["Wanda", "Since Marge left him he sits in that kitchen every night at two and has a slice and a cry. I bake one extra. I put thirty nine on the sign so he won't think he's been counted."],
			["Norb", "So the conspiracy is... you."], ["Wanda", "Conspiracy's just folks being nice behind your back, hon."], ["Norb", "I'm putting it in a FILE."]],
		"truth": "The Sheriff eats it. Wanda bakes it for him on purpose. Neither one has said a word.", "end": "One pie, tagged: HOLD FOR N.P."},

	{"id": "tenders", "title": "The Tender Shortage", "lead": "There's not a chicken tender left in this town. Not one. I haven't had a tendie since Sunday. My hands are shaking.",
		"stops": [
			{"at": "fridge", "hint": "Check the fridge at home first. Upstairs, in the kitchen.", "talk": [["Norb", "Meatloaf. Meatloaf. Meatloaf. And one bag of dino tenders. Empty."], ["Norb", "They left the bag. They wanted me to SEE it."], ["Norb", "There's a receipt. Gulp 'n' Go. This is the best lead I've ever had, and I'm so hungry."]]},
			{"at": "snacks", "hint": "Follow the receipt to the Gulp 'n' Go, on Gravy Boulevard.", "talk": [["Norb", "An empty shelf. Shaped like tenders."], ["Dot", "Sold out. Every bag. Somebody came in with a wheelbarrow."], ["Norb", "What kind of MONSTER buys them all?"], ["Dot", "They took the honey mustard too."], ["Norb", "...The honey mustard too?"], ["Dot", "One left behind the counter. It's yours, if you can dip it. House rules."]],
				"play": {"title": "THE LAST TENDER", "yes": "DUNK!", "no": "DRY.", "rounds": [["Dip it in the honey mustard. Don't rush her.", 0.22, 0.9], ["Double dip. Nobody's looking.", 0.17, 1.1], ["Now the crispy bit at the end.", 0.12, 1.3]]},
				"then": [["Norb", "Crisp. Golden. Four out of four chicken. I'm myself again."], ["Norb", "There's a trail of crumbs out the door. It goes to the diner."]]},
			{"at": "dinerbin", "hint": "The crumbs lead to the dumpster behind The Greasy Comet.", "talk": [["Norb", "Bags. Hundreds of bags. Dino tenders, star tenders, tenders shaped like OTHER tenders."], ["Norb", "This isn't a snack. This is an OPERATION."]]}],
		"at": "@Wanda", "hint": "Ask Wanda. Try not to cry.", "talk": [["Norb", "Where are the tenders, Wanda?"], ["Wanda", "What tenders, hon?"], ["Norb", "You've got breading on your ELBOW."]],
		"q": ["You're building something", "The chickens have unionized", "You ate four hundred tenders"], "right": 0,
		"wrong": ["", "Good for them. No.", "I'm flattered, sugar."],
		"after": [["Wanda", "...You weren't supposed to look in the freezer."], ["Norb", "I DIDN'T look in the freezer."], ["Wanda", "Oh. Then there's nothing in the freezer."], ["Norb", "Wanda, there's a four foot TOWER in there. It's got TIERS."], ["Wanda", "It's structural, hon."],
			["Norb", "Nobody stacks tenders like that. Not for lunch. That's a MONUMENT."], ["Wanda", "Here. Take a basket to go. And stay out of my freezer till Tuesday."]],
		"truth": "Wanda has four hundred chicken tenders in her freezer. They're load bearing.", "end": "A tower of tenders, three tiers high. Holes drilled in the top. Thirty four of them."},

	{"id": "fedora", "title": "The Fedora Copycat", "lead": "Somebody's putting fedoras on things. My look. MY look. And they're not even trilbies.",
		"stops": [
			{"at": "statue", "hint": "It started with the statue in the town square.", "talk": [["Norb", "Ezekiel Pudding. In a fedora. The brim's two and three quarter inches. Amateurs."], ["Norb", "A fedora has a WIDE brim. A trilby has a NARROW brim. This isn't hard. I have a pamphlet."], ["Norb", "Still. He wears it well. One must be civil."]],
				"play": {"title": "TIP YOUR HAT", "yes": "M'STATUE.", "no": "DROPPED IT.", "rounds": [["Two fingers on the brim.", 0.24, 0.9], ["A small nod. Not a bow. NOT a bow.", 0.18, 1.1], ["Hold the eyebrow.", 0.13, 1.25]]},
				"then": [["Norb", "Flawless. There's a thread on the brim. Gnome paint. Red."]]},
			{"at": "gnome2", "hint": "Check Mrs. Hendershot's gnomes, next door to home.", "talk": [["Norb", "They got to Klaus. A tiny fedora. It's... it's actually adorable."], ["Norb", "No. FOCUS. There's a packing slip in it. \"QUANTITY: THIRTY FOUR.\""]]},
			{"at": "stevebox", "hint": "Thirty four hats have to be delivered somewhere. Check Regular Steve's mailbox.", "talk": [["Norb", "\"ONE FEDORA, FOR HUMAN HEAD. DELIVER TO: ALL RESIDENTS.\" ALL residents?"], ["Norb", "Sent by Circuit Barn. Kiran. You sold me out. You sold my SILHOUETTE."]]}],
		"at": "@Kiran", "hint": "Have it out with Kiran at Circuit Barn.", "talk": [["Norb", "Thirty four fedoras, Kiran."], ["Kiran", "I thought it was a trilby."], ["Norb", "MINE'S a trilby. YOURS are fedoras."]],
		"q": ["You want to steal my identity", "Everybody in town is getting one", "Hats are an investment"], "right": 1,
		"wrong": ["Norbert, your identity smells of soup.", "", "Not these hats."],
		"after": [["Kiran", "Yeah. Everybody. It's a... theme."], ["Norb", "A theme for WHAT?"], ["Kiran", "For a Tuesday."], ["Norb", "They're all going to dress as ME. The whole town. And then what? They replace me? They sit in my CHAIR?"], ["Kiran", "Nobody wants to sit in your chair, man."]],
		"truth": "The whole town bought fedoras. Nobody will say why. Everybody giggles.", "end": "Thirty four fedoras, one for every resident. The slip says: \"FOR THE BIG MOMENT. N.P. MUST NOT KNOW.\""},

	{"id": "pump", "title": "Pump Four", "lead": "The Gulp 'n' Go has pumps one, two and four. Dot says there's no pump four. Dot also says there's no pump three.",
		"stops": [
			{"at": "pump", "hint": "Count the pumps at the Gulp 'n' Go, on Gravy Boulevard.", "talk": [["Norb", "One. Two. And no three. You don't skip a number unless you're hiding a number."], ["Norb", "There's a hose. It goes round the back of the building. Follow the hose, Norbert."]]},
			{"at": "pump4", "hint": "Follow the hose behind the Gulp 'n' Go.", "talk": [["Norb", "Pump four. It's REAL. It's got a smiley face on it, and it's the least happy thing I've ever seen."], ["Norb", "I'll just take a small sample. For science."], [null, "squeak"], ["Norb", "Oh. OH. My voice is up HERE now. What have they DONE to me?"]]}],
		"at": "@Dot", "hint": "Confront Dot at the Gulp 'n' Go counter.", "talk": [["Dot", "There's no pump four."], ["Norb", "Then what did I just BREATHE, Dot?"]],
		"q": ["Secret gas, for secret cars", "Helium", "The truth"], "right": 1,
		"wrong": ["If I had secret cars, would I be here?", "", "Truth's in aisle two. We're out."],
		"after": [["Dot", "Fine. It's helium. You need a permit for helium. I don't have a permit for helium."], ["Norb", "Who's buying HELIUM?"], ["Dot", "One customer. Pays cash. Two hundred balloons, every October. Then they all get let go again."],
			["Norb", "Why?"], ["Dot", "Because he never shows up."], ["Norb", "WHO never shows up?"], ["Dot", "...There's no pump four."]],
		"truth": "Bootleg helium. No permit.", "end": "Two hundred balloons a year. Billed to the bingo hall. Order name: N.P."},

	{"id": "mayor", "title": "The Mayor Never Turns Around", "lead": "Four terms. Never blinked. Never once been photographed from the side.",
		"stops": [
			{"at": "mayor", "hint": "He's in the town square, by the statue. He's always in the town square.", "talk": [["Norb", "Mr. Mayor. Norbert Plunkett, independent press. A question about the potholes."], ["Norb", "...No comment. Typical."], ["Norb", "Sir, there's a bird on you."], ["Norb", "He's not even flinching. What do they TRAIN these people on?"]]},
			{"at": "newsbox", "hint": "Check the Pudding Post, at the edge of the square.", "talk": [["Norb", "\"MAYOR WINS FOURTH TERM. DECLINES TO TURN AROUND.\""], ["Norb", "\"Voters praise his calm.\" There's a photo. There's a price sticker on his shoe."]]},
			{"at": "microfilm", "hint": "Look him up on the library's microfilm.", "talk": [["Norb", "1996. \"MAYOR DOBBS STEPS OUT FOR LUNCH.\" And then... nothing. No \"MAYOR DOBBS RETURNS FROM LUNCH\"."], ["Norb", "That's a LONG lunch."]]}],
		"at": "@Sheriff Buckley", "hint": "Take it to the Sheriff.", "talk": [["Norb", "Dale. It's about the mayor. You'd better sit down."], ["Sheriff Buckley", "I'm sitting down."], ["Norb", "Good. Stay there."]],
		"q": ["He's a lizard, side on", "He's just very thin", "He's made of cardboard"], "right": 2,
		"wrong": ["We checked. No tail.", "He IS thin. That's the job, son, it's stressful.", ""],
		"after": [["Sheriff Buckley", "...Close the door."], ["Sheriff Buckley", "Dobbs went for a sandwich in '96. We put the cutout up so nobody'd worry. Then he won."], ["Norb", "You let CARDBOARD run the town?"],
			["Sheriff Buckley", "Taxes went down. He's never raised his voice. He's polling at eighty percent, Norbert."], ["Norb", "...Honestly, I'd vote for him."], ["Sheriff Buckley", "You did. Twice."]],
		"truth": "The mayor is a cardboard cutout. He's the best one they've ever had.", "end": "A calendar is taped to the mayor's back. One day is circled, every year. \"N.P. DAY. TRY AGAIN.\""},

	{"id": "book", "title": "The Book Nobody Returns", "lead": "One library book has been out for six years. Borrowed thirty one times. Never once on the shelf.",
		"stops": [
			{"at": "libshelf1", "hint": "Search the local shelf at the library, on Maple Street.", "talk": [["Norb", "There's a gap. A gap with a little sign. \"HOW TO THROW A SURPRISE\"... and the last word's been scratched out."], ["Norb", "How to throw a surprise WHAT?"]]},
			{"at": "copier", "hint": "Somebody's been using the library's photocopier.", "talk": [["Norb", "Somebody left a page under the lid. \"STEP NINE: HIDE. STEP TEN: BE QUIET. STEP ELEVEN: LEAP OUT.\""], ["Norb", "That's an AMBUSH. That's how you do an AMBUSH."]]}],
		"at": "@Ms. Quill", "hint": "Ask Ms. Quill who has it.", "talk": [["Norb", "Who has the book, Ms. Quill?"], ["Ms. Quill", "Library records are private, Mr. Plunkett."], ["Norb", "Blink if I'm right."]],
		"q": ["The Sheriff", "Everybody", "The book has itself"], "right": 1,
		"wrong": ["He had it in March. He didn't finish it. He cried at step four.", "", "That's rather good. No."],
		"after": [["Ms. Quill", "...It's been round the whole town. Twice."], ["Norb", "They're ALL reading it. Every one of them. How to throw a surprise... COUP."], ["Ms. Quill", "Mr. Plunkett."], ["Norb", "A surprise COUP, Ms. Quill!"], ["Ms. Quill", "Shh."], ["Norb", "That's exactly what they WANT."]],
		"truth": "The whole town is passing round one book. In secret. Smiling.", "end": "\"How To Throw A Surprise ____\". A name's pencilled inside the cover: N.P."},

	{"id": "numbers", "title": "The Numbers Station", "lead": "Every morning at six, a voice on the radio reads out numbers. \"Seven. Nine. Four. Eggs. Milk. Four.\"",
		"stops": [
			{"at": "tapes", "hint": "Circuit Barn sells blank tapes, at the east end of Maple Street. Some of them aren't.", "talk": [["Norb", "Tape forty one. Not blank. \"Seven. Nine. Four. Eggs. Milk.\" It's a woman. She sounds... disappointed."], ["Norb", "And a sound behind her. A little clink. Porcelain. Like somebody dusting a GNOME."]]},
			{"at": "idaboard", "hint": "Get a look at Mrs. Hendershot's board. Her house is next to yours, and the back room's where she keeps it.", "talk": [["Norb", "A microphone. A sixty foot antenna, disguised as a washing line. And a code book. \"EGGS. MILK. PRUNES.\""], ["Norb", "Prunes. What does PRUNES mean? Is that a CITY?"]]}],
		"at": "@Mrs. Hendershot", "hint": "Confront Mrs. Hendershot.", "talk": [["Norb", "I've heard your broadcasts, Ida. If that IS your name."], ["Mrs. Hendershot", "It's on the mailbox, Norbert."], ["Norb", "What are the numbers?"]],
		"q": ["Launch codes", "Your shopping list", "My weight, over time"], "right": 1,
		"wrong": ["Launch what? I can't even launch the dog.", "", "Those numbers don't go that high."],
		"after": [["Mrs. Hendershot", "I read it out, and Dot has it bagged by nine. I don't care for the telephone. It's tapped."], ["Norb", "By WHO?"], ["Mrs. Hendershot", "By me. I know what goes on."], ["Norb", "And yesterday's list? \"Candles. Thirty four.\""],
			["Mrs. Hendershot", "...Did I say that on the AIR?"], ["Norb", "Thirty four candles. What's thirty four? What in this town is THIRTY FOUR?"], ["Mrs. Hendershot", "How old are you now, Norbert?"], ["Norb", "Don't change the subject."]],
		"truth": "It's her groceries. Sixty feet of antenna, for eggs.", "end": "Yesterday's broadcast ended with: \"Candles. Thirty four. Tell nobody.\""},

	{"id": "birds", "title": "The Pigeon Is Watching", "lead": "Birds aren't real. I've said it for years. But this one's not even trying.",
		"stops": [
			{"at": "pigeon", "hint": "He sits in the town square. He's been there since spring.", "talk": [["Norb", "Hello, \"bird\". Nice \"feathers\"."], ["Norb", "It's got a screw in its neck. It's humming. It's got a sticker that says \"IF FOUND, DON'T\"."]]},
			{"at": "parts", "hint": "Somebody bought those parts at Circuit Barn.", "talk": [["Norb", "Tiny motors. Sold out. Tiny cameras. Sold out. Bag of feathers, HALF PRICE?"], ["Kiran", "Those are for... crafts."], ["Norb", "What KIND of crafts, Kiran? AIRCRAFTS?"]]}],
		"at": "@Kiran", "hint": "Put it to Kiran.", "talk": [["Norb", "Say it. Say what we both know about birds."], ["Kiran", "What do we both know about birds?"]],
		"q": ["Every bird is a drone", "One bird is a drone", "I'm a drone"], "right": 1,
		"wrong": ["I've seen you get chased by a goose, man. That goose was real.", "", "That would explain the hours you keep."],
		"after": [["Kiran", "Okay. ONE bird. I built it. His name's Gerald."], ["Norb", "Who's it WATCHING?"], ["Kiran", "The client wants to know when a certain person leaves his house. That's it. That's the whole job."],
			["Norb", "And?"], ["Kiran", "The battery's supposed to last a day. It only takes off when he goes out. I haven't had to charge it since March."], ["Norb", "That poor man. Somebody should tell him."], ["Kiran", "...Yeah. Somebody should."]],
		"truth": "Most birds are real. Gerald isn't.", "end": "Gerald's flight log: \"N.P. HAS NOT LEFT. N.P. HAS NOT LEFT. N.P. HAS NOT LEFT.\""},

	{"id": "ducks", "title": "Where The Ducks Went", "lead": "One spring there were forty ducks on that pond. Then one night, no ducks. The Sheriff wrote \"MIGRATED (GAS)\".",
		"stops": [
			{"at": "duckpond", "hint": "Take a sample from the duck pond, in the park between the streets.", "talk": [["Norb", "Hm. Blue. Bluer than a pond should be. And it's... bubbling."], ["Norb", "I'm going to taste the pond."], ["Norb", "I've made a mistake. A delicious mistake."]]},
			{"at": "cooler", "hint": "You've tasted that blue before. The Gulp 'n' Go has a whole cooler of it.", "talk": [["Norb", "\"Blue. Now with more Blue.\" It's the same. Same fizz. Same regret."], ["Norb", "Which means there's a pipe. And the ducks would want somewhere high. Somewhere with real water."]]},
			{"at": "watertower", "hint": "Listen at the water tower, in the lot east of the bowling alley.", "talk": [["Norb", "Shh. Listen."], [null, "squeak"], ["Norb", "QUACKING. They're up there. All forty of them. They've got a DECK."], ["Norb", "And they're wearing hats. Little pointy hats. Every last one. It's a CULT."]]}],
		"at": "@Dot", "hint": "Ask Dot why the ducks left.", "talk": [["Norb", "I found the ducks, Dot."], ["Dot", "What ducks."], ["Norb", "EXACTLY."]],
		"q": ["They were abducted", "The pond is soda", "They quacked under the pressure"], "right": 1,
		"wrong": ["Aliens don't want ducks. I asked. ...I mean, I'd guess.", "", "You've been saving that one up."],
		"after": [["Dot", "Slush machine's got to drain SOMEWHERE."], ["Norb", "You drained it into the POND?"], ["Dot", "The ducks loved it. Nobody in this town slept for a week. They moved up the tower for their health."], ["Norb", "And the HATS?"], ["Dot", "Somebody bought two hundred. Ducks got the spares."]],
		"truth": "The pond is mostly Blue. The ducks live in the water tower now. They're doing great.", "end": "Forty ducks. Forty tiny pointed paper hats. With elastic."},

	{"id": "bingo", "title": "Bingo Is Cancelled", "lead": "The bingo hall's been shut for six years. \"NUMBERS MISSING\". Which numbers?",
		"stops": [
			{"at": "bingodoor", "hint": "Try the bingo hall, at the east end of Gravy Boulevard.", "talk": [["Norb", "Locked. Curtains shut. But there's glitter under the door."], ["Norb", "Nobody has glitter by ACCIDENT. Well. Everybody has glitter by accident. That's how glitter works."]]},
			{"at": "swampfile", "hint": "There must have been a police report. The Sheriff's filing cabinet, on Maple Street.", "talk": [["Norb", "Bingo, bingo... \"STOLEN: ONE NUMBER THREE. ONE NUMBER FOUR. SUSPECT: SWAMP GAS.\""], ["Norb", "A three and a four. Why would anybody need a three and a four?"], ["Sheriff Buckley", "Couldn't say, Norbert. Really could NOT say."]]}],
		"at": "@Sheriff Buckley", "hint": "Tell the Sheriff what happened to the numbers.", "talk": [["Sheriff Buckley", "You've got that look again, son."], ["Norb", "The three and the four, Dale. I know what they are."]],
		"q": ["A date. The third of April.", "Somebody needed a big 34", "Thirty four more to go"], "right": 1,
		"wrong": ["What happens on the third of April?", "", "Thirty four more WHAT? Don't do that. I live alone."],
		"after": [["Sheriff Buckley", "...You worked that out all by yourself?"], ["Norb", "It's a CODE. Three. Four. It's how many of them there ARE. Thirty four members. Meeting in SECRET. In a hall full of GLITTER."], ["Sheriff Buckley", "Yep. You got us, Norbert."], ["Norb", "...US?"], ["Sheriff Buckley", "Swamp gas."]],
		"truth": "Somebody took the 3 and the 4. The Sheriff knows who. The Sheriff winked.", "end": "The bingo hall has a sign inside, turned to face the wall. It's six feet wide. It ends in \"!\""},
]


static func find(id: String) -> Dictionary:
	for c: Dictionary in LIST:
		if c.id == id:
			return c
	return {}


## Where a case goes next: {at, hint}. Nothing once it is closed.
static func next(id: String) -> Dictionary:
	if id == "last":
		if not G.cases.has("last") or G.cases.last < 0:
			return {}
		return [{"at": "basement:cork", "hint": "Ten cases. Ten loose ends. Lay them all out on The Board."}, {"at": "bingodoor", "hint": "Tonight. The bingo hall. End of Gravy Boulevard."}][int(G.cases.last)]
	var c := find(id)
	var n := int(G.cases.get(id, 0))
	if c.is_empty() or n < 0:
		return {}
	return c.stops[n] if n < c.stops.size() else c


static func closed() -> int:
	var n := 0
	for c: Dictionary in LIST:
		n += 1 if int(G.cases.get(c.id, 0)) < 0 else 0
	return n


## The page that lists them all.
class Files extends Mini:
	var at_ := 0

	func begin() -> void:
		var rows := ids()
		at_ = maxi(0, rows.find(G.follow))

	func auto() -> void:
		end()

	func ids() -> Array:
		var l: Array = []
		for c: Dictionary in LIST:
			l.append(c.id)
		if G.cases.has("last"):
			l.append("last")
		return l

	func row(i: int) -> Rect2:
		return Rect2(area.position + Vector2(20, 62 + i * 37), Vector2(370, 33))

	func _input(e: InputEvent) -> void:
		if ended:
			return
		var n := ids().size()
		if e.is_action_pressed("g_down"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_up"): at_ = (at_ + n - 1) % n
		elif e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			choose()
		elif e.is_action_pressed("g_next") or e.is_action_pressed("g_right") or e.is_action_pressed("g_left"):
			flip = true
			get_viewport().set_input_as_handled()
			end()
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_board"):
			get_viewport().set_input_as_handled()
			end()
		elif e is InputEventMouseMotion:
			for i in n:
				if row(i).has_point(e.position): at_ = i
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in n:
				if row(i).has_point(e.position):
					at_ = i
					choose()

	func choose() -> void:
		var id: String = ids()[at_]
		if Cases.next(id).is_empty():
			return
		G.follow = "" if G.follow == id else id
		Sound.play("item" if G.follow != "" else "tick")

	func _draw() -> void:
		frame("THE BASEMENT FILES", "%s follows a case, or drops it. %s turns to The Board. %s closes." % [Controls.key("use"), Controls.key("next"), Controls.key("back")])
		var l := ids()
		for i in l.size():
			var id: String = l[i]
			var c := Cases.find(id)
			var shut := Cases.next(id).is_empty()
			var r := row(i)
			draw_rect(r, Color("d8bf8a").darkened(0.5 if shut else (0.0 if i == at_ else 0.18)))
			draw_rect(Rect2(r.position + Vector2(0, -5), Vector2(90, 6)), Color("d8bf8a").darkened(0.5 if shut else 0.12))
			if i == at_:
				draw_rect(r.grow(2), UI.GREEN, false, 3)
			text(r.position + Vector2(12, 24), c.get("title", "Who Runs Pudding Falls?"), 23, Color("2a2018"), Kit.bold)
			if G.follow == id:
				draw_circle(r.position + Vector2(r.size.x - 20, 16), 8, Color("d8322a"))
		var id: String = l[at_]
		var c := Cases.find(id)
		var page := Rect2(area.position + Vector2(410, 58), Vector2(450, 414))
		draw_rect(page, Color("efe8d2"))
		var ink := Color("2a2420")
		var x := page.position + Vector2(20, 38)
		draw_multiline_string(Kit.bold, x, c.get("title", "Who Runs Pudding Falls?"), HORIZONTAL_ALIGNMENT_LEFT, 410, 28, 2, ink)
		draw_multiline_string(Kit.hand, x + Vector2(0, 44), c.get("lead", "The pie. The balloons. The hats. The TENDERS. It's all ONE thing. It's always been one thing."), HORIZONTAL_ALIGNMENT_LEFT, 410, 22, 5, Color("23407a"))
		var n := Cases.next(id)
		if n.is_empty():
			draw_multiline_string(Kit.hand, x + Vector2(0, 170), c.get("truth", "It was a party. It was MY party."), HORIZONTAL_ALIGNMENT_LEFT, 410, 22, 4, ink)
			if c.has("end"):
				text(x + Vector2(0, 268), "LOOSE END", 19, Color("a83028"), Kit.bold)
				draw_multiline_string(Kit.hand, x + Vector2(0, 294), c.end, HORIZONTAL_ALIGNMENT_LEFT, 410, 21, 3, Color("a83028"))
			draw_set_transform(page.position + Vector2(330, 60), -0.25)
			draw_rect(Rect2(-66, -24, 150, 40), Color("a83028"), false, 4)
			text(Vector2(-58, 6), "CLOSED", 30, Color("a83028"), Kit.title)
			draw_set_transform(Vector2.ZERO)
		else:
			text(x + Vector2(0, 230), "NEXT", 19, Color("3a6a3a"), Kit.bold)
			draw_multiline_string(Kit.hand, x + Vector2(0, 256), n.hint, HORIZONTAL_ALIGNMENT_LEFT, 410, 22, 4, ink)
			text(page.position + Vector2(20, 396), "Following this one." if G.follow == id else "", 20, Color("a83028"), Kit.bold)

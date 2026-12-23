class_name Tips
## The Tip Line: the red phone in the basement. Somebody's seen something. He looks in two places, and then decides whatever he likes.
## There's always another one. A tip is a case (cases.gd) called "tip", made up from this list, and any answer at the end is the right one.

## [id, title, who's calling, what they say, what he says, [place, thing, where to look, what he makes of it], [the same again]]
const LIST := [
	["bin", "My Trash Is Being SORTED", "Worried caller", "Hello? Somebody's going through my trash. And they're... recycling it.", "Don't touch ANYTHING. Is it sorted by COLOR?",
		["pudding", "dinerbin", "Start with the biggest dumpster in town, behind the diner.", "It's been sorted. Cardboard. Glass. And a third pile, just marked \"SAD\"."],
		["pudding", "alleycat", "Somebody saw it happen. There's a cat who works that alley.", "He won't talk. But he's got a tiny reflective VEST on. In spirit."]],
	["swing", "The Swing Swings Itself", "Worried caller", "It's the swings, at the pond. They go by themselves. At night. HIGH.", "How high? Would you say... ORBITAL?",
		["pudding", "swing", "The swings, by the duck pond.", "It's warm. The seat's warm. And there's a very small amount of bread."],
		["pudding", "duckpond", "Bread means ducks. Have a word with the ducks.", "They've all stopped quacking. The one at the back's got wood chips on his FEET."]],
	["statuehat", "The Founder Changed Hats", "Old timer", "I've walked past that statue every day for sixty years. Yesterday he had a different HAT on.", "What KIND of hat, sir? Think. BRIMS.",
		["pudding", "statue", "Take a good look at Ezekiel Pudding.", "Bronze head. Real hat. It's a seven and a quarter. And it's been BRUSHED."],
		["mall", "widehat", "Seven and a quarter, wide brim. There's one place that sells those.", "There's an empty stand next to it. \"ON LOAN. TO A MAN OF BRONZE.\""]],
	["gum", "The Gum Never Runs Out", "Bored teenager", "So there's a gumball machine at the mall? And, like, nobody fills it? And it's always full?", "Always? ALWAYS full? Step AWAY from the gum.",
		["mall", "gumvend", "The vending machine, at Pudding Plaza.", "I bought one. It went back UP. I counted them. There's one more than before."],
		["mall", "mallmonitors", "There'll be footage. The security screens.", "2 AM. A hand comes up out of the flap. It puts in one gumball. It waves."]],
	["phonebox", "It Says My Name", "Worried caller", "The library copier. I pressed \"copy\", and it said \"Hello, Janet.\" I'm not even Janet.", "Of course you're not. That's what it WANTS you to say.",
		["pudding", "copier", "The photocopier, in the library.", "I pressed the button. It made a copy of the ROOM. I'm not in it."],
		["pudding", "microfilm", "Look up JANET in the old papers.", "1974. \"LIBRARY BUYS COPIER. LOCAL WOMAN, JANET, WELCOMES RIVAL.\" ...Oh, Janet."]],
	["silohum", "The Silo Knows A Tune", "Old timer", "Gus's silo. It hums. Tuesday it was a waltz.", "A WALTZ? In THIS economy?",
		["farm", "silo", "Tillery Farm. Put your ear on the silo.", "It is. It's humming. It's humming the hold music from the bank."],
		["farm", "cow46", "Somebody else out there must have heard it.", "Forty six is chewing in three four time. She's not even HIDING it."]],
	["crowmail", "Crows Are Getting Mail", "Bored teenager", "My crow got a letter. Like, addressed. To the crow.", "Do NOT open it. Opening a crow's mail's a FEDERAL crime. Probably.",
		["farm", "scarecrow", "If crows get mail, the scarecrow's the post office.", "There's a slot in his chest. There's a stamp in his hat. It's got a WORM on it."],
		["pudding", "mailbox", "Check the other end. My own mailbox.", "\"TO THE OCCUPANT OF THE BIG PINE.\" We've been getting their catalogs. For YEARS."]],
	["dino", "The Dinosaur Moved", "Worried caller", "The dinosaur at the mini golf. It was facing left. It's facing RIGHT now.", "Did it look HUNGRY? Did it look like it had a PLAN?",
		["east", "dino", "Route 9. The dinosaur at the mini golf.", "It's been moved, all right. There's a scrape. There's a scrape, and a little pencil line that says \"BETTER\"."],
		["east", "clown", "It used to be looking at hole nine. Find out why it stopped.", "I see it now. It's the clown. I wouldn't want to look at him either."]],
	["ice", "The Ice Is Too Good", "Night driver", "I've had ice at every motel from here to Reno. That ice at the Restless Inn? That's not from HERE.", "Describe the CUBES, sir. Slowly.",
		["east", "icebox", "The ice machine at The Restless Inn.", "It's perfect. It's clear. There's a tiny fly in one. He's wearing a tiny SCARF."],
		["east", "falls", "The motel gets its water from somewhere. The falls.", "It's four feet of water. And it's already COLD. In the sun. Like it's been told to be."]],
	["forkbend", "Somebody Used The Fork", "Night driver", "The big fork out on Route 9. It's got gravy on it.", "How MUCH gravy? Sir. This is important. Enough for a MASH?",
		["east", "fork", "The World's Second Largest Fork.", "Gravy. Fresh. Forty feet up. And one bite mark, on the third prong. WIDE."],
		["pudding", "watertower", "If there's a fork that size, there's a plate. Look from under the water tower.", "It's round. It's huge. It's on legs. It's not a tower, it's a SERVING DISH."]],
	["escalator", "The Escalator's Counting", "Bored teenager", "The dead escalator at the mall. It ticks. I counted. It's counting DOWN.", "From WHAT? What number's it ON?",
		["mall", "escalator", "Listen to the escalator, at Pudding Plaza.", "Tick. Tick. It's not counting. It's TUTTING. It's disappointed in me for not taking the stairs."],
		["mall", "malldirectory", "Check the map. See where it used to go.", "\"SECOND FLOOR.\" There's no second floor. There's never BEEN a second floor. Where did they GO?"]],
	["summit", "There's A Second Summit", "Old timer", "I climbed the hill. I got to the top. And there was a sign that said \"NEARLY\".", "Nearly WHAT? NEARLY WHAT?",
		["hill", "summit", "Go up WPUD Hill. All the way.", "This is the top. I'm at the top. And it still goes up a bit, if you look at it sideways."],
		["hill", "hillscope", "Use the binoculars. Look for a higher bit.", "There's a man on another hill. With binoculars. He's looking at ME. ...He's waving a sign. \"NEARLY.\""]],
	["records", "The Accordion Records Are Multiplying", "Worried caller", "I returned one accordion record to WPUD. They sent me back TWO.", "It's how they breed, ma'am. Did you put them in the DARK?",
		["hill", "records", "The record shelves, at WPUD.", "\"A TO M.\" It's got four hundred M's in it. They're all MEDLEYS."],
		["hill", "records3", "There's one shelf that isn't accordion. Compare.", "It's one record. It's shaking. It's surrounded. I've put it nearer the door."]],
	["canoe", "The Canoes Are Leaving", "Old timer", "There were nine canoes on that rack. Now there's eight. Nobody rows out there.", "They're not being rowed, sir. They're ESCAPING.",
		["lake", "canoes", "The canoe rack, at Lake Disappointment.", "Eight. And there's a gap, and a note in the gap. \"GONE OVER THE FALLS. WORTH IT.\""],
		["lake", "lakescope", "Scan the water. There's a pair of pay binoculars.", "There it is. Upside down, in the middle. There's a family of ducks living in it. They've got a DECK."]],
	["bigprint", "Something Big Is Shy", "Night driver", "I saw it cross the road. Eight foot tall. It put its hand up and said \"sorry\".", "...It said SORRY? Then it's CANADIAN.",
		["lake", "bigprint", "There's a footprint in the woods, at the lake.", "It's enormous. And it's gone round the flowers. It's TIPTOED."],
		["lake", "outhouse", "Everything out there uses the same outhouse. Check it.", "Somebody very tall's been in here. They've knocked the lamp. They've left a five dollar bill, and \"FOR LAMP\"."]],
	["fishstare", "The Goldfish Are Watching", "Worried caller", "I won a goldfish. It's been staring at my husband for a week. It's never once blinked at him.", "Fish can't BLINK, ma'am. ...That we KNOW of.",
		["fair", "fishgame", "The fish stall, at the Harvest Fair.", "Forty of them. I moved left. They moved left. I tipped my hat. ONE of them tipped something back."],
		["fair", "cider", "One of them mentioned the cider. Don't ask how. Check the barrel.", "It's got a scale in it. A FISH scale. ...It weighs three ounces. It's quite accurate."]],
	["pumpkin", "It's The Same Pumpkin", "Old timer", "Six years running, same pumpkin wins. Same SCAR on it. I grow pumpkins. They don't come BACK.", "Unless something's keeping it ALIVE.",
		["fair", "bigpumpkin", "The Big Pumpkin, at the Harvest Fair.", "I knocked. It's hollow. I knocked twice. Something knocked THREE times."],
		["farm", "farmbench", "Pumpkins that big need a farmer. Try where Gus sits.", "There's a trowel, a flask, and a birthday card. \"TO MY BIG GIRL. SEVEN TODAY.\""]],
	["ladder", "There's Music Under The Street", "Bored teenager", "So I dropped my phone down a drain? And somebody, like, picked it up and changed my ringtone?", "To WHAT? Was it a FOLK song?",
		["under", "canalsign", "Down the hatch. The drain's under everything. Follow the canal.", "\"NO DIVING. NO DUMPING. CHOIR PRACTICE: THURSDAY.\""],
		["under", "turnstile", "Sound carries down here. Listen at the metro.", "It goes click, click, click, DING. That's not a turnstile. That's PERCUSSION."]],
]
## What it could be: [the choice, what he says, what the forum makes of it]
const CULPRITS := [
	["It's the MOLES", "It's the moles. It's always been the moles. They've had centuries to PLAN.", "TruthHound_88's moles theory: 41 replies, 40 of them from moles."],
	["It's BIG TENDER", "It's Big Tender. They're in everything. They're in ME.", "Somebody replied \"what about nuggets\". They've been asked to leave."],
	["It's a WARNING", "It's a warning. I don't know what about. That's what makes it such a good one.", "Six people have boarded up their windows. One's boarded up his neighbor's."],
	["It's a guy named DOUG", "It's just a guy. A guy named Doug. That's the scariest one of all.", "Four Dougs have come forward. None of them know what they did."],
	["It's TIME TRAVEL", "It's time travel. I'll prove it yesterday.", "The first reply was posted before the question."],
	["It's the TOASTERS", "It's the toasters. They talk to each other. Why do you think they go down TOGETHER?", "Eleven people have unplugged. One of them's sleeping in the car."],
	["It's MAGNETS", "Magnets. Next question. There ISN'T a next question. MAGNETS.", "A physicist replied, at length. Nobody's read it."],
	["It's a very small CIRCUS", "It's a circus. A very, very small one. It'd explain the smell.", "Someone's asked where to buy tickets. Very small tickets."],
	["It's the BIRDS", "The birds. Who's got wings, a grudge, and nothing on the calendar? BIRDS.", "The replies have been signed off, one after another, with \"tweet\"."],
	["It's ME, from the FUTURE", "It's me. From the future. Leaving me clues. I should've used BIGGER ones.", "A user called TruthHound_89 says \"good luck\"."],
	["It's NOTHING", "I think... I think it might just be nothing. No. NO. That's what it is. It's a SUSPICIOUS nothing.", "GasMan_Dale agrees with you. You've never felt so dirty."],
	["It's the FOUNDER'S GHOST", "It's Ezekiel Pudding. He's back. And he wants his FALLS.", "Somebody's started a petition to give him the falls."],
	["It's a SECRET BAKERY", "It's a secret bakery. There's a wall somewhere in this town, and behind that wall there's ROLLS.", "Forty people are tapping on walls. The Sheriff's asked them to stop."],
	["It's SEVERAL geese", "It isn't one thing. It's several geese, working together. Like a jazz band.", "\"I KNEW it,\" says everybody. Everybody always knew it."],
]
const HELLOS := ["Tip Line. You're talking to the truth. Speak UP.", "Tip Line. This call's being recorded. By me. On PURPOSE.", "Tip Line. Is this line secure? Because MINE isn't.", "Tip Line. If this is about the meatloaf, Mother, I'm coming.", "Tip Line. We never close. I'd LIKE to close."]
const DONE := ["Case closed. That's the sound of JUSTICE. And my knees.", "Filed. Under \"F\". For \"FINALLY\".", "Another one for the drawer. I'm going to need a bigger DRAWER.", "Solved it. Nobody'll ever know. I'll tell EVERYBODY.", "And THAT'S how it's done. In sandals."]


static func ready() -> bool:
	return G.did("files") and G.chapter >= 2


static func closed() -> int:
	return int(G.looked.get("tips", 0))


static func on() -> bool:
	return int(G.cases.get("tip", -1)) >= 0


static func find(id: String) -> Array:
	for q: Array in LIST:
		if q[0] == id: return q
	return []


## The tip he's on, laid out as a case.
static func now() -> Dictionary:
	var q := find(str(G.looks.get("tip", "")))
	if q.is_empty():
		return {}
	var stops: Array = []
	for i in [5, 6]:
		stops.append({"place": q[i][0], "at": q[i][1], "hint": q[i][2], "talk": [["Norb", q[i][3]]]})
	return {"id": "tip", "title": q[1], "lead": "%s, on the Tip Line: \"%s\"" % [q[2], q[3]], "stops": stops, "place": "basement", "at": "pc", "hint": "Write it up on the forum. Decide what it WAS.", "open": true, "tip": true}


## Which ones he could be sent on: only to places he knows, and none twice until he's had them all.
static func pool(s: Story) -> Array:
	var k := Atlas.reach(s)
	var l := LIST.filter(func(q: Array) -> bool: return k.get(q[5][0], false) and k.get(q[6][0], false))
	var fresh := l.filter(func(q: Array) -> bool: return not G.looked.has("tip_" + q[0]))
	if fresh.is_empty():
		for q: Array in l: G.looked.erase("tip_" + q[0])
		return l
	return fresh


## The phone goes gold when he's closed as many as there are.
static func furnish(p: Place) -> void:
	if p.key == "basement" and closed() >= LIST.size() and not p.has_meta("goldphone"):
		p.set_meta("goldphone", true)
		var old: Node3D = p.things.redphone.node
		old.visible = false
		var n := Kit.prop("redphone", {"gold": 1})
		n.transform = old.transform
		p.add_child(n)


static func answer(s: Story, which := "") -> void:
	var g := s.g
	if not ready():
		g.bark("It's the Tip Line. It's never rung. It's waiting for me to be READY.")
		return
	if on():
		g.bark("One tip at a time. That's how they GET you.")
		G.follow = "tip"
		return
	if not s.cases_open():
		g.bark("Not NOW. I'm in the middle of something ENORMOUS.")
		return
	var l := pool(s)
	var q: Array = find(which) if which != "" else l.pick_random()
	Sound.play("ring")
	g.lock()
	await g.wait(0.5)
	await s.say("Norb", HELLOS.pick_random())
	await s.say(q[2], q[3])
	await s.say("Norb", q[4])
	g.hush()
	g.loose()
	Sound.play("clue")
	G.looks["tip"] = q[0]
	G.looked["tip_" + q[0]] = 1
	G.cases["tip"] = 0
	G.follow = "tip"
	g.ui.toast("Tip Line: " + q[1], q[5][2], Color("ff8a7a"))
	G.save()


static func finish(s: Story) -> void:
	var g := s.g
	var l := CULPRITS.duplicate()
	l.shuffle()
	g.lock()
	var i := await g.ask(l.slice(0, 3).map(func(c: Array) -> String: return c[0]))
	await s.say("Norb", l[i][1])
	Sound.play("slam")
	g.stage.shake = 0.3
	await s.say("Norb", DONE.pick_random())
	g.hush()
	g.loose()
	var title: String = now().get("title", "")
	G.cases["tip"] = -1
	G.follow = ""
	G.cred += 2
	G.looked["tips"] = closed() + 1
	Sound.play("win")
	g.ui.toast("Tip closed: " + title, l[i][2], UI.AMBER)
	if closed() == 5:
		await s._new_hat("operator")
	elif closed() < 5:
		g.ui.toast("The Tip Line", "%d of 5. Then something nice happens. Probably." % closed(), Color("ff8a7a"))
	elif closed() == LIST.size():
		g.ui.toast("The Tip Line", "%d tips. They've sent a gold phone. Nobody knows who \"they\" is." % closed(), UI.AMBER)
	furnish(g.place)
	G.save()

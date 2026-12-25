class_name Stakeout
extends Mini
## Stakeouts: his own lawn chairs, left facing people. He watches somebody do nothing much for a few minutes, writes all of it down with
## the exact times, and comes to an enormous conclusion. They answer it. The only game in it is when to blink.
## Which ones are done is kept in G.looked, as "so_" and the id.

## id, place, who, chair: where he sits, from: said as he sits down, at: the time then,
## log: [time, what he writes down, what they do], says: [what he can conclude, how he puts it to them, what they say], after: how it ends
const LIST := [
	{"id": "wanda", "place": "pudding", "who": "Wanda", "chair": [15.8, 59.9, 230], "title": "The Seventh Slice", "at": "2:10",
		"from": "Wanda. Counter. 2:10 PM. She doesn't know I'm here. She's brought me a menu, but she doesn't know.",
		"log": [["2:11", "She's wiped the counter. Left to right. It was already clean.", {"go": [1.6, 0], "pose": "hold"}],
			["2:13", "She's turned the ketchup around. Now it's facing me.", {"pose": "point", "turn": 40}],
			["2:16", "She's looked at the clock. She's looked at booth two. She's looked at the clock.", {"pose": "hips", "turn": 180}],
			["2:17", "Nobody's in booth two. She's set it for one.", {"go": [-1.4, 0], "pose": "hold"}],
			["2:19", "She's cut a pie. Seven slices. Who cuts a pie into seven?", {"go": [0, 0], "pose": "hold", "sound": "tick"}]],
		"says": [["The ketchup's a PERISCOPE", "The ketchup turned, Wanda. It's a periscope. Who's DOWN there?", "It's got a flat side, hon. I face the flat side."],
			["The pie's a CLOCK", "Seven slices. Seven o'clock. What happens at seven?", "We close, hon. It's on the door."],
			["Booth two's a DROP", "Somebody's coming for booth two. And it isn't for the eggs.", "It's for the eggs. That's Mr. Dunn. He's been 2:20 since March."]],
		"after": [["Wanda", "It's eight slices with one gone. I eat the first one. Somebody's got to check it."], ["Norb", "Twenty two years. She's been eating the evidence."]]},
	{"id": "ida", "place": "pudding", "who": "Mrs. Hendershot", "chair": [28.4, 30.6, 60], "title": "The Watcher, Watched", "at": "4:02",
		"from": "Hendershot. 4:02 PM. She watches everybody. Nobody's ever watched her. My neck hurts already.",
		"log": [["4:03", "She's watered a plant. She counted to eleven. I saw her lips.", {"go": [1.2, 0.4], "pose": "hold"}],
			["4:05", "She's moved the curtain. Two inches. To the left.", {"go": [1.2, 1.2], "pose": "point", "turn": 0}],
			["4:06", "She's written something down. She's looked at me. She's written something ELSE down.", {"pose": "hold", "turn": 240}],
			["4:09", "She's checked the time. She's checked it against another clock.", {"go": [0, 0], "pose": "hold", "turn": 180}],
			["4:11", "She's moved the curtain back.", {"go": [1.2, 1.2], "pose": "point", "turn": 0}]],
		"says": [["The curtain's a SIGNAL", "Two inches left. Two inches right. Who are you talking to? Is it Spain?", "There's a wasp, dear. I'm giving it time to find the gap."],
			["She's feeding a PORTAL", "Eleven seconds of water. That's exactly what a portal needs to stay shut.", "It's what a begonia needs, dear. It's on the little tag."],
			["She's watching ME", "You're writing about me. ADMIT it.", "\"4:06. He's in the chair. No cushion.\" I've found you a cushion, dear."]],
		"after": [["Mrs. Hendershot", "Thirty one years I've sat at that window, Norbert. You're the first one who's ever sat with me."], ["Norb", "Her notes are better than mine. She's got a column for weather."]]},
	{"id": "buckley", "place": "pudding", "who": "Sheriff Buckley", "chair": [81.6, 31.6, 215], "title": "The Bottom Drawer", "at": "11:20",
		"from": "The station. 11:20 AM. I'm in the middle of the floor. He hasn't said a word. He's a TERRIBLE cop.",
		"log": [["11:21", "He's opened the bottom drawer. He's looked in. He's closed it. He smiled.", {"pose": "type", "sound": "tick"}],
			["11:24", "He's squared off his papers. Tap, tap. Then the short side. Tap.", {"pose": "type"}],
			["11:26", "Phone. He's said \"yep\" fourteen times. I counted the yeps.", {"pose": "sit", "talk": 3.0}],
			["11:30", "The drawer again. He's put a bit of LETTUCE in it.", {"pose": "type", "sound": "tick"}],
			["11:31", "He's looked right at me. He's offered me half a sandwich. It had no lettuce.", {"pose": "point", "turn": 30}]],
		"says": [["There's a BODY in there", "Open the drawer, Sheriff. Slowly. I know what fits in a drawer. PARTS.", "It's a hamster, son. I'm not supposed to have him at the desk."],
			["It's all my EVIDENCE", "That's where you keep it. Everything I've ever SENT you.", "No, that's the other drawer. We had to get that one reinforced."],
			["He's being BLACKMAILED", "Fourteen yeps. Who's on the phone, Buckley? Blink if it's the Moon.", "My sister. She was describing a couch."]],
		"after": [["Sheriff Buckley", "His name's Deputy. Four years on the force. He's never lost a prisoner."], ["Norb", "There's a hamster on the payroll. He's got a tiny badge. It's a sequin."]]},
	{"id": "quill", "place": "pudding", "who": "Ms. Quill", "chair": [68.4, 34.1, 100], "title": "The Last Page", "at": "3:31",
		"from": "The library. 3:31 PM. I'm behind a book about hiding. It's overdue.",
		"log": [["3:32", "She's stamped a book. She's blown on it. Why's she COOLING it?", {"pose": "hold", "sound": "tick"}],
			["3:35", "She's put her other glasses on. She already had GLASSES on.", {"pose": "arms"}],
			["3:37", "She's read the last page of something. Only the last page. She looked pleased.", {"pose": "hold", "turn": 300}],
			["3:40", "Somebody coughed. She looked up. Everybody stopped breathing. Including me.", {"pose": "hips", "turn": 330}],
			["3:42", "She's turned one book upside down. One. On purpose.", {"pose": "point", "turn": 60}]],
		"says": [["She's an ASSASSIN", "Two pairs of glasses. One for reading. One for the kill.", "One's for books and one's for people, Norbert. I've got the books ones on."],
			["The books are a CODE", "One upside down. That isn't a mistake. That's a letter.", "It's so I can tell who puts them back properly. You've been very good since August."],
			["She knows how it ENDS", "You read the last page. You know how they ALL end. How do I end, Quill?", "Late, I should think. With a small fine."]],
		"after": [["Ms. Quill", "I check the ending's all right. Then I know who to hand it to."], ["Norb", "She checks the endings. For safety. That's the nicest thing I've ever spied on."]]},
	{"id": "kiran", "place": "pudding", "who": "Kiran", "chair": [108.4, 31.6, 130], "title": "Thank You For Calling", "at": "1:05",
		"from": "Circuit Barn. 1:05 PM. I'm disguised as a customer. I'm holding a cable. Don't ask me which.",
		"log": [["1:06", "He's lined up the batteries. By size. Then by mood.", {"pose": "hold"}],
			["1:08", "He's picked up the phone. He never dialed. He said \"thank you for calling\". To nobody.", {"pose": "arms", "talk": 2.5}],
			["1:11", "He's sold a man a fuse. He waved him all the way to his car.", {"pose": "cheer", "turn": 330}],
			["1:12", "He's said it again. \"Thank you for calling.\" He's gone up on the END this time.", {"pose": "arms", "talk": 2.5}],
			["1:15", "He's written \"1\" on a chart. He's stood back to LOOK at it.", {"pose": "hips", "turn": 180}]],
		"says": [["He's building a MAN", "Batteries. A fuse. A telephone voice. You're making a SON, aren't you?", "I'm making my numbers. I need eleven more dollars by Friday."],
			["The phone's a WEAPON", "It doesn't ring. It doesn't dial. Who does it HURT, Kiran?", "Mostly me, man. It hasn't rung since Monday."],
			["There's a second KIRAN", "You weren't talking to nobody. You were talking to the OTHER one. In the back.", "If there was two of us, I'd get a lunch break."]],
		"after": [["Kiran", "I practice the voice. So when it does ring, I'm ready."], ["Norb", "I'm going to call him. Tonight. I'm going to ask about cables. I'm going to stay on for an hour."]]},
	{"id": "dot", "place": "pudding", "who": "Dot", "chair": [33.2, 58.9, 90], "title": "One Bolt Over", "at": "9:40",
		"from": "Gulp 'n' Go. 9:40 AM. I'm by the corn nuggets. If anybody asks, I'm a display.",
		"log": [["9:41", "She's hit the register. It stopped. She's hit it again. It started. She can raise the dead.", {"pose": "point", "sound": "bonk"}],
			["9:44", "She's fixing something small. She's had a bolt in her teeth since before I got here.", {"pose": "hold"}],
			["9:47", "She's finished. She's got one bolt left over. She's put it in a jar. The jar's full.", {"pose": "arms", "sound": "tick"}],
			["9:50", "She's wiped her hands on a rag. The rag's dirtier. They've swapped.", {"pose": "hold"}],
			["9:52", "She's patted the register. Twice. She WHISPERED something.", {"pose": "point", "talk": 1.5}]],
		"says": [["Things are missing BOLTS", "There's a jar, Dot. Out of everything you've ever fixed. What's holding this town together?", "Habit."],
			["She talks to MACHINES", "What did you tell it? What does it know?", "Told it Thursday. That's when I change the oil."],
			["She's a WITCH", "You hit it, and it lived. Where I come from, that's a witch.", "You come from Maple Street."]],
		"after": [["Dot", "Jar was my dad's. One over, off every job he did. Never had a thing come back. I figured it was luck, so I kept on."], ["Norb", "The whole town's running on one bolt less than it should be. It explains the swings."]]},
	{"id": "gus", "place": "farm", "who": "Gus", "chair": [22.6, 30.6, 230], "title": "The Leaning", "at": "6:10",
		"from": "Tillery Farm. 6:10 AM. I've been up since six. It's the worst thing I've ever done for the truth.",
		"log": [["6:11", "He's tipped his hat to a cow. The cow looked at me.", {"turn": 200, "talk": 1.5}],
			["6:14", "He's leaning. That's all he's doing. It's going great.", {"pose": "bored"}],
			["6:20", "Still leaning. He's changed elbows.", {"pose": "arms", "turn": 120}],
			["6:26", "He's picked up some straw. He's looked at it. He's put it back where he GOT it.", {"pose": "hold", "turn": 60}],
			["6:31", "He's counted the cows. He got one more than there are. He nodded.", {"pose": "point", "turn": 180}]],
		"says": [["There's an IMPOSTOR cow", "You counted one too many, Gus. One of them isn't a cow.", "Yep. That's Douglas. He's a horse. We ain't told him."],
			["The straw's LOAD BEARING", "You put it back. EXACTLY. What happens if somebody moves it?", "Mess, mostly."],
			["He's waiting for a SIGNAL", "Twenty one minutes. Nobody leans for twenty one minutes without orders.", "I was done after four. You looked comfortable."]],
		"after": [["Gus", "Folks think farmin's the doin'. It's mostly lookin'. You look till somethin's wrong. Most days, nothin' is. That's a good day."], ["Norb", "I've been doing that for eleven years. I'm a farmer."]]},
	{"id": "king", "place": "east", "who": "The Mattress King", "chair": [12.0, 22.2, 250], "title": "A Dollar Off", "at": "2:45",
		"from": "Mattress King. 2:45 PM. I've brought my own chair. In here. That's called a power move.",
		"log": [["2:46", "He's punched a pillow. Now he's said sorry to it.", {"pose": "point", "talk": 1.5, "sound": "bonk"}],
			["2:50", "He's changed a price. 399 to 398. He's had to turn away.", {"pose": "arms", "turn": 180}],
			["2:53", "A car slowed down. He stood up straight. It was only a SPEED bump.", {"pose": "cheer", "turn": 0}],
			["2:57", "He's bounced on the display model. Once. He's written the bounce down.", {"pose": "hold"}],
			["2:59", "He's yawned. He's checked nobody saw. In a mattress store, that's a cry for help.", {"pose": "bored"}]],
		"says": [["He can't SLEEP", "You're surrounded by beds. And you CAN'T, can you?", "Not since 2011. I know too much about springs."],
			["The pillows are ALIVE", "You said sorry to it. I HEARD you. How long have they been awake?", "It's a forty dollar pillow. You'd say sorry too."],
			["398's a SIGNAL", "One dollar off. Who's been waiting for 398?", "You have. You said 399 was a lot. In April."]],
		"after": [["The Mattress King", "My father sold one mattress a week, and slept like a stone. I sell two."], ["Norb", "All those beds, and nowhere to lie down. That's Shakespeare. Probably."]]},
	{"id": "gary", "place": "mall", "who": "Gary", "chair": [50.4, 33.4, 60], "title": "Copy That", "at": "4:15",
		"from": "Pudding Plaza. 4:15 PM. One guard. No shops. So what's he guarding?",
		"log": [["4:16", "He's checked a door. It's bricked up. He's checked it's STILL bricked up.", {"go": [1.5, -1.0], "pose": "point"}],
			["4:19", "He's said \"copy that\" into his radio. I can see the battery. It's on his belt.", {"pose": "arms", "talk": 1.5}],
			["4:23", "He's told the fountain to keep it down.", {"go": [-1.5, -1.0], "pose": "point", "turn": 270, "talk": 1.5}],
			["4:26", "He's found a penny. He's written a report. It's two pages.", {"go": [0, 0], "pose": "hold"}],
			["4:30", "He's saluted the escalator.", {"pose": "cheer", "turn": 270}]],
		"says": [["He's guarding NOTHING", "There's nothing here, Gary. You're guarding nothing. What's nothing ever done?", "Not a thing. Not on my shift."],
			["He's a GHOST", "You died here. In 1998. By the pretzels. Nobody's had the heart to TELL you.", "I've got the dentist at five. Would they give me that?"],
			["The escalator OUTRANKS him", "You saluted it. How high UP does this go?", "Nowhere. Thirty years. It's never once complained."]],
		"after": [["Gary", "That penny was by the pretzels. It's where my wife dropped her change, in '94. I helped her look."], ["Norb", "I've read the report. It's two pages. It's mostly about her coat."]]},
	{"id": "peg", "place": "lake", "who": "Ranger Peg", "chair": [33.4, 26.4, 230], "title": "Still There", "at": "10:05",
		"from": "Lake Disappointment. 10:05 AM. I've got the sun in my eyes and a duck on my foot. I'm not moving.",
		"log": [["10:06", "She's looked at the lake. She's sighed. She's checked a box.", {"pose": "hold"}],
			["10:09", "She's picked up one leaf. There are eleven thousand leaves. What did that one DO?", {"go": [1.0, 0.5], "pose": "point"}],
			["10:14", "She's explained the rules to a duck. He's heard them before.", {"pose": "hips", "talk": 2.5}],
			["10:18", "She's skipped a stone. Five skips.", {"pose": "point", "turn": 180}],
			["10:21", "She looked around. She didn't see me. She did a little bow.", {"pose": "cheer", "turn": 40}]],
		"says": [["Somebody's GRADING the lake", "There's a box. You checked it. What does a lake have to get?", "It says \"still there\". I check it every morning. Somebody in Columbus worries."],
			["The leaf was a SPY", "One leaf. Out of thousands. Who was it WORKING for?", "It was on my sandwich."],
			["The duck's in CHARGE", "That wasn't a talking to. That was a HANDOVER. He's the ranger, isn't he?", "He does weekends."]],
		"after": [["Ranger Peg", "My best's nine. October third, 2009. Nobody saw it."], ["Norb", "I believe her. It's going in the files. Nine skips. One witness. Late."]]},
	{"id": "skip", "place": "fair", "who": "Skip", "chair": [61.6, 18.6, 130], "title": "The Other Lever", "at": "7:20",
		"from": "The big wheel. 7:20 PM. One man. One lever. Unlimited power.",
		"log": [["7:21", "He's pulled the lever. The wheel went around. He didn't even watch.", {"pose": "point", "sound": "tick"}],
			["7:24", "He's stopped it. There's a man at the top. He's been up there since lunch.", {"pose": "hold", "sound": "tick"}],
			["7:26", "He's yawned. Sixteen people yawned. All the way around.", {"pose": "bored"}],
			["7:29", "There's a second lever. He's never touched it. He's DUSTED it.", {"pose": "arms", "turn": 60}],
			["7:33", "He's let a kid off. He's let the same kid on. He's let the same kid off. The kid looks older.", {"pose": "point", "turn": 20}]],
		"says": [["The other lever's REVERSE", "It goes backward. That's where all the extra children come from!", "It's where I hang my jacket."],
			["The man up top's a HOSTAGE", "What do you WANT, Skip? What are your demands?", "He bought nine tickets. He's got a sandwich. He waves if he needs anything."],
			["It's a TIME machine", "It goes around, and the kid gets older. That's a CLOCK, Skip. You're running a clock.", "It's three minutes. You get three minutes older on the bench, too."]],
		"after": [["Skip", "If they've come by themselves, I give them an extra go. Whatever. Don't write that down."], ["Norb", "I've written it down. I've UNDERLINED it."]]},
	{"id": "guru", "place": "hill", "who": "The Guru", "chair": [6.4, 19.4, 225], "title": "Four In, Four Out", "at": "12:00",
		"from": "WPUD Hill. Noon. They say he hasn't moved since 2009. Well. We'll see.",
		"log": [["12:01", "He's breathing. Four in. Four out. That's eight. I've done the math.", {"pose": "sit"}],
			["12:06", "There's a moth on his nose. He didn't flinch. The MOTH flinched.", {"pose": "sit"}],
			["12:11", "He's opened one eye. He's looked at his wrist. There's no WATCH on it.", {"pose": "type"}],
			["12:14", "He's got a sandwich. It came out of a briefcase.", {"pose": "type", "sound": "tick"}],
			["12:15", "He's cut it in half. He's filed the other half. Under \"T\".", {"pose": "type"}]],
		"says": [["He's an ACCOUNTANT", "Four in. Four out. That isn't breathing. That's BALANCING.", "And it came out even. It always comes out even. That's the peace of it."],
			["He's a STATUE", "You don't move. You don't blink. You're a statue. You're a very good one.", "Thank you. My back went in 2011."],
			["T stands for TRUTH", "You filed it under T. T for truth.", "Tuna."]],
		"after": [["The Guru", "Nineteen years I ate at my desk. I couldn't have told you what was in it."], ["Norb", "He gave me the other half. We didn't say anything. It took FORTY MINUTES."]]},
	# this one's not his chair
	{"id": "norb", "place": "pudding", "who": "Norb", "chair": [18.4, 32.6, 235], "title": "The Thirteenth Chair", "at": "6:40",
		"from": "This isn't my chair. It's got a cushion. And there's a notebook. Somebody's been writing down everything... I do.",
		"log": [["6:40", "Light's still on under the door. He's been up all night with his string.", {}],
			["8:15", "He's eaten the toast. He's left the crust in the shape of Ohio. I'm not supposed to notice.", {}],
			["2:00", "He waved at the mailman. That's new.", {}],
			["9:30", "He's laughing at something down there. I've turned the TV off, to hear it.", {}],
			["11:48", "Front door. That's him. That's everybody in. I can go up now.", {}]],
		"says": [["It's the BUREAU", "Times. Dates. Beautiful handwriting. This is the work of a professional.", "It's the back of my recipe book, hon. You're after the dumplings."],
			["It's a CLONE of me", "Only one man knows me this well. ME. I've been followed by myself.", "He'd never write this neatly, hon."],
			["I've got a FAN", "I've got a fan. A quiet one. With access to toast.", "You do, hon. Thirty four years."]],
		"after": [["Mom", "You write down what folks do so you'll know what they're up to. I write it down so I know you got home."], ["Norb", "...No further questions."]]},
]
## What he writes when he missed it.
const BLINKED := ["I blinked.", "I blinked. What did I miss?", "Something happened. I was blinking.", "Betrayed. By my own eyelids.", "I blinked. It sounded important."]
const DRY := ["They're so dry.", "I can hear them cracking.", "I can't feel my eyes. I can feel EVERYTHING ELSE."]
const PERFECT := ["Not one blink. I've got every second of it. My eyes have their own pulse.", "All of it. In writing. The pencil's half the size it was.",
	"I didn't miss a thing. I've got a cramp in my looking.", "Every minute, in ink. My eyelids have asked for a day off.", "That's a full page, front and back. I could teach a class."]
const ALL_SHUT := ["I missed all of it. But I've got a feeling.", "I've got five times, and next to every one it says \"BLINKED\". There's a pattern THERE, too."]
const NOT_YET := "It's a lawn chair. It's facing somebody. I've got a feeling I'm going to need it."
const GONE := "There's nobody there. I'll write that down. \"Nobody.\" That's the most suspicious one yet."
const BUSY := "No time to sit. I never thought I'd SAY that."


static func find(id: String) -> Dictionary:
	for q: Dictionary in LIST:
		if q.id == id: return q
	return {}


## The same one, with the times in it moved to what the clock in the corner says. He writes down the EXACT time, so it had better be.
static func by_the_clock(o: Dictionary, h: float) -> Dictionary:
	if o.id == "norb" or o.place not in ["pudding", "farm", "east"]: return o # it's never any time at all in the others
	var hm: PackedStringArray = str(o.at).split(":")
	var by := roundi(h * 60.0) - (int(hm[0]) * 60 + int(hm[1]))
	return str_to_var(_moved(var_to_str(o), by))


static func _moved(t: String, by: int) -> String:
	var re := RegEx.create_from_string("\\b(\\d{1,2}):(\\d\\d)\\b( [AP]M)?")
	var to := ""
	var from := 0
	for m in re.search_all(t):
		var at := posmod(int(m.get_string(1)) * 60 + int(m.get_string(2)) + by, 24 * 60)
		to += t.substr(from, m.get_start() - from) + "%d:%02d" % [(at / 60 + 11) % 12 + 1, at % 60]
		if m.get_string(3) != "": to += " AM" if at < 12 * 60 else " PM"
		from = m.get_end()
	return to + t.substr(from)


## How long he sat there, in seconds of walking about.
static func _took(o: Dictionary) -> float:
	var a: PackedStringArray = str(o.at).split(":")
	var b: PackedStringArray = str(o.log[-1][0]).split(":")
	return posmod(int(b[0]) * 60 + int(b[1]) - int(a[0]) * 60 - int(a[1]), 12 * 60) / 60.0 * Hours.DAY


## His own twelve. The thirteenth isn't his.
static func done() -> int:
	return LIST.filter(func(q: Dictionary) -> bool: return q.id != "norb" and G.looked.has("so_" + q.id)).size()


static func there(id: String) -> bool:
	return id != "norb" or done() >= LIST.size() - 1


## Puts his chairs out. They're light: nothing's ever blocked by one. Not till he's got The Files: before that he couldn't sit in one,
## and a lawn chair in the middle of the diner only looked like a mistake.
static func furnish(p: Place) -> void:
	if not G.did("files"): return
	for q: Dictionary in LIST:
		var id: String = "so_" + q.id
		if q.place != p.key or p.things.has(id) or not there(q.id):
			continue
		p.put("lawnchair", q.chair[0], q.chair[1], q.chair[2], {}, {"id": id, "name": "Lawn chair", "free": true, "reach": 1.3})


static func verb(id: String) -> String:
	var q := find(id.substr(3))
	if not G.did("files") or not Game.me.story.cases_open(): return "Lawn chair"
	if id == "so_norb": return "Sit in somebody else's chair"
	var who: String = q.who
	if who.begins_with("The "): who = "the " + who.substr(4)
	return "Stake out " + who + (" again" if G.looked.has(id) else "")


static func sit(s: Story, id: String) -> void:
	var g := s.g
	var q := find(id.substr(3))
	if not G.did("files"):
		g.bark(NOT_YET)
		return
	if not s.cases_open():
		g.bark(BUSY)
		return
	var p: Person = g.norb if q.id == "norb" else g.place.folk.get(q.who)
	if p == null:
		g.bark(GONE)
		return
	q = by_the_clock(q, g.hour)
	var here := g.place
	var was := {"at": p.position, "turn": p.rotation.y, "pose": p.pose}
	var up := g.norb.position
	g.lock()
	g.norb.position = Vector3(q.chair[0], 0, q.chair[1])
	g.norb.turn(deg_to_rad(q.chair[2]), true)
	g.norb.pose = "sit"
	await s.say("Norb", q.from)
	g.hush()
	var lens := Node3D.new() # what the camera follows: a little to one side of them, so there's room for the notebook
	here.add_child(lens)
	var m := Stakeout.new({"q": q, "p": p, "lens": lens, "place": here})
	g.stage.watch = lens
	g.stage.want_zoom = 5.2
	var saw := await g.play(m)
	g.cam_back()
	if q.id != "norb" and not g.robot and Hours.going(g): Hours.pass_(g, _took(q))
	lens.queue_free()
	if is_instance_valid(p) and p != g.norb:
		p.speed = 0.0
		p.position = was.at
		p.turn(was.turn, true)
		p.pose = "stand" if was.pose == "asleep" else was.pose
	if saw >= 1.0:
		G.looked["so_perfect"] = int(G.looked.get("so_perfect", 0)) + 1
		await s.say("Norb", Fresh.of(PERFECT))
	elif saw <= 0.0:
		await s.say("Norb", Fresh.of(ALL_SHUT))
	var i := await g.ask(q.says.map(func(l: Array) -> String: return l[0]))
	g.norb.pose = "stand"
	if q.id != "norb":
		g.face(p, g.norb)
	g.norb.position = here.nearest_free(up)
	g.face(g.norb, p)
	Sound.play("slam")
	g.stage.shake = 0.3
	await s.say("Norb", q.says[i][1])
	if q.id == "norb" and here.folk.has("Mom"): # she's in the next room
		g.cam(here.folk["Mom"], 8.0)
	await s.say("Mom" if q.id == "norb" else q.who, q.says[i][2])
	for l: Array in q.after:
		await s.say(l[0], l[1])
	g.hush()
	g.cam_back()
	g.loose()
	if G.looked.has(id):
		return
	G.looked[id] = 1
	G.cred += 2
	Traits.learn("detect", 4.0)
	Sound.play("win")
	if q.id == "norb":
		g.ui.toast("Stakeout over: " + q.title, "Somebody was watching the whole time. She does it for free.", UI.AMBER)
		await s._new_hat("stakefedora")
	else:
		g.ui.toast("Stakeout over: " + q.title, "%d of %d" % [done(), LIST.size() - 1], UI.AMBER)
		if done() == LIST.size() - 1:
			g.ui.toast("There's another chair", "In my own kitchen. I never put one there.", Color("ff8a7a"))
	furnish(here)
	G.save()


# ================================================================ watching
const EYES := 8.5 # seconds before they shut by themselves
const WARN := 1.0 # how long before something happens you can tell
var q := {}
var p: Person
var lens: Node3D
var home := Vector3.ZERO
var n := 0 # what's happening next
var clock := 2.6 # until it does
var eyes := 1.0
var shut := 0.0 # how much longer they're shut
var lid := 0.0
var noted: Array = [] # [time, words, saw it]
var path := PackedVector3Array()
var pose := ""
var turn_to := -999.0
var line := "" # what he's muttering
var line_t := 0.0
var saw := 0


func begin() -> void:
	q = o.q
	p = o.p
	lens = o.lens
	home = p.position
	aim(1.0)


func aim(k: float) -> void:
	if not is_instance_valid(p) or not is_instance_valid(lens): return
	var side := Game.me.stage.cam.global_basis.x
	lens.position = lens.position.lerp(p.position + Vector3(0, -0.08 if p.pose != "sit" and p.pose != "type" else -0.25, 0) + side * 5.2 * 0.27, k)


func auto() -> void:
	noted = q.log.map(func(l: Array) -> Array: return [l[0], l[1], true])
	end(1.0)


func _input(e: InputEvent) -> void:
	if ended or t < 0.3:
		return
	if Mini.pressed(e):
		if shut <= 0.0:
			shut = 0.42
			Sound.play("tick", -8.0)
		get_viewport().set_input_as_handled()
	elif e.is_action_pressed("g_back"):
		get_viewport().set_input_as_handled()
		_leave_it()


## Enough: what he's seen so far will have to do.
func _leave_it() -> void:
	end(0.5 if saw > 0 else 0.0)


func step(dt: float) -> void:
	aim(1.0 - exp(-dt * 5.0))
	if ended: return
	line_t = maxf(0.0, line_t - dt)
	_go(dt)
	if shut > 0.0:
		shut -= dt
		eyes = minf(1.0, eyes + dt * 4.0)
		if shut <= 0.0: eyes = 1.0
	elif n < q.log.size():
		eyes -= dt / EYES
		if eyes <= 0.0: # they've had enough
			shut = 1.7
			mutter(Fresh.of(DRY))
	lid = move_toward(lid, 1.0 if shut > 0.0 else 0.0, dt * 11.0)
	clock -= dt
	if clock > 0.0: return
	if n >= q.log.size():
		end(float(saw) / q.log.size())
		return
	var l: Array = q.log[n]
	n += 1
	var good := shut <= 0.12
	_act(l[2])
	if good:
		saw += 1
		noted.append([l[0], l[1], true])
		Sound.play("clue", -12.0)
	else:
		var b: String = BLINKED[(n + saw) % BLINKED.size()]
		noted.append([l[0], b, false])
		Sound.play("bonk", -12.0)
	line_t = 0.0
	clock = maxf(3.4, 1.6 + noted[-1][1].length() * 0.055) + randf_range(0.0, 0.9)
	if n >= q.log.size(): clock += 0.6


func mutter(s: String) -> void:
	line = s
	line_t = 2.2


func _act(a: Dictionary) -> void:
	if not is_instance_valid(p) or q.id == "norb": return
	pose = a.get("pose", p.pose)
	turn_to = a.get("turn", -999.0)
	path = PackedVector3Array()
	if a.has("go"):
		path = (o.place as Place).path(p.position, home + Vector3(a.go[0], 0, a.go[1]))
		if p.pose not in ["sit", "type"]: p.pose = "stand"
	if a.has("talk"): p.talking = a.talk
	if a.has("sound"): Sound.play(a.sound, -10.0)


func _go(dt: float) -> void:
	if not is_instance_valid(p): return
	if not path.is_empty():
		var d := (path[0] - p.position) * Vector3(1, 0, 1)
		if d.length() < 0.08:
			path.remove_at(0)
			return
		p.position += d.limit_length(minf(d.length(), 1.5 * dt))
		p.speed = 1.5
		p.turn(atan2(d.x, d.z))
		return
	if p == Game.me.norb: return
	p.speed = 0.0
	if pose != "":
		p.pose = pose
		pose = ""
	if turn_to > -900.0:
		p.turn(deg_to_rad(turn_to))
		turn_to = -999.0


func _draw() -> void:
	var black := Color("0a0b0c")
	var r := minf(size.y * 0.36, size.x * 0.2)
	var c := Vector2(size.x * 0.33, size.y * 0.46)
	var apart := r * 0.62
	# two round holes in the dark, cut in strips
	var strip := 4.0
	var x := 0.0
	while x < size.x:
		var h := 0.0
		for s: float in [-1.0, 1.0]:
			var d := absf(x + strip / 2 - (c.x + s * apart))
			if d < r: h = maxf(h, sqrt(r * r - d * d))
		h = floorf(h / strip) * strip
		if h <= 0.0:
			draw_rect(Rect2(x, 0, strip, size.y), black)
		else:
			var open := h - r * 1.02 * lid
			if open <= 0.0:
				draw_rect(Rect2(x, 0, strip, size.y), black)
			else:
				draw_rect(Rect2(x, 0, strip, c.y - open), black)
				draw_rect(Rect2(x, c.y + open, strip, size.y - c.y - open), black)
		x += strip
	for s: float in [-1.0, 1.0]:
		var a := 0.9 if s > 0 else PI + 0.9
		draw_arc(c + Vector2(s * apart, 0), r + 3, a - 0.9 - 2.24, a - 0.9 + 2.24, 48, UI.LINE, 4.0)
	if eyes < 0.4 and shut <= 0.0: # they're going
		for i in 7:
			var a := i * 0.9 + 0.3
			var from := c + Vector2(cos(a) * (r + apart) * 0.98, sin(a) * r * 0.98)
			draw_line(from, from.lerp(c, 0.3 * (0.4 - eyes) / 0.4 * (0.7 + 0.3 * sin(a * 7.0))), Color(1, 0.35, 0.3, 0.5), 2.0)
	var next: bool = n < q.log.size() and clock < WARN
	if next:
		middle(c + Vector2(0, -r * 0.7), "...", 44, UI.AMBER, Kit.bold)
	# the eyes
	var w := r * 2.2
	var at := Vector2(c.x - w / 2, c.y + r + 34)
	text(at + Vector2(0, -6), "EYES", 20, UI.DIM, Kit.bold)
	bar(at + Vector2(62, -22), w - 62, eyes, Color("ff6a5a") if eyes < 0.3 else UI.GREEN)
	middle(Vector2(c.x, at.y + 26), "%s: blink. Not while something's happening. %s: that'll do" % [Controls.key("use"), Controls.key("back")], 20, UI.DIM)
	if line_t > 0.0:
		middle(Vector2(c.x, at.y + 54), line, 22, UI.TEXT)
	# the notebook
	var b := Rect2(size.x * 0.665, size.y * 0.09, size.x * 0.31, size.y * 0.82)
	draw_rect(b.grow(5), Color(0, 0, 0, 0.5))
	draw_rect(b, Color("e9e2c6"))
	var ink := Color("2a2c3a")
	var row := Kit.hand.get_height(20)
	var top := b.position.y + 62
	for i in int((b.size.y - 70) / row) + 1:
		draw_line(Vector2(b.position.x + 8, top + i * row), Vector2(b.end.x - 8, top + i * row), Color(0.4, 0.55, 0.8, 0.28), 1.0)
	draw_line(b.position + Vector2(64, 0), Vector2(b.position.x + 64, b.end.y), Color(0.85, 0.35, 0.35, 0.45), 2.0)
	for i in 9: draw_circle(Vector2(b.position.x + b.size.x * (i + 0.5) / 9.0, b.position.y + 3), 5, Color("121416"))
	draw_string(Kit.hand, b.position + Vector2(74, 40), (q.title as String).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, b.size.x - 84, 25, ink)
	var y := top + row - 6
	for l: Array in noted:
		var col := ink if l[2] else Color("a8443a")
		draw_string(Kit.hand, Vector2(b.position.x + 8, y), l[0], HORIZONTAL_ALIGNMENT_LEFT, 56, 20, col)
		draw_multiline_string(Kit.hand, Vector2(b.position.x + 74, y), l[1], HORIZONTAL_ALIGNMENT_LEFT, b.size.x - 84, 20, 5, col)
		y += maxf(row, Kit.hand.get_multiline_string_size(l[1], HORIZONTAL_ALIGNMENT_LEFT, b.size.x - 84, 20).y)

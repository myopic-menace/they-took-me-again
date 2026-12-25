class_name Forum
## DoYourOwn 2.0. The board's had an update, and everybody on it is a Lurker again. That includes the man who runs it.
## Nods come from posting, from sorting the queue, from closing cases, and from winning arguments. Ranks come from nods, and with them
## come powers, which turn out to work on people. None of them makes anything easier: they're toys, for the town, and they wear off.

## [name, nods, who has to be out-argued first, the power it brings]
const RANKS := [
	["Lurker", 0, "", ""],
	["Registered Lurker", 8, "", "sign"],
	["Poster", 22, "", "bump"],
	["Frequent Poster", 40, "FirstGuy", "mute"],
	["Thread Starter", 65, "", "pin"],
	["Trusted Source (Disputed)", 95, "SourceGuy", "dark"],
	["Deputy Moderator", 130, "", "move"],
	["Moderator", 170, "GasMan_Dale", "ban"],
	["Senior Moderator", 215, "", "lock"],
	["Supreme Moderator", 265, "Admin", "announce"],
]
## [name, what it says it does, does it need somebody to do it to]
const POWERS := {
	"sign": ["SIGNATURE", "A line of his own under everything he writes. Pick it on this page.", false],
	"bump": ["BUMP", "Whoever it is says it again.", true],
	"mute": ["MUTE", "Their mouth goes. Nothing comes out.", true],
	"pin": ["PIN", "They stay where they are. They're IMPORTANT now.", true],
	"dark": ["DARK MODE", "Easier on the eyes. All of them. Everywhere.", false],
	"move": ["MOVE TO OFF TOPIC", "They belong somewhere else. So they go there.", true],
	"ban": ["BAN (ONE MINUTE)", "From here. They live here. That's what makes it work.", true],
	"lock": ["LOCK THREAD", "This conversation's over. It says so.", true],
	"announce": ["ANNOUNCEMENT", "Everybody in sight says thank you. By name.", false],
}
const SIGNS := ["\"The truth is out there. I'm in here.\"", "\"Sent from my mother's phone line.\"", "\"6'0 (with hat)\"", "\"I would rather be right than have a sandwich. (I have a sandwich.)\"", "\"DALE: I can see you typing.\""]

## The people on the board who stand between him and the next one up. Shaped like Debate.PEOPLE.
const RIVALS := {
	"FirstGuy": {"patience": 15, "of": [2, 1, 3, 2], "way": "hurry", "note": "Types fast. Less time to answer",
		"ask": ["first to ask: why", "wait is this the hat guy", "are we fighting? first"], "story": ["one time i was second. i dont talk about it"], "shrug": ["first to not care", "k", "lol"], "dig": ["ur post count is 4000 and ur nods are like 12", "first to notice: the cape"],
		"topic": {"it": "WHAT YOU GET FOR BEING FIRST", "says": "first", "well": ["Well, ACTUALLY, you were first to say \"first\". The first THING was my post.", "Well, ACTUALLY, zeroth."], "note": ["The first man to do anything was usually EATEN.", "Your oldest post is from 1999. It says \"second\". I've got a SCREENSHOT."],
			"won": "ok. ok. second. thats what u wanted? second. it feels kind of nice actually", "lost": "first to win"}},
	"SourceGuy": {"patience": 20, "of": [5, 1, 1, 1], "way": "diary", "note": "Checks every footnote",
		"ask": ["Source?", "And the source for that source?", "Is that peer reviewed, or just reviewed?", "Page number?", "Which edition?"], "story": ["I once traced a rumor back to a parrot. The parrot was citing somebody."], "shrug": ["Unverified.", "Citation needed."], "dig": ["You've cited yourself eleven times. Twice you disagreed."],
		"topic": {"it": "WHAT COUNTS AS A SOURCE", "says": "Source?", "well": ["Well, ACTUALLY, everything starts with a guy who SAW it. I'm the guy.", "Well, ACTUALLY, \"Source?\" isn't an argument. What's the source for \"Source?\"?"], "note": ["Plunkett, N. \"Trust Me.\" Basement Press, 2009.", "It's on a napkin. It's a DATED napkin."],
			"won": "I've checked. You're right. I'd like to cite you. Is it one T or two in \"Plunkett\"?", "lost": "Source: this entire thread."}},
	"GasMan_Dale": {"patience": 19, "of": [1, 2, 4, 2], "way": "gas", "note": "It's gas. His shrugs give him patience back",
		"ask": ["Did it smell, Norbert?", "Have you had your vents looked at?"], "story": ["I've seen gas in the shape of a man. He tipped his hat. It was gas.", "I went out there with a jar. It's in my garage. It's labeled."], "shrug": ["Gas.", "Swamp gas.", "Different gas. Still gas.", "That'll be the gas."], "dig": ["You're parked in front of a vent, Norbert. You always have been.", "I've read your posts from 2006. That was gas too."],
		"topic": {"it": "WHETHER IT WAS GAS", "says": "It was gas.", "well": ["Well, ACTUALLY, gas doesn't stop at a STOP SIGN.", "Well, ACTUALLY, gas doesn't WAVE, Dale."], "note": ["Gas expands to fill its container. The container's the SKY. Explain the EDGES.", "It had a door. I've written \"DOOR\" on the photo, with an arrow."],
			"won": "...It might have been something else. In some gas.", "lost": "And that feeling you've got right now, Norbert? Gas."}},
	"Admin": {"patience": 24, "of": [3, 3, 2, 2], "way": "feeds", "note": "Nobody's ever seen them post. They know a lot about him",
		"ask": ["Are you warm enough down there?", "Have you been at that screen since lunch?", "Is this one of the ones that matters?"], "story": ["I SET THIS BOARD UP IN 1999. SOMEBODY NEEDED SOMEWHERE TO GO.", "The first post ever was \"hello is anybody there\". I nearly answered it."],
		"shrug": ["That's nice.", "IF YOU SAY SO"], "dig": ["You reported yourself in 2008. Twice.", "I've read all of them. ALL of them, hon. I mean USER."],
		"topic": {"it": "WHO OUGHT TO RUN THE PLACE", "says": "YOU WANTED TO SEE ME", "well": ["Well, ACTUALLY, I've run this board for years. You've only OWNED it.", "Well, ACTUALLY, a king's nothing without a FORUM."], "note": ["4,017 nights. I've locked up after every ONE of them.", "I banned Dale, and I let him back in. That's called MERCY."],
			"won": "ALL RIGHT. IT'S YOURS. YOU'VE EARNED IT", "lost": "NOT TONIGHT. GET SOME SLEEP. TRY ME AGAIN TOMORROW"}},
}

const MEDALS := {"fo_five": ["Trusted Source", "It says so under my NAME. It also says disputed.", "Get halfway up the forum."], "fo_top": ["Supreme Moderator", "I've got every power there is. I mostly use MUTE.", "Get to the top of the forum."],
	"fo_nights": ["Nights", "Spam. Birthdays. Bad WIRING. Not one mistake.", "Get through every kind of night in the forum's queue without a mistake."], "fo_hundred": ["A Hundred People", "I know all their names. I know all their POSTS.", "Get a hundred people on the forum, once it's his."]}


static func medal(id: String) -> bool:
	if id == "fo_hundred": return members() >= 100
	if id == "fo_nights": return box().get("nights", []).size() >= NIGHTS.size() - 1
	return rank() >= (5 if id == "fo_five" else RANKS.size() - 1)


## What's said when he goes up, by rank.
const PROMOS := [[],
	[["SYSTEM", "Welcome, REGISTERED LURKER! You may now have a signature."], ["TruthHound_88", "I've got one. It's on eleven letters to the Governor."], ["SYSTEM", "You may have ONE signature."]],
	[["SYSTEM", "Welcome, POSTER!"], ["TruthHound_88", "Like on a WALL?"], ["BelieverInSurface", "I HAVE ONE OF YOU ON MY WALL"], ["TruthHound_88", "...Which one?"]],
	[["FirstGuy", "grats"], ["TruthHound_88", "You were SECOND. SYSTEM said it first."], ["FirstGuy", "wow. ok. so its like that now"]],
	[["SYSTEM", "Welcome, THREAD STARTER!"], ["MOM_55", "IS THAT LIKE SEWING"], ["TruthHound_88", "It's like sewing with IDEAS, Mom."], ["MOM_55", "I'LL TELL CAROL"]],
	[["SYSTEM", "Welcome, TRUSTED SOURCE!"], ["SYSTEM", "(Disputed.)"], ["TruthHound_88", "By WHO?"], ["SourceGuy", "Hi."]],
	[["SYSTEM", "Welcome, DEPUTY MODERATOR! You may now move things to where they belong."], ["TruthHound_88", "Things? Or PEOPLE?"], ["SYSTEM", "It has never come up."]],
	[["GasMan_Dale", "Congratulations, Norbert."], ["TruthHound_88", "...That's it? No GAS?"], ["GasMan_Dale", "I'm being nice. I can feel it building."]],
	[["SYSTEM", "Welcome, SENIOR MODERATOR! You get a discount at participating pharmacies."], ["TruthHound_88", "I'm THIRTY FOUR."], ["SYSTEM", "Lift with the knees."]],
	[["Admin", "WELL, YOU'VE DONE IT. IT'S ALL YOURS"], ["TruthHound_88", "Who ARE you? Who's been PAYING for this?"], ["Admin", "IT'S FOUR DOLLARS A MONTH. IT COMES OUT WITH THE PHONE"], ["TruthHound_88", "Since 1999? For NINE people? WHY?"],
		["Admin", "YOU WERE UP SO LATE, TALKING TO NOBODY. I THOUGHT IF THERE WAS A PLACE, SOMEBODY MIGHT COME"], ["TruthHound_88", "..."], ["TruthHound_88", "Mom?"], ["Admin", "HOW DO YOU TURN OFF THE BIG LETTERS ON THIS ONE"], ["TruthHound_88", "Leave them on. ...I like them."]],
]

const NEWS := {"forum": {"when": ["trust", 7], "say": ["The forum's been updated", "It's on his computer. Everybody's back to Lurker. Even him."]},
	"debate": {"box": "forum", "when": ["paid", 3], "in": "pudding", "say": ["He's feeling argumentative", "Say hello to anybody in town, and there's a debate in it."]}}
## Once it's all his, there's the matter of getting anybody to come. [how many are on the board, what's said about it]
const MILES := [
	[12, [["GusT", "told my cousins. theyre on"], ["GusT", "all four"], ["TruthHound_88", "That only makes THREE new people."], ["GusT", "two of em share a mailbox"]]],
	[20, [["SYSTEM", "20 members. DoYourOwn is now a SMALL COMMUNITY."], ["TruthHound_88", "What were we BEFORE?"], ["SYSTEM", "A folder."]]],
	[32, [["BrimDoctor", "I've brought the hat people."], ["TruthHound_88", "How MANY hat people?"], ["BrimDoctor", "All of them."]]],
	[45, [["MOM_55", "CAROL'S BOOK CLUB HAS JOINED"], ["TruthHound_88", "Do they believe in ALIENS?"], ["MOM_55", "THEY DIDN'T FINISH THE BOOK"]]],
	[60, [["Brad_Debunks", "bro how are you bigger than my channel's group chat"], ["TruthHound_88", "We've got RULES, Brad."], ["Brad_Debunks", "...can i see them"]]],
	[80, [["SourceGuy", "I've done the numbers. Four in five of our members are real."], ["TruthHound_88", "Who's the FIFTH?"], ["BelieverInSurface", "I WOULD NOT WORRY ABOUT IT"]]],
	[100, [["SYSTEM", "100 members!"], ["User41207", "I remember when it was just \"hello is anybody there\"."], ["TruthHound_88", "..."], ["TruthHound_88", "There IS."]]],
]

const EVERY := 240.0 # how many seconds of playing before the board wakes up again


# ================================================================ how it gets into the game

## The one at the top of the board.
static func thread() -> Dictionary:
	return {"title": "DoYourOwn 2.0 IS HERE. Your rank: %s" % RANKS[rank()][0], "from": "SYSTEM, pinned", "act": "play:forum", "do": "YOUR RANK, POSTING, THE QUEUE",
		"text": "Thank you for updating! Everybody's rank has been set back to LURKER.\n\nThis includes moderators. This includes you, TruthHound_88.\n\n> TruthHound_88: I MADE this board.\n\n> SYSTEM: Hello, Lurker!\n\n> TruthHound_88: I'll climb it again. I'll climb it FASTER. I know where the ladder IS."}


static func chat(s: Story, who: String) -> Array:
	if G.hero != "Norb" or not on() or not s.g.at_large() or menu(who).is_empty() or who.begins_with("Guard"): return []
	return [["Moderate %s..." % who, Forum.pick.bind(s, who)]]


static func pick(s: Story, who: String) -> void:
	var g := s.g
	var l := menu(who)
	g.lock()
	if g.robot: s.right = l.size()
	var i := await g.ask(l.map(func(q: Array) -> String: return q[0]) + ["Leave them as they are"])
	s.right = -1
	g.hush()
	g.loose()
	if i < l.size(): await use_on(s, who, l[i][1])


static var _dark := 0.0

## The two that are for everybody at once. They wait until he's outdoors, and the dark one wears off.
static func tick(g: Game, dt: float) -> void:
	if not on() or not g.at_large() and not G.extra.has("forum"): return
	var b := box()
	if b.has("was"): # it's dark, and it's his doing
		if _dark <= 0.0: _dark = 45.0
		_dark -= dt
		if _dark <= 0.0 or not g.place.sky:
			_dark = 0.0
			if absf(G.hour - 23.0) < 0.01: g.set_hour(float(b["was"]))
			b.erase("was")
			g.bark("And... back to light mode. Ow. OW.")
		return
	if b.get("armed", "") == "" or not g.place.sky or not g.at_large(): return
	var p: String = b["armed"]
	b.erase("armed")
	if p == "dark":
		if G.hour > 20.0 or G.hour < 6.0:
			g.bark("Dark mode. ...It's already dark. It WORKS.")
			return
		b["was"] = G.hour
		_dark = 45.0
		g.set_hour(23.0)
		Sound.play("beep")
		g.bark("Dark mode. It's not just the FORUM. It's not just the FORUM!")
		return
	var near: Array = g.place.folk.keys().filter(func(who: String) -> bool:
		return g.place.folk[who].position.distance_to(g.norb.position) < 14.0 and g.place.folk[who].pose != "asleep")
	if near.is_empty(): # there's nobody here to thank him
		b["armed"] = p
		return
	Sound.play("ding")
	g.bark("ATTENTION. This is an ANNOUNCEMENT.")
	for i in mini(6, near.size()):
		var q: Person = g.place.folk[near[i]]
		var words: String = "THANK YOU, TRUTHHOUND_88." if Cast.look(near[i]).has("alien") else "Thank you, TruthHound_88."
		g.get_tree().create_timer(1.9 + i * 0.35, false).timeout.connect(func() -> void:
			if is_instance_valid(q) and q.is_inside_tree(): g.ui.bark(q, words))


# ================================================================ keeping count

static func box() -> Dictionary:
	return Extras.box("forum")


static func nods() -> int:
	return int(box().get("nods", 0))


static func rank() -> int:
	return clampi(int(box().get("rank", 0)), 0, RANKS.size() - 1)


## Everything he's allowed to put under his posts.
static func signs() -> Array:
	return SIGNS + Letters.signs()


static func members() -> int:
	return int(box().get("members", 9))


## A good night brings a few more people in, once he's at the top. Gives back what's said about it, if anything is.
static func grow(n: int) -> Array:
	if rank() < RANKS.size() - 1: return []
	var was := members()
	box()["members"] = was + maxi(1, roundi(n * awake()))
	for m: Array in MILES:
		if was < int(m[0]) and members() >= int(m[0]): return m[1]
	return []


## Which kind of night the next shift is. It's settled ahead, so shutting the page doesn't change it.
static func tonight() -> String:
	var b := box()
	if rank() < 2: return ""
	if not b.has("tonight"):
		var done: Array = b.get("nights", [])
		var l := NIGHTS.keys().filter(func(k: String) -> bool: return k != "" and k != b.get("was_night", ""))
		l.shuffle()
		l.sort_custom(func(x: String, y: String) -> bool: return x not in done and y in done)
		b["tonight"] = l[0] if randf() < 0.7 else ""
	return b["tonight"] if NIGHTS.has(b["tonight"]) else ""


static func on() -> bool: # the update came after they'd taken him the first time
	return G.chapter >= 2 and G.special == "" and Pace.open("forum")


static func has(power: String) -> bool:
	for i in rank() + 1:
		if RANKS[i][3] == power: return true
	return false


## Cases he's closed since he last looked get read about, and nodded at.
static func catch_up() -> int:
	var b := box()
	var n := Cases.closed()
	var had := int(b.get("cases", -1))
	b["cases"] = n
	var got := mini(n, 12) if had < 0 else maxi(0, n - had) * 3
	var won := Debate.beaten()
	got += maxi(0, won - int(b.get("talked", 0))) * 2
	b["talked"] = won
	b["nods"] = nods() + got
	return got


## How awake the board is: it only has so many nods in it at once.
static func awake() -> float:
	var b := box()
	var n := maxf(0.0, float(b.get("tired", 0.0)) - (G.seconds - float(b.get("tired_at", G.seconds))) / EVERY)
	return 1.0 if n < 2.0 else 0.5 if n < 4.0 else 0.25


static func earn(n: int) -> int:
	var b := box()
	var got := maxi(1, roundi(n * awake())) if n > 0 else 0
	b["tired"] = maxf(0.0, float(b.get("tired", 0.0)) - (G.seconds - float(b.get("tired_at", G.seconds))) / EVERY) + 1.0
	b["tired_at"] = G.seconds
	b["nods"] = nods() + got
	return got


## Whether there's anything between him and the next one up: "" for nods, a name for an argument, "up" when it's his.
static func stands() -> String:
	var r := rank()
	if r >= RANKS.size() - 1: return "top"
	if nods() < int(RANKS[r + 1][1]): return ""
	var who: String = RANKS[r + 1][2]
	return who if who != "" and who not in box().get("beat", []) else "up"


# ================================================================ writing a post
const MOODS := {"food": ["HUNGRY", "Somebody's posted a picture of a pie."], "them": ["SUSPICIOUS", "Two people have changed their passwords. Nobody's said why."], "sky": ["LOOKING UP", "It's a clear night. Half of them are typing from the roof."],
	"mom": ["SENTIMENTAL", "User41207 said \"goodnight\" to somebody. It's shaken them."], "fact": ["PICKY", "SourceGuy's had a coffee."], "loud": ["ROWDY", "FirstGuy's said \"fight\". Nobody knows who with."], "hat": ["WELL DRESSED", "There's a sale on felt."]}
const OPEN := [["WAKE UP.", "loud"], ["I'm not saying it's them. BUT.", "them"], ["Between 2:10 and 2:14 this morning,", "fact"], ["As a man in a hat,", "hat"], ["Mother doesn't want me to post this.", "mom"], ["I was up on the roof, and", "sky"], ["Halfway through a tender, it hit me.", "food"],
	["DELETE THIS AFTER READING.", "them"], ["Long time moderator, first time crier.", "mom"], ["LISTEN. I'll only type this ELEVEN times.", "loud"], ["I've measured it. Twice.", "fact"], ["I tipped my hat to nobody. Somebody tipped BACK.", "hat"], ["Clear skies. Too clear.", "sky"], ["I'd like to talk about gravy.", "food"],
	["Sit DOWN for this one.", "loud"], ["According to my notes, which I've ironed,", "fact"], ["Somebody's been in my chair.", "them"], ["The clouds came back. The SAME ones.", "sky"], ["She folded my cape without being asked.", "mom"], ["I was in line for a corn dog when", "food"], ["My feather's pointing at something.", "hat"]]
const CLAIM := [["the birds have a shift pattern", "sky", "The birds have a SHIFT PATTERN"], ["somebody's buying up all the ranch", "food", "Somebody's BUYING UP all the ranch"], ["nobody's ever met a second Dale", "them", "There's only ONE Dale. Think about it"], ["brims are getting narrower, by law", "hat", "The brims are getting NARROWER"],
	["there are 61 steps to the mailbox and 58 back", "fact", "61 steps there. 58 steps BACK"], ["she knew it was me before I knocked", "mom", "How do they KNOW it's you"], ["the ice cream truck has no ICE CREAM", "loud", "THE TRUCK HAS NO ICE CREAM IN IT"], ["the mattress stores are touching underneath", "them", "They're TOUCHING. Underneath"],
	["the Moon was late", "sky", "The Moon was LATE last night"], ["a crouton is only yesterday's bread, with a PRICE on it", "food", "The truth about CROUTONS"], ["a cape is only a coat that BELIEVES in itself", "hat", "In defense of the CAPE"], ["my horoscope and my dentist agree", "fact", "My dentist and my horoscope AGREE"], ["everybody's mom has the same handwriting", "mom", "Compare your mom's HANDWRITING"], ["my phone clicks BEFORE I pick it up", "loud", "My phone CLICKS before I pick up"],
	["the weatherman's never been outside", "sky", "Has anybody SEEN the weatherman outside"], ["there's a second menu, for the people who KNOW", "food", "The SECOND menu"], ["my slippers were facing the other way", "them", "Who TURNED my slippers around"], ["no president has ever worn a trilby, and nobody will say why", "hat", "Presidents and TRILBIES: the silence"], ["there are more left gloves than right gloves", "fact", "LEFT GLOVES: the numbers"], ["she says \"we'll see\", and then we never SEE", "mom", "\"We'll see.\" WILL we"], ["doorbells are getting QUIETER", "loud", "DOORBELLS. LISTEN TO THEM"]]
const PROOF := [["I've attached a chart. It's got a legend. The legend's ME.", "fact"], ["Mom said \"that's nice\", and left. FAST.", "mom"], ["There was ranch on the evidence. Now there's evidence in the ranch.", "food"], ["Ask Dale. He'll say it's gas. That's how you KNOW.", "them"], ["I SHOUTED it out of a window, and a dog AGREED.", "loud"], ["The hat fell off. It landed pointing NORTH.", "hat"], ["Three lights. Then two. Then a plane. Then WHERE'D THE PLANE GO.", "sky"],
	["Source: 41 napkins, in order.", "fact"], ["I wrote it down in the dark. It says \"BLORP\". I stand by it.", "sky"], ["She cut my sandwich into triangles. She hasn't done that since the INCIDENT.", "mom"], ["A man in beige said \"no\" before I'd asked.", "them"], ["It's in the menu. Read only the capital letters.", "food"], ["I've never been so sure of anything in my LIFE. And I was sure about the DUCK.", "loud"], ["It came to me while I was brushing the felt.", "hat"],
	["I asked eleven people. Four of them answered. One was a scarecrow.", "fact"], ["I held my hat up to the light. The light went OUT.", "hat"], ["A bird looked at its WRIST.", "sky"], ["She'd already put the kettle on. BEFORE I came up the stairs.", "mom"], ["The gravy was on the menu. Then there was a new MENU.", "food"], ["The van was there. Then I wrote \"van\". Then it WASN'T.", "them"], ["You could hear it from the yard. I know, because I WENT to the yard.", "loud"]]
const SAID := { # what comes back, by what was in it
	"food": ["GusT: now im hungry", "WandaAtTheComet: Is this about the pie", "FirstGuy: first to want gravy"], "them": ["GasMan_Dale: gas", "User41207: same", "FirstGuy: im looking behind me rn"], "sky": ["BelieverInSurface: I SEE IT FROM THE OTHER SIDE", "GusT: yep its up there", "GasMan_Dale: That's called the evening, Norbert."],
	"mom": ["MOM_55: I AM RIGHT HERE NORBERT", "FirstGuy: ok im calling mine", "User41207: that got me"], "fact": ["SourceGuy: I checked your sums. They're wrong, but they're CONSISTENT.", "SourceGuy: Finally. A number.", "MsQuill: Please return the ruler."], "loud": ["Ida_On_Maple: I can hear you typing from here.", "FirstGuy: LETS GO", "MOM_55: INSIDE VOICE"], "hat": ["BrimDoctor: Beautifully put.", "Brad_Debunks: its a fedora bro", "BelieverInSurface: WHERE DOES THE HAT END AND THE MAN BEGIN"]}
const FLOP := ["FirstGuy: what", "SourceGuy: I have eleven questions. They're all \"what\".", "GusT: wrong tab?", "User41207: ..."]


## How a post does: [nods before the board's tiredness, how well it held together]
static func judge(parts: Array, mood: String) -> int:
	var tags := parts.map(func(q: Array) -> String: return q[1])
	var n := 1
	for g_: String in tags:
		if g_ == mood: n += 2
	if tags[1] == tags[2]: n += 2 # the proof is about the claim
	if tags[0] == tags[1] and tags[1] == tags[2]: n += 1
	return mini(n, 9)


# ================================================================ the queue
## [who, what]. Whether it stays is worked out from the rules, never written down.
const QUEUE := [
	["GasMan_Dale", "It was gas."], ["GasMan_Dale", "My tomatoes are coming in nicely."], ["GasMan_Dale", "Swamp gas. Exhibit nine."], ["GusT", "saw a light in the barn. it was the barn light"], ["GusT", "somethin landed at 4:10. it left at 4:15. polite"], ["GusT", "saw one land. big one"],
	["FirstGuy", "first"], ["FirstGuy", "first to say im sorry about yesterday"], ["FirstGuy", "does anyone want to get lunch"], ["FirstGuy", "saw a saucer at 11:52. first to see it"], ["SourceGuy", "Source?"], ["SourceGuy", "I saw a light at 9:14. I also saw my own source for it."], ["SourceGuy", "Who's got the first edition of the hedge book?"],
	["BelieverInSurface", "I AM TYPING WITH TWO HANDS LIKE EVERYBODY"], ["BelieverInSurface", "WHAT DOES A FEDORA EAT"], ["BelieverInSurface", "I SAW A HUMAN AT 3:15. IT WAS JOGGING FROM NOTHING"], ["BelieverInSurface", "IS GAS A DRINK"], ["MOM_55", "NORBERT YOUR SOUP IS ON THE STAIRS"], ["MOM_55", "IS THIS THE BUTTON FOR THE GAS BILL"], ["MOM_55", "HE LOOKS SO HANDSOME IN HIS FEDORA"], ["MOM_55", "goodnight everybody"],
	["Brad_Debunks", "new vid up. link in bio"], ["Brad_Debunks", "ok but where'd you get the cape"], ["Brad_Debunks", "NICE FEDORA BRO"], ["Brad_Debunks", "saw your lights. it was a truck. 10:40"], ["BrimDoctor", "A good fedora outlives its owner."], ["BrimDoctor", "Steam the trilby. Never iron it."], ["BrimDoctor", "I SAID STEAM IT"],
	["Ida_On_Maple", "A saucer over number twelve, at 9:02. It didn't signal."], ["Ida_On_Maple", "I saw a light over the falls."], ["Ida_On_Maple", "Somebody's left a gas can by the hedge."], ["KiranAtWork", "we close at 6. its 6"], ["KiranAtWork", "STOP CALLING THE STORE"], ["KiranAtWork", "saw three lights at 8:20. it was our sign"],
	["WandaAtTheComet", "Somebody left a fedora in booth four."], ["WandaAtTheComet", "Pie's out."], ["User41207", "same"], ["User41207", "saw a light too. couldn't sleep"], ["MsQuill", "The printer is not a toy."], ["MsQuill", "First editions are in the glass case. It's locked. You know why."],
	["TinRoofTed", "SOMETHING'S ON MY ROOF"], ["TinRoofTed", "It landed on my roof at 2:30. It was Dot."], ["TinRoofTed", "A light landed on my roof."], ["MapleWitness", "My dog's been staring at the gas meter."], ["MapleWitness", "Click here for Brad's new video."], ["DotFixes", "it wasnt a saucer. it was a hubcap. 7:45"], ["ThirdShift", "GOODNIGHT TO EVERYONE BUT THE MOON"], ["ThirdShift", "Is anybody else awake."],
	["TruthHound_89", "I agree with TruthHound_88, and I'm taller."], ["TruthHound_89", "IT'S A TRILBY"], ["LuckyDuck_61", "Going once. Going twice."], ["LuckyDuck_61", "Saw a saucer at an auction. Lot 12. $4."],
	["GasMan_Dale", "Happy birthday to me."], ["GasMan_Dale", "Who's got a spare toothbrush charger?"], ["GasMan_Dale", "Marsh gas, then."], ["GusT", "46 says hi"], ["GusT", "anybody missing a cow. i got one over"], ["GusT", "saw a light over the corn 9:40. waved at it"],
	["FirstGuy", "brb"], ["FirstGuy", "whos that behind norb in the photo"], ["FirstGuy", "second. (im trying it out)"], ["SourceGuy", "I've made a list of everybody who's wrong. It's alphabetical."], ["SourceGuy", "The lights went off at 10:12. I've got the electric bill."], ["SourceGuy", "First of all, no."],
	["BelieverInSurface", "I HAVE TRIED A SANDWICH. WHICH SIDE IS THE FRONT"], ["BelieverInSurface", "DO YOU ALL SLEEP AT THE SAME TIME OR IN TURNS"], ["BelieverInSurface", "THE SUN CAME BACK. IS THAT EVERY DAY"], ["MOM_55", "DOES ANYBODY'S SON WANT A SWEATER"], ["MOM_55", "HOW DO I GET OUT OF THIS PAGE"], ["MOM_55", "I SAW THE FIRST ROBIN"],
	["Brad_Debunks", "ratio"], ["Brad_Debunks", "do a pushup bro"], ["BrimDoctor", "Fedora: over two inches. Trilby: under. Good day."], ["BrimDoctor", "Who's been washing them. Who."], ["Ida_On_Maple", "Two of you are still up. I can see which two."], ["Ida_On_Maple", "It landed on the hydrangeas at 5:20. It was a boy."],
	["KiranAtWork", "whoever left the soup in the slushie machine. why"], ["WandaAtTheComet", "First one in gets the corner piece."], ["WandaAtTheComet", "We don't have a second menu, sugar."], ["User41207", "goodnight"], ["MsQuill", "Whoever's asking for the \"real\" encyclopedia, that is the real one."], ["TinRoofTed", "IT'S STOPPED. I DON'T LIKE THAT EITHER"],
	["MapleWitness", "A man in a cape tipped his hat to my recycling."], ["DotFixes", "ladder's back. who had it"], ["ThirdShift", "The light in the break room buzzed at 3:33. It knows what time it is."], ["TruthHound_89", "First of all: well done."], ["LuckyDuck_61", "Sold, to the gentleman in the curtain."],
]
## They turn up on the bad nights, and they've all got something to sell.
const BOTS := [
	["HotSingleSaucers", "Gutters for SALE. Call now. Call yesterday."], ["xX_LotLizard_Xx", "FREE HAT with every hat"], ["Real_Human_Deals", "I am a person with $5. You could be too."], ["DocMiracle99", "One weird tip for a flatter moon. $19."], ["CapeCityOutlet", "Capes for sale, one careful owner, he fell"], ["WinnerWinner_7", "You've won a free boat. Come and get it. Bring a boat."],
	["Totally_Kiran", "Free slushies, no questions, bring your bank card"], ["QuickCash_Carl", "Turn your gnomes into $$$ from home"], ["Vitamin_Q", "Doctors hate him. He's for sale."], ["MoonAcres_LLC", "Moon land for sale. Good drainage."],
]
## Some nights the board's not itself: [what it's called, what's happened, which rules go, which come in]. From his third rank on.
const NIGHTS := {
	"": ["THE QUEUE", "Twelve posts are waiting for somebody to say yes or no. The rules are on the right. He wrote them. He's changed them since yesterday.", [], []],
	"ads": ["TONIGHT: THEY'RE SELLING THINGS", "Something's got in, and it wants everybody to buy gutters. There's more of it than usual, and it's quicker. Nothing with a price on it stays.", ["time", "fedora", "first", "brad"], ["ads"]],
	"wires": ["TONIGHT: THE BUTTONS ARE BACKWARDS", "Dot's been at the wiring. DELETE is on the right, and LET IT STAY is on the left. He's told her. She said \"yep\".", [], []],
	"names": ["TONIGHT: THE NAMES HAVE COME OFF", "Nobody can see who wrote what. That's Brad off the hook, and it's no special treatment for Mom, or for anybody else who shouts.", ["brad", "mom", "surface"], []],
	"caps": ["TONIGHT: EVERYBODY'S STUCK ON BIG LETTERS", "Mom's leaned on something. It ALL looks like shouting, so shouting's allowed. The rest of the rules aren't.", ["caps", "surface"], []],
	"dale": ["TONIGHT: IT'S DALE'S BIRTHDAY", "Gas is fine, for one night only. Everything Dale says stays, whatever it breaks. There's a cake. It's a sponge. It's full of holes.", ["gas"], ["dale"]],
}
## One more rule, new every shift, from the rank where he starts being trusted with a pen.
const TODAYS := ["ask", "short", "lunch", "bye", "numbers"]
## [the rule, how it's kept]. The last two are the ones that let something through that would've gone.
const RULES := [
	["gas", "NO GAS. Any kind."], ["caps", "NO SHOUTING."], ["time", "A sighting (\"saw\", \"landed\", \"light\") needs a TIME in it."], ["fedora", "The word is TRILBY."], ["first", "Nobody says \"first\"."], ["brad", "Nothing from Brad."],
	["mom", "MOM'S posts always stay."], ["surface", "BelieverInSurface may shout. He's trying his best."],
	["ads", "Nothing for SALE. Nothing FREE. No dollars."], ["dale", "DALE'S posts always stay."],
	["ask", "NO QUESTIONS."], ["short", "At least THREE words."], ["lunch", "No PIE, SOUP, CAKE or LUNCH."], ["bye", "Nobody says GOODNIGHT. Or hi."], ["numbers", "No NUMBERS, unless it's a time."],
]


static func breaks(who: String, words: String, rules: Array) -> String: # which rule it falls foul of, or nothing
	if "mom" in rules and who == "MOM_55" or "dale" in rules and who == "GasMan_Dale": return ""
	var low := words.to_lower()
	var is_word := func(w: String) -> bool:
		var r := RegEx.create_from_string("\\b" + w + "\\b")
		return r.search(low) != null
	if "gas" in rules and is_word.call("gas"): return "gas"
	if "caps" in rules and words == words.to_upper() and words != low and not ("surface" in rules and who == "BelieverInSurface"): return "caps"
	if "time" in rules and (is_word.call("saw") or is_word.call("landed") or is_word.call("lights?")) and RegEx.create_from_string("\\d:\\d\\d").search(words) == null: return "time"
	if "fedora" in rules and is_word.call("fedora"): return "fedora"
	if "first" in rules and is_word.call("first"): return "first"
	if "brad" in rules and who == "Brad_Debunks": return "brad"
	if "ads" in rules and (is_word.call("sale") or is_word.call("free") or "$" in words): return "ads"
	if "ask" in rules and "?" in words: return "ask"
	if "short" in rules and words.split(" ", false).size() < 3: return "short"
	if "lunch" in rules and ["pies?", "soup", "cake", "lunch"].any(is_word): return "lunch"
	if "bye" in rules and (is_word.call("goodnight") or is_word.call("hi")): return "bye"
	if "numbers" in rules and RegEx.create_from_string("\\d").search(RegEx.create_from_string("\\d+:\\d\\d").sub(words, "", true)) != null: return "numbers"
	return ""


## What's up on the wall for a shift: more of it the higher he is, and whatever the night's done to it.
static func rules_for(r: int, night: String) -> Array:
	var l: Array = RULES.slice(0, clampi(2 + r / 2, 2, 6)).map(func(q: Array) -> String: return q[0])
	if r >= 3 and night in ["", "wires"]: l[l.size() - 1] = TODAYS[randi() % TODAYS.size()] # in place of one, so there's never more to read
	if r >= 2: l.append("mom")
	if r >= 4: l.append("surface")
	return l.filter(func(k: String) -> bool: return k not in NIGHTS[night][2]) + NIGHTS[night][3]


# ================================================================ his powers, on people
const DONE := { # what's said when it's done to somebody who's got nothing of their own to say about it
	"bump": [["Norb", "Bump."], ["Norb", "I'm bringing you back to the TOP."]],
	"mute": [["Norb", "Muted."], ["Norb", "I've turned you OFF. It isn't personal. It's a SETTING."]],
	"pin": [["Norb", "Pinned."], ["Norb", "Stay THERE. You're the first thing I want people to see."]],
	"move": [["Norb", "Moved to Off Topic."], ["Norb", "This belongs in a different SECTION."]],
	"ban": [["Norb", "Banned. One minute."], ["Norb", "You've been given a cooling off PERIOD."]],
	"lock": [["Norb", "Thread locked."], ["Norb", "I'm closing this. It's run its COURSE."]],
}
const TAKES := { # and what they say. {n} is somebody's name
	"bump": ["...Did I just say that?", "I've got the strangest feeling I've told you this.", "Why did I say it louder?"],
	"pin": ["I can't seem to want to leave.", "Is there something on my back?", "I feel very... at the top."],
	"move": ["Where am I going?", "Why am I over here?", "I don't even like it over here."],
	"ban": ["Banned from WHERE?", "I live here.", "Can I at least finish my sentence?"],
	"lock": ["...", "I had something to say. It's gone.", "Is that it? That's it. All right."],
}
const OWN := { # some of them have their own way of taking it
	"Mom": {"mute": [["Mom", "..."], ["Mom", "...!"], ["Norb", "She's still TALKING. She's doing it with the SPOON."]], "ban": [["Mom", "That's nice, sweetie. I'll be in my kitchen."], ["Norb", "You're banned FROM the kitchen."], ["Mom", "Then I hope you like cereal, hon."], ["Norb", "...Unbanned."]]},
	"Sheriff Buckley": {"ban": [["Sheriff Buckley", "You can't ban a sheriff, son."], ["Norb", "It says I CAN."], ["Sheriff Buckley", "...Is it all right if I ban me at five? I've got a thing."]], "lock": [["Sheriff Buckley", "Thank God."]]},
	"Mrs. Hendershot": {"mute": [["Mrs. Hendershot", "..."], ["Norb", "She's writing it down INSTEAD."], ["Norb", "She writes FASTER."]], "pin": [["Mrs. Hendershot", "I haven't moved since 1983, dear. You'll have to do better than that."]]},
	"Ms. Quill": {"mute": [["Ms. Quill", "..."], ["Norb", "I can't tell if it WORKED."]], "lock": [["Ms. Quill", "That's the kindest thing you've ever done for me, Mr. Plunkett."]]},
	"Kiran": {"bump": [["Kiran", "Do you need a bag? ...Do you need a bag?"], ["Kiran", "Whoa. That's just what working here FEELS like."]], "ban": [["Kiran", "Banned from work? For a minute?"], ["Kiran", "Can you do it till Friday?"]]},
	"Wanda": {"pin": [["Wanda", "Sugar, I've been pinned to this counter for twenty two years."]], "move": [["Wanda", "Off Topic? Is there a tip jar over there?"]]},
	"Dot": {"mute": [["Dot", "..."], ["Norb", "No change."]], "bump": [["Dot", "Yep."], ["Dot", "...Yep."], ["Norb", "It DOUBLED her."]]},
	"Gus": {"lock": [["Gus", "Yep."], ["Norb", "It's LOCKED, Gus."], ["Gus", "I was done."]], "bump": [["Gus", "Howdy."], ["Gus", "Howdy."], ["Gus", "...Huh. Twice in a day."]]},
	"Brad": {"ban": [["Brad", "You can't ban me, bro. I've got my OWN channel."], ["Norb", "I know. I've banned you from THAT."], ["Brad", "...How'd you get the password?"], ["Norb", "It was \"password\". With a FLEX emoji."]], "mute": [["Brad", "..."], ["Norb", "He's still pointing at himself. He doesn't KNOW."]]},
	"Regular Steve": {"mute": [["Regular Steve", "..."], ["Regular Steve", "THIS IS FINE. I HAVE ANOTHER MOUTH."], ["Regular Steve", "FOR SOUP."]], "pin": [["Regular Steve", "I AM STUCK IN THE NORMAL WAY."]]},
	"Zib": {"ban": [["Zib", "I've been banned before. By my mother. From the upstairs. It's how I met YOU."]], "bump": [["Zib", "Is it really you?"], ["Zib", "Is it REALLY you?"], ["Zib", "I'd have asked twice anyway."]]},
}


## Everything he could do to somebody: the words on the button, and what it is.
static func menu(who: String) -> Array:
	var l := []
	for i in rank() + 1:
		var p: String = RANKS[i][3]
		if p != "" and POWERS[p][2]: l.append([POWERS[p][0].capitalize().replace("One Minute", "one minute"), p])
	return l


static func use_on(s: Story, who: String, power: String) -> void:
	var g := s.g
	var p: Person = g.place.folk.get(who)
	if p == null: return
	var b := box()
	var used: Dictionary = b.get("used", {})
	var n := int(used.get(power, 0))
	used[power] = n + 1
	b["used"] = used
	g.lock()
	g.face(g.norb, p)
	g.norb.pose = "point"
	Sound.play("key", -2.0)
	await s.say("Norb", DONE[power][n % DONE[power].size()][1])
	g.norb.pose = "stand"
	Sound.play("beep", -6.0)
	var own: Dictionary = OWN.get(who, {})
	if own.has(power):
		for l: Array in own[power]:
			if l[1] == "...": p.talking = 1.0
			await s.say(l[0], l[1])
	elif power == "mute":
		await s.say(who, "...")
		await s.say(who, "...?")
	elif power == "bump":
		var again := _last(who)
		await s.say(who, again)
		await s.say(who, again)
		await s.say(who, TAKES.bump[n % 3])
	else: await s.say(who, TAKES[power][n % 3])
	g.hush()
	g.loose()
	_linger(g, p, who, power)


static func _last(who: String) -> String: # what they were on about
	var w := Debate.person(who)
	return w.shrug[randi() % w.shrug.size()]


## It goes on for a little while after he's walked off. Never on somebody a case needs.
static func _linger(g: Game, p: Person, who: String, power: String) -> void:
	if g.robot or not is_instance_valid(p) or power not in ["mute", "pin", "ban", "move"]: return
	var here := g.place
	var was := p.pose
	var home := p.position
	var needed: bool = "@" + who in [g.story.goal_id(), g.story.case_id()] or Life.WHO.has(who)
	if power == "ban": p.turn(p.rotation.y + PI)
	if power == "move" and not needed:
		var to := here.nearest_free(p.position + Vector3(3.2, 0, 1.4))
		if here.clear(p.position, to): await g.walk(p, to)
	for i in 3:
		await g.get_tree().create_timer(4.5, false).timeout
		if not is_instance_valid(p) or g.place != here or g.busy > 0: break
		if power == "mute":
			p.talking = 1.2
			g.ui.bark(p, "...")
		elif i == 1: g.ui.bark(p, {"pin": "I'm still here. I don't know why I'm still here.", "ban": "Has it been a minute?", "move": "It's very off topic, over here."}[power])
	if is_instance_valid(p) and g.place == here:
		if p.position.distance_to(home) > 0.3: await g.walk(p, home)
		if is_instance_valid(p): p.pose = was if was != "asleep" else "stand"


# ================================================================ the page itself
class Desk extends Mini.Computer:
	## Five tabs: where he stands, writing something, the queue, what he's allowed to do to people, and what they've written to him.
	const TABS := ["MY RANK", "POST", "THE QUEUE", "POWERS", "MESSAGES"]
	var news := "" # along the bottom
	var mood := ""
	var hand: Array = [[], [], []] # three to pick from, three times
	var part := 0
	var picked: Array = []
	var after: Array = [] # what came back
	var got := 0
	var rules: Array = []
	var pile: Array = []
	var on_ := -1 # which of the pile, or not started
	var right := 0
	var wrong := 0
	var clock := 0.0
	var full := 6.0
	var flash := 0.0
	var why := ""
	var scene: Array = [] # somebody's writing to him: [who, words]
	var upto := 0
	var filling := false # in an argument, on top of this
	var got_cases := 0
	var night := "" # what kind of a night it is, in the queue
	var heading := "" # over somebody writing to him, if it isn't a promotion
	var letter := "" # whose letter's open
	var reply := -1 # and what he's just answered
	const SHIFT := 12

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func begin() -> void:
		o["apps"] = [["DoYourOwn", []]]
		got_cases = Forum.catch_up()
		app = 0
		news = "+%d nods. People have been reading about his cases." % got_cases if got_cases > 0 else "Nods come from posts, the queue, closed cases, and arguments won in town."
		_deal()
		if Letters.new_ones() > 0: news = "Somebody's written to him. It's under MESSAGES."
		if o.has("tab"): app = o.tab
		if o.has("news"): news = o.news

	func _deal() -> void:
		mood = Forum.MOODS.keys()[randi() % Forum.MOODS.size()]
		part = 0
		row = 0
		picked = []
		after = []
		for i in 3:
			var all: Array = [Forum.OPEN, Forum.CLAIM, Forum.PROOF][i].duplicate()
			all.shuffle()
			hand[i] = all.slice(0, 3)
		if not hand.any(func(l: Array) -> bool: return l.any(func(q: Array) -> bool: return q[1] == mood)): # there's always one that suits
			hand[1][randi() % 3] = Forum.CLAIM.filter(func(q: Array) -> bool: return q[1] == mood)[0]

	func _start_queue() -> void:
		night = Forum.tonight()
		Forum.box().erase("tonight")
		Forum.box()["was_night"] = night
		rules = Forum.rules_for(Forum.rank(), night)
		var lot: Array = Forum.QUEUE + (Forum.BOTS if night == "ads" else [])
		var bad := lot.filter(func(q: Array) -> bool: return Forum.breaks(q[0], q[1], rules) != "")
		var good := lot.filter(func(q: Array) -> bool: return Forum.breaks(q[0], q[1], rules) == "")
		bad.shuffle()
		good.shuffle()
		if night == "ads": bad.sort_custom(func(x: Array, y: Array) -> bool: return x in Forum.BOTS and y not in Forum.BOTS)
		var many := 18 if night == "ads" else SHIFT
		var n := mini(9 if night == "ads" else 6, bad.size())
		pile = bad.slice(0, n) + good.slice(0, many - n)
		pile.shuffle()
		on_ = 0
		right = 0
		wrong = 0
		why = ""
		full = (Settings.by(13.0, 8.0) - Forum.rank() * 0.2) * (0.72 if night == "ads" else 1.0)
		clock = full

	func auto() -> void:
		match int(t * 10) % 2:
			0:
				if app == 2 and on_ >= 0 and on_ < pile.size():
					sort(Forum.breaks(pile[on_][0], pile[on_][1], rules) == "")
					return
		end()

	func sort(keep: bool) -> void:
		var q: Array = pile[on_]
		var b := Forum.breaks(q[0], q[1], rules)
		var ok := keep == (b == "")
		if ok: right += 1
		else: wrong += 1
		flash = 1.0 if ok else -1.0
		why = "" if ok else "That one was FINE. %s's upset." % q[0] if b == "" else Forum.RULES.filter(func(r: Array) -> bool: return r[0] == b)[0][1]
		Sound.play("stamp" if ok else "bad", -6.0)
		on_ += 1
		clock = full
		if on_ >= pile.size() or wrong >= 3:
			got = Forum.earn(right / 2 + (2 if wrong == 0 and right >= pile.size() else 0))
			var b_ := Forum.box()
			if wrong == 0:
				b_["clean"] = int(b_.get("clean", 0)) + 1
				if night != "" and night not in b_.get("nights", []): b_["nights"] = b_.get("nights", []) + [night]
			b_["shifts"] = int(b_.get("shifts", 0)) + 1
			on_ = pile.size()
			news = "+%d nods. %s" % [got, "Not one mistake. He's drawn himself a badge." if wrong == 0 else "They've noticed." if wrong < 3 else "Three wrong. The queue's been taken off him, for his own good."]
			if wrong < 3: _more_people(right / 2)
			Traits.learn("detect", 1.0)
			G.save()

	func _more_people(n: int) -> void:
		var l := Forum.grow(n)
		if l.is_empty(): return
		heading = "%d PEOPLE" % Forum.members()
		scene = l
		upto = 1

	func step(dt: float) -> void:
		flash = move_toward(flash, 0.0, dt * 2.5)
		if app == 2 and on_ >= 0 and on_ < pile.size():
			clock -= dt
			if clock <= 0.0: # it goes up by itself if nobody stops it
				var b := Forum.breaks(pile[on_][0], pile[on_][1], rules)
				sort(true)
				if b != "": why = "Too slow. It's up. " + why

	func _promote() -> void:
		var b := Forum.box()
		b["rank"] = Forum.rank() + 1
		scene = Forum.PROMOS[Forum.rank()]
		upto = 1
		G.cred += 1
		Sound.play("win")
		var p: String = Forum.RANKS[Forum.rank()][3]
		news = "New power: %s. %s" % [Forum.POWERS[p][0], Forum.POWERS[p][1]]
		G.save()

	func _argue(who: String) -> void:
		filling = true
		var w: Dictionary = Forum.RIVALS[who]
		var score: float = await Game.me.play(Debate.Duel.new({"who": who, "words": w, "topic": w.topic, "online": true}))
		filling = false
		t = 0.0
		if score > 0.0:
			var b := Forum.box()
			b["beat"] = b.get("beat", []) + [who]
			news = "%s: \"%s\"" % [who, w.topic.won]
			G.save()
		elif score == 0.0: news = "%s: \"%s\"" % [who, w.topic.lost]
		else: news = "TruthHound_88 has left the chat. With dignity. He says."

	func _press() -> void:
		Sound.play("key", -4.0)
		if not scene.is_empty():
			upto += 1
			if upto > scene.size():
				scene = []
				heading = ""
			return
		match app:
			0:
				var s := Forum.stands()
				if s == "up": _promote()
				elif s in ["", "top"]: news = "%d more nods." % (int(Forum.RANKS[Forum.rank() + 1][1]) - Forum.nods()) if s == "" else "There's nothing above this. He's checked with a ladder. Posts and good shifts bring people in."
				else: _argue(s)
			1:
				if not after.is_empty():
					_deal()
					return
				picked.append(hand[part][row])
				part += 1
				row = 0
				if part == 3: _post()
			2:
				if on_ < 0 or on_ >= pile.size(): _start_queue()
			3:
				var l := Forum.POWERS.keys()
				var p: String = l[row]
				if not Forum.has(p):
					news = "He hasn't got that one. YET."
				elif p == "sign":
					var b := Forum.box()
					b["sign"] = (int(b.get("sign", 0)) + 1) % Forum.signs().size()
					news = "Signature: " + Forum.signs()[b["sign"]]
				elif Forum.POWERS[p][2]: news = "That's for people. Go up to somebody, and say hello first. It's only polite."
				else:
					Forum.box()["armed"] = p
					news = "It's on. Nothing's happened. (It'll be for when he goes outside.)"

			4:
				if letter == "":
					var l := Letters.all()
					if row < l.size(): _open(l[row])
				elif reply < 0 and Letters.waiting(letter):
					reply = row
					Letters.answer(letter, row)
					Forum.box()["nods"] = Forum.nods() + (3 if Letters.over(letter) else 1)
					news = "+3 nods, and a new line for his signature. (It's under POWERS.)" if Letters.over(letter) else "+1 nod. They'll write again."
					Sound.play("ding" if Letters.over(letter) else "good", -8.0)
					G.save()
				else: _close()

	func _open(who: String) -> void:
		letter = who
		row = 0
		reply = -1
		if not Letters.waiting(who): reply = int(Letters.said(who)[-1])

	func _close() -> void:
		letter = ""
		reply = -1
		row = 0

	func _post() -> void:
		var n := Forum.judge(picked, mood)
		got = Forum.earn(n)
		var seen := {}
		for q: Array in picked:
			var l: Array = Forum.SAID[q[1]].filter(func(x: String) -> bool: return not seen.has(x))
			if n >= 3 and not l.is_empty():
				var line_: String = l[randi() % l.size()]
				seen[line_] = 1
		if n < 3:
			for x: String in Forum.FLOP.slice(0, 2): seen[x] = 1
		after = seen.keys()
		var b := Forum.box()
		b["posts"] = int(b.get("posts", 0)) + 1
		b["best"] = maxi(n, int(b.get("best", 0)))
		if n >= 6: b["last"] = [picked[0][0], picked[1][2], picked[1][0], picked[2][0], n * 7 + randi() % 7]
		news = "+%d nod%s. %s" % [got, "" if got == 1 else "s", ["It sank.", "It sank.", "Polite.", "Not bad.", "They're TALKING about it.", "They're TALKING about it.", "It's been quoted. TWICE.", "It's been quoted. TWICE.", "Somebody's printed it out.", "Somebody's printed it out."][n]]
		if n >= 6: _more_people(2)
		if Forum.awake() < 1.0: news += " (The board's getting sleepy. Come back later.)"
		Sound.play("good" if n >= 4 else "tick", -6.0)
		Traits.learn("talk", 1.0)
		G.save()

	func _rows() -> int:
		if app == 4: return maxi(1, Letters.all().size()) if letter == "" else 3 if reply < 0 else 1
		return 1 if app in [0, 2] else 3 if app == 1 else Forum.POWERS.size()

	func _busy_queue() -> bool:
		return app == 2 and on_ >= 0 and on_ < pile.size()

	func _input(e: InputEvent) -> void:
		if ended or filling or t < 0.5: return
		if not scene.is_empty():
			if Mini.pressed(e) or e.is_action_pressed("g_back"):
				get_viewport().set_input_as_handled()
				_press()
			return
		var done := true
		if e.is_action_pressed("g_back"):
			Sound.play("key", -4.0)
			if letter != "": _close()
			else: end()
		elif _busy_queue() and (e.is_action_pressed("g_left") or e.is_action_pressed("g_right")): sort(e.is_action_pressed("g_right") != (night == "wires"))
		elif e.is_action_pressed("g_next") or e.is_action_pressed("g_right"): _turn(1)
		elif e.is_action_pressed("g_prev") or e.is_action_pressed("g_left"): _turn(-1)
		elif e.is_action_pressed("g_down"): row = mini(row + 1, _rows() - 1); Sound.play("key", -12.0)
		elif e.is_action_pressed("g_up"): row = maxi(row - 1, 0); Sound.play("key", -12.0)
		elif e.is_action_pressed("g_use"):
			if not _busy_queue(): _press()
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			if shut().has_point(mouse_at(e)):
				end()
				return
			for i in TABS.size():
				if tab(i).has_point(mouse_at(e)):
					_turn(i - app)
					return
			if _busy_queue():
				for k in 2:
					if side(k).has_point(mouse_at(e)): sort((k == 1) != (night == "wires"))
				return
			for i in _rows():
				if spot(i).has_point(mouse_at(e)):
					row = i
					_press()
					return
		else: done = false
		if done: get_viewport().set_input_as_handled()

	func _turn(by: int) -> void:
		if by == 0: return
		app = posmod(app + by, TABS.size())
		letter = ""
		reply = -1
		row = 0
		Sound.play("key", -8.0)

	func tab(i: int) -> Rect2: # narrower than the web's, because there's one more
		return Rect2(screen().position + Vector2(16 + i * 154, 48), Vector2(148, 38))

	func side(k: int) -> Rect2:
		return Rect2(screen().position + Vector2(40 + k * 500, 474), Vector2(460, 62))

	func spot(i: int) -> Rect2:
		var s := screen().position
		if app == 1: return Rect2(s + Vector2(40, 500), Vector2(960, 50)) if not after.is_empty() else Rect2(s + Vector2(40, 372 + i * 58), Vector2(960, 52))
		if app == 3: return Rect2(s + Vector2(28, 132 + i * 48), Vector2(984, 44))
		if app == 4 and letter == "": return Rect2(s + Vector2(28, 138 + i * 66), Vector2(984, 60))
		if app == 4 and reply < 0: return Rect2(s + Vector2(40, 408 + i * 54), Vector2(960, 48))
		if app == 4: return Rect2(s + Vector2(300, 540), Vector2(440, 46))
		return Rect2(s + Vector2(300, 512), Vector2(440, 50))

	func _button(r: Rect2, words: String, on := true) -> void:
		bevel(r, Color("ffe08a") if on else Color("e0dccc"))
		middle(r.get_center() + Vector2(0, 9), words, 27, Color("2a2824"), Kit.pc)

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Color("0a0a0c"))
		var s := screen()
		draw_rect(s.grow(34), Color("a39c86"))
		draw_rect(s.grow(12), Color("3a372e"))
		var grey := Color("bcb8ac")
		bevel(Rect2(s.position + Vector2(4, 4), s.size - Vector2(8, 8)), grey)
		draw_rect(Rect2(s.position + Vector2(8, 8), Vector2(s.size.x - 16, 28)), Color("23306e"))
		text(s.position + Vector2(18, 30), "DoYourOwn 2.0 - Logged in as TruthHound_88 (%s)" % Forum.RANKS[Forum.rank()][0], 26, Color.WHITE, Kit.pc)
		bevel(shut(), grey)
		middle(shut().get_center() + Vector2(0, 8), "x", 26, Color.BLACK, Kit.pc)
		for i in TABS.size():
			bevel(tab(i), grey.lightened(0.25) if i == app else grey.darkened(0.08), i == app)
			middle(tab(i).get_center() + Vector2(0, 8), TABS[i], 25, Color("1a1a22"), Kit.pc)
			if i == 4 and Letters.new_ones() > 0:
				draw_circle(tab(i).position + Vector2(140, 6), 12, Color("c83a2a"))
				middle(tab(i).position + Vector2(140, 13), str(Letters.new_ones()), 21, Color.WHITE, Kit.pc)
		var page := Rect2(s.position + Vector2(14, 90), s.size - Vector2(28, 132))
		draw_rect(page, Color("f2efe2"))
		if not scene.is_empty(): _scene_page(page)
		else:
			match app:
				0: _rank_page(page)
				1: _post_page(page)
				2: _queue_page(page)
				3: _power_page(page)
				4: _letters_page(page)
		text(Vector2(s.position.x + 20, s.end.y - 16), news if news != "" else "", 23, Color("1a2a8a"), Kit.pc)
		var k := "%s/%s   %s leaves" % [Controls.key("prev"), Controls.key("next"), Controls.key("back")]
		text(Vector2(s.end.x - 20 - Kit.pc.get_string_size(k, HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x, s.position.y + 76), k, 22, Color("4a4a4a"), Kit.pc)
		for y in range(int(s.position.y), int(s.end.y), 4):
			draw_line(Vector2(s.position.x, y), Vector2(s.end.x, y), Color(0, 0, 0, 0.07), 1)

	func _scene_page(page: Rect2) -> void:
		text(page.position + Vector2(20, 38), heading if heading != "" else "CONGRATULATIONS, %s!" % str(Forum.RANKS[Forum.rank()][0]).to_upper(), 32, Color("a02020"), Kit.pc)
		var y := page.position.y + 80
		for i in mini(upto, scene.size()):
			var mine: bool = scene[i][0] == "TruthHound_88"
			text(Vector2(page.position.x + 24, y), scene[i][0] + ":", 26, Color("1a2a8a") if mine else Color("a02020"), Kit.pc)
			draw_multiline_string(Kit.pc, Vector2(page.position.x + 230, y), scene[i][1], HORIZONTAL_ALIGNMENT_LEFT, page.size.x - 260, 26, 3, Color("2a2824"))
			y += Kit.pc.get_multiline_string_size(scene[i][1], HORIZONTAL_ALIGNMENT_LEFT, page.size.x - 260, 26, 3).y + 9
		text(Vector2(page.position.x + 24, page.end.y - 10), "%s goes on" % Controls.key("use"), 22, Color("6a665a"), Kit.pc)

	func _rank_page(page: Rect2) -> void:
		var r := Forum.rank()
		for i in Forum.RANKS.size():
			var y := page.position.y + 12 + (Forum.RANKS.size() - 1 - i) * 38.0
			var x := page.position.x + 24 + i * 7.0
			var q: Array = Forum.RANKS[i]
			var on := i == r
			if on: draw_rect(Rect2(x - 8, y, 560, 34), Color("c8d4f0"))
			text(Vector2(x, y + 25), q[0], 27, Color("1a2a8a") if on else Color("2a2824") if i < r else Color("9a968a"), Kit.pc)
			for k in i: draw_rect(Rect2(x + 322 + k * 13, y + 12, 9, 9), Color("c8961a") if i <= r else Color("d0ccbc"))
			if on: text(Vector2(x + 470, y + 25), "< HIM", 25, Color("a02020"), Kit.pc)
		var x := page.end.x - 342
		var me := Art.avatar("TruthHound_88")
		if me: draw_texture_rect(me, Rect2(x + 116, page.position.y + 16, 96, 96), false)
		middle(Vector2(x + 164, page.position.y + 144), "%d nods" % Forum.nods(), 36, Color("1a2a8a"), Kit.pc)
		if r < Forum.RANKS.size() - 1:
			var from := float(Forum.RANKS[r][1])
			bar(Vector2(x + 4, page.position.y + 158), 320, (Forum.nods() - from) / (float(Forum.RANKS[r + 1][1]) - from), Color("c8961a"))
			var who: String = Forum.RANKS[r + 1][2]
			draw_multiline_string(Kit.pc, Vector2(x, page.position.y + 206), "Next: %s, at %d.%s" % [Forum.RANKS[r + 1][0], int(Forum.RANKS[r + 1][1]), "\n\n%s has objected. He'll have to be out-argued." % who if who != "" and who != "Admin" else "\n\nThe admin would like a word." if who == "Admin" else ""], HORIZONTAL_ALIGNMENT_LEFT, 328, 25, 6, Color("2a2824"))
		else: draw_multiline_string(Kit.pc, Vector2(x, page.position.y + 206), "There's no next.\n\nHe's asked twice.\n\n%d people on the board. %s" % [Forum.members(), "There used to be nine." if Forum.members() >= 100 else "He'd like a hundred."], HORIZONTAL_ALIGNMENT_LEFT, 328, 25, 6, Color("2a2824"))
		var st := Forum.stands()
		if st == "up": _button(spot(0), "TAKE THE PROMOTION")
		elif st not in ["", "top"]: _button(spot(0), "ARGUE WITH %s" % st.to_upper())

	func _post_page(page: Rect2) -> void:
		var ink := Color("2a2824")
		var m: Array = Forum.MOODS[mood]
		text(page.position + Vector2(20, 34), "The board is feeling: %s" % m[0], 29, Color("a02020"), Kit.pc)
		text(page.position + Vector2(20, 62), m[1], 24, Color("6a665a"), Kit.pc)
		draw_line(page.position + Vector2(20, 74), page.position + Vector2(page.size.x - 20, 74), Color("8a867a"), 2)
		var y := page.position.y + 106
		if picked.size() > 1: text(Vector2(page.position.x + 20, y), picked[1][2], 31, Color("1a2a8a"), Kit.pc)
		else: text(Vector2(page.position.x + 20, y), "(no title yet)", 31, Color("9a968a"), Kit.pc)
		var words := ""
		for i in picked.size(): words += [picked[i][0], " " + str(picked[i][0]) + ".", " " + str(picked[i][0])][i]
		draw_multiline_string(Kit.pc, Vector2(page.position.x + 20, y + 36), words + ("_" if fmod(t, 1.0) < 0.5 and after.is_empty() else ""), HORIZONTAL_ALIGNMENT_LEFT, page.size.x - 40, 27, 4, ink)
		if not after.is_empty():
			if Forum.has("sign"): text(Vector2(page.position.x + 20, y + 146), Forum.SIGNS[int(Forum.box().get("sign", 0)) % Forum.SIGNS.size()], 22, Color("8a867a"), Kit.pc)
			for i in after.size(): text(Vector2(page.position.x + 20, y + 192 + i * 38), "> " + str(after[i]), 27, ink, Kit.pc)
			_button(spot(0), "WRITE ANOTHER")
			return
		text(Vector2(page.position.x + 26, screen().position.y + 360), ["How does it start?", "What's the claim?", "What's the proof?"][mini(part, 2)], 25, Color("6a665a"), Kit.pc)
		for i in 3:
			draw_rect(spot(i), Color("ffe08a") if i == row else Color("e0dccc"))
			text(spot(i).position + Vector2(16, 34), "> " + str(hand[mini(part, 2)][i][0]), 26, ink, Kit.pc)

	func _queue_page(page: Rect2) -> void:
		var ink := Color("2a2824")
		if on_ < 0 or on_ >= pile.size():
			middle(Vector2(page.get_center().x, page.position.y + 70), Forum.NIGHTS[Forum.tonight()][0] if on_ < 0 else "%d right, %d wrong" % [right, wrong], 40, Color("1a2a8a"), Kit.pc)
			draw_multiline_string(Kit.pc, page.position + Vector2(120, 130), Forum.NIGHTS[Forum.tonight()][1] + "\n\nThree mistakes and the shift's over." if on_ < 0 else ("" if why == "" else "The last one: " + why), HORIZONTAL_ALIGNMENT_LEFT, page.size.x - 240, 28, 8, ink)
			_button(spot(0), "START A SHIFT" if on_ < 0 else "ANOTHER SHIFT")
			return
		var q: Array = pile[on_]
		var r := Rect2(page.position + Vector2(26, 24), Vector2(560, 300))
		draw_rect(r, Color("ffffff").lerp(Color("a8f0c8") if flash > 0 else Color("f0a8a0"), absf(flash)))
		draw_rect(r, Color("8a867a"), false, 2)
		var hidden := night == "names"
		var me := null if hidden else Art.avatar(q[0])
		if me: draw_texture_rect(me, Rect2(r.position + Vector2(16, 16), Vector2(52, 52)), false)
		else: draw_circle(r.position + Vector2(42, 42), 25, Color("9a968a") if hidden else Color.from_hsv(fmod(absi(str(q[0]).hash()) * 0.013, 1.0), 0.4, 0.75))
		text(r.position + Vector2(84, 50), "(somebody)" if hidden else q[0], 28, Color("1a2a8a"), Kit.pc)
		draw_multiline_string(Kit.pc, r.position + Vector2(24, 116), str(q[1]).to_upper() if night == "caps" else q[1], HORIZONTAL_ALIGNMENT_LEFT, 512, 33, 5, ink)
		bar(Vector2(r.position.x, r.end.y + 12), 560, clock / full, Color("c8961a") if clock > full * 0.3 else Color("c83a2a"))
		var x := page.position.x + 612
		text(Vector2(x, page.position.y + 46), "THE RULES", 28, Color("a02020"), Kit.pc)
		var y := page.position.y + 80
		for k: String in rules:
			var words: String = Forum.RULES.filter(func(z: Array) -> bool: return z[0] == k)[0][1]
			draw_multiline_string(Kit.pc, Vector2(x, y), words, HORIZONTAL_ALIGNMENT_LEFT, 372, 24, 3, ink)
			y += Kit.pc.get_multiline_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, 372, 24, 3).y + 8
		_button(side(0), "<  LET IT STAY" if night == "wires" else "<  DELETE IT", false)
		_button(side(1), "DELETE IT  >" if night == "wires" else "LET IT STAY  >", false)
		text(page.position + Vector2(26, 376), why, 22, Color("a02020"), Kit.pc)
		for i in 3: draw_rect(Rect2(page.end.x - 100 + i * 26, page.end.y - 30, 20, 16), Color("c83a2a") if i < wrong else Color("d0ccbc"))
		text(Vector2(page.position.x + 26, page.end.y - 14), "%d of %d" % [on_ + 1, pile.size()], 24, Color("6a665a"), Kit.pc)

	func _power_page(page: Rect2) -> void:
		text(page.position + Vector2(18, 28), "They only came with the software. Nobody's tested them on anything that isn't a forum.", 23, Color("6a665a"), Kit.pc)
		var i := 0
		for p: String in Forum.POWERS:
			var r := spot(i)
			var mine := Forum.has(p)
			draw_rect(r, Color("c8d4f0") if i == row else Color("e8e4d4") if i % 2 else Color("efebdc"))
			text(r.position + Vector2(14, 30), Forum.POWERS[p][0] if mine else "(locked)", 27, Color("1a2a8a") if mine else Color("9a968a"), Kit.pc)
			var needs := ""
			for q: Array in Forum.RANKS:
				if q[3] == p: needs = q[0]
			text(r.position + Vector2(300, 30), Forum.POWERS[p][1] if mine else "Comes with: " + needs, 25, Color("2a2824") if mine else Color("9a968a"), Kit.pc)
			i += 1


	func _face(at: Vector2, who: String, big := 44.0) -> void:
		var me := Art.avatar(who)
		if me: draw_texture_rect(me, Rect2(at, Vector2(big, big)), false)
		else:
			draw_circle(at + Vector2(big, big) / 2, big / 2, Color.from_hsv(fmod(absi(who.hash()) * 0.013, 1.0), 0.4, 0.75))
			middle(at + Vector2(big / 2, big / 2 + 9), who.left(1), 28, Color.WHITE, Kit.pc)

	func _letters_page(page: Rect2) -> void:
		var ink := Color("2a2824")
		var l := Letters.all()
		if letter == "":
			text(page.position + Vector2(18, 32), "Only he can read these. He's checked the lock.", 23, Color("6a665a"), Kit.pc)
			if l.is_empty(): middle(page.get_center(), "Nobody's written yet. They write to people with a rank.", 28, Color("9a968a"), Kit.pc)
			for i in l.size():
				var r := spot(i)
				var fresh := Letters.waiting(l[i])
				draw_rect(r, Color("c8d4f0") if i == row else Color("e8e4d4") if i % 2 else Color("efebdc"))
				_face(r.position + Vector2(10, 8), l[i])
				text(r.position + Vector2(68, 39), l[i], 28, Color("1a2a8a"), Kit.pc)
				var n := Letters.said(l[i]).size()
				var words: String = str(Letters.WHO[l[i]].parts[n].says).get_slice("\n", 0) if fresh else "\"%s\"" % Letters.WHO[l[i]].parts[n - 1].re[int(Letters.said(l[i])[-1])][1].get_slice("\n", 0)
				var room := 520.0
				while Kit.pc.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x > room: words = words.left(words.length() - 5).strip_edges() + "..."
				text(r.position + Vector2(290, 38), words, 24, ink if fresh else Color("8a867a"), Kit.pc)
				text(r.position + Vector2(850, 38), "NEW" if fresh else "the end" if Letters.over(l[i]) else "answered", 24, Color("c83a2a") if fresh else Color("8a867a"), Kit.pc)
			return
		var done := Letters.said(letter).size() - (1 if reply >= 0 else 0)
		var q: Dictionary = Letters.WHO[letter].parts[done]
		_face(page.position + Vector2(22, 16), letter, 52)
		text(page.position + Vector2(90, 50), letter, 30, Color("1a2a8a"), Kit.pc)
		var y := page.position.y + 104
		draw_multiline_string(Kit.pc, Vector2(page.position.x + 24, y), q.says, HORIZONTAL_ALIGNMENT_LEFT, page.size.x - 60, 26, 9, ink)
		y += Kit.pc.get_multiline_string_size(q.says, HORIZONTAL_ALIGNMENT_LEFT, page.size.x - 60, 26, 9).y + 26
		if reply < 0:
			for i in 3:
				bevel(spot(i), Color("ffe08a") if i == row else Color("e0dccc"))
				text(spot(i).position + Vector2(18, 33), q.re[i][0], 27, ink, Kit.pc)
			return
		text(Vector2(page.position.x + 24, y), "TruthHound_88: " + q.re[reply][0], 26, Color("1a2a8a"), Kit.pc)
		y += 36
		var back: String = q.re[reply][1] + ("\n\n" + Letters.WHO[letter].end[Letters.manner(letter)] if Letters.over(letter) else "")
		draw_multiline_string(Kit.pc, Vector2(page.position.x + 24, y), back, HORIZONTAL_ALIGNMENT_LEFT, page.size.x - 60, 26, 6, Color("a02020"))
		_button(spot(0), "PUT IT AWAY")


# ================================================================ the test

## For tests/minis.tscn: --only=forum:rank,forum:post,forum:done,forum:queue,forum:powers,forum:up
static func play(w: String) -> Mini:
	box().merge({"rank": 6, "nods": 141, "cases": 0, "clean": 3, "shifts": 8}, true)
	if w == "queue" or w == "powers": box()["rank"] = 5
	if w.begins_with("night"): box().merge({"tonight": w.get_slice("-", 1), "rank": 9}, true)
	if w == "people": box().merge({"members": 44, "rank": 9}, true)
	G.extra.erase("letters")
	if w == "letters": Letters.answer("FirstGuy", 1)
	if w.begins_with("letter-"): # letter-GasMan_Dale-3 is the last one, answered
		for i in int(w.get_slice("-", 2)): Letters.answer(w.get_slice("-", 1), i % 3)
	if w == "none": G.extra.erase("forum")
	var m := Desk.new({"tab": maxi(0, ["rank", "post", "queue", "powers", "letters"].find(w))})
	m.ready.connect(func() -> void:
		m.t = 2.0
		if w == "queue":
			m._press()
			m.sort(true)
		if w == "done":
			m.app = 1
			for i in 3: m._press()
		if w.begins_with("night"):
			m.app = 2
			if not w.ends_with("-start"): m._press()
		if w == "people": m._more_people(4)
		if w.begins_with("letter-"):
			m.app = 4
			var who := w.get_slice("-", 1)
			if w.get_slice_count("-") > 3: Letters.answer(who, 0)
			else: G.seconds += 1000.0
			m._open(who)
		if w == "up":
			m.scene = PROMOS[4]
			m.upto = 4)
	return m

static func robot(g: Game) -> void:
	G.extra.erase("forum")
	G.chapter = 7
	for n in range(2, 7): # every shift anybody could be given has enough of both
		var rules: Array = RULES.slice(0, n).map(func(q: Array) -> String: return q[0]) + ["mom", "surface"]
		var bad := QUEUE.filter(func(q: Array) -> bool: return breaks(q[0], q[1], rules) != "").size()
		if bad < 4 or QUEUE.size() - bad < 8: push_error("ROBOT FAILED: a dull queue: %d rules, %d bad" % [n, bad])
	for q: Array in [["GusT", "saw one land. big one", "time"], ["GasMan_Dale", "It was gas.", "gas"], ["MOM_55", "IS THIS THE BUTTON FOR THE GAS BILL", ""], ["FirstGuy", "first", "first"], ["BrimDoctor", "I SAID STEAM IT", "caps"], ["GusT", "somethin landed at 4:10. it left at 4:15. polite", ""], ["BelieverInSurface", "I SAW A HUMAN AT 3:15. IT WAS JOGGING FROM NOTHING", ""]]:
		var is_ := breaks(q[0], q[1], RULES.slice(0, 8).map(func(z: Array) -> String: return z[0]))
		if is_ != q[2]: push_error("ROBOT FAILED: %s should be \"%s\", not \"%s\"" % [q[1], q[2], is_])
	for k: String in NIGHTS: # and so has every kind of night, at every rank it can come at, with any rule of the day
		for n in range(2, RANKS.size()):
			for again in 12:
				var rules := rules_for(n, k)
				var lot: Array = QUEUE + (BOTS if k == "ads" else [])
				var bad := lot.filter(func(q: Array) -> bool: return breaks(q[0], q[1], rules) != "").size()
				if bad < 5 or lot.size() - bad < 10 or rules.size() > 8: push_error("ROBOT FAILED: a dull night: %s at %d, %d bad, %s" % [k, n, bad, rules])
	for who: String in Letters.WHO: # everybody's letters have all their pieces
		var w: Dictionary = Letters.WHO[who]
		if w.parts.size() != 4 or w.end.size() != 3 or w.parts.any(func(q: Dictionary) -> bool: return q.re.size() != 3 or q.re.any(func(x: Array) -> bool: return x[2] not in w.end)): push_error("ROBOT FAILED: %s's letters are short" % who)
	var days := 0
	while rank() < RANKS.size() - 1 and days < 400: # all the way up, a post and a shift at a time
		days += 1
		G.seconds += 600.0
		G.extra = JSON.parse_string(JSON.stringify(G.extra)) # as it comes back from a save, with every number a 1.0
		var d := Desk.new({})
		g.lock()
		g.ui.over.add_child(d)
		await g.get_tree().process_frame
		d.t = 1.0
		d.app = 1
		for i in 4: d._press()
		d.app = 2
		d._press()
		while d._busy_queue():
			if d.pile.size() != (18 if d.night == "ads" else 12): push_error("ROBOT FAILED: a short pile")
			var q: Array = d.pile[d.on_]
			d.sort((breaks(q[0], q[1], d.rules) == "") == (randf() < 0.95))
		if stands() not in ["", "up", "top"]: box()["beat"] = box().get("beat", []) + [stands()]
		d.app = 4
		while Letters.new_ones() > 0:
			d._press()
			d.row = randi() % 3
			d._press()
			d._press()
		d.scene = []
		d.app = 0
		if stands() == "up":
			d._press()
			while not d.scene.is_empty(): d._press()
		d.queue_free()
		g.loose()
		await g.get_tree().process_frame
	print("FORUM ", RANKS[rank()][0], " after ", days, " sittings, ", nods(), " nods")
	if rank() < RANKS.size() - 1 or days < 8: push_error("ROBOT FAILED: too slow, or too quick")
	print("LETTERS answered: ", Letters.WHO.keys().map(func(who: String) -> int: return Letters.said(who).size()), ", signatures: ", signs().size())
	for i in 40: # and what there is to do at the top
		var d := Desk.new({"tab": 2})
		G.seconds += 600.0
		g.ui.over.add_child(d)
		await g.get_tree().process_frame
		d._press()
		while d._busy_queue(): d.sort(breaks(d.pile[d.on_][0], d.pile[d.on_][1], d.rules) == "")
		while not d.scene.is_empty(): d._press()
		d.app = 4
		while Letters.new_ones() > 0:
			for k in 3: d._press()
		d.queue_free()
		await g.get_tree().process_frame
		if members() >= 100 and medal("fo_nights") and Letters.medal(""):
			print("FORUM a hundred people after ", i + 1, " shifts at the top")
			break
	for id: String in ["fo_hundred", "fo_nights"]:
		if not medal(id): push_error("ROBOT FAILED: no medal: " + id)
	if not Letters.medal(""): push_error("ROBOT FAILED: the letters never end")
	await g.go("pudding", "porch", 45.0, true)
	for i in 30: await g.get_tree().process_frame
	for who: String in OWN.keys() + ["Some Kid"]:
		if not g.place.folk.has(who): g.place.person(who, 40.0, 38.0, 0)
		for p: Array in menu(who): await use_on(g.story, who, p[1])
	g.set_hour(14.0, true)
	for p: String in ["dark", "announce"]:
		box()["armed"] = p
		for i in 60: await g.get_tree().process_frame
		if p == "dark":
			if G.hour != 23.0: push_error("ROBOT FAILED: it isn't dark")
			_dark = 0.01
			for i in 10: await g.get_tree().process_frame
			if G.hour != 14.0: push_error("ROBOT FAILED: it's still dark")

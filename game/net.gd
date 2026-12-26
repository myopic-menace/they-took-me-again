class_name Net
## The whole of the internet, as it stands in Pudding Falls: pages, people to chat to, and four games.
## What's on the pages, and what each of them looks like, is in websites.gd, and their pictures are in webpics.gd.

const RED := Color("e05a4a")
const MARKS := [ # his bookmarks: [page, what he calls it, from which chapter]
	["home", "My website. (The good one)", 0],
	["town", "Pudding Falls Online", 0],
	["comet", "The Greasy Comet. MENU. TENDERS", 0],
	["tenderrank", "TenderRank", 0],
	["brimwatch", "BrimWatch: hats in the wild", 0],
	["gascast", "Swamp gas forecast (LIES)", 0],
	["mattress", "Mattress Kingdom (why?)", 1],
	["skyeye", "SkyEye, live from Gus's roof", 1],
	["bidbarn", "BidBarn. DON'T LOOK. You'll bid", 1],
	["pet", "My tender. FEED HIM", 1],
	["everbrim", "EVERBRIM ONLINE. I'm somebody in here", 2],
	["gnomes", "Gnomespotters of Ohio", 2],
	["debunk", "Brad. Know your enemy", 2],
	["lonely", "Kindred Skies (for RESEARCH)", 3],
	["cow", "A blog. By a cow", 5],
	["humans", "TOP HUMANS (this is ALIEN)", 7],
]


static func seen(id: String) -> bool:
	return G.looked.has("web_" + id)


static func age() -> String: # how his tender's getting on
	var n := int(G.looked.get("pet", 0))
	return "nugget" if n < 3 else "tender" if n < 8 else "drumstick" if n < 15 else "retired"


static func page(id: String) -> Dictionary: return Websites.page(id)


## Pressing something on a page that isn't a link to another one.
static func act(what: String) -> String: # what he says about it
	match what:
		"guest1", "guest2", "guest3": G.looked["guest"] = int(what.right(1))
		"review1", "review2", "review3": G.looked["review"] = int(what.right(1))
		"date1", "date2", "date3": G.looked["profile"] = int(what.right(1))
		"hi": G.looked["said_hi"] = 1
		"feed", "pat", "talk":
			G.looked["pet"] = int(G.looked.get("pet", 0)) + 1
			G.looked["petdid"] = what
			if age() == "retired" and "petder" not in G.owned:
				return "hat:petder"
	return ""


# ================================================================ people
## People he chats to. Each talk happens once, and is remembered by its number: add new ones at the end. "x" is a word from him: [[what he picks, what they say], ...]
const BUDDIES := [
	["mom", "MOM_55", "c84a7a", "Away: MEATLOAF"], ["zib", "BelieverInSurface", "7a4ac8", "Away: UP. I MEAN DOWN"], ["kiran", "k1ran", "2a7a8a", "Away: working, technically"],
	["brad", "Brad_Debunks", "1a7ac8", "Away: LEG DAY"], ["gus", "GusT", "7a5a1a", "Away: (he's just walked off)"], ["dale", "GasMan_Dale", "4a6a2a", "Away: gas"],
	["quill", "LateFees", "6a3a3a", "Away: shh"], ["lurk", "User41207", "5a5a6a", "..."],
]
const TALKS := [
	["mom", 0, "", ["NORBERT", "IT'S MOM", "I'M UPSTAIRS"], [["I know where you are, Mother", "WELL I DON'T KNOW WHERE YOU ARE. YOU'VE GOT A LITTLE GREEN LIGHT ON"], ["This is a secure channel", "THEN I'LL WHISPER. norbert"], ["new phone who dis", "WHO DIS WHAT. NORBERT. HAVE YOU EATEN DIS"]], ["DO YOU WANT CORN"], [["No", "I'VE DONE CORN"], ["Is it touching the meatloaf", "THEY'RE HOLDING HANDS NORBERT. COME AND EAT"]]],
	["mom", 2, "", ["ARE YOU HOME", "YOUR BED'S MADE. IT'S FRIGHTENED ME"], [["I was abducted", "WELL TAKE A JACKET"], ["I slept elsewhere", "NORBERT!! WHO IS SHE"]], ["CAROL SAYS HI", "CAROL WANTS TO KNOW IF YOU'RE STILL \"DOING THE SKY\""], [["Tell Carol nothing", "TOO LATE. SHE'S BRINGING A LEMON CAKE"], ["The sky's doing ME, Mother", "I'LL TELL HER YOU'RE WELL"]]],
	["mom", 4, "bingo", ["QUICK QUESTION. NO REASON", "WHAT SIZE IS YOUR HEAD"], [["Why?", "NO REASON"], ["Seven and three eighths", "THANK YOU HON. FORGET I ASKED. IT'S FOR A MELON"]], ["ALSO DO YOU LIKE CLOWNS"], [["Nobody likes clowns", "I'LL CALL HIM NOW"], ["WHY, Mother?", "NO REASON"]]],
	["mom", 7, "", ["LOOK AT US CHATTING", "I'M IN THE NEXT ROOM"], [["You could just come in", "I COULD. BUT I LIKE THE LITTLE NOISE IT MAKES"], ["Do you miss it? Up there?", "ONLY THE BOWLING. THE BALLS COME BACK BY THEMSELVES"]]],
	["zib", 0, "", ["HELLO FELLOW SURFACE PERSON", "IT IS I. A MAN OF THE UPSTAIRS WORLD"], [["What do you do for a living?", "I LIVE. YOU?"], ["Prove you're human", "I HAVE TWO KNEES AND A REGRET"], ["Finally, someone normal", "THANK YOU. I PRACTICED"]], ["QUESTION. WHEN YOU GO OUTSIDE. WHERE DO YOU KEEP THE FLOOR"], [["I don't go outside", "...ME EITHER"], ["It comes with it", "INCREDIBLE. I AM WRITING THIS DOWN"]], ["MOTHER IS CALLING. I MUST GO AND BE NORMAL"]],
	["zib", 2, "", ["ARE YOU ALSO IN TROUBLE WITH YOUR MOTHER"], [["Always", "SAME. WHAT DID YOU DO. I TOUCHED THE BIG LEVER"], ["I'm a grown man", "I AM ALSO A GROWN MAN. I AM 34 OF WHATEVER YOU HAVE"]], ["DO YOU EVER THINK SOMEBODY IS OUT THERE. ALSO IN A BASEMENT. ALSO TYPING"], [["Every night", "I HOPE HE HAS SNACKS"], ["That's statistically certain", "THAT IS THE KINDEST NUMBER ANYONE HAS TOLD ME"]]],
	["zib", 7, "", ["NORB. IT'S ZIB", "I LIVE NEXT TO YOUR PRINTER"], [["I can hear you typing", "I CAN HEAR YOU READING"], ["Why are you on this?", "IT FEELS MORE PRIVATE"]], ["DO YOU WANT TO COME OVER HERE AND LOOK AT THE SAME SCREEN"], [["Give me nine years", "OK. I WILL PUT THE KETTLE ON"], ["...Yes", "BRING THE TENDERS"]]],
	["kiran", 0, "", ["hey its kiran from circuit barn", "you left your umbrella here", "its indoors umbrella weather i guess"], [["It's not an umbrella", "its got a handle and it opens"], ["It's an ANTENNA", "its got ducks on it man"]], ["also my manager says you cant return tapes because they \"didnt hear anything\""], [["That's the DEFECT", "ill tell him you said that"], ["What do THEY know?", "about tapes? weirdly little"]]],
	["kiran", 3, "", ["ok weird one", "do normal people buy 40 lamps"], [["Who's asking?", "a guy. steve. hes in here now. hes smelling them"], ["Lamps are how they see", "bro thats how everyone sees"]], ["he just winked at me. one eye at a time. then a third time"], [["A THIRD time?", "im closing early"], ["Did you wink back?", "i panicked. yes. hes coming back thursday"]]],
	["kiran", 7, "", ["im doing a degree now", "in space stuff", "your fault"], [["I can teach you everything I know", "it says you have to pass"], ["...Proud of you", "whoa", "ok i screenshotted that"]]],
	["brad", 1, "", ["bro did u comment on my video 212 times"], [["213", "ok i missed one"], ["It was the TRUTH, 212 times", "it was \"trilby\" 212 times"]], ["its good for the numbers tho. keep going"], [["I won't be USED, Brad", "that ones 214. nice"], ["Is it?", "ur like 40% of my channel bro"]]],
	["brad", 4, "bingo", ["hey. random. are u free tuesday"], [["Why?", "no reason. forget it. is that a bird"], ["I'm never free. I'm vigilant", "cool cool. so like 7?"]], ["also whats ur favorite color. for a vid"], [["Black", "they dont do balloons in black"], ["What KIND of vid?", "a vid about colors bro. go to bed"]]],
	["brad", 7, "", ["yo", "so aliens are real", "thats my whole channel gone"], [["You could debunk ME", "ive been trying for years. ur weirdly solid"], ["Told you", "u did. like 41000 times"]], ["wanna do one together"], [["Bring your own chair", "ive got a stool"], ["Only if I can WEAR it", "wear what. the fedora?", "...bro? bro im kidding"]]],
	["gus", 2, "", ["hey norb", "how do i get the picture off"], [["What picture?", "the little fella. waving"], ["Turn it off and on", "that was the barn"]], ["hes still waving"], [["Gus. Is that a window?", "...", "yep"], ["Wave back", "been doin that. my arms tired"]]],
	["gus", 5, "", ["there a ship over your place too"], [["GUS. There's a ship over everyone's place", "ok good. thought i was in trouble"], ["Are the cows all right?", "they packed"]]],
	["dale", 1, "", ["Norbert. It's Dale. It was gas."], [["Who ARE you, Dale?", "I'm Dale."], ["You'd SAY that", "I did say that."]], ["Quit mailing the Sheriff empty jars."], [["How do YOU know about that?", "...He told me."], ["That was EVIDENCE", "It had a bow on it, Norbert."]]],
	["dale", 7, "", ["It wasn't gas."], [["SAY THAT AGAIN", "No."], ["I've printed that", "It was a typo."], ["Thank you, Dale", "...Some of it was gas."]]],
	["quill", 3, "", ["You have thirteen books out."], [["They're RESEARCH", "One of them's a coloring book."], ["I need more time", "It's been since 1998. You've had all of it."]], ["The coloring book is overdue. How far have you got?"], [["I'm staying inside the lines", "Then you may renew it."], ["It's CLASSIFIED", "It's farm animals, Norbert."]]],
	["lurk", 7, "", ["same"], [["...Who IS this?", "sorry", "i've been typing that since 2009"], ["Hello, one view", "hi"]], ["are you up tomorrow"], [["I'm always up", "same"], ["Are you?", "i will be now"]]],
	["mom", 3, "", ["I'VE PUT A NOTE ON THE STAIRS", "IT SAYS LOOK AT THE COMPUTER"], [["I'm AT the computer", "THEN YOU CAN TAKE THE NOTE DOWN"], ["What did the computer say?", "IT SAYS DINNER"]]],
	["quill", 7, "", ["You left something in a book. It was a tender."], [["That's my BOOKMARK", "It's on page 212. I've left it in. I didn't want to lose your place."], ["Is it still good?", "I'm a librarian, Norbert. I don't give reviews."]]],
	["gus", 7, "", ["cow wants your address"], [["Which cow?", "you know which"], ["WHY?", "christmas card"]], ["shes done one for everybody. took her since march"], [["What does she write with?", "takes her time"], ["Tell her thank you", "she's standing right here norb"]]],
	["dale", 4, "", ["Whatever you hear tonight, Norbert, it's gas."], [["Nothing's happened yet", "Good. Then I'm early."], ["What am I going to hear?", "Gas. I just said."]]],
	["kiran", 5, "", ["ur printer called the shop", "like, it dialed us"], [["What did it say?", "printer noises. it sounded tired"], ["It's defecting", "it asked if we had any openings"]]],
	["mom", 2, "+highscore", ["THEY SENT ME A TROPHY NORBERT", "IT'S A LITTLE GNOME WITH HIS HANDS UP"], [["He's SURRENDERING, Mother", "WELL HE SHOULD"], ["You never TOLD me", "YOU NEVER ASKED HON. YOU ASKED WHO MOVED YOUR CHAIR"]], ["DO YOU WANT A GAME AFTER DINNER"], [["Is it a trap?", "IT'S PLAYER TWO"], ["I'll bring the quarters", "BRING ONE. YOU WON'T BE LONG"]]],
	["mom", 4, "+bingo", ["THERE'S STILL CAKE"], [["How MUCH cake?", "IT'S GOT ITS OWN SHELF NOW"], ["I'm coming UP", "BRING TWO FORKS. BRAD'S STILL HERE"]]],
	["mom", 2, "+loaf", ["THE FROZEN FOOD MAN CALLED. HE WANTS TO KNOW WHAT I HUM"], [["DON'T tell him", "I SAID IT WAS THE FRIDGE"], ["What DO you hum?", "I DON'T KNOW HON. YOU'D HAVE TO ASK THE MEATLOAF"]]],
	["dale", 2, "+pie", ["Norbert. How does a fella get cherry out of a cuff."], [["Is there cherry on your CUFF, Dale?", "It's gas."], ["Cold water. Then salt.", "...Much obliged."]], ["Asking for a friend."], [["You've got a friend?", "I thought I might, yes."], ["Tell him to use a napkin", "He does. He runs out of napkin before he runs out of pie."]]],
	["dale", 2, "+forecast", ["Your weather was right today, Norbert."], [["Say that AGAIN", "Fair. With a chance of gas."], ["I looked UP", "That'll do it."]]],
	["brad", 2, "+crunch", ["bro", "do u ever eat something and just", "cry a little"], [["Every FRIDAY", "ok good. me neither"], ["Is this about a tender?", "its about a guy i know. who had a tender"]], ["the code of honor is sick btw"], [["I wrote it in one night", "u can tell. in a good way"], ["Which rule?", "the dinosaur one. nobody ever thinks about the dinosaur bro"]]],
	["kiran", 2, "+deadair", ["heard ur show last night", "by accident. i was looking for static"], [["What did you think?", "u said \"dead air\" and then there was like four minutes of it", "best part"], ["Are you the one who coughs?", "its dusty in here man. its all ur returns"]]],
	["gus", 2, "+geese", ["goose is in the truck"], [["Are YOU in the truck?", "was"], ["WHICH goose?", "the one"]], ["hes got the radio on"], [["What's he LISTENING to?", "talk"], ["Give him the truck, Gus", "yep. already signed it over"]]],
	["quill", 4, "", ["Someone has returned a book you never borrowed."], [["It's a FRAME", "It's a novel, Norbert."], ["What's it about?", "A man builds a boat in his basement, and can't get it out."]], ["I've put it aside for you."], [["Is that a warning?", "It's a recommendation."], ["...How does it end?", "He takes the wall down."]]],
	["zib", 7, "", ["NORB. WHAT IS A 'NAP'"], [["It's sleeping on PURPOSE", "ON PURPOSE. BOLD"], ["You've WATCHED me do it", "I THOUGHT YOU WERE READING THE CEILING"]], ["I TRIED ONE. I WOKE UP AND IT WAS STILL TODAY"], [["That's the DANGER", "I SAID GOOD MORNING TO EVERYBODY. NOBODY STOPPED ME"], ["Then you did it right", "I WILL DO ANOTHER. THERE IS SO MUCH TODAY LEFT"]]],
	["lurk", 7, "", ["i posted something", "my first one"], [["I'm so PROUD", "i deleted it"], ["What did it say?", "\"first\"", "it was ninth"]], ["i might do another one"], [["Take your TIME", "i'm very good at that"], ["I'll read it. One view", "two. i'll look too"]]],
]


## "" is always, "pie" is only until that case is closed, "+pie" is only after it
static func _fits(case: String) -> bool:
	if case == "": return true
	return G.did("case_" + case.trim_prefix("+")) == case.begins_with("+")


static func open_talk(who: String) -> int: # which talk is waiting, or -1
	for i in TALKS.size():
		var t: Array = TALKS[i]
		if t[0] == who and G.chapter >= int(t[1]) and not G.looked.has("im_%d" % i) and _fits(t[2]):
			return i
	return -1


static func unread() -> int:
	return BUDDIES.filter(func(b: Array) -> bool: return open_talk(b[0]) >= 0).size()


## More threads for the forum, with something for him to say in each. Oldest last.
static func threads() -> Array:
	var ch := G.chapter
	var l := []
	if ch >= 7:
		l.append({"title": "ok so norb was right", "from": "everyone, 11,204 replies", "text": "> FirstGuy: first to say it\n\n> SourceGuy: Source? ...Actually, never mind. I can see it from here.\n\n> Brad_Debunks: he was right about ONE thing",
			"re": [["\"Thank you. I'd like to thank me.\"", "FirstGuy: speech!\nSourceGuy: source?"], ["\"I was right about ALL the things.\"", "Brad_Debunks: birds, bro. you said the birds were cameras.\nTruthHound_88: Say that a little LOUDER, near a bird."], ["Post nothing. Just tip the hat.", "Everyone: nice fedora\n\nThis thread was locked by TruthHound_88."]]})
	if ch >= 4:
		l.append({"title": "The dead mall is NOT DEAD", "from": "TruthHound_88, 3 replies", "text": "The fountain's running. Who's paying the water bill.\n\n> SourceGuy: Source?\n\n> TruthHound_88: The fountain.\n\n> SourceGuy: That's a source, to be fair.",
			"re": [["\"Was that a JOKE, Source Guy?\"", "SourceGuy: Source?\nSourceGuy: ...yes."], ["\"I've got a water bill here.\"", "MOM_55: NORBERT THAT'S OURS. PUT IT BACK ON THE FRIDGE"]]})
	if ch >= 2:
		l.append({"title": "Poll: what are the birds charging on", "from": "TruthHound_88, 6 votes", "text": "Power lines .......... 4 votes\nThe sun .............. 1 vote\nThey're birds ........ 1 vote (DALE)\n\nI can see who voted, Dale.",
			"re": [["Vote again. As \"TruthHound_89\"", "Power lines: 5 votes.\n\nTruthHound_89: I also think this. And I'm taller."], ["Ban Dale", "GasMan_Dale has been banned for 4 minutes.\n\nGasMan_Dale: I'm parked outside, Norbert."]]})
	l.append({"title": "What do you all look like?", "from": "FirstGuy, 88 replies", "text": "> FirstGuy: first. im normal looking\n\n> SourceGuy: 5'11\". (Source: my mother.)\n\n> BelieverInSurface: I HAVE A HEAD, AND ALSO THE REST",
		"re": [["\"Six foot. With the hat.\"", "FirstGuy: how tall is the hat\n\nTruthHound_88: That's personal."], ["\"I'm the one you don't notice.\"", "MOM_55: HE'S IN A CAPE. YOU CAN'T MISS HIM"], ["Post a photo", "Your photo didn't upload. It's 98% thumb."]]})
	l.append({"title": "Tenders: head first or tail first", "from": "TruthHound_88, 412 replies", "text": "Dinosaur shaped. Asking for a friend. The friend's a dinosaur.\n\n> FirstGuy: feet\n\n> SourceGuy: FEET?!\n\n> FirstGuy: i said what i said",
		"re": [["\"Head. So it doesn't have to see.\"", "SourceGuy: That's the nicest thing anybody's ever typed here."], ["Ban FirstGuy for \"feet\"", "FirstGuy: first ban!!"]]})
	return l


# ================================================================ the screen

class Browser extends Mini.Computer:
	var where := "marks"
	var been: Array = [] # [page, how far down it he was, on which link]
	var links: Array = [] # [where it's drawn, where it goes, how far down the page]
	var at_ := -1 # the link he's on, if there's one in sight
	var spot: Array = [0.0, -1] # where he was on it when he went to another tab
	var tab_ := 0
	var talk := -1 # which talk's on
	var with := ""
	var lines: Array = [] # [from him?, words]
	var queue: Array = []
	var next_in := 0.0
	var thought := 0.0 # since there was something to pick: hurrying them along doesn't pick for him
	var say := "" # what he mutters, going out
	var said := ""
	var picks: Array = []
	var load_t := 9.0
	var fresh := true # nothing's been picked on it yet
	var phone := 0.0 # Mom's on the line
	const RAILS := ["DIALING...", "THE NOISE...", "THE OTHER NOISE...", "HERE IT COMES..."]

	func at_home() -> bool: return true

	func begin() -> void:
		if Forum.on() and not robot and not o.apps[0][1].is_empty(): # the story's own comes first
			o.apps[0][1].insert(1 if o.apps[0][1][0].has("act") else 0, Forum.thread())
		if o.has("where"):
			app = 3
			tab_ = 3
			been = o.get("been", [])
			where = o.where
			_visit(o.where, o.get("spot", [0.0, -1]))
			load_t = 9.0
		elif o.has("app"): # back from something he'd opened there
			app = o.app
			row = clampi(int(o.get("row", 0)), 0, maxi(0, items().size() - 1))
			tab_ = app
		elif front == null: return
		elif Porthole.warm == G.chapter:
			front.desk()
			started()
		else: front.boot()

	## What he sat down for opens by itself.
	func started() -> void:
		if not o.has("need"): return
		front.mode = ""
		go_to(0)
		use()

	func waiting(i: int) -> int:
		match i:
			0, 1: return o.apps[i][1].filter(func(q: Dictionary) -> bool: return not G.looked.has("pc_" + q.title)).size()
			3: return Net.MARKS.filter(func(q: Array) -> bool: return G.chapter >= int(q[2]) and not Net.seen(q[0])).size()
			4: return Net.unread()
		return 0

	## Back to the desktop, or up from the chair, if there isn't one.
	func _leave() -> void:
		if front == null: end()
		else: front.desk(app)

	func back() -> void:
		if open or front == null: super()
		else:
			Sound.play("key", -4.0)
			_leave()

	func _visit(id: String, to: Array = [0.0, -1]) -> void:
		if where != id:
			if not been.is_empty() and been[-1][0] == id: to = been.pop_back().slice(1) # a link that says "Back"
			else: been.append([where, scroll, at_])
		where = id
		_open_page(to)
		if id != "marks" and phone == 0.0 and randf() < 0.05 and G.chapter < 7:
			phone = 3.4
			Sound.play("ring", -10.0)

	func _open_page(to: Array) -> void:
		G.looked["web_" + where] = int(G.looked.get("web_" + where, 0)) + 1
		links = []
		at_ = to[1]
		turn_to(to[0])
		load_t = 0.0
		fresh = true
		said = ""

	func _go_back() -> void:
		Sound.play("key", -4.0)
		var b: Array = been.pop_back() if not been.is_empty() else ["marks", 0.0, -1]
		where = b[0]
		_open_page(b.slice(1))

	func go_to(i: int) -> void:
		_hang_up()
		super(i)

	## Back to everybody he knows, on whoever it was.
	func _hang_up() -> void:
		if with != "": row = maxi(0, range(Net.BUDDIES.size()).filter(func(i: int) -> bool: return Net.BUDDIES[i][0] == with).max())
		with = ""
		talk = -1
		picks = []
		queue = []

	func called(i: int) -> String: # and how much there is to read
		var n := waiting(i) if i in [1, 4] else 0
		return str(o.apps[i][0]).get_slice(" (", 0) + (" (%d)" % n if n > 0 else "")

	func use() -> void:
		if app == 0 and open and items()[row].has("act"): where = "" # what's opened from the board comes back to the board
		super()

	func step(dt: float) -> void:
		if app != tab_: # the web keeps his place while he's reading something else
			if tab_ == 3: spot = [scroll, at_]
			tab_ = app
			links = []
			turn_to(spot[0] if app == 3 else 0.0)
			if app == 3: at_ = spot[1]
		if app == 3 and at_ >= 0 and at_ < links.size() and not _shows(at_): at_ = -1
		load_t += dt
		thought += dt
		if phone > 0.0:
			phone = maxf(0.0, phone - dt)
			if phone == 0.0:
				phone = -1.0 # once a sitting
		if talk >= 0 and not queue.is_empty() and picks.is_empty():
			next_in -= dt
			if next_in <= 0.0:
				var q: Variant = queue.pop_front()
				if q is String:
					lines.append([false, q])
					Sound.play("beep", -20.0)
				else:
					picks = q
					row = 0
					thought = 0.0
				next_in = 0.5 + (str(queue[0]).length() * 0.018 if not queue.is_empty() and queue[0] is String else 0.0)
				if queue.is_empty() and picks.is_empty(): _done()

	func _done() -> void:
		G.looked["im_%d" % talk] = 1
		G.nerve = minf(1.0, G.nerve + 0.1)
		Traits.learn("talk", 1.0)

	func _pick(i: int) -> void:
		lines.append([true, picks[i][0]])
		var r: Array = picks[i].slice(1)
		picks = []
		queue = r + queue
		next_in = 1.0
		if queue.is_empty(): _done()

	func _start(who: String) -> void:
		with = who
		talk = Net.open_talk(who)
		lines = []
		picks = []
		queue = []
		if talk >= 0:
			queue = []
			for part: Array in (Net.TALKS[talk] as Array).slice(3):
				if part[0] is String: queue.append_array(part)
				else: queue.append(part)
			next_in = 0.6

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5 or covered():
			return
		if phone > 0.0:
			if e.is_action_pressed("g_use") or e.is_action_pressed("g_back"): get_viewport().set_input_as_handled()
			return
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in o.apps.size():
				if tab(i).has_point(mouse_at(e)):
					go_to(i)
					return
		if app == 4 and with == "" and (e.is_action_pressed("g_right") and row < 4 or e.is_action_pressed("g_left") and row > 3): # there are two columns of them
			row += 4 if row < 4 else -4
			get_viewport().set_input_as_handled()
			Sound.play("key", -10.0)
			return
		var tabs: bool = e.is_action_pressed("g_right") or e.is_action_pressed("g_left") or e.is_action_pressed("g_next") or e.is_action_pressed("g_prev")
		if app < 3 or (tabs and with == "") or (e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT and (shut().has_point(mouse_at(e)) or mouse_at(e).y < screen().position.y + 88)):
			super(e)
			return
		var up: bool = e.is_action_pressed("g_up")
		var down: bool = e.is_action_pressed("g_down")
		var use_: bool = e.is_action_pressed("g_use")
		var hit := -1
		if e is InputEventMouse and load_t >= 0.5:
			for i in links.size():
				if (links[i][0] as Rect2).has_point(mouse_at(e)) and (app == 4 or window().has_point(mouse_at(e))): hit = i
		if e is InputEventMouseMotion:
			if hit >= 0 and app == 3: at_ = hit
			elif hit >= 0: row = hit
			return
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			if app == 3 and _can_go_back() and _back_button().has_point(mouse_at(e)):
				_go_back()
				return
			if hit < 0 and (app == 3 or with == "" or not picks.is_empty()): return
			use_ = true
		elif app == 3 and e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_DOWN, MOUSE_BUTTON_WHEEL_UP]:
			roll((70.0 if e.button_index == MOUSE_BUTTON_WHEEL_DOWN else -70.0) * (e.factor if e.factor > 0.0 else 1.0))
			return
		if e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			if app == 4 and with != "": Sound.play("key", -4.0); _hang_up()
			elif app == 3 and _can_go_back(): _go_back()
			else: Sound.play("key", -4.0); _leave()
			return
		if not (up or down or use_):
			return
		get_viewport().set_input_as_handled()
		Sound.play("key", -10.0)
		if app == 4:
			if with == "":
				if hit >= 0: row = hit
				if up: row = maxi(0, row - 1)
				if down: row = mini(Net.BUDDIES.size() - 1, row + 1)
				if use_: _start(Net.BUDDIES[row][0])
			elif not picks.is_empty():
				if hit >= 0: row = hit
				if up: row = maxi(0, row - 1)
				if down: row = mini(picks.size() - 1, row + 1)
				if use_ and thought > 0.35: _pick(row)
			elif use_ and queue.is_empty(): _hang_up()
			elif use_: next_in = 0.0
			return
		if load_t < 0.5: return
		if hit >= 0: at_ = hit
		if down: _down(far(e))
		if up: _up(far(e))
		if use_ and at_ >= 0 and at_ < links.size(): _follow(links[at_][1])

	## On to the next link if it's here, or nearly. If it isn't, the page rolls a little way towards it.
	func _down(by: float) -> void:
		var n := at_ + 1
		if at_ < 0:
			while n < links.size() and links[n][2] < scroll: n += 1
		var more: float = links[n][2] + 60.0 - scroll - window().size.y if n < links.size() else INF
		if more <= by: at_ = n
		roll(clampf(more, 0.0, by))

	func _up(by: float) -> void:
		var n := at_ - 1
		if at_ < 0:
			n = links.size() - 1
			while n >= 0 and links[n][2] + 36.0 > scroll + window().size.y: n -= 1
		var more: float = scroll - links[n][2] + 24.0 if n >= 0 else INF
		if more <= by: at_ = n
		roll(-clampf(more, 0.0, by))

	func _shows(i: int) -> bool:
		return links[i][2] >= scroll - 4.0 and links[i][2] + 36.0 <= scroll + window().size.y + 4.0

	func _can_go_back() -> bool:
		return not been.is_empty() or where != "marks"

	func _back_button() -> Rect2:
		return Rect2(screen().position + Vector2(18, 93), Vector2(30, 24))

	func _follow(to: String) -> void:
		if to.begins_with("play:"):
			did = to
			end()
		elif to.begins_with("do:"):
			said = Net.act(to.substr(3))
			fresh = true
			if said.begins_with("hat:"):
				did = said
				end()
			Sound.play("tick")
		else:
			_visit(to)

	func window() -> Rect2:
		if app == 3: return Rect2(screen().position + Vector2(14, 122), screen().size - Vector2(28, 164))
		return super() if app < 3 else Rect2()

	func foot() -> String:
		if app == 4:
			return "%s   %s opens   %s goes back" % [tabs_are(), Controls.key("use"), Controls.key("back")] if with == "" else ("%s says it" % Controls.key("use") if not picks.is_empty() else "%s goes back" % Controls.key("back"))
		if app == 3:
			return ("%s clicks   " % Controls.key("use") if at_ >= 0 else "There's more   " if scroll < deep - 1.0 else "") + "%s %s" % [Controls.key("back"), "goes back"] + "   " + tabs_are()
		return super()

	func body(page_: Rect2) -> void:
		if app == 4:
			_people(page_)
			if phone > 0.0: _phone(self, page_)
		elif app < 3: super(page_)
		else:
			var url: String = Net.page(where).url
			draw_rect(Rect2(page_.position, Vector2(page_.size.x, 32)), Color("d8d4c8"))
			if _can_go_back():
				bevel(_back_button(), Color("bcb8ac"))
				middle(_back_button().get_center() + Vector2(0, 8), "<", 26, Color.BLACK, Kit.pc)
			text(page_.position + Vector2(44 if _can_go_back() else 10, 23), "http://" + url if not ":" in url else url, 24, Color("2a2824"), Kit.pc)

	func on_sheet(c: Mini.Sheet) -> void:
		if app < 3:
			super(c)
			return
		_page(c)
		var s := screen()
		if phone > 0.0: _phone(c, Rect2(s.position + Vector2(14, 90), s.size - Vector2(28, 132)))

	func _phone(c: CanvasItem, page_: Rect2) -> void:
		var r := Rect2(page_.get_center() - Vector2(300, 80), Vector2(600, 170))
		c.bevel(r, Color("bcb8ac"))
		c.draw_rect(Rect2(r.position + Vector2(4, 4), Vector2(r.size.x - 8, 28)), Color("8a1a1a"))
		c.draw_string(Kit.pc, r.position + Vector2(14, 26), "CONNECTION LOST", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color.WHITE)
		for q: Array in [[76, "MOM HAS PICKED UP THE PHONE", 32, "1a1a22"], [112, ["\"Carol? It's Barb. He's on the computer.\"", "\"No, he's doing the SKY, Carol.\"", "\"Hello? Why's it screaming?\"", "\"All right. I'll let him have it back.\""][clampi(int((3.4 - phone) / 0.85), 0, 3)], 26, "3a3a44"]]:
			c.draw_string(Kit.pc, r.position + Vector2(300 - Kit.pc.get_string_size(q[1], HORIZONTAL_ALIGNMENT_LEFT, -1, q[2]).x / 2, q[0]), q[1], HORIZONTAL_ALIGNMENT_LEFT, -1, q[2], Color(q[3]))

	func _page(on: Mini.Sheet) -> void:
		links = []
		var p := Net.page(where)
		var view := window()
		if load_t < 0.5: # the good old days
			on.draw_rect(view, Color("f2efe2"))
			on.middle(view.get_center(), RAILS[clampi(int(load_t * 8), 0, 3)], 32, Color("4a4a4a"))
			on.draw_rect(Rect2(view.get_center() + Vector2(-160, 24), Vector2(320, 18)), Color("8a867a"), false, 2)
			on.draw_rect(Rect2(view.get_center() + Vector2(-157, 27), Vector2(314 * load_t * 2.0, 12)), Color("23306e"))
			return
		on.draw_rect(view, Color(p.bg))
		Websites.paper(on, where, view, seen, t)
		var h := _lay(on, p, p.b, Rect2(view.position + Vector2(26, 10 - seen), Vector2(view.size.x - 64, 0)))
		_fits(h + 24)
		on.draw_rect(Rect2(view.position, Vector2(view.size.x, 2)), Color("8a867a"))
		_side(on, view)
		if at_ >= links.size(): at_ = -1
		if at_ < 0 and (fresh or scroll == 0.0 or scroll == deep): # the first one in sight
			for i in links.size():
				if _shows(i):
					at_ = i
					break
		fresh = false

	## One block under another, as wide as `r`. Says how tall they all came to. With no `on`, it's only measuring.
	func _lay(on: Mini.Sheet, p: Dictionary, l: Array, r: Rect2) -> float:
		var view := window()
		var x := r.position.x
		var w := r.size.x
		var cx := x + w / 2
		var from := r.position.y
		var y := from
		var ink := Color(p.get("ink", "2a2824"))
		for b: Array in l:
			var h := 0.0
			match b[0]:
				"top":
					h = b[1] + 14.0
					if on and _in(y, h, view): Websites.top(on, where, Rect2(view.position.x, y - 8, view.size.x - 12, b[1]), t)
				"h":
					h = 50.0
					if on and _in(y, h, view): on.text(Vector2(x, y + 38), b[1], fit(Kit.pc, b[1], 38, w), Color(b[2]))
				"c":
					var px := _within(b[1], b[3] if b.size() > 3 else 27, w)
					h = px * 1.25 + 4
					if on and _in(y, h, view): on.middle(Vector2(cx, y + px), b[1], px, Color(b[2]))
				"p":
					var para := _para(b[1], w, 29)
					h = para.get_size().y + 16
					if on and _in(y, h, view): _write(on, para, Vector2(x, y), ink)
				"says":
					var para := _para(b[2], w - 86, 28)
					h = para.get_size().y + 56
					if on and _in(y, h, view):
						var box := Rect2(x + 62, y, w - 62, h - 12)
						on.draw_rect(box, Color(ink, 0.1))
						on.draw_rect(Rect2(box.position, Vector2(4, box.size.y)), Color(ink, 0.5))
						_poster(Vector2(x, y + 2), 46.0, b[1], on)
						on.text(Vector2(x + 78, y + 27), b[1], 25, ink.lerp(Color("3a7ac8"), 0.35))
						_write(on, para, Vector2(x + 78, y + 32), ink)
				"box":
					h = _lay(null, p, b[2], Rect2(x + 18, y + 8, w - 36, 0)) + 24
					if on and _in(y, h, view):
						on.draw_rect(Rect2(x + 5, y + 5, w, h - 14), Color(0, 0, 0, 0.18))
						on.draw_rect(Rect2(x, y, w, h - 14), Color(b[1]))
						on.draw_rect(Rect2(x, y, w, h - 14), Color(ink, 0.45), false, 2)
					if on: _lay(on, p, b[2], Rect2(x + 18, y + 8, w - 36, 0))
				"cols":
					var left := roundf((w - 26) * float(b[1]))
					h = maxf(_lay(on, p, b[2], Rect2(x, y, left, 0)), _lay(on, p, b[3], Rect2(x + left + 26, y, w - 26 - left, 0)))
				"menu":
					h = b[1].size() * 38.0 + 10
					if on and _in(y, h, view):
						for i in b[1].size():
							var q: Array = b[1][i]
							var wide := Kit.pc.get_string_size(q[1], HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x
							var px := _within(q[0], 28, w - wide - 16)
							on.text(Vector2(x, y + 28 + i * 38), q[0], px, ink)
							on.text(Vector2(x + w - wide, y + 28 + i * 38), q[1], 28, ink.lerp(Color("c86a10"), 0.45) if Color(p.bg).get_luminance() > 0.4 else Color("ffd84a"))
							on.draw_rect(Rect2(x, y + 36 + i * 38, w, 1), Color(ink, 0.25))
				"ranks":
					h = b[1].size() * 50.0 + 8
					if on and _in(y, h, view):
						for i in b[1].size():
							var q: Array = b[1][i]
							var up: float = y + i * 50
							var much := "%.1f" % q[1]
							on.text(Vector2(x, up + 25), q[0], _within(q[0], 28, w - 70), ink)
							on.text(Vector2(x + w - Kit.pc.get_string_size(much, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x, up + 25), much, 28, ink)
							on.draw_rect(Rect2(x, up + 31, w, 11), Color(ink, 0.18))
							on.draw_rect(Rect2(x, up + 31, w * float(q[1]) / 10.0 * minf(1.0, load_t - 0.4), 11), Color(p.get("btn", ["c86a10"])[0]))
				"a":
					h = 54.0
					if on:
						var n := links.size()
						var q := Rect2(x, y, w, 46)
						links.append([q, b[2], y + seen - view.position.y])
						if _in(y, h, view): _button(on, p, b, q, n == at_)
				"hr":
					h = 22.0
					if on and _in(y, h, view): on.draw_rect(Rect2(x, y + 9, w, 3), Color(ink, 0.35))
				"run":
					h = 46.0
					if on and _in(y, h, view):
						var c: Array = p.get("run", ["c82a2a", "ffe040"])
						on.draw_rect(Rect2(x, y + 2, w, 36), Color(c[0]))
						var tw := Kit.pc.get_string_size(b[1] + "    ***    ", HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x
						for k in ceili(w / tw) + 1: _clip(on, b[1] + "    ***    ", x - fmod(t * 110.0, tw) + k * tw, y + 29, x, x + w, Color(c[1]))
				"count":
					h = 58.0
					if on and _in(y, h, view):
						var s := "%06d" % int(b[1])
						for i in 6:
							on.draw_rect(Rect2(cx - 96 + i * 32, y + 6, 30, 42), Color.BLACK)
							on.middle(Vector2(cx - 81 + i * 32, y + 39), s[i], 36, Color("ff5a3a"))
				"pic":
					h = float(b[2]) + 18
					if on and _in(y, h, view):
						var q := Rect2(cx - minf(w, 620) / 2, y + 4, minf(w, 620), b[2])
						WebPics.draw(on, b[1], q, t)
						on.draw_rect(q, Color(ink, 0.8), false, 3)
			y += h
		return y - from

	## A link, as a button of whatever kind they've got there. In his bookmarks it's a line of its own.
	func _button(on: Mini.Sheet, p: Dictionary, b: Array, r: Rect2, me: bool) -> void:
		var tag: String = b[3] if b.size() > 3 else ""
		var room := r.size.x - 40 - (90 if tag != "" else 0) - (40 if me else 0)
		if p.has("btn"):
			var c := Color(p.btn[0])
			on.bevel(r, c.lightened(0.12) if me else c)
			if me: on.draw_rect(r.grow(3), Color("ffe08a") if Color(p.bg).get_luminance() < 0.5 else Color("1a1a22"), false, 4)
			on.text(r.position + Vector2(18, 32), b[1], _within(b[1], 29, room), Color(p.btn[1]))
		else:
			on.draw_rect(r, Color("23306e") if me else Color("e6e1d0"))
			if where == "marks":
				var to := Net.page(b[2])
				var c := Color(to.get("btn", [to.bg])[0]) if b[2] != "bidbarn" else Color("b8322a")
				on.draw_rect(Rect2(r.position + Vector2(8, 7), Vector2(32, 32)), c)
				on.middle(r.position + Vector2(24, 32), str(to.url).get_slice("//", str(to.url).get_slice_count("//") - 1).trim_prefix("www.").left(1).to_upper(), 28, Color.WHITE if c.get_luminance() < 0.5 else Color("1a1a22"))
			on.text(r.position + Vector2(54 if where == "marks" else 18, 32), b[1], _within(b[1], 29, room - 36), Color.WHITE if me else Color("1a2a8a"))
		if tag != "":
			var q := Rect2(r.end - Vector2(92 + (40 if me else 0), 38), Vector2(78, 30))
			on.draw_rect(q, Color("c8322a"))
			on.middle(q.get_center() + Vector2(0, 9), tag, 25, Color.WHITE)
		if me: on.text(r.position + Vector2(r.size.x - 38, 32), Controls.tidy(Controls.key("use")), 25, Color(p.btn[1]) if p.has("btn") else Color.WHITE)

	var paras := {} # what's been put in lines already: [words, how wide, how big] -> the lines

	func _para(words: String, w: float, px: int) -> TextParagraph:
		var k := [words, int(w), px, Settings.large]
		if not paras.has(k):
			var l := TextParagraph.new()
			l.width = w
			l.add_string(words, Kit.pc, px)
			paras[k] = l
		return paras[k]

	func _write(on: Mini.Sheet, l: TextParagraph, at: Vector2, ink: Color) -> void:
		for i in l.get_line_count():
			var h := l.get_line_size(i).y
			if _in(at.y, h, window()): l.draw_line(on.get_canvas_item(), at, i, ink)
			at.y += h

	## As big as it can be, up to `px`, on one line of that width.
	func _within(s: String, px: int, w: float) -> int:
		while px > 18 and Kit.pc.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > w: px -= 1
		return px

	func _in(y: float, h: float, view: Rect2) -> bool:
		return y < view.end.y and y + h > view.position.y

	func _clip(on: Mini.Sheet, s: String, x0: float, y: float, a: float, b: float, col: Color) -> void: # moving words, cut off at the edges
		var x := x0
		for c in s:
			var cw := Kit.pc.get_string_size(c, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x
			if x >= a and x + cw <= b: on.draw_string(Kit.pc, Vector2(x, y), c, HORIZONTAL_ALIGNMENT_LEFT, -1, 28, col)
			x += cw

	## A picture for whoever it is, once he's met them. Till then it's the one they've picked themselves, or a question mark.
	func _face(at: Vector2, big: float, who: String) -> void:
		var n: String = {"mom": "Mom", "kiran": "Kiran", "brad": "Brad", "gus": "Gus", "quill": "Ms. Quill", "zib": "Zib"}.get(who, "")
		var nick: String = Net.BUDDIES.filter(func(q: Array) -> bool: return q[0] == who)[0][1]
		if not shown.has(who): shown[who] = Art.face(n, {}) if n == "Mom" or n != "" and n in Dossier.met() else Art.avatar(nick)
		var r := Rect2(at, Vector2(big, big))
		draw_rect(r.grow(3), Color("4a463c"))
		if shown[who]: draw_texture_rect(shown[who], r, false)
		else:
			draw_rect(r, Color("6a6a7c"))
			middle(at + Vector2(big / 2, big * 0.76), "?", int(big * 0.75), Color.WHITE, Kit.pc)

	func _round(r: Rect2, c: Color) -> void:
		var st := StyleBoxFlat.new()
		st.bg_color = c
		st.set_corner_radius_all(12)
		st.anti_aliasing = false
		draw_style_box(st, r)

	const BUBBLE := 610.0

	func _tall(words: String) -> float: return Kit.pc.get_multiline_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, BUBBLE, 30).y + 22.0

	## What somebody's said, on their side of it.
	func _bubble(at: Vector2, words: String, mine: bool, c: Color) -> void:
		var box := Kit.pc.get_multiline_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, BUBBLE, 30)
		var w := box.x + 32
		var r := Rect2(at.x - (w if mine else 0.0), at.y, w, box.y + 14)
		_round(r, c)
		var x := r.end.x if mine else r.position.x
		var d := 1.0 if mine else -1.0
		draw_colored_polygon([Vector2(x - d * 12, at.y + 14), Vector2(x + d * 12, at.y + 23), Vector2(x - d * 12, at.y + 34)], c)
		draw_multiline_string(Kit.pc, r.position + Vector2(16, 33), words, HORIZONTAL_ALIGNMENT_LEFT, BUBBLE, 30, -1, Color.WHITE if mine else Color("221a22"))

	func _people(p: Rect2) -> void:
		links = []
		draw_rect(p, Color("fbf6f2"))
		if with == "":
			for i in Net.BUDDIES.size():
				var b: Array = Net.BUDDIES[i]
				var r := Rect2(p.position + Vector2((i / 4) * 506, (i % 4) * 127), Vector2(506, 126))
				links.append([r, b[0]])
				var on := i == row
				var new_ := Net.open_talk(b[0]) >= 0
				draw_rect(r.grow(-1), Color("23306e") if on else Color("f1eadf"))
				_face(r.position + Vector2(18, 17), 92.0, b[0])
				draw_circle(r.position + Vector2(110, 107), 11, Color.WHITE)
				draw_circle(r.position + Vector2(110, 107), 8, Color("3ac85a") if new_ else Color("a8a498"))
				text(r.position + Vector2(132, 54), b[1], 32, Color.WHITE if on else Color(b[2]), Kit.pc)
				var word: String = "Wants to talk" if new_ else b[3]
				text(r.position + Vector2(132, 88), word, fit(Kit.pc, word, 26, 366), Color("ffe08a") if on else Color("a02020") if new_ else Color("5a564a"), Kit.pc)
			return
		var b: Array = Net.BUDDIES.filter(func(q: Array) -> bool: return q[0] == with)[0]
		var over_ := talk < 0 or picks.is_empty() and queue.is_empty()
		draw_rect(Rect2(p.position, Vector2(214, p.size.y)), Color(b[2]).lerp(Color.WHITE, 0.72))
		_face(p.position + Vector2(21, 20), 172.0, with)
		middle(p.position + Vector2(107, 230), b[1], fit(Kit.pc, b[1], 27, 200), Color(b[2]).darkened(0.45), Kit.pc)
		draw_multiline_string(Kit.pc, p.position + Vector2(12, 262), b[3] if over_ else "Here", HORIZONTAL_ALIGNMENT_CENTER, 190, 25, 3, Color("4a3a40"))
		if talk < 0:
			var c := p.position.x + 214 + (p.size.x - 214) / 2
			middle(Vector2(c, p.get_center().y), "Nothing new to say.", 34, Color("4a463c"), Kit.pc)
			middle(Vector2(c, p.get_center().y + 38), "That's never stopped me. But still.", 27, Color("6a665a"), Kit.pc)
			return
		var x := p.position.x + 242
		var typing := picks.is_empty() and not queue.is_empty() and queue[0] is String
		var room := p.size.y - 28 - (picks.size() * 54 + 12 if not picks.is_empty() else 54)
		var from := lines.size()
		while from > 0 and _tall(lines[from - 1][1]) <= room: # as many of the last ones as there's room for
			from -= 1
			room -= _tall(lines[from][1])
		var y := p.position.y + 16
		for l: Array in lines.slice(from):
			_bubble(Vector2(p.end.x - 26 if l[0] else x, y), l[1], l[0], Color("23306e") if l[0] else Color(b[2]).lerp(Color.WHITE, 0.8))
			y += _tall(l[1])
		if typing:
			_round(Rect2(x, y, 92, 44), Color(b[2]).lerp(Color.WHITE, 0.8))
			for i in 3: draw_circle(Vector2(x + 24 + i * 22, y + 23 - 6.0 * maxf(0.0, sin(t * 8.0 - i * 0.9))), 6, Color(b[2]))
		elif picks.is_empty() and queue.is_empty(): text(Vector2(x, p.end.y - 16), b[1] + " has signed off.", 26, Color("6a665a"), Kit.pc)
		for i in picks.size():
			var r := Rect2(x - 12, p.end.y - (picks.size() - i) * 54 - 6, p.end.x - x - 6, 48)
			links.append([r, ""])
			_say(r, picks[i][0], i == row)


# ================================================================ pictures

class Pic:
	static func hat(c: CanvasItem, at: Vector2, k: float, kind: String, col: Color) -> void:
		var band := Color("8a2f36")
		match kind:
			"fedora", "trilby":
				var b := 1.0 if kind == "fedora" else 0.66
				_oval(c, at, Vector2(66 * b, 13 if kind == "fedora" else 10) * k, col.darkened(0.25))
				c.draw_colored_polygon([at + Vector2(-34, -2) * k, at + Vector2(-29, -44) * k, at + Vector2(-12, -52) * k, at + Vector2(0, -44) * k, at + Vector2(12, -52) * k, at + Vector2(29, -44) * k, at + Vector2(34, -2) * k], col)
				c.draw_colored_polygon([at + Vector2(-34, -2) * k, at + Vector2(-32.5, -15) * k, at + Vector2(32.5, -15) * k, at + Vector2(34, -2) * k], band)
				if kind == "trilby": # turned up at the back
					c.draw_colored_polygon([at + Vector2(-44, 0) * k, at + Vector2(-50, -13) * k, at + Vector2(-32, 2) * k], col.darkened(0.25))
			"bowler":
				_oval(c, at, Vector2(48, 9) * k, col.darkened(0.25))
				_oval(c, at + Vector2(0, -22) * k, Vector2(32, 26) * k, col)
				c.draw_rect(Rect2(at + Vector2(-33, -12) * k, Vector2(66, 9) * k), band)
			"cone":
				c.draw_rect(Rect2(at + Vector2(-36, -4) * k, Vector2(72, 9) * k), Color("e06a20"))
				c.draw_colored_polygon([at + Vector2(-24, -4) * k, at + Vector2(-5, -70) * k, at + Vector2(5, -70) * k, at + Vector2(24, -4) * k], Color("ff7a2a"))
				c.draw_colored_polygon([at + Vector2(-17, -28) * k, at + Vector2(-12, -44) * k, at + Vector2(12, -44) * k, at + Vector2(17, -28) * k], Color.WHITE)
			"pie":
				c.draw_colored_polygon([at + Vector2(-46, -20) * k, at + Vector2(-34, 4) * k, at + Vector2(34, 4) * k, at + Vector2(46, -20) * k], Color("b8b8c0"))
				_oval(c, at + Vector2(0, -21) * k, Vector2(47, 13) * k, Color("d89a4a"))
				for i in 3: c.draw_line(at + Vector2(-14 + i * 14, -28) * k, at + Vector2(-10 + i * 10, -16) * k, Color("8a3a3a"), 3 * k)
			"cat":
				_oval(c, at + Vector2(0, -14) * k, Vector2(50, 20) * k, Color("d8883a"))
				_oval(c, at + Vector2(-34, -30) * k, Vector2(18, 16) * k, Color("d8883a"))
				for q: float in [-46.0, -28.0]: c.draw_colored_polygon([at + Vector2(q, -40) * k, at + Vector2(q + 4, -56) * k, at + Vector2(q + 11, -42) * k], Color("d8883a"))
				for q: float in [-40.0, -29.0]: c.draw_line(at + Vector2(q - 3, -31) * k, at + Vector2(q + 3, -31) * k, Color("3a2a1a"), 2 * k)
			"lamp":
				c.draw_colored_polygon([at + Vector2(-42, 2) * k, at + Vector2(-20, -50) * k, at + Vector2(20, -50) * k, at + Vector2(42, 2) * k], Color("f0d8a0"))
				for i in 5: c.draw_line(at + Vector2(-34 + i * 17, 2) * k, at + Vector2(-16 + i * 8, -50) * k, Color("c8a860"), 2)
			"saucer":
				_oval(c, at + Vector2(0, -24) * k, Vector2(24, 20) * k, Color("a0f0e0"))
				_oval(c, at + Vector2(0, -12) * k, Vector2(62, 14) * k, Color("9aa4ac"))
				for i in 4: c.draw_circle(at + Vector2(-36 + i * 24, -10) * k, 4 * k, Color("ffe08a"))
			"pan":
				c.draw_rect(Rect2(at + Vector2(34, -16) * k, Vector2(50, 8) * k), Color("2a2a2e"))
				c.draw_colored_polygon([at + Vector2(-42, -20) * k, at + Vector2(-32, 2) * k, at + Vector2(32, 2) * k, at + Vector2(42, -20) * k], Color("3a3a40"))

	static func _oval(c: CanvasItem, at: Vector2, r: Vector2, col: Color) -> void:
		var pts := PackedVector2Array()
		for i in 28: pts.append(at + Vector2(cos(i * TAU / 28), sin(i * TAU / 28)) * r)
		c.draw_colored_polygon(pts, col)

	static func _tender(c: CanvasItem, at: Vector2, k: float, turn := 0.0) -> void:
		c.draw_set_transform(at, turn)
		_oval(c, Vector2.ZERO, Vector2(46, 21) * k, Color("a8641c"))
		_oval(c, Vector2(0, -3) * k, Vector2(43, 18) * k, Color("d8923a"))
		for i in 11: _oval(c, Vector2(cos(i * 2.4) * (8 + i * 2.7), sin(i * 2.4) * (3 + i * 1.1) - 3) * k, Vector2(6, 4) * k, Color("e8ac58") if i % 2 else Color("bc7628"))
		c.draw_set_transform(Vector2.ZERO)

	static func _cow(c: CanvasItem, at: Vector2, k: float, turn: float) -> void:
		c.draw_set_transform(at, turn, Vector2(k, k))
		for x: float in [-44.0, -26.0, 24.0, 42.0]: c.draw_rect(Rect2(x - 5, 16, 10, 34), Color("e8e4dc"))
		_oval(c, Vector2.ZERO, Vector2(62, 30), Color("f0ece4")); _oval(c, Vector2(-20, -6), Vector2(20, 14), Color("2a2420")); _oval(c, Vector2(30, 6), Vector2(14, 10), Color("2a2420"))
		_oval(c, Vector2(66, -22), Vector2(20, 17), Color("f0ece4")); _oval(c, Vector2(78, -14), Vector2(12, 9), Color("e8a8a8")); c.draw_circle(Vector2(66, -27), 3.5, Color.BLACK)
		c.draw_line(Vector2(54, -36), Vector2(48, -48), Color("c8b890"), 5); c.draw_line(Vector2(74, -38), Vector2(80, -49), Color("c8b890"), 5)
		c.draw_set_transform(Vector2.ZERO)


# ================================================================ games

static func play(which: String) -> Mini:
	match which:
		"hats": return Hats.new()
		"popups": return Popups.new()
		"flame": return Flame.new()
		"bid0": return Bid.new({"id": "won_hat54", "what": "HAT, 1954. ONE CAREFUL HEAD", "pic": "fedora", "start": 9, "wild": 0.5})
		"bid1": return Bid.new({"id": "won_string", "what": "BOX OF STRING (MIXED)", "pic": "pie", "start": 4, "wild": 0.8})
		"bid2": return Bid.new({"id": "won_rock", "what": "\"MOON ROCK\"", "pic": "saucer", "start": 14, "wild": 1.2})
		"forum": return Forum.Desk.new({})
		"realm": return Realm.Hall.new({})
		"snipe": return Bid.new({"id": "", "what": "STRATOLINER, 1958. ONE OWNER. ONE HEAD", "pic": "fedora", "start": 38, "wild": 1.0, "cursed": true})
	return Mini.new()


class Hats extends Mini:
	## Is it a fedora? Left for fedora, up for trilby, right for neither.
	const ASK := [["fedora", "That's a fedora. The brim's a porch."], ["trilby", "Trilby. Narrow. Proud. Misunderstood."], ["pie", "That's a pie. Somebody's WEARING a pie."], ["bowler", "Bowler. For men who say \"hm\"."], ["cat", "That's a cat. It's asleep. Don't move."], ["lamp", "That's a lamp. That's how Steve got in."], ["cone", "That's a cone. It's keeping something out."], ["saucer", "That's a CRAFT! That's an actual... it's gone."], ["pan", "That's a pan. I've worn it. I don't recommend it."]]
	var deal: Array = []
	var i := 0
	var good := 0
	var left := 4.0
	var show_ := 0.0
	var was := false
	const TINTS := ["2c2a32", "7a5a3a", "5a6a4a", "8a8a94", "6a3a3a"]

	func matters() -> int: return 2

	func begin() -> void:
		for k in 10:
			var a: Array = ASK[0] if k % 3 == 0 else ASK[1] if k % 3 == 1 else ASK[2 + randi() % 7]
			deal.append([a, Color(TINTS[randi() % 5])])
		deal.shuffle()

	func auto() -> void:
		if show_ <= 0.0 and i < deal.size(): answer({"fedora": 0, "trilby": 1}.get(deal[i][0][0], 2))

	func step(dt: float) -> void:
		if t < 0.6: return
		if show_ > 0.0:
			show_ -= dt
			if show_ <= 0.0:
				i += 1
				left = maxf(1.6, 4.0 - i * 0.25)
				if i >= deal.size():
					i = deal.size() - 1
					G.looked["brimbest"] = maxi(good, int(G.looked.get("brimbest", 0)))
					end(good / 10.0, 1.6)
					show_ = 99.0
			return
		left -= dt
		if left <= 0.0: answer(-1)

	func answer(k: int) -> void:
		was = k == int({"fedora": 0, "trilby": 1}.get(deal[i][0][0], 2))
		if was: good += 1
		Sound.play("good" if was else "bad", -4.0)
		show_ = 0.35 if robot else 1.5

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or show_ > 0.0: return
		for q: Array in [["g_left", 0], ["g_up", 1], ["g_right", 2]]:
			if e.is_action_pressed(q[0]):
				get_viewport().set_input_as_handled()
				answer(q[1])
				return
		if e is InputEventMouseButton and e.pressed:
			for k in 3:
				if slot(k).has_point(mouse_at(e)): answer(k); return

	func slot(k: int) -> Rect2:
		return Rect2(area.position + Vector2(60 + k * 260, 400), Vector2(240, 70))

	func _draw() -> void:
		frame("THE BRIMWATCH EXAM", "Left, up, right. Look at the brim.")
		var a: Array = deal[i]
		draw_rect(Rect2(area.position + Vector2(200, 70), Vector2(480, 260)), Color("d8d0b8"))
		Pic.hat(self, area.position + Vector2(440, 260), 2.6, a[0][0], a[1])
		bar(area.position + Vector2(200, 338), 480, left / maxf(1.6, 4.0 - i * 0.25), UI.AMBER)
		for k in 3:
			draw_rect(slot(k), Color("24352d")); draw_rect(slot(k), UI.GREEN, false, 2)
			middle(slot(k).get_center() + Vector2(0, 9), ["< FEDORA", "^ TRILBY", "NEITHER >"][k], 27, UI.TEXT, Kit.bold)
		if show_ > 0.0:
			middle(area.position + Vector2(440, 382), a[0][1] if show_ < 50 else ("PERFECT. They're sending a certificate." if good == 10 else "%d of 10. %s" % [good, "I taught them half of this." if good > 6 else "The light was bad."]), 25, UI.GREEN if was else Net.RED if show_ < 50 else UI.AMBER, Kit.bold)
		text(area.position + Vector2(760, 40), "%d of 10" % good, 26, UI.AMBER, Kit.bold)


class Popups extends Mini:
	## Offers come up faster than anybody could want a mattress. Press the way the top one points, or click its cross.
	const SAY := ["YOU ARE THE 1,000,000th SLEEPER", "HOT SINGLE BEDS IN YOUR AREA", "YOUR PILLOW IS OUT OF DATE", "ARE YOU SURE YOU WANT TO CLOSE?", "ARE YOU SURE YOU'RE SURE?", "BUY ONE, GET NINE", "IT'S LUMPY. IT'S LOVELY", "THE KING HAS SEEN YOUR BED", "FREE SPRING! (ONE SPRING)", "CLOSE THIS TO OPEN ANOTHER", "DOCTORS HATE LYING DOWN", "WHY ARE YOU STILL AWAKE?", "CONGRATULATIONS! MATTRESS!", "THIS ISN'T A POPUP. LOOK CLOSER", "YOUR COMPUTER MAY BE FIRM", "HELP. I'M IN THE SPRINGS"]
	const WAYS := ["g_left", "g_up", "g_right", "g_down"]
	var stack: Array = [] # [place, way, words, tint, age]
	var next := 0.4
	var shut_ := 0
	var made := 0
	var running := 0
	const ALL := 26
	const FULL := 8

	func matters() -> int: return 2

	func spawn() -> void:
		made += 1
		stack.append([Vector2(randf_range(40, 420), randf_range(70, 300)), randi() % 4, Fresh.of(SAY), Color.from_hsv(randf(), 0.5, 0.95), 0.0])
		Sound.play("tick", -4.0)

	func auto() -> void:
		if not stack.is_empty(): press(stack.back()[1])

	func step(dt: float) -> void:
		if ended: return
		for s: Array in stack: s[4] += dt
		next -= dt
		if next <= 0.0 and made < ALL:
			spawn()
			next = maxf(0.34, 1.15 - made * 0.035) * Settings.by(1.3, 1.0)
		if stack.size() >= FULL:
			_out(false)
		elif made >= ALL and stack.is_empty():
			_out(true)

	func _out(won: bool) -> void:
		G.looked["popbest"] = maxi(shut_, int(G.looked.get("popbest", 0)))
		Sound.play("win" if won else "bad")
		stack.append([Vector2(170, 180), 0, "YOU'VE BOUGHT NOTHING. HOW?" if won else "YOU'VE BOUGHT A MATTRESS", Color("ffe060"), 0.0])
		end(1.0 if won else 0.3, 1.8)

	func press(way: int) -> void:
		if stack.is_empty(): return
		if stack.back()[1] == way:
			stack.pop_back()
			shut_ += 1
			running += 1
			if running % 10 == 0: poof(area.position + Vector2(440, 250), "%d IN A ROW" % running, UI.AMBER, 20, "paper")
			Sound.play("key", -2.0, 1.0 + minf(running, 20) * 0.02)
		else:
			running = 0
			Sound.play("bad", -8.0)
			if made < ALL + 6: spawn()

	func box(s: Array) -> Rect2:
		return Rect2(area.position + s[0], Vector2(400, 150))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5: return
		for k in 4:
			if e.is_action_pressed(WAYS[k]):
				get_viewport().set_input_as_handled()
				press(k)
				return
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in range(stack.size() - 1, -1, -1):
				var r := box(stack[i])
				if Rect2(r.end.x - 40, r.position.y, 40, 36).has_point(mouse_at(e)):
					stack.remove_at(i); shut_ += 1; Sound.play("key", -2.0)
					return
				if r.has_point(mouse_at(e)): return

	func _draw() -> void:
		frame("MATTRESS KINGDOM", "Press the way the top one points. Don't let them pile up.")
		draw_rect(Rect2(area.position + Vector2(20, 56), area.size - Vector2(40, 100)), Color("2f6f74"))
		for i in stack.size():
			var s: Array = stack[i]
			var r := box(s)
			var top := i == stack.size() - 1
			var k := clampf(s[4] * 8, 0.3, 1.0)
			r = Rect2(r.get_center() - r.size * k / 2, r.size * k)
			draw_rect(Rect2(r.position + Vector2(6, 6), r.size), Color(0, 0, 0, 0.35))
			draw_rect(r, (s[3] as Color) if top else (s[3] as Color).darkened(0.35)); draw_rect(r, Color.WHITE if top else Color("5a5a5a"), false, 3)
			if k < 1.0: continue
			draw_rect(Rect2(r.position + Vector2(3, 3), Vector2(r.size.x - 6, 32)), Color("23306e") if top else Color("4a4a5a"))
			text(r.position + Vector2(12, 27), "SPECIAL OFFER", 24, Color.WHITE, Kit.pc)
			draw_rect(Rect2(r.end.x - 38, r.position.y + 6, 30, 26), Color("d8d4c8")); middle(Vector2(r.end.x - 23, r.position.y + 28), "x", 26, Color.BLACK, Kit.pc)
			middle(r.position + Vector2(200, 72), s[2], 25, Color("1a1a22"), Kit.pc)
			if top and not ended:
				var c := r.position + Vector2(200, 112)
				var d: Vector2 = [Vector2.LEFT, Vector2.UP, Vector2.RIGHT, Vector2.DOWN][s[1]]
				var side := d.orthogonal()
				draw_colored_polygon([c + d * 26, c + side * 20, c - side * 20], Color("a01030")); draw_line(c, c - d * 24, Color("a01030"), 13)
		text(area.position + Vector2(690, 40), "Closed: %d" % shut_, 24, UI.AMBER, Kit.bold)
		for i in FULL: draw_rect(Rect2(area.position + Vector2(470 + i * 24, 24), Vector2(18, 14)), Net.RED if i < stack.size() else Color("33383c"))


class Flame extends Mini:
	## The comments under Brad's video. Everything anybody's ever typed has exactly one correct answer.
	const ANSWERS := [["\"ok.\"", "for SHOUTING"], ["40 LINKS", "for \"source?\""], ["\"She says hi.\"", "for your mom"], ["LOCK IT", "for \"first\""]]
	const POSTS := [
		[0, "THE EARTH IS A SHAPE AND I'LL FIGHT YOU"], [0, "WAKE UP. IT'S TWO IN THE AFTERNOON"], [0, "NOBODY ASKED!!! (I ASKED)"], [0, "MY CAPS LOCK IS STUCK BUT ALSO I'M ANGRY"], [0, "HATS ARE JUST HAIR FOR COWARDS"], [0, "GAS! IT WAS GAS! LET IT GO!"],
		[1, "source?"], [1, "do you have a source for that source"], [1, "citation needed. for the hat"], [1, "interesting. says who"], [1, "link or it didn't happen"], [1, "peer reviewed? by which peer? you don't have one"],
		[2, "does your mom know you're on here"], [2, "your mom follows me and she's lovely"], [2, "go ask your mom about the lights lol"], [2, "your mom liked this comment"], [2, "saw your mom bowling. respect"], [2, "tell your mom thanks for the casserole"],
		[3, "first"], [3, "second"], [3, "first (edit: aw)"], [3, "who's watching in 2041"], [3, "like if you're breathing"], [3, "first to say first"]]
	const WAYS := ["g_left", "g_up", "g_right", "g_down"]
	var now_: Array = []
	var last := ""
	var left := 5.0
	var full := 5.0
	var run := 0
	var hurt := 0
	var glow := 0.0
	const GOAL := 24

	func matters() -> int: return 2

	func begin() -> void:
		deal()

	func deal() -> void:
		var q := now_
		while q == now_: q = POSTS[randi() % POSTS.size()]
		now_ = q
		full = maxf(1.25, 4.4 - run * 0.15) * Settings.by(1.5, 1.0)
		left = full

	func auto() -> void:
		press(now_[0])

	func step(dt: float) -> void:
		glow = maxf(0.0, glow - dt * 3)
		if ended or t < 0.8: return
		left -= dt
		if left <= 0.0: _miss("He's gone quiet, folks!")

	func _miss(why: String) -> void:
		hurt += 1
		last = why
		Sound.play("bad", -4.0)
		if hurt >= 3: _out()
		else: deal()

	func _out() -> void:
		G.looked["flamebest"] = maxi(run, int(G.looked.get("flamebest", 0)))
		end(minf(1.0, run / 12.0), 2.0)

	func press(k: int) -> void:
		if ended: return
		if k != now_[0]:
			_miss(["You \"ok\"ed THAT?", "Forty links. For what?", "Your mom doesn't say hi.", "You've locked the wrong thread."][k])
			return
		run += 1
		glow = 1.0
		poof(area.position + Vector2(440, 150), "%d WON" % run if run % 6 == 0 else "", UI.AMBER if run % 6 == 0 else UI.GREEN, 18 if run % 6 == 0 else 5)
		Sound.play("key", 0.0)
		last = [["They've deleted their account.", "Devastating.", "He's typing. He's stopped."], ["They're reading all forty.", "Link nineteen got them.", "One of them was a recipe."], ["She does say hi.", "They've said hi back.", "Now they're all chatting. It's lovely."], ["Locked. Swept. Mopped.", "Peace has been restored.", "And stay first."]][k][randi() % 3]
		if run >= GOAL: _out()
		else: deal()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8: return
		for k in 4:
			if e.is_action_pressed(WAYS[k]):
				get_viewport().set_input_as_handled(); press(k); return
		if e is InputEventMouseButton and e.pressed:
			for k in 4:
				if slot(k).has_point(mouse_at(e)): press(k); return

	func slot(k: int) -> Rect2:
		return Rect2(area.get_center() + [Vector2(-400, 90), Vector2(-120, 34), Vector2(160, 90), Vector2(-120, 146)][k], Vector2(240, 78))

	func _draw() -> void:
		frame("THE COMMENTS", "Shouting: \"ok.\"  Source?: forty links.  Your mom: she says hi.  First: lock it.")
		var r := Rect2(area.position + Vector2(60, 66), Vector2(760, 150))
		draw_rect(r, Color("f2efe2").lerp(Color("8affc8"), glow * 0.5)); draw_rect(r, Color("1a7ac8"), false, 3)
		draw_circle(r.position + Vector2(46, 48), 26, Color.from_hsv(fmod(run * 0.31 + hurt * 0.17, 1.0), 0.45, 0.8))
		text(r.position + Vector2(88, 40), "User%d" % (4100 + run * 37 + hurt * 5), 24, Color("6a665a"), Kit.pc)
		if not ended: text(r.position + Vector2(88, 80), now_[1], 30, Color("1a1a22"), Kit.pc)
		else: text(r.position + Vector2(88, 80), "Comments have been turned off. By everyone." if run >= GOAL else "TruthHound_88 has gone to get a drink.", 30, Color("a02020"), Kit.pc)
		bar(r.position + Vector2(88, 112), 640, left / full, UI.AMBER)
		middle(area.position + Vector2(440, 250), last, 24, UI.GREEN if glow > 0 else UI.DIM)
		for k in 4:
			draw_rect(slot(k), Color("24352d")); draw_rect(slot(k), UI.GREEN, false, 2)
			middle(slot(k).position + Vector2(120, 34), ["< ", "^ ", "> ", "v "][k] + ANSWERS[k][0], 25, UI.TEXT, Kit.bold)
			middle(slot(k).position + Vector2(120, 62), ANSWERS[k][1], 19, UI.DIM)
		text(area.position + Vector2(640, 40), "Won: %d" % run, 24, UI.AMBER, Kit.bold)
		for i in 3: draw_rect(Rect2(area.position + Vector2(780 + i * 26, 24), Vector2(20, 14)), Net.RED if i < hurt else Color("33383c"))


class Bid extends Mini:
	## Somebody else always wants it. A bid takes half a second to get there, and so does theirs.
	var price := 0
	var mine := false
	var clock := 22.0
	var theirs := -1.0 # when they'll come back
	var going := -1.0 # his bid, on its way
	var log_: Array = []
	var cash := 60
	const RIVALS := ["HatDad_OH", "Grandma_Wins", "xX_LotLizard_Xx", "BarnOwl3"]
	var who := ""

	func matters() -> int: return 1

	func begin() -> void:
		price = o.start
		who = "LuckyDuck_61" if o.get("cursed", false) else RIVALS[randi() % 4]
		log_ = ["%s bids $%d" % [who, price]]

	func auto() -> void:
		if clock > 1.2 and not robot_fast: clock = 1.2; robot_fast = true
		if clock < 0.95: press()
	var robot_fast := false

	func press() -> void:
		if ended or going > 0.0 or mine or price + 1 > cash + (99 if o.get("cursed", false) else 0): return
		going = 0.5
		Sound.play("key")

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		clock = maxf(0.0, clock - dt)
		if going > 0.0:
			going -= dt
			if going <= 0.0:
				price += 1
				mine = true
				log_.append("TruthHound_88 bids $%d" % price)
				Sound.play("good", -8.0)
				theirs = randf_range(0.7, 1.9) / float(o.wild) if clock > 0.0 else -1.0
		if theirs > 0.0:
			theirs -= dt
			if theirs <= 0.0 and clock > 0.0:
				price += 1 + (randi() % 2 if clock > 5.0 else 0)
				mine = false
				log_.append("%s bids $%d" % [who, price])
				Sound.play("bad", -10.0)
		if clock <= 0.0 and going <= 0.0:
			if o.get("cursed", false) and mine: # by a dollar, at the last second. EVERY time
				price += 1
				mine = false
				log_.append("%s bids $%d" % [who, price])
			if mine and o.id != "": G.looked[o.id] = 1
			Sound.play("win" if mine else "bad")
			end(1.0 if mine else 0.3, 2.4)

	func _input(e: InputEvent) -> void:
		if not ended and t > 1.0 and Mini.pressed(e):
			get_viewport().set_input_as_handled()
			press()

	func _draw() -> void:
		frame("BIDBARN", "%s bids a dollar more. It takes half a second." % Controls.key("use"))
		var l := area.position + Vector2(40, 66)
		draw_rect(Rect2(l, Vector2(340, 250)), Color("e8ecf8"))
		if o.id == "won_rock": Pic._oval(self, l + Vector2(170, 140), Vector2(80, 54), Color("8a8a8a")); Pic._oval(self, l + Vector2(140, 116), Vector2(40, 16), Color("5a8a3a"))
		elif o.id == "won_string":
			draw_rect(Rect2(l + Vector2(80, 110), Vector2(180, 90)), Color("b88a5a"))
			for i in 7: draw_arc(l + Vector2(100 + i * 24, 108), 20, 3.0, 6.4, 14, Color.from_hsv(i * 0.14, 0.5, 0.9), 4)
		else: Pic.hat(self, l + Vector2(170, 170), 2.0, o.pic, Color("6a4a32") if o.id != "" else Color("c8b088"))
		draw_multiline_string(Kit.bold, l + Vector2(0, 286), o.what, HORIZONTAL_ALIGNMENT_LEFT, 340, 26, 2, UI.AMBER)
		var x := area.position.x + 430
		text(Vector2(x, l.y + 20), "TIME LEFT", 22, UI.DIM)
		text(Vector2(x, l.y + 74), "0:%04.1f" % clock, 60, Net.RED if clock < 3.0 else UI.TEXT, Kit.pc)
		text(Vector2(x + 230, l.y + 20), "PRICE", 22, UI.DIM)
		text(Vector2(x + 230, l.y + 74), "$%d" % price, 60, UI.GREEN if mine else UI.TEXT, Kit.pc)
		text(Vector2(x, l.y + 108), "He's got $%d. It's in quarters." % cash if not o.get("cursed", false) else "He's got $41, and Mom's good scissors.", 21, UI.DIM)
		var show := log_.slice(maxi(0, log_.size() - 6))
		for i in show.size():
			var me: bool = (show[i] as String).begins_with("Truth")
			text(Vector2(x, l.y + 150 + i * 32), show[i], 27, UI.GREEN if me else Net.RED, Kit.pc)
		var s := "SENDING..." if going > 0.0 else "YOU'RE WINNING. DON'T BREATHE" if mine and not ended else "" if price < cash or o.get("cursed", false) else "THAT'S ALL HIS QUARTERS."
		if ended: s = "SOLD! TO TRUTHHOUND_88!" if mine else "SOLD. TO %s." % who.to_upper()
		text(Vector2(x, area.end.y - 70), s, 28, UI.GREEN if mine or going > 0.0 else Net.RED, Kit.bold)

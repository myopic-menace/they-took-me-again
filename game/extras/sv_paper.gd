class_name SvPaper
extends RefCounted
## The Pudding Post, where the paper gets made. Josephine writes it, edits it, prints it, and throws it at people's porches. She's got the
## stories and no headlines: a headline has to be true, and it has to fit. Also the classifieds: Norb puts one in, and there's an
## answer the next day. In the services' box: nw_seen (which stories he's had), nw_ads (how many have been answered), nw_ad (which one's in), nw_on (what day it went in).

const INFO := {"name": "The Pudding Post", "sign": "THE PUDDING POST", "wide": 7.0, "who": "Josephine", "hours": [6, 20, "\"NEWS: ANY TIME. COMPLAINTS: BRIEFLY.\""], "stands": [7.4, 1.8, 0],
	"wall": "8a7a68", "trim": "2a2a30", "floor": "7a6248", "paint": "d0c8b4", "paint_p": 17, "roof": "4a443c",
	"shut": "Shut. The press is still going. It's printing TOMORROW. In THERE.", "poor": "You're $%d short. That's not a story. It's just sad.",
	"quiet": "Nothing's happened since the last time you asked. I checked. I looked out of both windows.",
	"verbs": {"sv_copy": "Write some headlines", "sv_ads": "The classified ads", "sv_press": "Look at the press", "sv_backs": "Read an old one"}}
const NAMES := {"Josephine": "f0d890"}
const LOOKS := {"Josephine": {"skin": "e4b498", "hair": "c86a2a", "hair_style": "short", "top": "e8e4d8", "straps": "5a3a2a", "legs": "4a4238", "glasses": "3a3a44", "tall": 0.95}}
const NEWS := {"sv_nw": {"when": ["card", 12], "in": "pudding", "thing": "sv_nw_door", "say": ["The newspaper's got an office", "The Pudding Post. It's one woman and a very loud machine. She needs HEADLINES. I think in headlines."], "c": "f0d890"}}
const MEDALS := {"sv_ads": ["Classified", "I put six ads in the paper, and six people wrote BACK. That's six more than I'd allowed for.", "Put every one of his ads in the Pudding Post, and read the answers."]}
const FACTS := ["Newspapers used to come out twice a day. There was twice as much THEN, then.", "Upper case letters are called that because they were in the upper CASE. The truth's just lying around in there.", ["@Josephine", "She writes it, prints it and delivers it. If she ever stops, nothing will have HAPPENED."], ["@Josephine", "The press goes \"ka-CHUNK, whirr\". I've been listening. It's never said anything I could QUOTE."]]
const HELLO := [["Josephine", "Talk fast, I'm on deadline."], ["Norb", "Who ISN'T?"], ["Josephine", "That's good. Did you make that up?"], ["Norb", "I've run a forum for eleven years. I do all the titles."], ["Josephine", "I've got five stories and no headlines. I'm all right at the news. I never know what to SHOUT."],
	["Norb", "I know what to shout."], ["Josephine", "Two rules. It's got to be true, and it's got to fit."], ["Norb", "...Both?"], ["Josephine", "Two dollars a headline."]]
const TALK := [
	[["Norb", "Who's your source?"], ["Josephine", "Your neighbor with the gnomes. She calls at seven, noon and nine."], ["Norb", "And who checks HER?"], ["Josephine", "She checks herself. She calls back at nine fifteen with corrections."]],
	[["Josephine", "I had a complaint. I spelled a man's name right."], ["Norb", "Why would he COMPLAIN?"], ["Josephine", "He'd been telling people it was a different Kevin."]],
	[["Norb", "Do you ever print something you don't believe?"], ["Josephine", "The weather."]],
	[["Josephine", "I threw one through a window on Tuesday."], ["Norb", "Did you apologize?"], ["Josephine", "Front page. Eleven words. They threw it back, but it was open. I think they'd read it."]],
	[["Norb", "What's the biggest story you've ever had?"], ["Josephine", "A man's hat blew off, and it landed on a horse."], ["Norb", "That's IT?"], ["Josephine", "It was the RIGHT SIZE."]]]
## What happened, and what to put over it: one that's true and fits, one that's true and doesn't, and two that aren't true.
const STORIES := [
	[["A goat got into the bank on Monday.", "It stood in line.", "It left when it got to the front."], "GOAT WAITS TURN", "GOAT PATIENTLY WAITS IN LINE AT BANK", "GOAT ROBS BANK", "GOAT OPENS ACCOUNT"],
	[["The clock on the corner's been fixed.", "It had been right twice a day.", "Now it's four minutes fast."], "CLOCK NOW WRONG", "REPAIRED CLOCK IS NOW WRONG ALL DAY LONG", "CLOCK STOLEN", "CLOCK IS PERFECT"],
	[["Two men both bought the last ladder.", "Neither will give up his end.", "They've started painting houses."], "LADDER UNITES MEN", "MEN WHO SHARE A LADDER START A BUSINESS", "LADDER FALLS ON MEN", "MEN SHARE SANDWICH"],
	[["A woman found a tooth in her bread.", "It was her own.", "The baker's been very nice about it."], "TOOTH HERS ALL ALONG", "WOMAN FINDS THAT TOOTH IN BREAD IS HER OWN", "BAKER LOSES TOOTH", "BREAD BITES WOMAN"],
	[["The choir sang on Sunday.", "One of them was in the wrong church.", "They said he was the best one."], "LOST MAN CAN SING", "BEST SINGER IN CHOIR WAS IN WRONG CHURCH", "CHOIR LOSES CHURCH", "CHOIR QUITS SINGING"],
	[["Somebody mowed a stranger's lawn.", "He did it at night. He did it well.", "The stranger would like him to come back."], "MOWER, COME BACK", "MYSTERY NIGHT MOWER ASKED TO PLEASE RETURN", "MOWER STOLEN", "MAN MOWS OWN LAWN"],
	[["A parade went down the wrong street.", "The people who lived there came out and clapped.", "Nobody's told the parade."], "PARADE GETS LOST", "PARADE TAKES WRONG STREET, IS LOVED ANYWAY", "PARADE CANCELLED", "NOBODY SEES PARADE"],
	[["A boy grew a tomato the size of his head.", "He won't let anybody eat it.", "It has a name. It's Keith."], "KEITH IS A TOMATO", "BOY WON'T LET ANYONE EAT GIANT TOMATO KEITH", "BOY EATS TOMATO", "TOMATO EATS BOY"],
	[["The new stop sign went up on Friday.", "By Saturday, four people had thanked it.", "One of them had stopped."], "STOP SIGN WORKS ONCE", "FOUR THANK NEW STOP SIGN BUT ONLY ONE STOPS", "STOP SIGN IGNORED", "SIGN SAYS \"GO\""],
	[["A man returned a library book from 1961.", "It was about how to be on time.", "He says he hadn't finished it."], "TIMELY BOOK IS LATE", "BOOK ON BEING PUNCTUAL COMES BACK VERY LATE", "MAN FINISHES BOOK", "LIBRARY LOSES BOOK"],
	[["Everyone's umbrella went missing at the social.", "Everyone had taken somebody else's.", "It didn't rain."], "UMBRELLAS SWAPPED", "EVERYBODY WENT HOME WITH THE WRONG UMBRELLA", "UMBRELLAS STOLEN", "RAIN RUINS SOCIAL"],
	[["A dog was elected to nothing.", "People voted for him anyway.", "He has thanked them, one at a time."], "DOG THANKS VOTERS", "DOG WHO WAS NOT RUNNING THANKS ALL VOTERS", "DOG LOSES ELECTION", "DOG IGNORES VOTERS"],
	[["The power went out for one minute.", "In that minute, a street met its neighbors.", "They've asked for another one."], "OUTAGE A BIG HIT", "NEIGHBORS ENJOY OUTAGE AND ASK FOR ANOTHER", "POWER OUT ALL WEEK", "NEIGHBORS IN FEUD"],
	[["A man's kite has been up since March.", "He's tied it to his mailbox.", "The mail carrier waves to it."], "KITE STAYS UP", "KITE IN THE AIR SINCE MARCH HAS NEW FRIEND", "KITE COMES DOWN", "MAIL CARRIER FLIES"]]
## [what's on the button, the ad, who answers it and what comes of that]
const ADS := [
	["WANTED: the TRUTH", "\"WANTED: THE TRUTH. Any condition. Will collect.\"", [["Josephine", "One answer. \"I had some, but I lent it to my brother.\""], ["Norb", "Did they leave a NUMBER?"], ["Josephine", "They left his."]]],
	["FOR SALE: one sock", "\"FOR SALE: ONE SOCK. The other one KNOWS WHERE IT IS.\"", [["Josephine", "A lady called. She's got one sock too. She'd like to know what size."], ["Norb", "It's an ELEVEN."], ["Josephine", "She sighed. She said, \"They never are.\""]]],
	["LOST: my patience", "\"LOST: MY PATIENCE. Last seen in the line at the bus stop.\"", [["Josephine", "Somebody's found it. It's in an envelope."], ["Norb", "It's a BLANK sheet of paper."], ["Josephine", "Turn it over. It says, \"Wait.\""]]],
	["TO WHOEVER hums", "\"TO WHOEVER HUMS AT NIGHT ON MAPLE STREET: what's the NEXT bit?\"", [["Josephine", "You've got a letter. It's got music on it. Four notes."], ["Norb", "...Hm hm hm HMMM. That's IT. That's the next bit!"], ["Josephine", "It says there's more, but they've got to be in the mood."]]],
	["FREE: advice", "\"FREE ADVICE. No reason to be ashamed. Write to Box 9.\"", [["Josephine", "Fourteen letters. FOURTEEN. One of them wants to know if you iron a hat."], ["Norb", "You STEAM a hat."], ["Josephine", "One just says, \"How do you start talking to somebody?\""], ["Norb", "..."], ["Norb", "Tell them I put an ad in the paper."]]],
	["THANK YOU, everybody", "\"THANK YOU. To whoever it was. You know what you did.\"", [["Josephine", "The phone hasn't stopped. Thirty one people. They all say, \"It was nothing.\""], ["Norb", "I only meant ONE of them."], ["Josephine", "Which?"], ["Norb", "...I can't tell them NOW. They're all so pleased."]]]]


static func inside(p: Place, x: int, z: int) -> void:
	p.put("sv_press", x + 2.1, z + 1.2, 0, {}, Services.u("sv_press", "The press", "", 2.2))
	p.put("bar", x + 7.4, z + 2.8, 0, {"w": 3.0, "c": "5a4a3a", "wood": 1})
	p.put("sv_copy", x + 4.4, z + 4.6, 0, {}, Services.u("sv_copy", "The news desk"))
	p.put("sv_ads", x + 0.12, z + 5.2, 90, {}, Services.u("sv_ads", "The classified ads", "", 1.9).merged({"free": true}))
	p.put("sv_backs", x + 8.6, z + 6.6, 180, {}, Services.u("sv_backs", "Old papers"))
	p.put("filing", x + 9.6, z + 0.5, 0)


static func placed() -> int: return Services.num("nw_ads")
static func job() -> ShJob: return Heads.new()


static func uses(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sv_copy": await Services.work(s, "nw", Heads.new(), ["Well, I'll be printing some corrections. I'll be printing MOSTLY corrections.", "That'll sell some papers. Some of it's even so.", "Five for five. I'm going to put \"BY OUR HEADLINE MAN\". I won't say which man. You'd like that better."], "For telling it like it is, and making it fit.")
		"sv_ads": await ads(s)
		"sv_press": Services.mull(s, "press", ["Ka-CHUNK, whirr. Ka-CHUNK, whirr. It's the only thing in town that repeats itself more than I do.", "It's printing tomorrow's. I could read it NOW. I'd have to be surprised all over again in the morning.", "There's a lever that says \"STOP\". There's tape over it. The tape says \"DON'T\"."])
		"sv_backs": Services.mull(s, "backs", ["\"QUIET WEEK ENDS.\" It doesn't say HOW.", "\"MAN, 34, SEEN OUTSIDE.\" ...There's no photo. It could be anybody.", "\"CORRECTION: The fire department would like it known that it was already on fire.\"", "1974. \"FUTURE EXPECTED.\" They got that one RIGHT."])
		_: return false
	if id == "sv_press": Sound.play("clunk", -10.0)
	return true


static func ads(s: Story) -> void:
	var g := s.g
	if Services.box().has("nw_ad"):
		var k := clampi(Services.num("nw_ad"), 0, ADS.size() - 1)
		if Services.day() <= Services.num("nw_on") and Hours.whole():
			g.bark(["There it is. %s Anything could happen. It just hasn't, YET." % ADS[k][1], "No answer yet. It only went in today. People have to READ."].pick_random())
			return
		await g.talk(ADS[k][2])
		Services.box().erase("nw_ad")
		var n := Services.add("nw_ads")
		Sound.play("good")
		if n == ADS.size(): G.points += 1
		g.ui.toast("Somebody answered", "%d of %d ads.%s" % [n, ADS.size(), " A Good Boy Point, for reaching out." if n == ADS.size() else ""], Color("f0d890"))
		G.save()
		return
	if placed() >= ADS.size():
		g.bark("I've said everything I had to say. In the paper, at least. I've got a lot of FORUM left.")
		return
	var q: Array = ADS[placed()]
	if await Shops.pick(g, ["Norb", "A dollar for an ad. The whole TOWN reads this. (He's got $%d.)" % Purse.cash()], ["Put it in: \"%s\"" % q[0]], "(Just read the others)") < 0:
		g.bark(["\"FOUND: a glove. It's a LEFT. You know who you are.\"", "\"PIANO, free. You must also take the man.\"", "\"WILL TRADE.\" That's all it says. That's a NEGOTIATOR."].pick_random())
		return
	if await Services.short(s, "nw", 1): return
	Services.box()["nw_ad"] = placed()
	Services.box()["nw_on"] = Services.day()
	Sound.play("item")
	g.ui.toast("It's in the paper", q[1] + " Come back tomorrow for an answer.", Color("f0d890"))
	G.save()


static func test(s: Story, bad: Callable) -> void:
	for q: Array in STORIES:
		for i in range(1, 5):
			var over := Heads.long(q[i]) - Heads.ROOM
			if i == 2 and over < 40.0: bad.call("it fits after all: " + q[i])
			elif i != 2 and over > 0.0: bad.call("it doesn't fit: " + q[i])
	Services.box().erase("nw_ad")
	Services.box()["nw_ads"] = 0
	for i in ADS.size():
		Services.box()["nw_ad"] = i
		Services.box()["nw_on"] = Services.day() - 1
		await ads(s)
	if placed() != ADS.size() or not Services.medal("sv_ads"): bad.call("six ads, and no medal")
	Services.box()["nw_ads"] = 0
	s.right = 0
	await ads(s)


# ================================================================ "it's got to be true, and it's got to fit"
class Heads extends ShJob:
	const ROOM := 330.0
	const PX := 26
	const LONG := ["\"It goes off the PAGE, hon. It goes onto the desk.\"", "\"It's true. It's all true. I haven't got the PAPER.\"", "\"I'd have to fold it.\""]
	const WRONG := ["\"That's not what HAPPENED.\"", "\"It'd sell. I'd go to JAIL.\"", "\"Read it again. The story, not the headline.\""]
	const YES := ["\"PRINT it.\"", "\"Oh, that's good. That's going up on the wall.\"", "\"True, and short. Like my uncle.\"", "\"Stop the press. Well, START it.\""]
	var them: Array = []
	var order: Array = [] # which headline's on each line

	static func long(s: String) -> float: return Kit.black.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, PX).x
	func many() -> int: return 5
	func box_(i: int) -> Rect2: return Rect2(440, 214 + i * 56, 416, 50)

	func deal() -> void:
		count = 4
		wide = 1
		said = ""
		if them.is_empty(): # ones he hasn't had for the longest
			var seen: Dictionary = Services.sub("nw_seen")
			them = range(STORIES.size())
			them.shuffle()
			them.sort_custom(func(a: int, b: int) -> bool: return int(seen.get(str(a), 0)) < int(seen.get(str(b), 0)))
			for k: int in them.slice(0, many()): seen[str(k)] = int(seen.get(str(k), 0)) + 1
		order = [1, 2, 3, 4]
		order.shuffle()

	func story() -> Array: return STORIES[them[mini(n, many() - 1)]]

	func choose() -> void:
		var k: int = order[at_]
		if k == 1: served(2, YES.pick_random(), true)
		else: served(0, (LONG if k == 2 else WRONG).pick_random(), false)

	func _draw() -> void:
		if order.is_empty(): return
		frame("THE NEWS DESK: %d of %d" % [mini(n + 1, many()), many()], "%s: print it! %s: stop" % [Controls.key("use"), Controls.key("back")])
		var a := area.position
		var ink := Color("2a2622")
		# the page
		draw_rect(Rect2(a + Vector2(30, 60), Vector2(ROOM + 30, 430)), Color("e8e0c8"))
		middle(a + Vector2(210, 92), "THE PUDDING POST", 25, ink, Kit.black)
		for y: float in [100.0, 104.0]: draw_line(a + Vector2(44, y), a + Vector2(376, y), ink, 1.5)
		var h: String = story()[order[at_]]
		var over := long(h) > ROOM
		draw_rect(Rect2(a + Vector2(44, 114), Vector2(ROOM + 2, 46)), Color("d8ceb0"))
		draw_string(Kit.black, a + Vector2(45, 146), h, HORIZONTAL_ALIGNMENT_LEFT, ROOM, PX, ink)
		if over:
			for i in 6: draw_line(a + Vector2(377, 114 + i * 8), a + Vector2(383, 118 + i * 8), Color("c83a2a"), 2)
			middle(a + Vector2(210, 180), "(It doesn't fit)", 19, Color("a8322a"), Kit.hand)
		draw_rect(Rect2(a + Vector2(46, 192), Vector2(158, 122)), Color("b8ae90"))
		draw_circle(a + Vector2(125, 246), 27, Color("8a8068"))
		draw_rect(Rect2(a + Vector2(92, 274), Vector2(66, 40)), Color("8a8068"))
		draw_rect(Rect2(a + Vector2(94, 222), Vector2(62, 8)), ink)
		draw_rect(Rect2(a + Vector2(107, 202), Vector2(36, 22)), ink)
		for i in 9: draw_line(a + Vector2(216, 198 + i * 14), a + Vector2(372 - (i * 37) % 30, 198 + i * 14), Color("8a8068"), 3)
		for i in 11: for x: float in [46.0, 216.0]: draw_line(a + Vector2(x, 332 + i * 14), a + Vector2(x + 156 - (i * 53 + int(x)) % 34, 332 + i * 14), Color("8a8068"), 3)
		# what happened
		text(a + Vector2(440, 84), "What happened:", 20, UI.AMBER, Kit.bold)
		for i in 3: text(a + Vector2(440, 114 + i * 28), "- " + story()[0][i], 18, UI.TEXT)
		for i in 4:
			var r := box_(i)
			var q := Rect2(a + r.position, r.size)
			draw_rect(q, Color("2a3036") if i != at_ else Color("3a4650"))
			var w: String = story()[order[i]]
			var px := 20
			while Kit.bold.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > r.size.x - 28: px -= 1
			text(q.position + Vector2(14, 32), w, px, UI.TEXT, Kit.bold)
			if wait > 0.0 and order[i] == 1: draw_rect(q, UI.AMBER, false, 4)
		ring(box_(at_))
		if said != "": words(Rect2(440, 440, 280, 50), said, 20, OK if fine else NO, Kit.hand)
		till(Vector2(728, 484))

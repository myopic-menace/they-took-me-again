class_name Inbox
extends RefCounted
## SPOILERS. What comes in on Norb's computer as things happen: mail from everybody a closed case left with something to say, and more
## threads on the forum that he can answer. Nothing waits for any of it. The oldest go off the bottom once there are plenty.
##
## MAIL: [id, what it comes after, title, from, words]. After: "case:x" closed, "side:x" done (sides.gd), "step:x" of the story reached.
## THREADS: [after, title, from, words, his answers]. The title's what it's remembered by, so don't change one.

const MOST := 14 # letters kept

const MAIL := [
	["signin", "step:cows_look", "New sign-in to your account", "DoYourOwn Security", "Somebody signed in to your account.\n\nPlace: a basement\nTime: 3:04 AM\n\nWas this you?\n\n[ YES ]   [ IT WAS ALSO ME ]"],
	["pie", "case:pie", "INVOICE: 1 slice", "WandaAtTheComet", "To: Sheriff's Office\nFor: one slice, cherry, 2 AM\nAmount: $3.00\n\nSTATUS: NOT SENT\n\nI only typed it up to see how it looked, sugar. Don't you dare."],
	["fedora", "case:fedora", "About your town's order", "Drizzle & Dusk, Hatters", "Dear Pudding Falls,\n\nThank you for your order of 212 hats, all in the same size.\n\nWe assumed it was one man with a problem. We've sent HIM a coupon.\n\n(Your coupon: $1 off.)"],
	["loaf", "case:loaf", "RE: your mother's meatloaf", "Frozen Food, Head Office", "Dear Mr. Plunkett,\n\nWe've made it exactly as listed. There's something missing.\n\nThe laboratory says it's \"about four minutes long\", and that it goes up at the end.\n\nPlease advise."],
	["pump", "case:pump", "Dear Mr. P. Four", "Balloon & Party Wholesale", "Dear Mr. Four,\n\nYou're our best customer, twenty years running, and we've never once spoken on the phone.\n\nWe'd love to have you up to the city for lunch. Do you need a parking space, or are you attached to something?"],
	["mayor", "case:mayor", "Your warranty has expired", "Print & Stand, Inc.", "Your cutout (1 man, waving, life size) is no longer covered.\n\nCommon problems at this age:\n- Fading\n- Leaning\n- Re-election"],
	["numbers", "case:numbers", "A CORRECTION", "Ida_On_Maple", "Fourteen households are reminded that it is SPOONS.\n\nIt was never prunes.\n\nThe seven of you who have written to say you feel marvelous may carry on."],
	["birds", "case:birds", "Is GERALD all right?", "Backyard Drone Support", "Hello!\n\nWe noticed that your device has been sitting on a wire for 340 hours, looking at one house.\n\nIs everything all right at home?\n\nHis, or yours."],
	["tenderwar", "case:tenderwar", "10% OFF ALL WEEK", "Tammy (cc: Hank)", "TENDERS 10% OFF. Our chicken had something to live for.\n\n> Hank: NUGGETS 11% OFF. Her gravy's a liquid.\n\n> Tammy: So is your handshake.\n\n> Tammy: Pick up milk.\n\n> Hank: ok"],
	["highscore", "case:highscore", "To: M.O.M.", "Gnome Invaders World Records", "Dear M.O.M.,\n\nYou've held all of the top ten places since 1989, so we sent a man to check.\n\nHe reports that you gave him a sandwich and asked about his knee.\n\nWe can't use his report. He's not objective any more."],
	["chain", "case:chain", "FW: FW: FW: FW: DO NOT DELETE", "everybody", "> does anybody know who started this\n\n> some kid. it says 1997\n\n> what did he want\n\n> it says at the bottom. \"write back\"\n\n> oh\n\n> hi, kid\n\n> hi kid!\n\n> hello, some kid. from Portugal"],
	["deadair", "case:deadair", "your show", "Listener No. 3", "I couldn't sleep, so I found your show.\n\nYou talked about string for an hour and ten minutes.\n\nIt was very good string.\n\n(There's three of us now. I don't know who the other two are, but I heard one of them cough.)"],
	["forecast", "case:forecast", "REMINDERS FOR THE WEATHERMAN", "TruthHound_88 (you)", "1. Look UP.\n2. Say what you see.\n3. \"Ominous\" isn't a temperature.\n4. If it's raining, say so BEFORE they've gone out.\n5. Wear the hat. They can hear if you don't."],
	["hangup", "case:hangup", "Good night", "June (cc: Earl)", "> Earl: You close yours first.\n\n> June: No, you close yours.\n\n> Earl: All right. I've closed it.\n\n> June: Then how are you typing?\n\n> Earl: ...Good night, June.\n\n(This conversation has 61,204 messages.)"],
	["record", "case:record", "Your Permanent Record is ready", "County Records", "Your file's too large to attach.\n\nPlease come and get it in person. Bring a wagon.\n\nWe've filed it under \"?\". It's the only thing in there."],
	["vote", "case:vote", "From the Mayor's office", "Mayor Goose (by assistant)", "Dear Mr. Plunkett,\n\nHonk.\n\n(What the Mayor means is that your suggestions have been received, considered, and eaten.)"],
	["airport", "case:airport", "Your miles are about to expire!", "Pudding Falls Airport Rewards", "Dear frequent flyer,\n\nYou've earned: 6 FEET.\n(Three up. Three down.)\n\nYou can redeem them for:\n- One peanut\n- A look at the captain's hat"],
	["people", "case:people", "RE: your bills", "Judge Pike, Chambers", "The court has received your bill for \"emotional brims\". DENIED.\n\nThe court has also received your cat's bill. It was a mouse, on the bench, facing up.\n\nPAID IN FULL."],
	["ohio", "case:ohio", "HOW WAS YOUR VISIT TO OHIO?", "OHIOLAND", "PLEASE RATE OUR OHIO.\n\n1. HOW MUCH OHIO WAS IT.\n2. WAS IT TOO OHIO.\n3. YOU CAME FOURTH AT BEING YOU. WOULD YOU LIKE A REMATCH.\n\nEVERY ANSWER WINS A CORN."],
	["decaf", "case:decaf", "RECALL NOTICE", "Big Bean Wholesale", "We regret to say that our coffee wasn't.\n\nPlease return any beans you have left. If you've drunk them, please return when you wake up."],
	["gator", "case:gator", "Linda's checkup", "Pudding Falls Dental", "This is a reminder that LINDA is due for a cleaning.\n\nLinda has 80 teeth. Please allow the whole of Thursday.\n\nWe've borrowed a longer chair, and a braver dentist."],
	["metro", "case:metro", "Service update: the 3:33", "Line M, Passenger Information", "The 3:33 is on time.\n\nThe 3:33 is on time.\n\nThe 3:33 is on time.\n\n(You've signed up to be told about delays. There haven't been any. We didn't want you to think we'd forgotten you.)"],
	["hoa", "case:hoa", "NOTICE: ROOTS", "The Association (Below)", "Thank you for trimming. From down here, your lawn's a pleasure to look up at.\n\nFINE: $0.00\nMOSS: FORGIVEN\n\nP.S. Whoever dances at eleven, please go on. It keeps the dust off the lamps."],
	["dessie", "case:dessie", "New review: Lake Disappointment", "Lake Gift Shop", "\"Three stars. Drove six hours. Did not see a monster. My wife says it went right past while I was cleaning my glasses.\n\nThe restrooms are the best I have ever been in.\""],
	["brim", "case:brim", "(this message does not exist)", "A Friend (Of Hats)", "Brother By Mail,\n\nThursday. The usual place. Bring chips.\n\nBurn this after reading.\n\n(Not the chips. We've had to add that.)"],
	["smallstep", "case:smallstep", "HELLO FROM THE MOON", "KEVIN", "IT IS THURSDAY HERE. IT HAS BEEN THURSDAY SINCE YOU LEFT.\n\nI TOLD THE ROCKS ABOUT YOU. ONE OF THEM ROLLED OVER.\n\nI AM WEARING THE SLIPPERS TO TYPE THIS."],
	["socks", "case:socks", "You've got a MATCH!", "Lonely Socks, Pairs Department", "Left. Gray. Wool. Two owners. Enjoys dark places and being warm.\n\nWould your sock like to meet?\n\n(Please don't come along. It makes them nervous.)"],
	["contest", "case:contest", "(no subject)", "61 senders", "[ 61 pictures attached ]\n\nThey're all paw prints.\n\nOne of them's a pickle. He must have been in a hurry."],
	["butter", "case:butter", "Dear Local Treasure", "State Fair, Dairy Building", "It's been warm this week.\n\nBefore you see the photographs, we'd like you to know that you kept your dignity until about Wednesday.\n\nThe hat went last."],
	["geese", "case:geese", "So close!", "World Records Office", "You were chased by one goose for 41 minutes.\n\nThe record's 44.\n\nHe'd like to know what you're doing Saturday."],
	["spook", "case:spook", "Your host has left YOU a review", "Creaky Stays", "FIVE STARS.\n\n\"Arrived screaming. Screamed throughout. Left the sheet folded.\n\nWould haunt again.\""],
	["star", "case:star", "RE: RE: my ban", "Buffet, Head Office", "Dear Mr. Plunkett,\n\nWe've looked into it. It was your mother, in 1984. She was eating for two.\n\nWe've had a meeting. You were one of the two, so it stands."],
	["crunch", "case:crunch", "THE CRUNCH REPORT, issue 2", "CrunchDaddy", "Welcome to both of my subscribers.\n\nThis week: a fry I found in my hoodie. Eight out of ten. It had been through a lot.\n\n(Hi, bro. You know it's me. I know it's you. This message will self destruct when I work out how.)"],
	["knows", "case:knows", "HE'S HOME", "The Website That Knows", "9:41 PM. Light on. He's home.\n\nThis is sent automatically, to forty one people.\n\n(You weren't supposed to be on the list, hon. But now that you are: good night.)"],
	["snooze", "case:snooze", "Your complaint about our clock", "Ding Clock Company", "Dear Sir,\n\nOur snooze is nine minutes long. We've built four million of them. We've never put in a tenth.\n\nSo it isn't ours. We think somebody in your house is being nice to you."],
	["crow", "case:crow", "Ohio's Best Dressed: your result", "The Fashion Pages", "Congratulations! You've placed NINTH.\n\nFirst to eighth was the scarecrow.\n\nThe judges asked us to say that the cape was \"brave\"."],
	["carton", "case:carton", "We've changed the milk", "County Dairy", "Your picture's been taken off the carton.\n\nWe've had calls. People had gotten used to having breakfast with you.\n\nWe're looking into a yogurt."],
	["sd_ticket", "side:sd_ticket", "Dear BLACK, LARGE, MAKE: PLUNKETT", "Quick Lube", "Our records show that you've gone 34 years without an oil change.\n\nCome in this week and we'll rotate your sandals free."],
	["sd_sender", "side:sd_sender", "Your package is on its way!", "Post Office Tracking", "From: YOU\nTo: YOU\nExpected: 2036\n\nWould you like to leave instructions for the person who'll be signing for it?\n\n(You've left some. They're very rude.)"],
	["sd_ducks", "side:sd_ducks", "Ring No. 7", "County Wildlife", "To the LARGE DUCK, Pocket Park:\n\nOur records show that you haven't flown south.\n\nIf you're not able to fly, there's a bus. It's not a very good bus."],
	["sd_dish", "side:sd_dish", "1 CASSEROLE DISH: lost in transit", "Barb's Kitchen (an old order form)", "Shipped: October, 1994\nStatus: OUT FOR DELIVERY\nStatus: OUT FOR DELIVERY\nStatus: OUT FOR DELIVERY\n\nStops so far: everybody."],
]

const THREADS := [
	["step:cows_look", "Roll call: who's AWAKE", "TruthHound_88, 4 replies", "It's 3 AM. Sound off.\n\n> FirstGuy: first\n\n> Ida_On_Maple: I'm not awake. I'm resting my eyes at you.\n\n> GasMan_Dale: Go to bed, Norbert.\n\n> MOM_55: WHO IS UP",
		[["\"Nobody. We're all ASLEEP.\"", "MOM_55: ALL RIGHT HON. SLEEP WELL EVERYBODY"], ["\"State your name and your BUSINESS.\"", "BelieverInSurface: MY NAME IS A SECRET. MY BUSINESS IS BUSINESS.\nTruthHound_88: Steve?\nBelieverInSurface: WHO IS STEVE"], ["Post a photo of the window", "GasMan_Dale: That's your lamp, Norbert.\nTruthHound_88: It's a SUSPICIOUS lamp."]]],
	["step:cows_look", "Settle this: is soup a DRINK", "WandaAtTheComet, 2 replies", "Fella at table two says it is. He's asked for a straw.\n\n> SourceGuy: Source?\n\n> WandaAtTheComet: Table two.",
		[["\"It's a very wet SANDWICH.\"", "WandaAtTheComet: I've told him. He's gone quiet. He's looking at his sandwich."], ["\"If there's a straw, it's a drink.\"", "WandaAtTheComet: Then he owes me for a large."], ["\"Ask what he's HIDING.\"", "WandaAtTheComet: Noodles, hon."]]],
	["step:bill", "Who turned my gnomes", "Ida_On_Maple, 3 replies", "All nine. In one night. I was at the window the whole time, and I blinked.\n\n> Brad_Debunks: wind\n\n> Ida_On_Maple: I'll give you wind, Bradley.",
		[["\"WHEN did you blink, Ida?\"", "Ida_On_Maple: 2:14. It was a long one. I've written it up."], ["\"Turn them back. See who gets UPSET.\"", "Ida_On_Maple: I did, dear. The gnomes got upset."], ["\"It wasn't ME.\"", "Ida_On_Maple: Nobody said it was, Norbert. I've put a small mark by your name."]]],
	["step:bill", "Ask me ANYTHING", "TruthHound_88, 3 replies", "I've got one hour, and I know what I know. Ask me ANYTHING.\n\n> FirstGuy: whats ur favorite color\n\n> TruthHound_88: Anything IMPORTANT.\n\n> MOM_55: DID YOU EAT",
		[["\"Black. It goes with the TRUTH.\"", "FirstGuy: and the coat\nTruthHound_88: The coat IS the truth."], ["\"Yes, Mother. I ate.\"", "MOM_55: WHAT DID YOU EAT"], ["\"This hour's OVER.\"", "This thread was locked by TruthHound_88 after 4 minutes. It's his longest one."]]],
	["step:sheriff", "where is truthhound", "FirstGuy, 40 replies", "he hasnt corrected anybody in 2 days. im worried\n\n> SourceGuy: I posted \"irregardless\" on purpose. Nothing.\n\n> GasMan_Dale: Somebody ought to look in the basement.\n\n> MOM_55: HE'S OUT. HE TOOK HIS COAT",
		[["\"I was ABDUCTED.\"", "FirstGuy: oh thank god\nFirstGuy: ok source guy. post the word again"], ["\"It's 'regardless'.\"", "SourceGuy: He's back. He's fine. Everybody can go to bed."], ["\"...You NOTICED?\"", "FirstGuy: its so quiet without u. like a nice quiet. but bad"]]],
	["step:board", "Things that are BEIGE. A list", "TruthHound_88, 31 replies", "Vans. Carpet. The man who buys one coffee and holds it.\n\nAdd to this. Trust NOBODY who asks why.\n\n> KiranAtWork: every computer, man\n\n> SourceGuy: My childhood.",
		[["\"Oatmeal. WHO makes the oatmeal?\"", "WandaAtTheComet: Me, hon. Since six."], ["\"The inside of Dale's car.\"", "GasMan_Dale: That's \"sand\", Norbert. I paid extra."], ["\"Close the list. It's too BIG.\"", "SYSTEM: This list has been closed. Please go outside, and check it by hand."]]],
	["case:mayor", "Mayor appreciation thread", "GusT, 3 replies", "Never raised a tax. Never raised his voice. Never lowered his arm.\n\n> Ida_On_Maple: He's always in.\n\n> DotFixes: I leaned him back up, Tuesday.\n\n> GusT: Good listener.",
		[["\"Has anybody ever seen him BLINK?\"", "GusT: That's focus."], ["\"Ask him ONE hard question.\"", "Ida_On_Maple: I did, dear. He heard me out."], ["\"He's got my vote.\"", "SYSTEM: Your vote has been counted. It was the vote."]]],
	["case:geese", "Goose etiquette", "MapleWitness, 2 replies", "Do you say hello first, or do they?\n\n> GusT: They do. With the neck.\n\n> SourceGuy: I've got sources on this. I've got SCARS on this.",
		[["\"Never show them your BACK.\"", "MapleWitness: ok. how do i get home"], ["\"Bow. Then walk backward.\"", "MapleWitness: I bowed. He bowed. We've been here since noon"], ["\"Offer him a JOB.\"", "GusT: Don't. That's how it started last time."]]],
	["step:after", "OFFICIAL SORRY THREAD", "everyone, 11,206 replies", "One sorry each, please. We've only got the one page.\n\n> FirstGuy: first sorry\n\n> SourceGuy: I'm sorry. (Source: me.)\n\n> GasMan_Dale: I regret the gas.\n\n> Brad_Debunks: my bad, bro. i debunked myself",
		[["\"ACCEPTED. All of you. In order.\"", "SourceGuy: What order?\nTruthHound_88: ALPHABETICAL. By how mean you were."], ["\"I'd like that in WRITING.\"", "GasMan_Dale: Norbert. This is writing."], ["\"...I don't know what you SAY to this.\"", "MOM_55: YOU SAY THANK YOU HON"]]],
	["step:after", "What do we do NOW", "FirstGuy, 2 replies", "so. aliens are real. everybody knows. what do we post about\n\n> SourceGuy: We could go outside.\n\n> FirstGuy: lol",
		[["\"There's still the MALL.\"", "FirstGuy: hes right. theres still the mall\nSourceGuy: Source?\nFirstGuy: oh we are SO back"], ["\"I've got nine hundred FILES.\"", "SourceGuy: Alphabetical?\nTruthHound_88: By how much they BOTHER me."], ["\"Same time TOMORROW?\"", "FirstGuy: first\nSourceGuy: Second.\nGasMan_Dale: I'll be here."]]],
]


## Coming down the stairs to something he hasn't heard about yet.
const BING := ["The computer went \"bing\". That's MAIL.", "I've got mail. Somebody out there knows where I AM.", "There's a little envelope on the screen. It's BLINKING at me.", "Bing. That's either news or a COUPON.", "More mail. I'm going to need a bigger BASEMENT."]


static func box() -> Dictionary: return Extras.box("inbox")


static var _next := 4.0

static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0: return
	_next = 4.0
	if g.robot or g.busy > 0 or g.norb == null or g.place == null or g.place.key != "basement" or not g.story.cases_open() or g.story.at_least("card") and not g.story.at_least("busride"): return # and there's no reading it without a mouse
	mail(g.story)
	var n: int = box().came.size()
	if n <= int(box().get("told", 0)): return
	box()["told"] = n
	box()["bings"] = int(box().get("bings", -1)) + 1
	g.bark(BING[int(box().bings) % BING.size()])


static func _yet(s: Story, after: String) -> bool:
	var w := after.get_slice(":", 1)
	match after.get_slice(":", 0):
		"case": return int(G.cases.get(w, 0)) == -1
		"side": return Sides.at(w) == Sides.DONE
	return s.at_least(w)


static func _letter(q: Array) -> Dictionary: return {"title": q[2], "from": q[3], "text": q[4]}
static func _thread(q: Array) -> Dictionary: return {"title": q[1], "from": q[2], "text": q[3], "re": q[4]}


## The newest on top, in the order they came.
static func mail(s: Story) -> Array:
	if not box().has("came"): box()["came"] = []
	if G.hero != "Norb": return []
	var came: Array = box().came
	for q: Array in MAIL: if q[0] not in came and _yet(s, q[1]): came.append(q[0])
	var l: Array = []
	for i in range(came.size() - 1, -1, -1):
		for q: Array in MAIL: if q[0] == came[i] and l.size() < MOST: l.append(_letter(q))
	return l


static func threads(s: Story) -> Array:
	var l: Array = []
	if G.hero == "Norb": for q: Array in THREADS: if _yet(s, q[0]): l.push_front(_thread(q))
	return l


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: inbox, " + t)
	var seen := {}
	for q: Array in MAIL + THREADS.map(func(t: Array) -> Array: return [t[1], t[0], t[1], t[2], t[3]]):
		var k: String = q[1].get_slice(":", 0)
		var w: String = q[1].get_slice(":", 1)
		if k == "case" and Cases.find(w).is_empty() or k == "side" and Sides.file(w) == null or k == "step" and g.story._nth(w) < 0: bad.call("%s comes after nothing: %s" % [q[0], q[1]])
		for key: String in [q[2], "id " + str(q[0])]:
			if seen.has(key): bad.call("two are called " + key)
			seen[key] = 1
		if (q[2] as String).length() > 40 or (q[3] as String).length() > 36: bad.call("it won't fit in the list: " + q[2])
	for t: Array in THREADS: for r: Array in t[4]: if (r[0] as String).length() > 44: bad.call("too long to pick: " + r[0])
	var was := [G.cases.duplicate(), box().duplicate(true)]
	box().clear()
	G.cases = {}
	var n := mail(g.story).size()
	G.cases["pie"] = -1
	if mail(g.story).size() != n + 1 or mail(g.story)[0].title != "INVOICE: 1 slice": bad.call("the newest isn't on top")
	for q: Array in MAIL: if q[1].begins_with("case:"): G.cases[q[1].get_slice(":", 1)] = -1
	if mail(g.story).size() != MOST: bad.call("there are %d letters" % mail(g.story).size())
	G.cases = was[0]
	Extras.box("inbox").clear()
	Extras.box("inbox").merge(was[1])
	print("ROBOT inbox: %d letters, %d threads" % [MAIL.size(), THREADS.size()])

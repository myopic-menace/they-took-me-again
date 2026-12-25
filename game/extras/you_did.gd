class_name YouDid
extends RefCounted
## People see what he gets up to between cases: running, creeping, riding by, an arm in somebody's trash. Whoever was near enough
## remembers it, with the time, and brings it up the next time they talk, not on the spot. Only what somebody really saw gets said.
## Each of them mentions each thing once. Mrs. Hendershot's log ("What did I miss?") gets it as well, whoever saw it.
## The name puts it late in Extras.hello, so anybody with news of their own goes first.

const LATER := 100.0 # seconds till anybody brings it up
const REST := 220.0 # and between two of them
const NEAR := 9.0

## What they say. {when} is the time it was, {day} is "today", "yesterday" or "the other day".
const SAW := {
	"ran": {
		"Mom": [["Mom", "You ran right past me {day}, sweetie. I got my car keys out."], ["Norb", "Nobody was CHASING me."], ["Mom", "I know, hon. I looked behind you."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "{Day}, {when}. \"Norbert, running.\" I've left a space, dear."], ["Norb", "A space for what?"], ["Mrs. Hendershot", "For who from."]],
		"Sheriff Buckley": [["Sheriff Buckley", "You went by at quite a clip {day}, son."], ["Norb", "Was I speeding?"], ["Sheriff Buckley", "I had to look it up. There's no limit posted for feet. I've ordered a sign."]],
		"Ms. Quill": [["Ms. Quill", "You were running {day}, Mr. Plunkett."], ["Norb", "Not in the library."], ["Ms. Quill", "No. I shushed you anyway. It was the shoes."]],
		"Kiran": [["Kiran", "You ran past me {day}, man. I thought it was closing time."], ["Norb", "It was {when}!"], ["Kiran", "Yeah. I'd already done the shutters."]],
		"Wanda": [["Wanda", "You ran right by me {day}, sugar. I had a cup poured for you and everything."], ["Norb", "What did you do with it?"], ["Wanda", "I drank it, hon. Then I had to run, too."]],
		"Dot": [["Dot", "Saw you running. Figured the store was on fire."], ["Norb", "Did you go and look?"], ["Dot", "I marked up the extinguisher."]],
		"Regular Steve": [["Regular Steve", "YOU WERE RUNNING. I ALSO RAN, TO BE POLITE."], ["Norb", "I never SAW you."], ["Regular Steve", "I WENT THE OTHER WAY. I DID NOT WANT TO COPY."]],
		"Brad": [["Brad", "Saw you running {day}, bro. What was your time?"], ["Norb", "{when}."], ["Brad", "...No, bro. How LONG did it take?"]],
		"Gus": [["Gus", "Saw you runnin'."], ["Norb", "And?"], ["Gus", "Good boots for it."]]},
	"rode": {
		"Mom": [["Mom", "I saw you on that bicycle {day}, hon. You looked about nine."], ["Norb", "It's a SURVEILLANCE vehicle, Mother."], ["Mom", "You had your tongue out, sweetie. Like when you color."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "{Day}, {when}. \"Norbert, by bicycle. Upright.\""], ["Norb", "You wrote down upright?"], ["Mrs. Hendershot", "I'd written the other one ahead of time, dear. I had to cross it out."]],
		"Sheriff Buckley": [["Sheriff Buckley", "I clocked you on that bicycle {day}, son."], ["Norb", "How fast?"], ["Sheriff Buckley", "Gun said zero. I had it pointed at a mailbox. But you went by the mailbox real nice."]],
		"Ms. Quill": [["Ms. Quill", "I see that you have a bicycle, Mr. Plunkett."], ["Norb", "Is there a RULE about it?"], ["Ms. Quill", "There is. No bicycles past the front desk. I have waited thirty years for somebody to need it."]],
		"Kiran": [["Kiran", "Sweet ride, man. Does it, like, save?"], ["Norb", "It's got a KICKSTAND."], ["Kiran", "Same thing, dude."]],
		"Wanda": [["Wanda", "I saw you ride by {day}, sugar. No hands."], ["Norb", "I had BOTH hands on it."], ["Wanda", "Then whose were those? Somebody was waving, hon. I waved back."]],
		"Dot": [["Dot", "You rode past the pumps."], ["Norb", "It doesn't take GAS, Dot."], ["Dot", "I noticed."]],
		"Regular Steve": [["Regular Steve", "I SAW YOUR CAR. IT HAS ONLY TWO WHEELS."], ["Norb", "It's a BICYCLE, Steve."], ["Regular Steve", "I WILL NOT REPORT YOU. I HOPE YOU FIND THE OTHERS."]],
		"Brad": [["Brad", "Bro. Random question. Do they make that bike for, like, tall guys?"], ["Norb", "You want to RIDE it."], ["Brad", "I said random, bro."]],
		"Gus": [["Gus", "Nice bike."], ["Norb", "Thanks, Gus."], ["Gus", "Where's the plow go?"]]},
	"snuck": {
		"Mom": [["Mom", "I saw you tiptoeing {day}, sweetie. Was somebody asleep?"], ["Norb", "I was being invisible."], ["Mom", "Well, you looked very nice."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "{Day}, {when}. \"Norbert, creeping.\" You're getting better, dear."], ["Norb", "You still SAW me."], ["Mrs. Hendershot", "Yes, but I had to put my tea down."]],
		"Sheriff Buckley": [["Sheriff Buckley", "Son, when a man creeps past a policeman, the policeman's supposed to look into it."], ["Norb", "Did you?"], ["Sheriff Buckley", "I looked at a tree till you were done."]],
		"Ms. Quill": [["Ms. Quill", "That was very quiet walking {day}, Mr. Plunkett. I would like you to come and teach the second graders."], ["Norb", "It's a CLASSIFIED walk."], ["Ms. Quill", "They can keep a secret. They cannot keep a book flat."]],
		"Kiran": [["Kiran", "Were you sneaking past me {day}, man?"], ["Norb", "You SAW that?"], ["Kiran", "I ducked. I figured somebody was after us."]],
		"Wanda": [["Wanda", "You crept by me {day}, sugar. I pretended I didn't see."], ["Norb", "How did I DO?"], ["Wanda", "I had to pretend pretty hard, hon."]],
		"Dot": [["Dot", "You snuck past me."], ["Norb", "And you didn't SAY anything?"], ["Dot", "You looked busy."]],
		"Regular Steve": [["Regular Steve", "YOU WALKED SLOWLY AND SMALL. YOU WERE BEING A CAT."], ["Norb", "I was being a shadow."], ["Regular Steve", "YOU WERE A GOOD CAT."]],
		"Brad": [["Brad", "Saw you sneaking {day}, bro. I debunked it."], ["Norb", "HOW?"], ["Brad", "I went, \"There he is.\""]],
		"Gus": [["Gus", "You find it?"], ["Norb", "Find what?"], ["Gus", "Whatever you dropped. Walkin' like that."]]},
	"puffed": {
		"Mom": [["Mom", "You were all out of breath {day}, sweetie. Did you win?"], ["Norb", "It wasn't a race."], ["Mom", "Then I don't know what I was clapping for."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "You were bent right over at {when}, dear. I took you for one of mine."], ["Norb", "One of your WHAT?"], ["Mrs. Hendershot", "I very nearly went out and dusted you."]],
		"Sheriff Buckley": [["Sheriff Buckley", "I saw you catching your breath {day}, son. I run like that, too."], ["Norb", "Since when do you run?"], ["Sheriff Buckley", "I do it in the car."]],
		"Ms. Quill": [["Ms. Quill", "We have a book about breathing, Mr. Plunkett. After {day}, I have put it aside for you."], ["Norb", "What's in it?"], ["Ms. Quill", "Mostly spaces."]],
		"Kiran": [["Kiran", "Dude, are you okay? You were making the microwave noise {day}."], ["Norb", "WHICH microwave noise?"], ["Kiran", "The one at the end, man."]],
		"Wanda": [["Wanda", "You were blowing like a kettle {day}, sugar. You need a slice of pie."], ["Norb", "For my lungs?"], ["Wanda", "For while you wait for them, hon."]],
		"Dot": [["Dot", "You were wheezing by my air hose."], ["Norb", "I wasn't anywhere NEAR your air hose."], ["Dot", "It's a quarter. I'm just telling you it's there."]],
		"Regular Steve": [["Regular Steve", "YOU WERE FOLDED {DAY}. DOES IT HURT TO FOLD."], ["Norb", "I was out of breath."], ["Regular Steve", "I CAN LEND YOU SOME. I HAVE NOT BEEN USING MINE."]],
		"Brad": [["Brad", "You've got to breathe from the stomach, bro. {Day} you were doing it from the hat."], ["Norb", "It's got a vent."], ["Brad", "...Does it?"]],
		"Gus": [["Gus", "Trough's free. If you're thirsty."], ["Norb", "That's for cows."], ["Gus", "They don't mind."]]},
	"dug": {
		"Mom": [["Mom", "I saw you going through somebody's things {day}, sweetie. Did you put them back?"], ["Norb", "In order."], ["Mom", "That's my boy."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "{Day}, {when}. \"Norbert, up to the elbow.\" Did you find it, dear?"], ["Norb", "Find WHAT?"], ["Mrs. Hendershot", "That's just what I've put."]],
		"Sheriff Buckley": [["Sheriff Buckley", "I saw you with your arm in something {day}, son. I looked at my shoes."], ["Norb", "Why?"], ["Sheriff Buckley", "In case they ever ask me under oath. They're brown."]],
		"Ms. Quill": [["Ms. Quill", "You went through that very thoroughly {day}, Mr. Plunkett."], ["Norb", "Thank you."], ["Ms. Quill", "You put it back in no order whatsoever. I had to walk away."]],
		"Kiran": [["Kiran", "Get any loot, man? I saw you digging."], ["Norb", "It's called evidence."], ["Kiran", "That's what I tell my mom, dude. She still wants it off the floor."]],
		"Wanda": [["Wanda", "You had your whole arm in there {day}, sugar."], ["Norb", "I was working."], ["Wanda", "Then you'll wash like a working man, before you touch my counter."]],
		"Dot": [["Dot", "Saw you digging. Find anything?"], ["Norb", "It's EVIDENCE now."], ["Dot", "I'd go to fifty cents."]],
		"Regular Steve": [["Regular Steve", "YOU PUT YOUR ARM IN THE THING. THE THING DID NOT BITE YOU."], ["Norb", "They don't usually."], ["Regular Steve", "USUALLY. I WILL KEEP USING THE STICK."]],
		"Brad": [["Brad", "What were you digging for {day}, bro?"], ["Norb", "The truth."], ["Brad", "Was it at the bottom?"], ["Norb", "...It was mostly receipts."]],
		"Gus": [["Gus", "Lose a calf?"], ["Norb", "WHAT?"], ["Gus", "That's how far in you were."]]},
	"stood": {
		"Mom": [["Mom", "You stood there so long {day}, hon. I nearly brought you a blanket."], ["Norb", "I was on a stakeout."], ["Mom", "I know. I told everybody not to look at you."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "{Day}, {when}. \"Norbert, standing.\" And then \"ditto\", dear, all the way down."], ["Norb", "I was thinking."], ["Mrs. Hendershot", "I've put that with a question mark."]],
		"Sheriff Buckley": [["Sheriff Buckley", "You stood in one place so long {day}, son, I nearly wrote you a ticket."], ["Norb", "For WHAT?"], ["Sheriff Buckley", "Parking."]],
		"Kiran": [["Kiran", "Were you, like, paused {day}, man?"], ["Norb", "I was OBSERVING."], ["Kiran", "Cool. I didn't want to touch anything and lose your spot."]],
		"Dot": [["Dot", "You were standing around {day}. Guy asked me how much you were."], ["Norb", "What did you TELL him?"], ["Dot", "I said make an offer."]],
		"Regular Steve": [["Regular Steve", "YOU STOOD STILL FOR A LONG TIME {DAY}. THAT IS MY FAVORITE ONE."], ["Norb", "Your favorite what?"], ["Regular Steve", "OF THE THINGS PEOPLE DO."]],
		"Gus": [["Gus", "You stood real good {day}."], ["Norb", "...Thank you?"], ["Gus", "Most folks fidget."]]},
	"bit": {
		"Mom": [["Mom", "I saw what that bird did to you {day}, sweetie. Do you want a bandage?"], ["Norb", "It's a battle wound."], ["Mom", "Then I'll get the ones with the rockets on."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "{Day}, {when}. I've had to rule the page into two columns, dear."], ["Norb", "What ARE they?"], ["Mrs. Hendershot", "You and the goose. I shouldn't look at the totals."]],
		"Sheriff Buckley": [["Sheriff Buckley", "That goose got you pretty good {day}. You want to press charges?"], ["Norb", "CAN I?"], ["Sheriff Buckley", "I tried once, son. He ate the form."]],
		"Dot": [["Dot", "Goose got you."], ["Norb", "It was an ambush."], ["Dot", "He was standing right there."]]},
	"shot": {
		"Mom": [["Mom", "Did my picture come out, hon? Which one did you use?"], ["Norb", "You're TALKING in all of them."], ["Mom", "Well, who was I talking to? That'll tell you which one's the good one."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "If my photograph's in a file, dear, I'd like to know which one."], ["Norb", "You're under H."], ["Mrs. Hendershot", "I'd rather be under S. For \"sources\"."]],
		"Sheriff Buckley": [["Sheriff Buckley", "That picture you took of me, son. Did I have my stomach in?"], ["Norb", "...Yes."], ["Sheriff Buckley", "How long have I got to keep it there?"]],
		"Ms. Quill": [["Ms. Quill", "You have taken out one photograph of me, Mr. Plunkett. It is due back in three weeks."], ["Norb", "Can I RENEW it?"], ["Ms. Quill", "If nobody else has asked for me."]],
		"Kiran": [["Kiran", "Could I get a copy of that photo, man? My mom's got a frame for me."], ["Norb", "What's in it NOW?"], ["Kiran", "The guy it came with. She says he calls more."]],
		"Wanda": [["Wanda", "You should've warned me about that picture, sugar. I'd have turned around."], ["Norb", "Then I'd have gotten the BACK of you."], ["Wanda", "That's the one with the bow on it, hon."]],
		"Dot": [["Dot", "You took my picture."], ["Norb", "It's for the file."], ["Dot", "That's two dollars."]],
		"Regular Steve": [["Regular Steve", "YOU HAVE A SMALL FLAT STEVE. IS HE WELL."], ["Norb", "He's in an envelope."], ["Regular Steve", "TELL HIM I SAID HELLO."]],
		"Brad": [["Brad", "That picture you took, bro. Which one's my good side?"], ["Norb", "I've written \"INCONCLUSIVE\"."], ["Brad", "...So both, then."]],
		"Gus": [["Gus", "That picture you took. Is the barn in it?"], ["Norb", "No."], ["Gus", "It's a good barn."]]},
	"nap": {
		"Mom": [["Mom", "I had the loveliest rest {day}, hon. You were telling me something."], ["Norb", "It was important."], ["Mom", "It must have been, sweetie. I didn't miss a wink of it."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "{Day}, {when}. \"Norbert began to explain.\" And then there's just a line, dear. It goes right off the page."], ["Norb", "You fell asleep."], ["Mrs. Hendershot", "The pen did."]],
		"Sheriff Buckley": [["Sheriff Buckley", "What was it you were telling me {day}, son? I'd like to hear it again."], ["Norb", "You were interested?"], ["Sheriff Buckley", "Around ten at night, if you could. Slow, like that."]],
		"Ms. Quill": [["Ms. Quill", "I was not asleep {day}, Mr. Plunkett. I was closed for lunch."], ["Norb", "It was {when}."], ["Ms. Quill", "It was a small lunch."]],
		"Kiran": [["Kiran", "Dude, I had this dream {day}, and you were in it, explaining it."], ["Norb", "What was it about?"], ["Kiran", "I don't know, man. I nodded off."]],
		"Wanda": [["Wanda", "That's the first time I've been off my feet all week, sugar, when you were talking {day}. And I was standing up."], ["Norb", "You're welcome."]],
		"Dot": [["Dot", "You put me to sleep {day}."], ["Norb", "You were listening. With your eyes shut."], ["Dot", "I dreamed I gave somebody a refund. Don't do it again."]],
		"Regular Steve": [["Regular Steve", "YOU SPOKE, AND I SHUT MY EYES, AND THEN IT WAS LATER."], ["Norb", "That's called SLEEPING, Steve."], ["Regular Steve", "IT IS VERY EFFICIENT."]],
		"Brad": [["Brad", "I wasn't asleep {day}, bro. I was buffering."], ["Norb", "You snored."], ["Brad", "That's the fan."]],
		"Gus": [["Gus", "Good talk {day}."], ["Norb", "You were asleep."], ["Gus", "Yep."]]},
	"woke": {
		"Mom": [["Mom", "I couldn't drop off again, hon, after you woke me. I made a list."], ["Norb", "Of what?"], ["Mom", "Things that could've waited for breakfast. You've got all the top ones."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "I've found the place where you woke me up, dear. {when}. The writing goes uphill."], ["Norb", "What does it say?"], ["Mrs. Hendershot", "\"Hat.\""]]},
	"late": {
		"Sheriff Buckley": [["Sheriff Buckley", "I saw you out at {when}, son."], ["Norb", "I saw you."], ["Sheriff Buckley", "...Then neither one of us was there."]],
		"Regular Steve": [["Regular Steve", "YOU WERE OUTSIDE IN THE DARK. I WAS ALSO OUTSIDE IN THE DARK. WE COULD HAVE DONE IT TOGETHER."], ["Norb", "We DID, Steve."], ["Regular Steve", "GOOD. I THOUGHT SO."]]}}
## How it goes in Mrs. Hendershot's log, if he asks what he missed. {a}: who saw it.
const LOG := {"ran": "{when}. Norbert went by {a} at a run. There was nothing behind him. I looked twice.", "rode": "{when}. A bicycle. Norbert was on it. {a} stood well back.", "snuck": "{when}. Norbert crept past {a}. {a} let him.",
	"puffed": "{when}. Norbert stopped to look at the ground, in front of {a}. He looked at it for some time.", "dug": "{when}. Norbert had an arm in something. {a} saw which arm.", "bit": "{when}. The goose and Norbert had words. {a} was a witness.",
	"nap": "{when}. Norbert was talking to {a}. Then he was talking by himself."}
const FACTS := ["A witness remembers a hat first, a coat second, and a face last. That's why I put all the work into the hat."]

static var _next := 0.0
static var _for := {} # how long he's been at it, by what it is
static var _bites := -1
static var _bored := -1


static func box() -> Dictionary: return Extras.box("you_did")
static func on(g: Game) -> bool: return G.hero == "Norb" and G.special == "" and Dreams.on == "" and g.place != null and g.norb != null and G.place == "pudding" and g.story.cases_open()


static func clock(h: float) -> String: return "%d:%02d %s" % [(int(h) % 24 + 11) % 12 + 1, int(fmod(h, 1.0) * 60.0), "AM" if int(h) % 24 < 12 else "PM"]


## Somebody's seen him at it. It's the last time that they'll remember.
static func saw(what: String, who: String) -> void:
	if not SAW.has(what) or not SAW[what].has(who) or box().has("said_%s_%s" % [what, who]): return
	box()["%s_%s" % [what, who]] = [G.seconds, G.hour, Hours.days()]


## Who's near enough, and awake, and where they'd notice.
static func witnesses(g: Game) -> Array:
	var p := g.place
	return Astir.FOLK.filter(func(who: String) -> bool: return _sees(g, p, who)) + Hours.MORE.filter(func(who: String) -> bool: return _sees(g, p, who))


static func _sees(g: Game, p: Place, who: String) -> bool:
	var w: Variant = p.folk.get(who)
	if not is_instance_valid(w) or WeeHours.away(w) or w.pose in ["lie", "asleep"]: return false
	if w.position.distance_to(g.norb.position) > NEAR: return false
	return p.inside < 0 or p.room_of(w.position) == p.inside # from a window they can see the street. From the street he's in, nobody sees through a wall


static func note(g: Game, what: String) -> void:
	var l := witnesses(g)
	for who: String in l: saw(what, who)
	l.erase("Mrs. Hendershot")
	if l.is_empty() or not LOG.has(what) or not Astir.on() or G.seconds < float(box().get("log_" + what, -INF)) + 900.0 or G.seconds < float(box().get("logged", -INF)) + 240.0: return
	box()["log_" + what] = G.seconds
	box()["logged"] = G.seconds
	Astir.note((LOG[what] as String).format({"when": clock(G.hour), "a": l[0]}))


## What he's up to this moment, and how many seconds of it before it counts.
static func doing(g: Game) -> Dictionary:
	var out := g.place.inside < 0
	var n := g.norb
	if Bike.on: return {"rode": 1.2} if Bike.speed > 2.0 else {}
	if n.sneaking: return {"snuck": 2.0} if n.speed > 0.4 and g.guards.is_empty() else {}
	if n.puffed: return {"puffed": 1.0} if n.speed < 0.1 else {}
	if n.speed > 3.4: return {"ran": 1.4} if out and not Wind.scared(g) else {}
	if n.speed < 0.05 and out: return {"stood": 45.0, "late": 1.0} if G.hour > 1.0 and G.hour < 4.5 else {"stood": 45.0}
	return {"late": 1.0} if out and G.hour > 1.0 and G.hour < 4.5 else {}


static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0: return
	_next = 0.4
	if g.robot or not on(g): return
	look(g, 0.4)


static func look(g: Game, dt: float) -> void:
	var bites := int(G.looked.get("goose_bites", 0))
	if _bites >= 0 and bites > _bites: note(g, "bit")
	_bites = bites
	var bored := int(G.flags.get("bored", 0))
	if _bored >= 0 and bored > _bored:
		for who: String in Astir.FOLK + Hours.MORE:
			var w: Variant = g.place.folk.get(who)
			if not is_instance_valid(w) or w.pose != "asleep" or w.position.distance_to(g.norb.position) > NEAR: continue
			saw("nap", who)
			if who != "Mrs. Hendershot" and Astir.on(): Astir.note((LOG.nap as String).format({"when": clock(G.hour), "a": who}))
	_bored = bored
	for who: String in SAW.shot: if G.looked.has("shot_" + who) and not box().has("shot_" + who): saw("shot", who)
	if g.busy > 0:
		_for.clear()
		_came(g)
		return
	var now := doing(g)
	for k: String in _for.keys(): if not now.has(k): _for.erase(k)
	for k: String in now:
		var was: float = _for.get(k, 0.0)
		_for[k] = was + dt
		if was < now[k] and _for[k] >= now[k]: note(g, k)
		elif was >= now[k] and fmod(_for[k], 2.0) < dt: for who: String in witnesses(g): saw(k, who) # and whoever he comes to next


## Whoever he stops to talk to wasn't run past. He was running to THEM.
static func _came(g: Game) -> void:
	for k: String in ["ran", "rode"]:
		for who: String in SAW[k]:
			var m: Array = box().get("%s_%s" % [k, who], [])
			if m.is_empty() or G.seconds > float(m[0]) + 20.0 or box().has("said_%s_%s" % [k, who]): continue
			var w: Variant = g.place.folk.get(who)
			if is_instance_valid(w) and w.position.distance_to(g.norb.position) < 3.5: box().erase("%s_%s" % [k, who])


## He's been through somebody's things, out in the open. (Indoors there's somebody whose things they are: manners.gd.)
static func searched(s: Story, _id: String) -> void:
	if on(s.g) and not s.g.robot and s.g.place.inside < 0: note(s.g, "dug")


## What this person's got to bring up, or "". The latest thing goes first.
static func due(who: String) -> String:
	if G.seconds < float(box().get("last", -REST)) + REST: return ""
	var best := ""
	var at := -INF
	for k: String in SAW:
		var it := "%s_%s" % [k, who]
		if not SAW[k].has(who) or not box().has(it) or box().has("said_" + it): continue
		var t := float(box()[it][0])
		if G.seconds < t + LATER or t <= at: continue
		best = k
		at = t
	return best


static func words(what: String, who: String) -> Array:
	var m: Array = box()["%s_%s" % [what, who]]
	var ago := Hours.days() - int(m[2])
	var day := "today" if ago <= 0 else "yesterday" if ago == 1 else "the other day"
	var fill := {"when": clock(float(m[1])), "day": day, "Day": day.left(1).to_upper() + day.substr(1), "DAY": day.to_upper()}
	return SAW[what][who].map(func(l: Array) -> Array: return [l[0], (l[1] as String).format(fill)])


static func hello(s: Story, who: String) -> bool:
	if not on(s.g) or not s.g.place.folk.has(who): return false
	var k := due(who)
	if k == "": return false
	var l := words(k, who)
	box()["said_%s_%s" % [k, who]] = 1
	box()["last"] = G.seconds
	s.g.face(s.g.place.folk[who], s.g.norb)
	await s._case_talk(l)
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: you_did, " + t)
	var was := box().duplicate(true)
	box().clear()
	for k: String in SAW:
		for who: String in SAW[k]:
			for l: Array in SAW[k][who]:
				if l[0] not in ["Norb", who]: bad.call("%s talks in what %s says about %s" % [l[0], who, k])
				if (l[1] as String).length() > 150: bad.call("%s goes on for %d letters" % [who, (l[1] as String).length()])
				if who == "Regular Steve" and l[0] == who and l[1] != (l[1] as String).to_upper(): bad.call("Steve's gone quiet: " + l[1])
			saw(k, who)
			for l: Array in words(k, who): if "{" in l[1]: bad.call("there's a hole in: " + l[1])
			box().clear()
	# nobody's seen anything
	g.set_hour(14.0, true)
	await g.go("pudding", "porch")
	if due("Mom") != "" or due("Mrs. Hendershot") != "": bad.call("somebody's got something to say, and he's done nothing")
	# he runs by, creeps by and stands about, next to whoever's out
	var who := "Regular Steve"
	var w: Person = g.place.folk.get(who)
	if w == null or w.position.y < -1.0:
		bad.call("there's no Steve")
		return
	g.norb.position = g.place.nearest_free(w.position + Vector3(0, 0, 2.0))
	g.norb.puffed = false
	for q: Array in [["ran", 5.0, false], ["snuck", 1.0, true], ["stood", 0.0, false]]:
		g.norb.speed = q[1]
		g.norb.sneaking = q[2]
		_for.clear()
		for i in 130: look(g, 0.4)
		if not box().has(q[0] + "_" + who): bad.call("Steve never saw it: %s, %s" % [q[0], doing(g)])
	g.norb.speed = 0.0
	g.norb.sneaking = false
	if due(who) != "": bad.call("he brought it up on the spot")
	# if it was Steve he was running to, there's nothing to bring up
	var seen: Array = box()["ran_" + who]
	box()["ran_" + who] = [G.seconds, seen[1], seen[2]]
	_came(g)
	if box().has("ran_" + who): bad.call("Steve thinks he ran past, and he'd come to see him")
	box()["ran_" + who] = seen
	var t := G.seconds
	G.seconds += LATER + 1.0
	var n := 0
	while due(who) != "" and n < 9:
		var k := due(who)
		if not await hello(g.story, who): bad.call("he wouldn't say it: " + k)
		if due(who) != "": bad.call("no rest between two")
		G.seconds += REST + 1.0
		n += 1
	if n != 3: bad.call("Steve said %d things about three" % n)
	# far off, nobody notices
	box().clear()
	g.norb.position = g.place.nearest_free(w.position + Vector3(0, 0, 14.0))
	note(g, "ran")
	if box().has("ran_" + who): bad.call("Steve's got very good eyes")
	G.seconds = t
	box().clear()
	box().merge(was)
	print("YOU DID: %d things, %d answers" % [SAW.size(), SAW.values().reduce(func(a: int, d: Dictionary) -> int: return a + d.size(), 0)])

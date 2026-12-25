class_name Np
extends RefCounted
## SPOILERS. Two letters at the end of nearly every file: N.P. He was only ever going to work it out in the last case, so in the
## meantime he works it out WRONG. After a few loose ends he wonders. After a few more he's sure: N.P. is some poor man, the whole
## town's plotting against him, and somebody's got to warn him. So he mails him a letter. It's delivered.

const WONDERS := 3 # loose ends
const SURE := 6
const POST := 170.0 # seconds, for a letter to go around the corner
const ASKED := 4 # how many of them won't say, before he sees a pattern

const NOTICE := [["Norb", "Hold on. N.P. Those two letters. They're on everything I shut."], ["Norb", "%s Always at the bottom. Always the same two letters."]]
const GUESSES := [["National Pastry", "National Pastry. It'd explain the pie. It'd explain everybody being so NICE about it."],
	["Nobody's Pigeon", "Nobody's Pigeon. So whose pigeon IS it? I've never liked that question."],
	["Not Pudding Falls", "Not Pudding Falls. That's every other town in the world. That's a lot of suspects."]]

const TURN := [["Norb", "I've been an idiot. N.P. isn't a secret society. It's a man."],
	["Norb", "They've got a day circled. They've got a list. It's never \"love from N.P.\" It's always \"N.P. must not know.\""],
	["Norb", "He doesn't know. The whole town's in on it, and nobody's told him. Some poor man's just sitting at home."],
	["Norb", "...Somebody's got to warn him."]]
## If he's shut the one with the hats, he's got to get round it somehow.
const DISGUISE := ["Norb", "And the hats are all in MY size because I'm the disguise. They'll walk right up to him, and he'll think it's only me."]
const WAYS := [["\"THEY'RE COMING ON A TUESDAY. TRUST NOBODY.\"", "Short. It gives him a day to pack."],
	["\"ACT NATURAL. DON'T EAT THE PIE.\"", "That's going to hurt him, about the pie. But he's got to live."],
	["\"YOU'RE NOT ALONE. THERE'S TWO OF US.\"", "I didn't plan to write that one. It just came out."]]
const MAILED := [["Norb", "Signed, \"A FRIEND\". And on the front, just \"N.P., PUDDING FALLS\". I don't have an address."], ["Norb", "The mailman'll know him. The mailman knows everybody."]]

## Each of them's been asked not to say. None of them's any good at it.
const SAYS := {
	"Wanda": [["Wanda", "N.P.? Oh. That's... Nice Pie, sugar."], ["Norb", "You'd write that on a pie?"], ["Wanda", "I would if it was nice."]],
	"Sheriff Buckley": [["Sheriff Buckley", "No Parking."], ["Norb", "On a calendar?"], ["Sheriff Buckley", "You can't park there either, son."]],
	"Dot": [["Dot", "Not Paid."], ["Norb", "What hasn't he paid for?"], ["Dot", "You'd be amazed."]],
	"Kiran": [["Kiran", "No problem, man."], ["Norb", "I haven't asked you for anything yet."], ["Kiran", "No, that's... N.P. No Problem. That's what it is. Phew."], ["Norb", "Why did you say \"phew\"?"]],
	"Ms. Quill": [["Ms. Quill", "New Paperbacks."], ["Norb", "It was on a hat, Ms. Quill."], ["Ms. Quill", "They're very popular, Mr. Plunkett."]],
	"Mrs. Hendershot": [["Mrs. Hendershot", "I couldn't tell you, Norbert."], ["Norb", "You've told me what's in Steve's recycling."], ["Mrs. Hendershot", "And I'd do it again. But I couldn't tell you that."]],
	"Regular Steve": [["Regular Steve", "THAT IS EASY. IT IS NORBERT PLUN."], ["Regular Steve", "..."], ["Regular Steve", "IT IS NOT EASY. I DO NOT KNOW. GOODBYE."], ["Norb", "He thinks everybody's me. It's sort of sweet."]],
	"Mom": [["Mom", "Nap. ...Please."], ["Norb", "\"Nap Please\"?"], ["Mom", "I'm not very good at this, hon. Are you hungry?"]],
	"Gus": [["Gus", "Nope."], ["Norb", "Nope, you don't know? Or it STANDS for \"Nope\"?"], ["Gus", "Yep."]],
	"Brad": [["Brad", "Bro, I was told to say \"New Protein\". Was that good? Did I do it good?"], ["Norb", "TOLD by who?"], ["Brad", "New Protein, bro."]]}
## Not yet, he doesn't. He's saving it till the letter's come back.
const STEVE := [["Regular Steve", "I HAVE BEEN ASKED NOT TO BE ASKED."], ["Norb", "By WHO?"], ["Regular Steve", "I HAVE ALSO BEEN ASKED THAT."]]
const PATTERN := [["Norb", "That's four of them. They all know who he is, and they all went the same shade of pink."], ["Norb", "It's like the whole town's been reading the same book."]]

const LETTER := [["Mom", "There's a letter for you, honey. It came this morning."], ["Norb", "That's MY letter. That's my writing. \"N.P., PUDDING FALLS.\" It's come back!"], ["Mom", "Well, it says N.P., sweetie."],
	["Norb", "I know what it says! They couldn't FIND him. So they just put it through the nearest door!"], ["Mom", "..."], ["Norb", "He's further underground than I thought."], ["Mom", "Yes, hon. He's right down there. I'll do you a sandwich."]]


## Once he's been to his own party, he knows what every one of those notes was about. It goes under them in the file, in green.
## [a bit of the note, what he's put]. Any other with the two letters in it gets one of KNEW.
const ANSWERS := [["tagged: HOLD FOR N.P", "Forty pies a day, and one of them was mine."], ["SIX FOOT TENDER", "Me. There was nobody else it could have been."], ["Not Pork BALLOONS", "It doesn't stand for \"Not Pork\"."], ["got KEYS", "Me. I've got the keys. I'm N.P."], ["Shout WHAT?", "\"SURPRISE.\" It was \"SURPRISE\"."],
	["in my HOUSE", "Of course he has. He lives here."], ["Whose suit?", "Mine. ...Let out at the middle?"], ["Promised WHO?", "Me. They promised it about me."], ["the Tuesday thing", "It was my Tuesday thing."], ["It's a LOT of tenders", "It wasn't, in the end."], ["HASN'T ASKED ABOUT TUESDAY", "I've asked now."], ["WEAR THE HAT", "She did cry. I saw."]]
const KNEW := ["N.P. That's me.", "That one was for me, too.", "It's me. It was me the whole time.", "Me again."]


static func knew(end: String) -> String:
	if not G.did("party"): return ""
	for q: Array in ANSWERS: if (q[0] as String).to_lower() in end.to_lower(): return q[1] # however loud he is about it
	return KNEW[absi(end.hash()) % KNEW.size()] if "N.P." in end else ""


static func box() -> Dictionary: return Extras.box("np")


static func on() -> bool: return G.hero == "Norb" and G.special == "" and not Plus.on() and not G.cases.has("last") and not G.did("party")


## He's just closed one. Is there anything in it?
static func think(s: Story) -> void:
	if not on(): return
	var n := s.ends().size()
	var b := box()
	if n >= SURE and not b.has("sent"):
		b["wondered"] = 1
		await s._case_talk(TURN.slice(0, 3) + ([DISGUISE] if int(G.cases.get("fedora", 0)) == -1 else []) + TURN.slice(3))
		b["way"] = await _choose(s, WAYS)
		await s._case_talk(MAILED)
		b["sent"] = G.seconds
	elif n >= WONDERS and not b.has("wondered"):
		var l: Array = s.ends().slice(0, 3)
		await s._case_talk([NOTICE[0], ["Norb", (NOTICE[1][1] as String) % " ".join(l)], ["Norb", "What's it stand for?"]])
		b["wondered"] = 1 + await _choose(s, GUESSES)


static func _choose(s: Story, of: Array) -> int:
	s.g.lock()
	s.right = 0
	var i := await s.g.ask(of.map(func(q: Array) -> String: return q[0]))
	s.right = -1
	await s.say("Norb", of[i][1])
	s.g.hush()
	s.g.loose()
	return i


## The letter's been. Mom has it.
static func due(who: String) -> bool: return who == "Mom" and on() and box().has("sent") and not box().has("back") and G.seconds >= float(box().sent) + POST


static func letter(s: Story) -> void:
	box()["back"] = 1
	box().erase("asked_Regular Steve")
	await s._case_talk(LETTER)


static func chat(s: Story, who: String) -> Array:
	if not on() or not box().has("sent") or not SAYS.has(who) or box().has("asked_" + who): return []
	return [["Do you know anybody called N.P.?", ask.bind(s, who)]]


static func ask(s: Story, who: String) -> void:
	box()["asked_" + who] = 1
	await s._case_talk(STEVE if who == "Regular Steve" and not box().has("back") else SAYS[who])
	if not box().has("pattern") and SAYS.keys().filter(func(w: String) -> bool: return box().has("asked_" + w)).size() >= ASKED:
		box()["pattern"] = 1
		await s._case_talk(PATTERN)


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: np, " + t)
	var had := G.cases.duplicate()
	G.cases.clear()
	G.extra.erase("np")
	var l: Array = g.story.ENDS.keys()
	await think(g.story)
	if not box().is_empty(): bad.call("he's wondering already")
	for i in WONDERS: G.cases[l[i]] = -1
	await think(g.story)
	if not box().has("wondered") or box().has("sent"): bad.call("he should be wondering")
	if not chat(g.story, "Dot").is_empty(): bad.call("he's asking about it too soon")
	for i in SURE: G.cases[l[i]] = -1
	await think(g.story)
	if not box().has("sent"): bad.call("he never warned anybody")
	if due("Mom"): bad.call("that was a quick letter")
	for w: String in SAYS:
		if chat(g.story, w).size() != 1: bad.call("he can't ask " + w)
		await ask(g.story, w)
		if not chat(g.story, w).is_empty(): bad.call("he asks %s twice" % w)
	box()["sent"] = G.seconds - POST
	if not due("Mom"): bad.call("it never came")
	if not await Afters.hello(g.story, "Mom") or due("Mom"): bad.call("Mom's kept it")
	if chat(g.story, "Regular Steve").is_empty(): bad.call("Steve never gets to say it")
	else: await ask(g.story, "Regular Steve")
	G.cases["last"] = 1
	if on(): bad.call("he's still wondering, at the end")
	for t: Array in [NOTICE, TURN, MAILED, PATTERN, LETTER] + SAYS.values(): for q: Array in t: if (q[1] as String).length() > 175: bad.call("too long: " + q[1])
	if g.busy > 0: bad.call("he's been left locked")
	var been: bool = G.did("party")
	G.flags["party"] = false
	if knew("N.P.") != "": bad.call("he knows too soon")
	G.flags["party"] = true
	var all: Array = Cases.LIST.map(func(c: Dictionary) -> String: return c.get("end", "")) + Plus.MIXED.values().map(func(c: Dictionary) -> String: return c.get("end", ""))
	for q: Array in ANSWERS: if not all.any(func(e: String) -> bool: return (q[0] as String).to_lower() in e.to_lower()): bad.call("nothing says " + q[0])
	if all.any(func(e: String) -> bool: return "N.P." in e and knew(e) == ""): bad.call("he still doesn't know who it is")
	G.flags["party"] = been
	G.cases = had
	G.extra.erase("np")
	print("ROBOT nobody will say who N.P. is")

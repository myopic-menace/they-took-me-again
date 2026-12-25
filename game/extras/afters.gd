class_name Afters
extends RefCounted
## SPOILERS. What came of it. A few minutes after a case is closed, whoever it was about calls out as he goes by, and there's one
## more thing to say: how it's going, or the bit of it that never got answered. Each is told once, and nothing waits for one.

const WAIT := 150.0 # seconds since he closed it
const REST := 100.0 # and since the last one he was told

## By case: who, what they call out, and what's said. "till": the step after which it wouldn't make sense any more.
const CODA := {
	"pie": {"who": "Wanda", "call": "Norbert! I got a tip.", "talk": [["Wanda", "Dale left a dollar last night. Under the plate. First time since Easter."], ["Norb", "Then he knows that you KNOW."], ["Wanda", "Don't be silly, hon. There was a note with it."], ["Norb", "What did it SAY?"], ["Wanda", "\"For the thief.\""]]},
	"tenders": {"who": "Wanda", "till": "party", "call": "Sugar? You're good with numbers.", "talk": [["Wanda", "How tall's my freezer? On the inside?"], ["Norb", "Six foot one. I've stood in it. It was August."], ["Wanda", "Huh."], ["Norb", "Why?"], ["Wanda", "No reason, hon. ...Six foot ONE?"]]},
	"fedora": {"who": "Regular Steve", "till": "party", "call": "NORBERT. I HAVE PUT ON THE HAT.", "talk": [["Regular Steve", "I HAVE PUT ON THE HAT. NOW I CANNOT SEE THE SKY."], ["Norb", "It's the BRIM, Steve. That's what it's for."], ["Regular Steve", "THEN HOW DO YOU KNOW IF ANYBODY IS COMING."], ["Norb", "..."], ["Norb", "You tip it back. About an INCH. There."], ["Regular Steve", "OH. IT IS STILL THERE."]]},
	"pump": {"who": "Dot", "call": "You still going on about pump three?", "talk": [["Norb", "Where IS it, Dot? One, two, four. Where's THREE?"], ["Dot", "Sign man charged by the number. My dad had him do a one, a two and a four. Saved himself nine dollars."], ["Norb", "I've got a whole BINDER on this."], ["Dot", "He told that story every Christmas. He'd hold up the three fingers."], ["Norb", "...Which three?"], ["Dot", "One, two and four."]]},
	"mayor": {"who": "Sheriff Buckley", "call": "Son. We heard from Dobbs.", "talk": [["Norb", "MAYOR Dobbs? He went out for a sandwich in 1996!"], ["Sheriff Buckley", "He sent a card. It's a place in Delaware. He says it's very popular."], ["Norb", "And he LIKES it there?"], ["Sheriff Buckley", "He doesn't know yet, son. He's third in line."]]},
	"book": {"who": "Ms. Quill", "till": "party", "call": "Mr. Plunkett. Somebody's written in it.", "talk": [["Ms. Quill", "The book came by this morning. There's pencil on page forty."], ["Norb", "That's DEFACEMENT."], ["Ms. Quill", "It is. It says, \"He'll like this part.\""], ["Norb", "You'll want an eraser. I've got three."], ["Ms. Quill", "No, thank you, Mr. Plunkett. I've put a bookmark in it."]]},
	"birds": {"who": "Kiran", "till": "party", "call": "Hey, man! Gerald went up today!", "talk": [["Kiran", "Three times, man. THREE. I had to find the charger."], ["Norb", "So he's getting OUT. Whoever he is."], ["Kiran", "He went to the gas station, and he looked at a bush for a while."], ["Norb", "Good for HIM. You've got to start with a bush."], ["Kiran", "Yeah. We're all pretty happy about it."]]},
	"bingo": {"who": "Sheriff Buckley", "till": "party", "call": "Son. Hypothetically.", "talk": [["Sheriff Buckley", "Say a man had gold glitter in his cruiser. In the vents."], ["Norb", "How MUCH glitter?"], ["Sheriff Buckley", "I put the heat on, and it was New Year's."], ["Norb", "You'll want tape. Wrap it around your hand, sticky side out."], ["Sheriff Buckley", "I arrested a fella this morning. He said thank you. He said it was BEAUTIFUL."]]},
	"ranch": {"who": "Wanda", "call": "Sugar! I looked him in the eye!", "talk": [["Wanda", "The bucket fella. This morning. I thought, no, I'm going to say hello properly."], ["Norb", "And?"], ["Wanda", "Loveliest lashes I ever saw on a man."], ["Norb", "Wanda. He's a COW."], ["Wanda", "He works nights, hon. We all look like something."]]},
	"shapes": {"who": "Mom", "call": "Hon? A man called for you.", "talk": [["Mom", "From the mall. A Mr. Hank. He said you're a natural."], ["Norb", "WRONG NUMBER."], ["Mom", "He said, is that Norbert's mother?"], ["Norb", "It's a very common NAME."], ["Mom", "He said you're on at ten on Thursday, and he's saving you the good tongs."], ["Norb", "..."], ["Norb", "Which TONGS?"]]},
	"hole9": {"who": "Carl", "call": "Kid. Clown coughed up another one.", "talk": [["Norb", "What's it SAY?"], ["Carl", "\"IS HE STILL UP THERE.\" It's typed."], ["Norb", "What did you tell them?"], ["Carl", "I put \"WHO?\""], ["Norb", "That's GOOD, Carl."], ["Carl", "They sent back a form."]]},
	"crunch": {"who": "Brad", "call": "Bro. BRO. The lettuce guys read it.", "talk": [["Norb", "The tender thing? Are you FIRED?"], ["Brad", "They cried, bro. They want me to do one for lettuce."], ["Norb", "What did you WRITE?"], ["Brad", "\"Cold. Wet. It showed up.\""], ["Norb", "..."], ["Norb", "I can HEAR it, Brad."]]},
	"gasman": {"who": "Sheriff Buckley", "call": "You were up late, son.", "talk": [["Norb", "So were YOU. You answered in four minutes."], ["Sheriff Buckley", "I was up anyway."], ["Norb", "You put \"MARSH gas\"."], ["Sheriff Buckley", "I'm branching out."]]},
	"asleep": {"who": "Mom", "call": "Hon, I've had a thought. About our case.", "talk": [["Norb", "It's CLOSED, Mother."], ["Mom", "I know. But what if it was Steve?"], ["Norb", "Steve was at the bowling alley."], ["Mom", "Was he, though? I drew a little chart."], ["Norb", "..."], ["Norb", "That's a good NOSE."]]},
	"star": {"who": "Mom", "call": "Hon? Wanda says you were asking.", "talk": [["Norb", "Have you still got it? The PHOTO?"], ["Mom", "It's in my purse, sweetie. It's behind the coupons."], ["Norb", "You can't even see me in it."], ["Mom", "I can."], ["Norb", "..."], ["Norb", "You've got gravy on your chin."], ["Mom", "That was you too, hon."]]},
}

const FACTS := ["The first bingo hall in the world was a tent. The numbers were beans. You could EAT the evidence.",
	"Helium's the only thing on Earth that leaves on purpose. It gets out of a balloon in a day, and it keeps GOING.",
	"A pigeon can find its way home from six hundred miles. I've gotten lost in a MATTRESS store."]

static var _next := 0.0
static var _called := {} # who's been called out for, and when. It only stops them shouting twice


static func box() -> Dictionary: return Extras.box("afters")


## The one this person's got to tell him now, or "".
static func due(who: String) -> String:
	if G.hero != "Norb" or G.special != "" or G.seconds < float(box().get("last", -REST)) + REST: return ""
	for k: String in CODA:
		var c: Dictionary = CODA[k]
		if c.who != who or box().has("told_" + k) or int(G.cases.get(k, 0)) != -1 or Plus.changed(k): continue
		if c.has("till") and G.did(c.till): continue
		if G.seconds >= float(box().get("shut_" + k, INF)) + WAIT: return k
	return ""


static func hello(s: Story, who: String) -> bool:
	if not s.cases_open(): return false
	if Np.due(who):
		await Np.letter(s)
		return true
	var k := due(who)
	if k == "": return false
	box()["told_" + k] = 1
	box()["last"] = G.seconds
	await s._case_talk(CODA[k].talk)
	return true


static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0: return
	_next = 1.0
	for k: String in CODA: if int(G.cases.get(k, 0)) == -1 and not box().has("shut_" + k): box()["shut_" + k] = G.seconds
	if g.robot or g.busy > 0 or g.norb == null or g.place == null or not g.story.cases_open(): return
	for w: String in g.place.folk:
		var p: Variant = g.place.folk[w]
		if not is_instance_valid(p) or not (p as Node3D).is_visible_in_tree() or p.position.distance_to(g.norb.position) > 6.0: continue
		var k := "np" if Np.due(w) else due(w)
		if k == "" or G.seconds < float(_called.get(k, -INF)) + 60.0: continue
		_called[k] = G.seconds
		g.bark("Hon? There's a letter for you!" if k == "np" else CODA[k].call, p)
		return


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: afters, " + t)
	for k: String in CODA:
		if Cases.find(k).is_empty(): bad.call("there's no case called " + k)
		for l: Array in CODA[k].talk: if (l[1] as String).length() > 175: bad.call("%s goes on for %d letters" % [k, (l[1] as String).length()])
	for k: String in CODA:
		var c: Dictionary = CODA[k]
		G.cases[k] = -1
		var had := G.flags.duplicate()
		if c.has("till"): G.flags.erase(c.till)
		box()["shut_" + k] = G.seconds - WAIT - 1.0
		box()["last"] = -REST
		for o: String in CODA: if o != k: box()["told_" + o] = 1
		box().erase("told_" + k)
		if due(c.who) != k: bad.call("%s has nothing to say about %s" % [c.who, k])
		if not await hello(g.story, c.who): bad.call("%s didn't say it" % c.who)
		if due(c.who) != "": bad.call("%s says it twice" % c.who)
		G.flags = had
	if g.busy > 0: bad.call("he's been left locked")
	G.extra.erase("afters")
	print("ROBOT %d of them had one more thing to say" % CODA.size())

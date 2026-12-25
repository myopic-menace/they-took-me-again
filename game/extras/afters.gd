class_name Afters
extends RefCounted
## SPOILERS. What came of it. A few minutes after a case is closed, whoever it was about calls out as he goes by, and there's one
## more thing to say: how it's going, or the bit of it that never got answered. Each is told once, and nothing waits for one.

const WAIT := 150.0 # seconds since he closed it
const REST := 100.0 # and since the last one he was told

## By case: who, what they call out, and what's said. "till": the step after which it wouldn't make sense any more.
## One that goes on from another isn't named for a case: "of" is the cases it needs shut, and "then" the one that has to be told first.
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
	"airport": {"who": "Mrs. Hendershot", "call": "Norbert! There's a card from DENVER.", "talk": [["Mrs. Hendershot", "Mr. Olmstead got there. The Captain drove him, in the van. It took three days. They stopped for photographs."], ["Norb", "What does he SAY?"], ["Mrs. Hendershot", "\"Very nice. Mountains. Had a trim. It wasn't the same.\""], ["Norb", "So is he coming HOME?"], ["Mrs. Hendershot", "He's at the airport now, dear."]]},
	"golden": {"who": "Brad", "call": "Bro. We're good, right? About the mustard?", "talk": [["Norb", "You said my toaster post was BEAUTIFUL."], ["Brad", "That was the jar talking."], ["Norb", "It was HONEST mustard."], ["Brad", "..."], ["Brad", "I've got it bookmarked, okay? I read it when I can't sleep. Tell anybody and I'll debunk you."]]},
	"notreal": {"who": "Kiran", "call": "Man! I sold a copy!", "talk": [["Norb", "Of the GAME? To who?"], ["Kiran", "Mrs. Hendershot. She's been on the tutorial for two days."], ["Norb", "She's STUCK?"], ["Kiran", "No, man. She's arguing with it."], ["Norb", "Who's WINNING?"], ["Kiran", "It apologized."]]},
	"decaf": {"who": "Wanda", "call": "Sugar? The bean man called.", "talk": [["Wanda", "Sleepy Joe himself. He wanted to know how we liked them."], ["Norb", "What did you SAY?"], ["Wanda", "I said the whole town slept like babies."], ["Norb", "They slept like MAILBOXES. They were standing UP."], ["Wanda", "He's putting it on the bag, hon."]]},
	"rumble": {"who": "Mom", "call": "Hon? Susan's got an invitation.", "talk": [["Mom", "That little boy with the triangle. He's five on Saturday. He'd like her to come."], ["Norb", "What do you get for a boy who's got a DEATH machine?"], ["Mom", "Batteries, sweetie."], ["Norb", "..."], ["Norb", "What does Susan WEAR?"]]},
	"concon": {"who": "Regular Steve", "call": "NORBERT. THERE IS A LETTER FOR NORM.", "talk": [["Regular Steve", "IT IS FROM THE KNIGHT. HE ASKS IF NORM IS ALSO TIRED."], ["Norb", "..."], ["Norb", "What's his NAME? The knight?"], ["Regular Steve", "HE HAS SIGNED IT \"A KNIGHT\"."], ["Norb", "Write back. Say Norm's fine. Say Norm's bringing a second blanket."]]},
	"aisle9": {"who": "Odell", "call": "Son! Cleveland sent a man.", "talk": [["Norb", "WHAT? What did he DO?"], ["Odell", "He counted the aisles. Seven, eight, ten. He checked a box. Then he asked if there was anywhere a fella could sit down."], ["Norb", "What did you TELL him?"], ["Odell", "He was in there two hours. Rhonda gave him the footstool."]]},
	"snooze": {"who": "Mom", "call": "You were up before me, hon.", "talk": [["Norb", "I set it a minute EARLY."], ["Mom", "I came halfway down. There was a light on."], ["Norb", "I wanted to see what you DO with it."], ["Mom", "I stood on the stairs, sweetie. You were standing at the bottom."], ["Norb", "It's a good minute."], ["Mom", "It's crowded, with two."]]},
	"numbers": {"who": "Mrs. Hendershot", "call": "Norbert. Somebody's ANSWERED.", "talk": [["Mrs. Hendershot", "This morning. I read out my list, and a voice came back. A man. In Norway."], ["Norb", "What did he SAY?"], ["Mrs. Hendershot", "\"Eggs, two. Fish.\""], ["Norb", "It's a CODE."], ["Mrs. Hendershot", "It's supper, dear. He sounds as if he lives alone. I've told him to get some greens."]]},
	"falls": {"who": "Dot", "call": "Quit telling people I'm nice.", "talk": [["Norb", "I never SAID anything!"], ["Dot", "There was nine dollars in the mailbox this morning. In an envelope. \"FOR THE RIVER.\""], ["Norb", "That's a full MONTH."], ["Dot", "It's in quarters. It smells like basement."], ["Norb", "Lots of people have a BASEMENT, Dot."]]},
	"hoa": {"who": "Mrs. Hendershot", "call": "I've had a note from downstairs, dear.", "talk": [["Mrs. Hendershot", "\"Dear upstairs. The carrot has stopped growing. We find we miss it.\""], ["Norb", "They FINED you for that carrot."], ["Mrs. Hendershot", "Eleven times. I've planted another one. I've aimed it at the dining room."]]},
	"smallhat": {"who": "Mom", "call": "Hon? I'm doing a wash.", "talk": [["Norb", "WHAT'S in it?"], ["Mom", "Towels."], ["Norb", "Just TOWELS?"], ["Mom", "You can check, sweetie. I'll wait."], ["Norb", "..."], ["Norb", "I'm not checking because I don't trust you. I'm checking because I trusted you LAST time."], ["Mom", "That's fair, hon."]]},
	"dice": {"who": "Sheriff Buckley", "call": "Son. You left something on my desk.", "talk": [["Sheriff Buckley", "A set of dice. In a sock. With a badge drawn on it."], ["Norb", "You can't be the law with BORROWED dice."], ["Sheriff Buckley", "I rolled 'em all night. I got a four."], ["Norb", "Which TIME?"], ["Sheriff Buckley", "All night, son."]]},
	"star": {"who": "Mom", "call": "Hon? Wanda says you were asking.", "talk": [["Norb", "Have you still got it? The PHOTO?"], ["Mom", "It's in my purse, sweetie. It's behind the coupons."], ["Norb", "You can't even see me in it."], ["Mom", "I can."], ["Norb", "..."], ["Norb", "You've got gravy on your chin."], ["Mom", "That was you too, hon."]]},
	"truthcon": {"who": "Brad", "till": "party", "call": "Bro! I've been working on my YOU.", "talk": [["Brad", "Listen. \"Well, ACK-shully.\""], ["Norb", "It's \"ACTUALLY\". There's a T in it."], ["Brad", "There's no T when you do it, bro."], ["Norb", "There's ABSOLUTELY a... say it again."], ["Brad", "\"Say it AGAIN.\""], ["Norb", "...That's very good. I hate that."]]},
	"drivein": {"who": "Mom", "call": "You waved this morning, hon.", "talk": [["Norb", "I was reaching for the CEREAL."], ["Mom", "It was both arms."], ["Norb", "It was a high SHELF."], ["Mom", "I know, sweetie. I moved it up there last night."]]},
	"trilby": {"who": "Mom", "call": "Hon? That hat man telephoned.", "talk": [["Mom", "He's found a box. It's been on his shelf since 1993. It's blue. It's all paid for."], ["Norb", "Well? Does it FIT?"], ["Mom", "I haven't tried it, sweetie. I've only looked at it."], ["Norb", "For how LONG?"], ["Mom", "...It's a very nice blue."]]},
	"santa": {"who": "Kiran", "call": "Dude, that Santa guy came IN.", "talk": [["Norb", "He got UP? He left the CHAIR?"], ["Kiran", "He bought batteries. Double A. He asked if I'd wrap them."], ["Norb", "Who are they FOR?"], ["Kiran", "Some kid. He said that's half of it, and the other half's upstairs already."], ["Norb", "..."], ["Norb", "He could've just MAILED them."]]},
	"chain": {"who": "Ms. Quill", "call": "Mr. Plunkett. You have mail. I believe you're \"The Wizard\".", "talk": [["Norb", "It's from CAROL. \"I forwarded it to ten people, like it said. Seven of them wrote back.\""], ["Norb", "\"I hadn't heard from Jean since 1988. We're all having lunch.\""], ["Ms. Quill", "And the other three?"], ["Norb", "\"The other three will be DISAPPOINTED.\""]]},
	"deadair": {"who": "Mom", "call": "I heard your show last night, hon.", "talk": [["Norb", "It's on at one in the MORNING."], ["Mom", "Well, Ida did the trash days, and then she said \"don't touch that dial\". So nobody did."], ["Norb", "How many's nobody?"], ["Mom", "I went out on the step, sweetie. All the lights were off, and you were coming out of every window on the street."], ["Norb", "..."], ["Norb", "Did I MUMBLE?"], ["Mom", "Only the ending, honey."]]},
	"squeeze": {"who": "Ms. Quill", "call": "A question, Mr. Plunkett. About the radio.", "talk": [["Ms. Quill", "The accordion missed a note last night. At twenty six minutes. I sat straight up in bed."], ["Norb", "It's YOU. You're the lady on Maple who can't SLEEP."], ["Ms. Quill", "I couldn't say who you mean. Is he well?"], ["Norb", "He was eating a sandwich."], ["Ms. Quill", "...Good. He never used to leave himself time."]]},
	"forecast": {"who": "Mrs. Hendershot", "call": "There's a man in my sprinkler, dear.", "talk": [["Mrs. Hendershot", "It's Lou, from the radio. He's brought a folding chair."], ["Norb", "He's OUTSIDE? He hasn't been outside since '96!"], ["Mrs. Hendershot", "He held out his hand, and he said \"showers\". He was very moved."], ["Norb", "What did you DO?"], ["Mrs. Hendershot", "I turned it up."]]},
	"hangup": {"who": "Kiran", "call": "Hey man. You know those old people in the car?", "talk": [["Kiran", "He came in and bought batteries for her walkie talkie. He said, don't tell her."], ["Norb", "That's very sweet."], ["Kiran", "Then she came in and bought batteries for his."], ["Norb", "And she said \"don't tell him\"?"], ["Kiran", "They were in the store at the same TIME, dude. They were in the same LINE."]]},
	"carton": {"who": "Gus", "call": "Norbert. Folks keep bringing the milk back.", "talk": [["Norb", "Is it OFF?"], ["Gus", "Nope. They say they've found you."], ["Norb", "I'm not LOST. It's only the PHOTO that was lost."], ["Gus", "I told 'em. One lady said she'd seen you by a bush."], ["Norb", "...Was there a REWARD?"], ["Gus", "Milk."]]},
	"loaf": {"who": "Mom", "call": "Hon? You were humming.", "talk": [["Norb", "I was READING."], ["Mom", "You were humming at the oven, sweetie. I was only heating up a bun."], ["Norb", "It needed the TIME."], ["Mom", "It did. It came out lovely."]]},
	"todd": {"who": "Mom", "call": "Hon? There's a dentist on the phone.", "talk": [["Mom", "It's Doug, from the camp. He says there's a man with a beard behind his fish tank."], ["Norb", "TODD. So he's FOUND him."], ["Mom", "He says no, hon. He says he hasn't started looking. He's only on sixty."]]},
	"brim": {"who": "Mrs. Hendershot", "call": "My husband sent you this, dear.", "talk": [["Norb", "You said he was DEAD."], ["Mrs. Hendershot", "He's very quiet. It comes to the same thing. It's the minutes, from the woods."], ["Norb", "\"Brother Plunkett's letter was read aloud. It ran to nineteen pages. It took the whole sit.\""], ["Norb", "And? Did they LIKE it?"], ["Mrs. Hendershot", "They've asked if the next one could be on quieter paper."]]},
	"rustle": {"who": "Sheriff Buckley", "call": "Son. You haven't seen a badge, have you?", "talk": [["Sheriff Buckley", "I've been wearing one out of a cereal box all week. Nobody's said anything."], ["Norb", "...What shape's the real one in?"], ["Sheriff Buckley", "Bit grubby. Why?"], ["Norb", "It won't be. Leave a plate out on Monday. Something breaded. And don't ask me who I KNOW."]]},
	"postcard": {"who": "Mrs. Hendershot", "call": "He's written BACK, Norbert.", "talk": [["Mrs. Hendershot", "\"Dear Mom. I can see your porch light. It's the little one, next to the big round roof.\""], ["Norb", "What big round roof? That's my HOUSE."], ["Norb", "...That's my DISH."], ["Mrs. Hendershot", "I've put in a brighter bulb, dear. You might want to draw your curtains."]]},
	"contest": {"who": "Carl", "call": "Kid. Somebody left me a carrot.", "talk": [["Carl", "On the step, this morning. It'd been washed. It was very, very clean."], ["Norb", "They KNOW. They know you don't eat the tenders."], ["Carl", "Sixty two of 'em, and they never let on. How long do you think they've known?"], ["Norb", "What did you do with it?"], ["Carl", "I folded the napkin."]]},
	"butter": {"who": "Mom", "call": "Hon? Nan sent us the hand.", "talk": [["Norb", "WHICH hand?"], ["Mom", "The one you point with. It's in the freezer. I had to take the peas out."], ["Norb", "Why's the thumb gone?"], ["Mom", "I had a muffin, sweetie."], ["Norb", "..."], ["Norb", "Was it GOOD?"], ["Mom", "It was very you."]]},
	"guess": {"who": "Mom", "call": "I had my hair done, honey.", "talk": [["Norb", "What did you TELL her?"], ["Mom", "Hardly anything. She asked how the rabbit was."], ["Norb", "There's no RABBIT, Mother. I've never MET a rabbit."], ["Mom", "I said you'd say that. She turned the book around, and she'd already written it down."]]},
	"gator": {"who": "Dot", "call": "Friend of yours came in last night.", "talk": [["Dot", "Big coat. Big hat. Green. Bought four bags of bath salts and a magazine."], ["Norb", "LINDA. Did she PAY?"], ["Dot", "Exact change. It was damp."], ["Norb", "And you didn't SAY anything?"], ["Dot", "I said \"have a good one\". She held the door for Gus."]]},
	"lost": {"who": "Regular Steve", "call": "NORBERT. I HAVE BEEN SENT AN UMBRELLA.", "talk": [["Regular Steve", "IT IS FROM A DORIS. SHE SAYS IT IS MINE. I HAVE NOT LOST AN UMBRELLA."], ["Norb", "Then what's it FOR?"], ["Regular Steve", "SHE SAYS I WILL LOSE IT ON FRIDAY. SHE THOUGHT I WOULD LIKE SOME TIME WITH IT FIRST."], ["Norb", "So keep HOLD of it, Steve."], ["Regular Steve", "I DO NOT WANT TO LET HER DOWN."]]},
	"klaus": {"who": "Mrs. Hendershot", "call": "There's been another confession, dear.", "talk": [["Mrs. Hendershot", "A young man. I've never seen him before in my life. He'd come on the bus. He said he was so sorry about the gnome."], ["Norb", "WHICH gnome?"], ["Mrs. Hendershot", "That's what I asked. He said, \"All of them.\" And then he bowed."], ["Norb", "...Did you get his NAME?"], ["Mrs. Hendershot", "I got a very nice fruit basket."]]},
	"pie2": {"of": ["pie", "mayor"], "then": "pie", "who": "Sheriff Buckley", "call": "Son. What do you wear to a diner?", "talk": [["Norb", "You go to the diner EVERY..."], ["Norb", "I mean, I wouldn't know how often you go."], ["Sheriff Buckley", "Through the front, I mean. With a chair."], ["Norb", "..."], ["Norb", "I'd wear the badge. I'd get the cherry off it first."]]},
	"pie3": {"of": ["pie"], "then": "pie2", "who": "Wanda", "call": "Forty, hon. You're the first one I've told.", "talk": [["Wanda", "Forty pies this morning. Nobody'd touched a one."], ["Norb", "He's STOPPED? Is he sick?"], ["Wanda", "He came in at two, same as always. He sat out FRONT, sugar. He ordered it."], ["Norb", "What did you DO?"], ["Wanda", "I charged him. He looked so proud."], ["Wanda", "...He left me a napkin. It's a swan."]]},
	"brad2": {"of": ["room6", "golden"], "who": "Brad", "call": "Bro. Hypothetically. How good's that flashlight?", "talk": [["Brad", "The night I logged a light over the fork. That was you, right? With a flashlight?"], ["Norb", "When?"], ["Brad", "The ninth. Quarter past three."], ["Norb", "I was home on the ninth, Brad. I was on the RADIO."], ["Brad", "..."], ["Norb", "..."], ["Brad", "I'm going to go and charge my batteries."], ["Norb", "All of them, Brad. Charge ALL of them."]]},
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
		if c.who != who or box().has("told_" + k) or not _shut(k): continue
		if c.has("till") and G.did(c.till): continue
		if G.seconds >= float(box().get("shut_" + k, INF)) + WAIT: return k
	return ""


## Everything it's about is over and done with, and it's still the way he remembers it.
static func _shut(k: String) -> bool:
	var c: Dictionary = CODA[k]
	if c.has("then") and not box().has("told_" + c.then): return false
	return c.get("of", [k]).all(func(q: String) -> bool: return int(G.cases.get(q, 0)) == -1 and not Plus.changed(q))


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
	for k: String in CODA: if not box().has("shut_" + k) and _shut(k): box()["shut_" + k] = G.seconds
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
		for q: String in CODA[k].get("of", [k]): if Cases.find(q).is_empty(): bad.call("there's no case called " + q)
		for l: Array in CODA[k].talk: if (l[1] as String).length() > 175: bad.call("%s goes on for %d letters" % [k, (l[1] as String).length()])
	for k: String in CODA:
		var c: Dictionary = CODA[k]
		for q: String in c.get("of", [k]): G.cases[q] = -1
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

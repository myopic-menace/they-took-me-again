extends RefCounted
class_name Secrets
## Everybody's hiding something. Eight people, eight secrets, and it's a different eight in every town (newtown.gd).
## Each secret leaves three kinds of trace. He finds them in people's drawers, and hears about them from the neighbors,
## and when he thinks he knows, he can say so to their face. Four of the twelve in the notebook aren't anybody's.
## Extras.box("secrets"): who {name: secret}, list (the twelve), got {name: [trace]}, told {name: how many he's had from them},
## asked {name: when}, cross {name: till when}, out {name: "kept" or "filed"}, tries {name: wrong ones}, round, all (ever found out).

const WHO := ["Mom", "Mrs. Hendershot", "Sheriff Buckley", "Ms. Quill", "Kiran", "Wanda", "Dot", "Regular Steve"]
## Whose drawers are whose.
const HOMES := {"norb": "Mom", "ida": "Mrs. Hendershot", "cops": "Sheriff Buckley", "library": "Ms. Quill", "circuit": "Kiran", "diner": "Wanda", "gulp": "Dot", "steve": "Regular Steve"}
const NEWS := {"secrets": {"when": ["card", 4], "in": "pudding", "say": ["Everybody's hiding something", "Look in their drawers, and ask the neighbors. The notebook's in The Files ({board})."], "c": "c8b0ff"}}
const HATS := [["sc_vault", "The Confidant", "There's a padlock on it. I know what's under it. I'm not SAYING.", "won"]]
const MEDALS := {"sc_all": ["Soul Of Discretion", "I know everything about everybody. I've told NOBODY. I've told the hat.", "Find out what all eight of them are hiding."], "sc_one": ["Read Them Like A Book", "One look in a drawer. One. I KNEW.", "Name somebody's secret after only one trace."]}

## What it leaves behind: [the word for it, what's in the drawer, what the neighbors say]
const TRACES := {
	"wet": ["WET", ["There's a towel in here. It's DAMP. It hasn't rained since Tuesday.", "Everything in here's a bit wet. I've held it up to the light. It's not TEARS."], ["%s went by, dripping. It hadn't RAINED.", "Every time I see %s, there's a puddle left where they were."]],
	"feathers": ["FEATHERS", ["A feather. And under it, another feather. That's not a feather, that's a PATTERN.", "Feathers. No bird. That's either very good news for a bird or very BAD news."], ["%s had a feather in their hair. They said it was a coupon.", "I saw %s buying birdseed. They don't have a bird."]],
	"sparkles": ["SPARKLES", ["Glitter. In the SEAMS. You can wash a crime. You can't wash glitter.", "It's a sequin. Somebody's shed a SEQUIN."], ["The sun caught %s this morning. It caught them in about forty places.", "%s left a sparkle on my doorknob. I don't have a sparkly life."]],
	"paint": ["PAINT", ["There's paint on the handle. It's still a bit tacky. So am I. We've both been left out too long.", "A brush. It's been cleaned. Who cleans a brush, if they're PROUD of it?"], ["%s had paint on one elbow. Just the one. It was a very good color.", "%s asked me what dries fastest. I said toast."]],
	"crumbs": ["CRUMBS", ["Crumbs. In with the PAPERWORK. I've put two in an envelope. They're FRESH.", "There's flour in here. It's either baking, or it's a very bad ghost."], ["%s buys more flour than a person has a mouth for.", "I shook hands with %s, and I came away with a crumb."]],
	"hair": ["HAIR", ["There's hair in here. It isn't attached. It's got a little LABEL.", "A mustache. In a box. It's resting."], ["%s had a different forehead on Monday.", "The wind got up, and %s held on to their hair with both hands."]],
	"music": ["MUSIC", ["It's sheet music. It's got a coffee ring on the sad part.", "Something in here just went \"plink\". I didn't TOUCH it."], ["There's music coming out of %s's place. It stops if you clap.", "%s was humming. Not like a person hums. Like a person PRACTICES."]],
	"late": ["UP LATE", ["A flashlight. A thermos. A list of times, and they're all AM.", "There's a night-light, a nightcap, and a map with one little X. That's a NIGHT person."], ["%s's shoes go past my window at three in the morning. %s is in them.", "I got up for a glass of water at four. %s was already having one. OUTSIDE."]],
	"tickets": ["TICKETS", ["Ticket stubs. Eleven. Same seat. That's not a hobby, that's a POST.", "A bus ticket. Return. They CAME BACK. Why would you come back?"], ["%s was at the bus stop with a suitcase. Then they were back by supper.", "%s tears things in half and keeps the half. I've seen the halves."]],
	"string": ["STRING", ["Forty yards of string. I've got string. I know what string MEANS.", "There's a knot in here I've never seen before. I've saluted it."], ["%s bought all the string at the Gulp 'n' Go. ALL of it. I needed some string.", "%s has got rope burn. In a small, neat way."]],
	"ink": ["INK", ["There's ink on everything in here. There's a thumbprint. It's got BETTER HANDWRITING than me.", "An envelope, full of envelopes. Somebody's writing to SOMEBODY."], ["%s's got ink on their fingers. Nobody's owned a pen here since March.", "%s mails something every Thursday. They kiss it first. The mailman's asked me what to do."]],
	"glue": ["GLUE", ["There's glue. I'm not stuck. I'm just CHOOSING to leave my hand here a minute.", "It's a model glue. There's no model. So where's the MODEL?"], ["I tried to take a cup off %s. It wouldn't come off %s.", "%s smells like glue, and success."]],
}

## [id, what it is, its three traces, what they say when they're found out, what Norb writes down, what they say when he asks how it's going]
const LIST := [
	["duck", "HAS A DUCK IN THE BATH", ["wet", "feathers", "late"], ["He followed me home. In April.", "I only meant to give him a towel. Now he's got his own towel. It's got his INITIALS on."], "There's a duck in the tub. His name's Rupert. I've met him. He's got a firm wing.", "Rupert says hello. He says it very loudly, at five in the morning."],
	["swim", "SWIMS IN THE FOUNTAIN AT NIGHT", ["wet", "late", "sparkles"], ["It's the only pool for thirty miles. It's nine inches deep.", "I do laps. Well. I do A lap. I've got a suit. It's got sequins, so the traffic can see me."], "Nine inches of water, one sequined swimsuit, and nobody hurt. I offered to be the lifeguard. I can't swim. It's nine INCHES.", "Eleven laps last night. A pigeon timed me."],
	["wrestle", "WRESTLES ON WEEKENDS", ["sparkles", "tickets", "glue"], ["In Akron. In a mask. I'm called The Casserole.", "I'm the one everybody boos. It's lovely. They really mean it."], "They're The Casserole. Undefeated since 2011. The finishing move is called \"It's Very Hot In The Middle\".", "I threw a man called Kevin over a rope on Saturday. He sent a card."],
	["pageant", "WON A BEAUTY PAGEANT BY MISTAKE", ["sparkles", "hair", "tickets"], ["I was looking for the restroom. There was a stage. People were clapping.", "They asked me what I'd want for the world. I said, \"the restroom\". I got a standing ovation."], "They were looking for the restroom, and they won. There's a sash. They still don't know where the restroom WAS.", "They've asked me back, to hand over the crown. I can't get it off."],
	["gnomes", "MOVES ONE GNOME AN INCH A NIGHT", ["late", "paint", "string"], ["I measure it. With string. An inch. Every night.", "It started as a joke. I've forgotten who it was on. He's nearly at the church. He's never been INVITED."], "One gnome. One inch. Every night. Since 2006. He'll be in Canada by the year 9000. I've asked if I can have a TURN.", "He did an inch and a quarter last night. I think he's helping."],
	["band", "IS IN A POLKA BAND", ["music", "late", "tickets"], ["It's just the three of us. And the van.", "We've got one fan. He's in Dayton. He faints."], "It's a polka band. They're called Um, Pah. They've played Dayton TWICE. I've heard the tape. My foot's still doing it. In TIME.", "We've got a gig. It's a funeral. They asked for the fast ones."],
	["sweaters", "KNITS SWEATERS FOR PIGEONS", ["feathers", "string", "crumbs"], ["They look cold. Don't they look cold to you?", "It's four little holes. Two for the wings, one for the head, and one that I'm not going to talk about."], "Every pigeon in the square's got a sweater for winter. I thought they'd JOINED something.", "I'm doing scarves next. One of them's asked for a poncho. With his eyes."],
	["boat", "IS BUILDING A BOAT INDOORS", ["glue", "paint", "wet"], ["It's thirty feet. The door's three.", "I'll think of something. Or it'll rain a lot. I'm fine either way."], "There's a boat in there. It's never getting out. They said, \"It's not about that.\" I said, \"I LIVE IN A BASEMENT. I know.\"", "I've done the anchor. It went through the floor. So that's working."],
	["stars", "WRITES THE TOWN'S HOROSCOPES", ["ink", "late", "crumbs"], ["I just look out the window. I put down whoever goes by.", "You're Taurus. You've been Taurus for six years. I don't know when your birthday is."], "All of it. Every star sign. \"You will find something in your coat.\" I DID, though. I did find something.", "You've got a good week coming. Watch out for a Tuesday."],
	["novel", "WRITES ROMANCE NOVELS", ["ink", "music", "hair"], ["Fourteen of them. I use another name. And another face, for the photo.", "There's a man with a hat in the new one. He's very brave. He doesn't come out of the cellar till chapter nine."], "\"The Duke Of The Downstairs.\" I've read it. It's about a man in a hat. I don't know where they get their IDEAS.", "I'm on chapter twelve. He's just met a woman. He's explained the hat to her. She's still there."],
	["santa", "IS THE SANTA FROM THE OLD MALL", ["hair", "glue", "crumbs"], ["I only did it for two winters. But you never really stop.", "I've still got the beard. It's still got the cookies in. You asked me for the truth, you know. When you were six."], "It was THEM. On the chair. In 1997. I asked for the truth, and they gave me a coloring book. ...It was a good coloring book.", "A little girl asked me for a tractor. I'm still thinking about it. That was 1998."],
	["contest", "ENTERS CONTESTS AS SIX PEOPLE", ["ink", "hair", "tickets"], ["There's me, there's Mr. Me, there's the twins...", "We've won a canoe, two canoes, and a year's supply of a thing they don't make now."], "They're six people. By MAIL. Two of them aren't speaking. I've never seen paperwork like it. I wept.", "The twins won a toaster. They've stopped speaking about it."],
	["magic", "IS LEARNING MAGIC, AND LOST THE DOVE", ["feathers", "string", "sparkles"], ["He went up the sleeve on Friday. He never came down the other one.", "It's meant to be the easy trick. Now I don't have a dove, OR my watch."], "The dove's still in there somewhere. I shook the sleeve. It cooed. It's got a WATCH on.", "I found the dove. I've lost the table."],
	["choir", "HAS TAUGHT THE HOUSEPLANTS TO SING", ["music", "wet", "glue"], ["I only said \"la\" to the fern. I was being friendly.", "The cactus is flat. I've had a word. You can't push a cactus."], "It's a choir. It's plants. I stood there for ten minutes, and I didn't hear a thing, and at the end I CLAPPED.", "The fern's got a solo. The others are being very big about it."],
	["treehouse", "HAS A SECRET TREEHOUSE", ["string", "paint", "ink"], ["It's for thinking. There's a rule on the door.", "It says, \"NO GROWN UPS\". So I have to stand outside, mostly."], "It's got a rope, a bell, and a list of members. It's got one member. ...It's got two. I'm the TREASURER.", "We had a meeting. You weren't there, so you've been voted snacks."],
	["raccoons", "RUNS A SOUP KITCHEN FOR RACCOONS", ["crumbs", "late", "wet"], ["They wash up after. That's more than I can say for my family.", "It was one. He had such little hands. Then he told people."], "Forty raccoons, every night, in a LINE. They've each got a bowl. I had the soup. It's really good soup.", "It was minestrone last night. One of them left a tip. It was my own spoon."],
	["mural", "PAINTS TINY DOORS ON THINGS", ["paint", "glue", "sparkles"], ["They're about so high. I do the hinges with a pin.", "I like to think that somebody'll walk past one and think, \"oh, who lives THERE?\""], "It's THEM. I've been knocking on those doors since SPRING. I've been leaving MAIL.", "I did a door on Thursday, and on Friday there was a tiny mat outside it. I didn't do the mat."],
	["letters", "ANSWERS OTHER PEOPLE'S LOST LETTERS", ["ink", "string", "late"], ["They come here by mistake. There's nobody at the address. I couldn't leave them like that.", "There's a lady in Maine who thinks I'm her uncle. I'm a very good uncle."], "All the letters that got lost, they've been writing BACK. For years. I read one. I'm not going to say anything clever about it.", "Maine's had a baby. I'm a great uncle now."],
	["dance", "TANGOES AT DAWN, ALONE", ["music", "tickets", "sparkles"], ["It takes two. I've read that. I haven't found it to be true.", "I hold my arms out, and I lead, and I follow. I'm very good at both. I step on nobody."], "They dance. By themselves. They said, \"Do you want to learn?\" I've got one foot that knows it now. It's the LEFT one.", "I dipped too far on Sunday. I had to wait for the mail."],
	["egg", "IS SITTING ON AN EGG", ["feathers", "crumbs", "glue"], ["I found it. It was cold. What was I meant to do?", "It's been since August. It might be a rock. We've got past that now."], "It's an egg. It might be a rock. I took a shift. I was on it for an hour. I felt something. It was my LEG, but still.", "It moved! Or I did. One of us moved."],
]

## The moment it comes out: what each of them does about it.
const CAUGHT := {
	"Mom": ["Oh, sweetheart. Sit down. Have you eaten?", "I was going to tell you when you were older."],
	"Mrs. Hendershot": ["Close the curtain. No. The OTHER curtain.", "I log everybody on this street, Norbert. I never thought anybody'd log ME."],
	"Sheriff Buckley": ["...Son, I'm going to need you to un-know that.", "I've been meaning to turn myself in. The line's always busy. It's me on the other end."],
	"Ms. Quill": ["Lower your voice, Mr. Plunkett. This is a library, and that is TRUE.", "I'd filed that under fiction."],
	"Kiran": ["Aw, man. Who told you? Was it the drawer?", "Okay. Okay. It's not as weird as it sounds. It's a bit weirder."],
	"Wanda": ["Well, hon. Took you long enough.", "Sit down. I'm going to top that up, and then I'm going to tell you."],
	"Dot": ["Huh.", "Somebody was going to say it one day. I'd have liked it to be somebody taller."],
	"Regular Steve": ["I AM A REGULAR MAN, WITH A REGULAR SECRET.", "I HAD READ THAT HUMANS HAVE ONE EACH. I DID NOT WANT TO BE LEFT OUT."],
}
## When he's got it wrong.
const WRONG := {
	"Mom": "No, hon. But I'd like to have. Have a sandwich, and try again later.", "Mrs. Hendershot": "I have never been so insulted. I'm writing it down. With the TIME.", "Sheriff Buckley": "That's a serious thing to say to a man with a badge. It's also wrong. Go for a walk.",
	"Ms. Quill": "No. And I'll thank you to check your sources.", "Kiran": "What? No. That'd be AWESOME, though.", "Wanda": "Not me, sugar. Go and think about it. I'll be here. I'm always here.", "Dot": "No.", "Regular Steve": "THAT IS NOT MY SECRET. IT SOUNDS LIKE A GOOD ONE. I WILL TAKE IT, IF IT IS SPARE.",
}
const KEPT := {
	"Mom": "That's my good boy. There's a lemon bar in it.", "Mrs. Hendershot": "Then I'll lose the page about you and the wheelbarrow. We'll call it even.", "Sheriff Buckley": "That's decent of you, son. I'll un-write a ticket.", "Ms. Quill": "Thank you. I shall forget about the pudding on page thirty four.",
	"Kiran": "You're a real one. Here, this fell off a shelf. I pushed it.", "Wanda": "I knew you could, hon. You've got an honest hat.", "Dot": "Good. Take a snack.", "Regular Steve": "WE HAVE A SECRET TOGETHER. THIS IS MY FAVORITE THING THAT HAS HAPPENED.",
}
const FILED := {
	"Mom": "On the computer? With my NAME? ...Did you use the nice photo?", "Mrs. Hendershot": "Put it in, then. Spell it right. And say I looked well.", "Sheriff Buckley": "Well. It's off my chest. It's on everybody else's.", "Ms. Quill": "If it must be written down, Mr. Plunkett, I'll want to see a draft.",
	"Kiran": "Honestly? That's kind of a relief. Can you link the shop?", "Wanda": "Oh, let 'em read. It'll be good for the pie.", "Dot": "Nobody's going to believe you. That's what I like about you.", "Regular Steve": "NOW I AM KNOWN. IT IS ITCHY. I LIKE IT.",
}
## Nothing more to tell him for a bit.
const HUSH := {
	"Mom": "I don't gossip, sweetie. Not twice before lunch.", "Mrs. Hendershot": "I've told you mine. Now I have to go and look out the window for some more.", "Sheriff Buckley": "I can't discuss an ongoing window, son.", "Ms. Quill": "I've said too much. It's due back, too.",
	"Kiran": "I'll keep an eye out, man. It's that or stock.", "Wanda": "Let me pour a few more coffees, hon. It loosens them up.", "Dot": "That's your one.", "Regular Steve": "I AM WATCHING EVERYBODY. REGULARLY.",
}
const ASKED := {
	"Mom": "I'm not one to talk, hon. But since you ask.", "Mrs. Hendershot": "I thought you'd never ask. I've got it in the book.", "Sheriff Buckley": "You didn't hear it from me. You heard it from a man who looks like me.", "Ms. Quill": "I'll say this once, and quietly.",
	"Kiran": "Okay, so. You didn't get this from me.", "Wanda": "Everybody talks at the counter, sugar.", "Dot": "You buying anything? ...Fine.", "Regular Steve": "I HAVE MADE AN OBSERVATION.",
}
## For when he's explaining things (explain.gd).
const FACTS := ["The average person's got thirteen secrets. Five of them, they've never told ANYBODY. I've told my hat all of mine.", "You can tell a lot from a drawer. That's why mine's got a sign on it.", "Everybody's got one drawer with batteries, string, and a key. It's the same key. It's the same DRAWER.",
	"The word \"sleuth\" used to mean a dog. I'm not offended.", "Glitter's never been fully cleaned up. Any of it. Anywhere. EVER.", "A fingerprint lasts for years on paper. That's why I use a spork.", "A group of witnesses is called a brunch.",
	"The first detectives were burglars. They just swapped which side of the window they were on.", "A secret weighs more than a normal thought. It's why I need the big chair.", "Invisible ink's older than the pencil. People had something to HIDE before they had anything to write it with.",
	["@Mrs. Hendershot", "Your logbook's evidence, legally. So's your casserole. I've got it in a bag."], ["@Mrs. Hendershot", "Curtains were invented so that people would wonder."],
	["@Sheriff Buckley", "The longest police stakeout in history was four years. It turned out to be a coat."], ["@Kiran", "I know there's something in that drawer. The drawer knows I know."], ["@Dot", "Nobody blinks less than you. I've timed it. I blinked."],
	["@Wanda", "You hear eleven secrets an hour at a diner counter. Nine of them are about gravy."], ["@Ms. Quill", "Somebody's checked out the book on keeping secrets, Ms. Quill. I notice you haven't said WHO."],
	["@Regular Steve", "Regular people hide things in the freezer. Behind the peas. I'm just saying what's REGULAR."], ["@Mom", "A mother can hear a cookie tin through two floors and a radio. It's been tested. It was tested on ME."], ["night", "Seventy percent of secrets happen after dark. The rest are lunch."]]
const AGAIN := 150.0 # seconds till somebody's got something new to say
const CROSS := 120.0 # and till they've got over what he said
const REST := 900.0 # and till there's a new lot

static var _named := "" # what he's just said it was


static func box() -> Dictionary: return Extras.box("secrets")
static func find(id: String) -> Array: return LIST.filter(func(q: Array) -> bool: return q[0] == id)[0]
static func out() -> Dictionary: return box().get("out", {})
static func got(who: String) -> Array: return box().get("got", {}).get(who, [])
static func count() -> int: return out().size()


static func ready() -> bool:
	return G.special == "" and G.hero == "Norb" and G.did("files") and Pace.open("secrets")


static func on() -> bool: return box().has("who")


## A town's worth: who's got which, and four that nobody has.
static func deal(number: int) -> Dictionary:
	var rng := RandomNumberGenerator.new()
	rng.seed = hash("secrets%d" % number)
	var ids: Array = LIST.map(func(q: Array) -> String: return q[0])
	_mix(ids, rng)
	var d := {"who": {}, "list": ids.slice(0, 12), "got": {}, "told": {}, "asked": {}, "cross": {}, "out": {}, "tries": {}, "seed": number}
	for i in 8: d.who[WHO[i]] = ids[i]
	_mix(d.list, rng)
	return d


static func _mix(l: Array, rng: RandomNumberGenerator) -> void:
	for i in range(l.size() - 1, 0, -1):
		var j := rng.randi() % (i + 1)
		var was: Variant = l[i]
		l[i] = l[j]
		l[j] = was


static func start() -> void:
	var n := NewTown.number() if NewTown.number() != 0 and not box().has("round") else randi_range(1, 999999)
	var had := {"round": int(box().get("round", 0)) + 1, "all": int(box().get("all", 0)), "one": int(box().get("one", 0)), "full": int(box().get("full", 0))}
	G.extra["secrets"] = deal(n)
	box().merge(had)


## Which of the three a source gives: every one of them can be had from two places, and one from three.
static func _nth(who: String, k: int) -> String:
	var l: Array = find(box().who[who])[2]
	return l[(k + (int(box().seed) + WHO.find(who)) % 3) % 3]


## Who somebody can tell him about, one after the other: everybody's got three people they've been watching.
static func watched(by: String) -> Array:
	var step := 1 + int(box().seed) % 2
	return range(3).map(func(k: int) -> Array: return [WHO[(WHO.find(by) + step + k * 2) % 8], k]).filter(func(q: Array) -> bool: return q[0] != by)


## The next thing they'd say that he doesn't know already.
static func tip_from(by: String) -> Array:
	for q: Array in watched(by):
		if not out().has(q[0]) and _nth(q[0], q[1]) not in got(q[0]): return [q[0], _nth(q[0], q[1])]
	return []


## Which secrets it could still be, going by the traces, and by who's owned up already.
static func fits(who: String) -> Array:
	var gone: Array = out().keys().map(func(k: String) -> String: return box().who[k])
	return (box().list as Array).filter(func(id: String) -> bool: return id not in gone and got(who).all(func(t: String) -> bool: return t in find(id)[2]))


static func learn(s: Story, who: String, trace: String) -> void:
	if not box().got.has(who): box().got[who] = []
	if trace in got(who): return
	box().got[who].append(trace)
	Sound.play("clue")
	var n := got(who).size()
	s.g.ui.toast("%s: %s" % [who, TRACES[trace][0]], "%d of 3. %s" % [n, "That's all of it. Time for a word with them." if n == 3 else "The notebook's in The Files (%s)." % Controls.key("board")], Color("c8b0ff"))
	Traits.learn("detect", 2.0)
	if G.follow == "": G.follow = "hiding"
	G.save()


static func home_of(p: Place, id: String) -> String:
	if p.key != "pudding": return ""
	var at: Vector3 = p.things[id].at
	for h: String in HOMES:
		if p.houses.has(h) and Rect2(p.houses[h].rect).grow(2.7).has_point(Vector2(at.x, at.z)): return HOMES[h]
	return ""


## He's been through somebody's drawer (story.gd). The first two at each house have something in them.
static func searched(s: Story, id: String) -> void:
	if not ready() or not on(): return
	var who := home_of(s.g.place, id)
	if who == "" or out().has(who): return
	var k := "home_" + who
	var n := int(box().get(k, 0))
	if n >= 2: return
	box()[k] = n + 1
	var t := _nth(who, n)
	if t in got(who): t = _nth(who, n + 1)
	if t in got(who): return
	var l: Array = TRACES[t][1]
	var i := (int(box().seed) + WHO.find(who)) % l.size() # somebody else's may have been the same: not in the same words
	var said: Dictionary = box().get_or_add("said", {})
	if said.has(t): i = (int(said[t]) + 1) % l.size()
	said[t] = i
	await s.g.talk([["Norb", l[i]]])
	learn(s, who, t)


static func chat(s: Story, who: String) -> Array:
	if not ready() or not on() or who not in WHO: return []
	var l: Array = []
	if not tip_from(who).is_empty(): l.append(["Is anybody acting STRANGE?", _ask.bind(s, who)])
	if out().has(who): l.append(["How's it going? You KNOW what.", _how.bind(s, who)])
	elif not got(who).is_empty(): l.append(["I know what you're hiding", accuse.bind(s, who)])
	return l


static func _ask(s: Story, who: String) -> void:
	if G.seconds < float(box().asked.get(who, -1000.0)):
		await s.g.talk([[who, HUSH[who]]])
		return
	var q := tip_from(who)
	var said: Array = TRACES[q[1]][2]
	var line: String = said[(int(box().seed) + WHO.find(who)) % said.size()]
	await s.g.talk([["Norb", Fresh.of(["Has anybody been acting strange? Besides me. Besides ALWAYS.", "I'm asking everybody. Who's up to something?", "Hypothetically. If somebody had a SECRET. Whose would it be?", "If you saw something odd, would you SAY? You're saying it now. With your eyebrows.", "I'm not accusing anybody. I'm going around and not accusing them one at a TIME.", "Who's been smiling? For no reason? I need a NAME."])], [who, ASKED[who]], [who, line.replace("%s", q[0])]])
	box().told[who] = int(box().told.get(who, 0)) + 1
	box().asked[who] = G.seconds + AGAIN
	learn(s, q[0], q[1])


static func _how(s: Story, who: String) -> void:
	await s.g.talk([["Norb", "So. How's it GOING?"], [who, find(box().who[who])[5]]])


## To their face.
static func accuse(s: Story, who: String) -> void:
	var g := s.g
	if G.seconds < float(box().cross.get(who, -1000.0)):
		await g.talk([[who, WRONG[who]], ["Norb", "They're still mad. I'll give it a couple of minutes."]])
		return
	_named = ""
	await g.play(Book.new({"tell": who}))
	if _named == "": return
	var named := _named # the notebook's closed by now
	var it := find(named)
	await g.talk([["Norb", "I've got evidence. I've got a NOTEBOOK."], ["Norb", "%s %s." % ["You're the one who" if randi() % 2 else "It's you. The one who", (it[1] as String).to_lower()]]])
	if named != box().who[who]:
		Sound.play("bonk")
		box().tries[who] = int(box().tries.get(who, 0)) + 1
		box().cross[who] = G.seconds + CROSS
		if not box().has("not"): box()["not"] = {}
		if not box().not.has(who): box().not[who] = []
		box().not[who].append(named)
		await g.talk([[who, WRONG[who]], ["Norb", "...That's what somebody would say, if it WASN'T them. I'll cross it out."]])
		G.save()
		return
	var first := int(box().tries.get(who, 0)) == 0
	Sound.play("slam")
	g.stage.shake = 0.3
	await s._case_talk([[who, CAUGHT[who][0]], [who, CAUGHT[who][1]], [who, it[3][0]], [who, it[3][1]]])
	g.lock()
	await s.say("Norb", Fresh.of(["The truth's got to go SOMEWHERE.", "I know something. I've never known something that was TRUE before.", "This is what the notebook's FOR.", "I've got it. I've got the actual thing. It's so much SMALLER than I drew it.", "That's real. I checked it twice. I feel a bit sick."]))
	s.right = 0
	var i := await g.ask(["Keep it. Some truths are just theirs.", "Put it in The Files. With a photo."])
	s.right = -1
	g.hush()
	g.loose()
	box().out[who] = "kept" if i == 0 else "filed"
	box()["all"] = int(box().get("all", 0)) + 1
	if first and got(who).size() == 1: box()["one"] = 1
	await g.talk([[who, (KEPT if i == 0 else FILED)[who]], ["Norb", it[4]]])
	var bonus := 1 if first else 0
	if i == 0:
		G.points += 1 + bonus
		var food: String = ["lemonbar", "cookie", "tender", "jerky", "fizzcan"].pick_random()
		G.finds[food] = int(G.finds.get(food, 0)) + 1
		g.ui.toast("Secret kept (%d of 8)" % count(), "+%d Good Boy Point%s, and a %s." % [1 + bonus, "" if bonus == 0 else "s", (Loot.FINDS[food][0] as String).to_lower()], Color("c8b0ff"))
	else:
		G.cred += 3 + bonus * 2
		G.listeners += 40
		g.ui.toast("In The Files (%d of 8)" % count(), "+%d credibility, and forty people want to know more." % (3 + bonus * 2), Color("c8b0ff"))
	Sound.play("win")
	if count() == 8: await _all(s)
	G.save()


static func _all(s: Story) -> void:
	box()["full"] = int(box().get("full", 0)) + 1
	box()["done_at"] = G.seconds
	if G.follow == "hiding": G.follow = Cases.unfinished()
	await s.g.talk([["Norb", "That's everybody. That's the whole TOWN."], ["Norb", "I thought they were hiding it from me. They were hiding it from each OTHER."], ["Norb", "...Nobody's asked what I'M hiding. It's fine. It's the hats."]])
	if "sc_vault" not in G.owned: await s._new_hat("sc_vault")


static func tick(g: Game, _dt: float) -> void:
	if not on():
		if ready() and G.place == "pudding": start()
	elif count() == 8 and G.place == "basement" and G.seconds > float(box().get("done_at", 0.0)) + REST and g.busy == 0:
		start()
		g.ui.toast("It's gone quiet out there", "They've all got something NEW to hide. The notebook's got a clean page.", Color("c8b0ff"))


# ================================================================ in The Files, and where the arrow goes

static func now() -> Dictionary:
	return {"id": "hiding", "title": "What Everybody's Hiding", "lead": "Eight people. Eight secrets. One notebook. While I'm following this one, it opens at the notebook.", "stops": [], "hiding": true, "truth": "All eight of them. I know things about this town that this town does not know. They'll have something new soon. People do.", "at": ""} if on() else {}


## Whoever he's nearly got, or else somebody with something to say.
static func next() -> Dictionary:
	if not on() or count() == 8: return {}
	var best := ""
	for who: String in WHO:
		if out().has(who) or got(who).is_empty() or G.seconds < float(box().cross.get(who, -1000.0)): continue
		if fits(who).size() - box().get("not", {}).get(who, []).filter(func(k: String) -> bool: return k in fits(who)).size() == 1: return {"at": "@" + who, "place": "pudding", "hint": "It can only be one thing. Have a word with %s." % who}
	for who: String in WHO:
		if best == "" and not tip_from(who).is_empty() and G.seconds >= float(box().asked.get(who, -1000.0)): best = who
	if best == "": return {"at": "@Wanda", "place": "pudding", "hint": "Nobody's talking for a minute. Look in people's drawers."}
	return {"at": "@" + best, "place": "pudding", "hint": "Ask %s who's acting strange. Or go through somebody's drawers." % best}


static func left() -> Array: return [["Secrets found out", count(), 8, "Somebody's drawers, or a word with the neighbors.", "Everybody in town's hiding something."]] if on() else []


static func medal(id: String) -> bool:
	return int(box().get("full", 0)) > 0 if id == "sc_all" else id == "sc_one" and int(box().get("one", 0)) > 0


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "sc_vault": return false
	var felt := Color("3a3a52")
	m.cyl(Vector3(0, y - 0.03, 0), 0.27, 0.27, 0.02, felt, 0, 0, 16)
	m.cyl(Vector3(0, y - 0.01, 0), 0.175, 0.155, 0.16, felt, 0, 0, 14)
	m.cyl(Vector3(0, y, 0), 0.18, 0.178, 0.035, Color("8a8aa0"), 0, 0, 14)
	m.box(Vector3(0, y + 0.045, 0.185), Vector3(0.09, 0.075, 0.03), Color("e8c040"))
	m.box(Vector3(0, y + 0.05, 0.202), Vector3(0.014, 0.03, 0.006), Color("2a2420"))
	for x: float in [-0.028, 0.028]: m.box(Vector3(x, y + 0.095, 0.185), Vector3(0.013, 0.05, 0.015), Color("c8c8d0"))
	m.box(Vector3(0, y + 0.122, 0.185), Vector3(0.069, 0.013, 0.015), Color("c8c8d0"))
	return true


# ================================================================ the notebook
class Book extends Mini:
	## Everybody on the left, everything it could be on the right. With "tell", he's saying it to somebody.
	var at_ := 0
	var pick := 0

	func _init(options := {}) -> void:
		super(options)
		page_only = true

	func begin() -> void:
		if o.has("tell"):
			at_ = Secrets.WHO.find(o.tell)
			pick = _next(-1, 1)

	func auto() -> void:
		if o.has("tell"): Secrets._named = o.get("say", Secrets.box().who[o.tell])
		end()

	func person(i: int) -> Rect2: return Rect2(area.position + Vector2(22, 66 + i * 52), Vector2(330, 48))
	func thing(i: int) -> Rect2: return Rect2(area.position + Vector2(372, 66 + i * 34.6), Vector2(488, 32))

	## Whether he's crossed it out for whoever he's looking at. On the harder levels, that's for the person playing to do.
	func gone(i: int) -> bool:
		var id: String = Secrets.box().list[i]
		var who: String = Secrets.WHO[at_]
		if id in Secrets.box().get("not", {}).get(who, []): return true
		for k: String in Secrets.out():
			if Secrets.box().who[k] == id: return k != who
		if Secrets.out().has(who): return true
		return Settings.level < 2 and id not in Secrets.fits(who)

	func _next(from: int, by: int) -> int:
		for k in 12:
			from = posmod(from + by, 12)
			if not gone(from): return from
		return 0

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var tell: bool = o.has("tell")
		if e.is_action_pressed("g_down") or e.is_action_pressed("g_up"):
			var by := 1 if e.is_action_pressed("g_down") else -1
			if tell: pick = _next(pick, by)
			else: at_ = posmod(at_ + by, 8)
			Sound.play("tick", -14.0)
		elif e.is_action_pressed("g_use"):
			if tell: say_it()
			else: end()
		elif not tell and (e.is_action_pressed("g_next") or e.is_action_pressed("g_prev") or e.is_action_pressed("g_right") or e.is_action_pressed("g_left")):
			flip = true
			end()
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_board"): end()
		elif e is InputEventMouseMotion:
			for i in 8:
				if not tell and person(i).has_point(mouse_at(e)): at_ = i
			for i in 12:
				if tell and thing(i).has_point(mouse_at(e)) and not gone(i): pick = i
			return
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			if tell and thing(pick).has_point(mouse_at(e)): say_it()
		else: return
		get_viewport().set_input_as_handled()

	func say_it() -> void:
		if gone(pick): return
		Secrets._named = Secrets.box().list[pick]
		Sound.play("stamp")
		end(1.0, 0.2)

	func _draw() -> void:
		var tell: bool = o.has("tell")
		corner = false # the paper goes all the way up
		frame("", "")
		if tell: text(area.position + Vector2(22, 525), "%s Say it to their face" % Controls.key("use"), 21, UI.TEXT)
		out_at(("%s Files     " % Controls.key("next") if sides[1] != "" and not tell else "") + "%s %s" % [Controls.key("back"), "Think about it" if tell else "Close"], area.end - Vector2(22, 15))
		var ink := Color("2a2a3a")
		var red := Color("a83028")
		var paper := Rect2(area.position + Vector2(10, 10), Vector2(860, 488))
		draw_rect(paper, Color("f0ecd8"))
		for i in 13: draw_line(Vector2(paper.position.x, paper.position.y + 46 + i * 34.6), Vector2(paper.end.x, paper.position.y + 46 + i * 34.6), Color("b8c8d8", 0.3))
		draw_line(area.position + Vector2(362, 10), area.position + Vector2(362, 498), Color("d88a8a", 0.7), 2.0)
		text(area.position + Vector2(24, 44), "WHAT'S EVERYBODY HIDING?", 24, red, Kit.bold)
		var who: String = Secrets.WHO[at_]
		text(area.position + Vector2(376, 44), ("WHAT'S %s HIDING?" % who).to_upper() if not Secrets.out().has(who) else "%s: FOUND OUT" % who.to_upper(), 24, red, Kit.bold)
		for i in 8:
			var r := person(i)
			var w: String = Secrets.WHO[i]
			if i == at_: draw_rect(r, Color("ffe08a", 0.65))
			elif tell: draw_rect(r, Color(1, 1, 1, 0.0))
			var col := Color(ink, 0.62) if tell and i != at_ else ink
			text(r.position + Vector2(8, 20), w, 21, col, Kit.bold)
			if Secrets.out().has(w):
				text(r.position + Vector2(8, 41), (Secrets.find(Secrets.box().who[w])[1] as String).to_lower(), 18, Color(red, col.a), Kit.hand)
				continue
			var got := Secrets.got(w)
			text(r.position + Vector2(8, 41), "nothing yet" if got.is_empty() else ", ".join(got.map(func(k: String) -> String: return (Secrets.TRACES[k][0] as String).to_lower())), 19, Color(ink, 0.7 * col.a) if got.is_empty() else Color(Color("23407a"), col.a), Kit.hand)
		var mine := Secrets.got(who)
		for i in 12:
			var r := thing(i)
			var it := Secrets.find(Secrets.box().list[i])
			var x := gone(i)
			var his: bool = Secrets.out().has(who) and Secrets.box().who[who] == it[0]
			if tell and i == pick: draw_rect(r, Color("ffe08a", 0.8))
			var px := 19
			while Kit.bold.get_string_size(it[1], HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 288: px -= 1
			text(r.position + Vector2(8, 22), it[1], px, red if his else Color(ink, 0.58) if x else ink, Kit.bold)
			var at := r.position + Vector2(304, 22)
			var small := fit(Kit.hand, "  ".join(it[2].map(func(k: String) -> String: return Secrets.TRACES[k][0])), 18, r.size.x - 320)
			for k: String in it[2]:
				var word: String = (Secrets.TRACES[k][0] as String).to_lower()
				var hit := k in mine
				text(at, word, small, Color(red, 0.65 if x and not his else 1.0) if hit else Color(Color("4a5866"), 0.72 if x and not his else 1.0), Kit.hand)
				at.x += Kit.hand.get_string_size(word, HORIZONTAL_ALIGNMENT_LEFT, -1, small).x + 10
			if x and not his: draw_line(r.position + Vector2(6, 16), r.position + Vector2(8 + Kit.bold.get_string_size(it[1], HORIZONTAL_ALIGNMENT_LEFT, -1, px).x, 15), Color(red, 0.55), 2.0)


# ================================================================ a test
static func robot(g: Game) -> void:
	var seen := {}
	for n in 300:
		G.extra["secrets"] = deal(n)
		for w: String in WHO:
			seen["%s/%s" % [w, box().who[w]]] = true
			box().got[w] = find(box().who[w])[2].duplicate()
			if fits(w) != [box().who[w]]: push_error("ROBOT FAILED %d: %s could be %s" % [n, w, fits(w)])
		box().got.clear()
		for w: String in WHO: # and all three can be had from the neighbors
			var l := {}
			for by: String in WHO:
				for q: Array in watched(by):
					if q[0] == w: l[_nth(w, q[1])] = true
			if l.size() != 3: push_error("ROBOT FAILED %d: only %d ways to hear about %s" % [n, l.size(), w])
	print("300 towns, %d different people with secrets" % seen.size())
	G.flags["files"] = true
	G.extra.erase("secrets")
	await g.go("pudding", "square")
	start()
	var s := g.story
	for id: String in g.place.things.keys():
		if g.place.things[id].has("kind") and home_of(g.place, id) != "": await searched(s, id)
	for w: String in WHO:
		if not g.place.folk.has(w): continue
		if got(w).size() < 2: push_error("ROBOT FAILED %s's drawers gave %s" % [w, got(w)])
		var wrong: String = box().list.filter(func(k: String) -> bool: return k != box().who[w])[0]
		if w == "Dot":
			box().tries[w] = 1
			box()["not"] = {w: [wrong]}
		for _i in 3:
			if not tip_from(w).is_empty():
				await _ask(s, w)
				box().asked.clear()
	for w: String in WHO:
		if not g.place.folk.has(w): box().out[w] = "kept" # he's not in town yet
		else: await accuse(s, w)
	if count() != 8 or not medal("sc_all") or "sc_vault" not in G.owned: push_error("ROBOT FAILED found out %d, %s" % [count(), box()])
	if not next().is_empty(): push_error("ROBOT FAILED there's nothing left to find")
	start()
	if count() != 0 or int(box().round) != 2 or int(box().all) == 0: push_error("ROBOT FAILED a new lot: %s" % box())
	print("ROBOT the whole town's secrets")

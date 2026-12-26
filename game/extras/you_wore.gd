class_name YouWore
extends RefCounted
## What people have to say about the hat he's got on. Every hat has somebody who'd notice, and says so once, when he says hello in it.
## When he's back in his own, they've each got one line about that. Nothing waits for any of it, and the name puts it last in
## Extras.hello, so anybody with a story to tell goes first.

const REST := 120.0 # seconds between two

## [who notices, what they say, what he says, what they say, and so on, taking turns]
const WORE := {
	"dayfedora": ["Sheriff Buckley", "Cream. Who's getting married?", "NOBODY, Dale.", "Who's got a boat?", "...", "So it's lying, then."],
	"camofedora": ["Mrs. Hendershot", "I can see you perfectly well, Norbert.", "You can see me. You can't see the hat.", "...I've put down \"top of head: unknown\"."],
	"denimfedora": ["Dot", "That hat's got a pocket.", "It's for emergencies.", "What's in it?", "Gum.", "Good hat."],
	"doublefedora": ["Kiran", "Dude. Your hat's got a hat.", "One's a backup.", "Which one?", "...I'd have to see the paperwork."],
	"leopardfedora": ["Wanda", "I had a coat to go with that, sugar.", "What HAPPENED to it?", "It got me Ray. He thought I was a couch."],
	"hivisfedora": ["Gus", "Saw you comin'.", "WHEN?", "Tuesday."],
	"tenderfedora": ["Brad", "Bro. Is your hat breaded?", "It's seasoned.", "I'm on a cut, bro. I can't be near that hat."],
	"pizzafedora": ["Mom", "That's a pizza box, sweetie.", "It's CORRUGATED, Mother. There's a coupon on the inside.", "Then take it off when you get to the register, hon."],
	"mothership": ["Regular Steve", "THAT IS A GOOD LIKENESS OF NOTHING I KNOW.", "You're STARING at it, Steve.", "THE THIRD LIGHT IS OUT. I WOULD IMAGINE. IF I KNEW."],
	"woolfedora": ["Mom", "Oh, you've got it on!", "It was the NEAREST one, Mother.", "There's a whole row of them at home, hon.", "...Nearest to my heart. Don't tell anybody."],
	"goofedora": ["Regular Steve", "YOUR HAT SAID HELLO.", "What did you say?", "I SAID HELLO. I HAVE MANNERS."],
	"moonfedora": ["Sheriff Buckley", "That one's got craters in it, son.", "It's the MOON, Dale.", "Which part's the dark side?", "The inside."],
	"beigefedora": ["Dot", "Can I help you?", "It's ME, Dot. It's Norb.", "Huh. I'd have sworn nobody came by."],
	"cone": ["Sheriff Buckley", "I've been missing one of those, son.", "This one's off duty.", "Stand in the road for an hour, and we'll call it even."],
	"colander": ["Wanda", "If you're done with that, hon, I've got noodles.", "It's in use.", "I can see that. You're draining."],
	"lampshade": ["Mom", "Is that off the good lamp?", "It's IMPORTED, Mother.", "Then go stand in the corner, hon. I can't see to sew."],
	"flossfedora": ["Kiran", "There's a wasp following you, man.", "He's WITH me.", "Does he know that?"],
	"operator": ["Dot", "You taking calls on that?", "It hasn't rung.", "Give it time. Mine rang in March."],
	"partyfedora": ["Mrs. Hendershot", "It isn't your birthday, Norbert.", "It's SOMEBODY'S, Ida.", "It's a man's in Toledo. I looked it up, to give you a chance."],
	"gradfedora": ["Ms. Quill", "And what did you graduate in, Mr. Plunkett?", "...HATS.", "With honors?", "With a tassel."],
	"sleuthfedora": ["Sheriff Buckley", "That's a detective's hat.", "I detected that it was mine.", "I've got a pie missing, and no suspect.", "I'm off DUTY, Dale.", "Cherry.", "...Were there crumbs?"],
	"rainfedora": ["Gus", "Gonna rain?", "The HAT thinks so.", "Huh. Better tell the cow."],
	"duckfedora": ["Brad", "Bro, there's a duck on your head.", "It's part of the procedure.", "Does it do anything?", "It's DOING it."],
	"wigfedora": ["Ms. Quill", "Do you rest your case, Mr. Plunkett?", "I rest my hat.", "Not on my desk, you don't."],
	"cornfedora": ["Gus", "That's not Ohio corn.", "How can you tell?", "It's smilin'."],
	"loopfedora": ["Kiran", "Whoa, is it nine?", "It's ALWAYS nine.", "That explains so much about my shift, dude."],
	"ladyfedora": ["Wanda", "Now, that's a lady's hat, sugar.", "They're ALL ladies' hats, Wanda. It's history.", "I never said take it off. You've got the neck for it."],
	"rollfedora": ["Kiran", "Is that, like, plus something?", "Plus two.", "To what?", "To EVERYTHING, Kiran."],
	"beanfedora": ["Mom", "You look wide awake, hon.", "It's the hat. It won't let me lie down.", "Could it take the trash out, while it's up?"],
	"wingfedora": ["Brad", "Do those give you lift, bro?", "Three feet.", "I've got a box at the gym that does that."],
	"cubefedora": ["Ms. Quill", "That is either very old or very wrong, Mr. Plunkett.", "It's the FIRST one.", "Then it's both."],
	"noirfedora": ["Wanda", "What'll it be, stranger?", "Gravy. Make it a double.", "Long night?", "They're ALL long. I get up at noon."],
	"thimble": ["Mrs. Hendershot", "That's a thimble.", "It's a LANDMARK, Ida.", "It's on crooked. A landmark ought to know better."],
	"goldfedora": ["Dot", "Is that real?", "It's batter.", "So, yes."],
	"goosefedora": ["Gus", "Goose give you that?", "How did you know?", "You're standin' up straight."],
	"stratoliner": ["Ms. Quill", "Now, THAT is a hat, Mr. Plunkett.", "...Is there a second half to that?", "No. I'd only spoil it."],
	"spotter": ["Mrs. Hendershot", "That's good glass, Norbert. What are they, eights?", "TENS.", "...", "You can have a LOOK, Ida.", "Just the one. ...Oh, the Petersons have moved their toaster."],
	"stakefedora": ["Gus", "You've got a branch on.", "I'm UNDERCOVER, Gus.", "That's an elm.", "Is that bad?", "Not for an elm."],
	"hat54": ["Mom", "That's a nice quiet one, sweetie.", "It's had one CAREFUL owner.", "And now it's got you. Well, it's had a rest."],
	"pillow": ["Kiran", "Are you, like, lying down, dude?", "I could be. At any moment.", "That's the dream, man."],
	"asbestos": ["Brad", "Is that for comments, bro?", "It's good for three hundred replies.", "What happens at three hundred and one?", "I go to BED, Brad.", "...You can do that?"],
	"petder": ["Regular Steve", "YOUR HAT IS VERY FAR AWAY.", "It isn't far, Steve. It's small.", "I HAVE MADE THIS MISTAKE WITH COWS."],
	"clausfedora": ["Wanda", "That's not a regular hat, sugar.", "It was in a chimney.", "It's warming my hands from here."],
	"stargazer": ["Sheriff Buckley", "Am I on that?", "Near the BACK, Dale.", "Which one?", "The one that looks like gas.", "...I'll take it."],
	"nightcap": ["Mrs. Hendershot", "You've come out in your nightcap, Norbert.", "It's been a long NIGHT, Ida.", "I know. I've got your lamp down till four."],
	"boater": ["Sheriff Buckley", "I voted for that hat.", "You voted for ME, Dale.", "I voted for the two of you. It was mostly the hat."],
	"raccoonhat": ["Dot", "Bit small.", "It's an HONOR, Dot.", "He says to go easy on the lid of the dumpster. It squeaks.", "He TOLD you that?", "He left a note."],
	"blazefedora": ["Gus", "That's orange.", "It's so nobody takes me for a deer.", "Deer don't trip that much."],
	"bg_ranger": ["Mom", "Can you arrest people in that, hon?", "Only bears.", "There's something in my trash.", "That's a RACCOON, Mother.", "Then he's gotten away with it again."],
	"swingfedora": ["Wanda", "Apple or cherry, sugar?", "I'm keeping my OPTIONS open.", "There's a line behind you, hon.", "...BOTH."],
	"bl_headband": ["Brad", "Bro. Are you working out?", "It's a TOWEL, Brad.", "That's how it starts, bro. That's exactly how it starts."],
	"cn_crown": ["Mom", "You've kept it on.", "It's got a STAPLE in it. It's official.", "I did the staple, hon."],
	"cx_beanie": ["Kiran", "Does it go faster when you're thinking?", "It goes faster when it's windy.", "Same, man."],
	"cc_norm": ["Dot", "Hey, Norm.", "It's Norb.", "Hat says Norm.", "...Hey, Dot."],
	"ao_form": ["Sheriff Buckley", "Son, that's a Form Nine.", "It's a hat.", "You've signed in the wrong box. That's a hat for a Mr. Date Of Birth."],
	"db_beret": ["Ms. Quill", "Your hat's slipping, Mr. Plunkett.", "It leans toward whoever's wrong.", "I see. It seems to be coming around to the front."],
	"dy_helmet": ["Mrs. Hendershot", "You've got a number on, Norbert.", "It's for safety.", "It's a great help to me. Your name takes forever."],
	"ew_truce": ["Sheriff Buckley", "Whose side are you on, in that?", "The brim's."],
	"ev_l": ["Regular Steve", "WHAT IS THE L FOR.", "\"LET him, he's trying.\"", "...MAY I HAVE ONE."],
	"fl_van": ["Kiran", "Is that me? In the van?", "You're on your break.", "Aw. Look at me. I look so rested."],
	"fl_flags": ["Mom", "Which country's that one, hon?", "That's the PARKING LOT.", "Well, it's all travel."],
	"matfedora": ["Wanda", "WELCOME. Well, thank you, sugar.", "Don't wipe your feet.", "I wasn't going to. ...I thought about it."],
	"watchfedora": ["Mrs. Hendershot", "\"SUNDAYS.\" And who does the other six, may I ask?", "...YOU do, Ida.", "I know I do. I wanted to hear somebody say it."],
	"hangerfedora": ["Gus", "Hat's talkin'.", "What's it saying?", "\"Rinse.\""],
	"lr_crown": ["Mom", "You wore that for a week, in 1991. You knighted the toaster.", "It had a hard winter.", "Sir Toaster. He's still in the attic, sweetie."],
	"seahat": ["Dot", "Expecting a wave?", "The sea's three hundred MILES away. It's working.", "Can't argue with that."],
	"lp_trilby": ["Mom", "Narrow brim, extra large.", "You looked it up.", "It's in my address book, hon. Under \"Norbert, head\"."],
	"onairfedora": ["Brad", "Bro, is that light on?", "It's ALWAYS on.", "...WHAT'S UP, everybody, it's Brad."],
	"mn_tent": ["Sheriff Buckley", "You can't camp here, son.", "I'm WALKING, Dale.", "Then keep it moving. And no fires."],
	"ml_band": ["Dot", "You been running?", "FRACTIONALLY.", "Who from?"],
	"mt_cardhelm": ["Kiran", "Dude. Is that THE box?", "It's the box the second box came in.", "Don't DO that to me, man. I had to sit down."],
	"ca_topper": ["Ms. Quill", "There's a dent in the back of that, Mr. Plunkett.", "It's where he gets murdered.", "And you put it on.", "He'd FINISHED with it."],
	"clubhat": ["Ms. Quill", "\"NOTHING HAPPENS.\" I remember that edition.", "They were covering.", "They were short of an ad. It was supposed to say \"SALE\"."],
	"nd_visor": ["Wanda", "You look like you're about to win somebody's house, sugar.", "I can see who's lying.", "What's my face say?", "It says the soup's yesterday's.", "...Free slice if you keep your voice down."],
	"nightvisor": ["Dot", "You on nights now?", "I've ALWAYS been on nights.", "Nobody paid me for the first ten years, either."],
	"nightcrown": ["Regular Steve", "YOU HAVE A MOON.", "It's a very SMALL one, Steve.", "THEY START SMALL. I HAVE READ."],
	"od_bag": ["Dot", "Want that double bagged?", "It's got a BRIM, Dot.", "Looks like rain, is all."],
	"teacozy": ["Mrs. Hendershot", "That's a tea cozy, dear.", "There's a hole for the spout.", "Then I wouldn't lean over anybody."],
	"wv_visor": ["Dot", "You dealing?", "I'm only WEARING it.", "Shame. I had two dollars and ten minutes."],
	"ql_crown": ["Kiran", "Dude, that's three hundred tickets. You could've had the lava lamp.", "I'm a KING, Kiran.", "A king with no lava lamp."],
	"tr_fez": ["Brad", "What's the tassel do, bro?", "It shows which way I USED to be looking.", "...That's a rearview mirror. For your face."],
	"lodgehat": ["Mom", "What are you doing under there, hon?", "THINKING. That's what it's for.", "Could you think about the gutters?"],
	"sn_wreath": ["Mrs. Hendershot", "That's one of my leaves.", "It's a LEAF, Ida. They're all the same.", "That's eleven thousand and two. I've been one short since the fall."],
	"sc_vault": ["Wanda", "What have you got under there, hon?", "I'm not saying.", "Is it mine?", "...", "You're a good boy. Eat something."],
	"sn_colander": ["Kiran", "Is your hat a strainer?", "It drains the BAD ideas.", "Where do they go?", "...I ought to put a bowl under it."],
	"sp_nose": ["Regular Steve", "HELLO, MAN I HAVE NEVER MET.", "(It works.) Good day to you, sir.", "IF YOU SEE NORB, TELL HIM I HAVE HIS LADDER."],
	"sp_dish": ["Mrs. Hendershot", "What are they saying at number twelve?", "That's PRIVATE, Ida.", "...", "...They're having the fish.", "AGAIN?"],
	"st_paper": ["Mom", "MANAGER! Is there more money in it?", "I've asked. I'm thinking it over.", "Don't you let yourself push you around, hon."],
	"si_cap": ["Kiran", "It says \"PRESS\". Can I...", "NO.", "...", "Did you just PRESS it?", "Nothing happened, man. It was great."],
	"cr_press": ["Sheriff Buckley", "No comment.", "I didn't ASK anything.", "It's a little chilly for the time of year. And that's off the record."],
	"td_napkin": ["Wanda", "Did your mother fold that?", "It's a boat. It's ALSO a hat.", "Keep it away from the gravy, sugar. You'd go down with all hands."],
	"wa_pins": ["Gus", "You rattle.", "That's THINKING, Gus.", "Had a tractor did that. Sold it."],
	"wk_stack": ["Kiran", "Which one's, like, the main one?", "The BOTTOM one. The rest are management."],
	"tinkerfedora": ["Mom", "There's a burn on that, right where your father's has one.", "It's the same IRON, Mother.", "Then watch your sleeve, hon. That was next."],
	"wg_bowl": ["Mom", "That's the good bowl, sweetie.", "It's UPSIDE DOWN, Mother.", "So I see. Is that my spoon?", "...It's structural."],
	"he_net": ["Brad", "What do you catch in that, bro?", "The wild human.", "...Is there, like, a season?"],
	"pq_cap": ["Mrs. Hendershot", "\"ASK ME.\" Very well. Where were you on Thursday?", "It's only for MUSEUM questions, Ida.", "\"Would not say.\" Thank you, dear. That's all I needed."],
	"wm_nohat": ["Brad", "Bro. Where's your hat?", "I'm WEARING it.", "...Respect. I've got a shirt like that."],
}

## And once he's been seen in something else, his own.
const OWN := {
	"Mom": ["There he is. I was just getting used to the other one.", "It's only a HAT, Mother.", "I know, hon. It's the one I look for."],
	"Sheriff Buckley": ["That's better. I'd had to put \"various\" on your file, son.", "Under hat?", "Under everything."],
	"Mrs. Hendershot": ["Back to the usual, I see. I'd given the other fellow his own page.", "That was ME, Ida.", "Well, he kept very odd hours."],
	"Ms. Quill": ["Ah. The first edition.", "It's a trilby.", "I was being kind, Mr. Plunkett. Take it."],
	"Kiran": ["Oh, hey, it's you! There's been a guy coming by in all these hats.", "That was ME, Kiran.", "Huh. I told him all about you, man."],
	"Wanda": ["You tip better in the other ones, sugar.", "I tip the same.", "You tip your HAT the same, hon. I'd been hoping for more."],
	"Dot": ["Old one.", "It's the original.", "It's got a dent.", "That's where I KEEP it."],
	"Gus": ["Cow knows you again.", "She didn't know me before?", "She was bein' polite."],
	"Brad": ["Never skip trilby day, bro.", "You said trilby.", "...No I didn't. Nice fedora."],
	"Regular Steve": ["YOU HAVE GROWN YOUR OLD HAT BACK.", "...Yes. I did.", "MINE TAKES A WEEK."],
}

## And what somebody he's never met says as he goes by in it (lf_walk.gd).
const SEEN := ["Nice hat.", "Good for you.", "Is that a hat?", "My cousin had one of those. Briefly.", "Somebody made that.", "I like it. I don't know why.", "Don't look, Harold. ...All right, look.",
	"You've got something on your head.", "I'd never have the nerve.", "They let you out in that?", "Is it Friday already?", "That's a commitment.", "Where do you GET one?", "Does it come in brown?",
	"I had a whole speech ready. It's gone.", "That's going to be in my dream.", "Tip it. Go on. ...Oh, that's lovely.", "I only came out for milk.", "He looks happy.", "Is there a parade?",
	"Huh. It works.", "My wife's never going to believe me.", "You dropped a... no. That's part of it.", "Don't let anybody tell you to take it off."]


static func box() -> Dictionary: return Extras.box("you_wore")


## One in four of them can't let it pass. "" if there's nothing out of the ordinary up there.
static func passing() -> String:
	var hat := str(UI.wearing().get("hat", ""))
	return Fresh.of(SEEN) if hat != Cast.NORB.hat and WORE.has(hat) and randf() < 0.25 else ""


## What they'd say about what's on his head this minute. [what it goes down as, the lines]
static func due(who: String) -> Array:
	if G.seconds < float(box().get("last", -REST)) + REST: return []
	var hat := str(UI.wearing().get("hat", ""))
	if WORE.has(hat) and WORE[hat][0] == who and not box().has(hat): return [hat, WORE[hat].slice(1)]
	if hat == Cast.NORB.hat and OWN.has(who) and box().has("other") and not box().has("own" + who): return ["own" + who, OWN[who]]
	return []


static func hello(s: Story, who: String) -> bool:
	if G.hero != "Norb" or not s.cases_open(): return false
	var it := due(who)
	if it.is_empty(): return false
	if WORE.has(it[0]): box()["other"] = 1
	box()[it[0]] = 1
	box()["last"] = G.seconds
	s.g.face(s.g.place.folk[who], s.g.norb)
	await s._case_talk(turns(who, it[1]))
	return true


static func turns(who: String, said: Array) -> Array:
	var l := []
	for i in said.size(): l.append([who if i % 2 == 0 else "Norb", said[i]])
	return l


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: you_wore, " + t)
	var said := {}
	var all := []
	for h: Array in Loot.HATS:
		if not WORE.has(h[0]): bad.call("nobody's noticed " + str(h[1]))
	for k: String in WORE:
		if Loot.words(k).is_empty(): print("ROBOT you_wore: %s isn't here yet" % k)
		if not OWN.has(WORE[k][0]): bad.call("who's %s?" % WORE[k][0])
		all.append(WORE[k].slice(1))
	all.append_array(OWN.values())
	for one: Array in all:
		if one.size() < 2: bad.call("that's not a talk: " + str(one))
		for l: String in one:
			if l.length() > 150: bad.call("too long: " + l)
			if l.length() > 12 and said.has(l): bad.call("said twice: " + l)
			said[l] = 1
	for l: String in SEEN: if l.length() > 60: bad.call("too long to say in passing: " + l)
	var pick: String = G.looks.get("pick", "")
	var had: Dictionary = box().duplicate()
	var heard := 0
	box().clear()
	G.looks["hat"] = "fedora"
	await g.go("pudding", "porch")
	for who: String in OWN:
		if not g.place.folk.has(who): g.place.person(who, g.norb.position.x + 1.5, g.norb.position.z)
		g.dress("pick", "")
		box().clear()
		if range(40).any(func(_i: int) -> bool: return passing() != ""): bad.call("somebody's staring at his own hat")
		if not due(who).is_empty(): bad.call("%s is glad to see a hat that never went away" % who)
		var k: String = WORE.keys().filter(func(h: String) -> bool: return WORE[h][0] == who and not Loot.words(h).is_empty())[0]
		g.dress("pick", k)
		if range(80).all(func(_i: int) -> bool: return passing() == ""): bad.call("nobody turns around")
		if not await hello(g.story, who): bad.call("%s didn't notice %s" % [who, k])
		box()["last"] = -REST
		if await hello(g.story, who): bad.call("%s says it again" % who)
		g.dress("pick", "")
		if not await hello(g.story, who): bad.call("%s doesn't know him in his own hat" % who)
		box()["last"] = -REST
		if await hello(g.story, who): bad.call("%s says that again, too" % who)
		heard += 1
	box().clear()
	box().merge(had)
	g.dress("pick", pick)
	print("ROBOT you_wore: %d hats, and %d people out loud" % [WORE.size(), heard])

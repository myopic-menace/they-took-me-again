class_name Neighbors
extends RefCounted
## Ten stories that take their time. Each one goes on a bit further whenever he says hello and a while has gone by.
## [who tells it, lines, and then maybe a question: what he can say, and what comes of each]

const GAP := 400.0 # seconds between two bits of one story
const BREATH := 100.0 # and between any two bits at all
const AFTER := {"jar": "don", "cards": "third"} # so that two tender ones never come one right after the other

const FIRST := {
	"dog": {"title": "Regular Steve's Pet", "parts": [
		["Regular Steve", [["Regular Steve", "NORBERT. WHAT IS A PET?"], ["Norb", "It's an animal that lives in your house, and it doesn't pay."], ["Regular Steve", "LIKE YOU."], ["Norb", "...Smaller."], ["Regular Steve", "I WOULD LIKE ONE THAT DOES NOT LOOK AT ME."]],
			["\"Get a fish.\"", "\"Get a rock.\"", "\"Get a cat. Everybody should be disliked by something.\""], [[["Regular Steve", "A FISH LOOKS IN TWO DIRECTIONS. NO."]], [["Regular Steve", "A ROCK. WARMER. LESS HARD THAN A ROCK."]], [["Regular Steve", "I HAVE MET YOUR CAT. HE KNOWS WHAT I DID. NO."]]]],
		["Regular Steve", [["Regular Steve", "I HAVE A PET. HIS NAME IS DOG."], ["Norb", "Where is he?"], ["Regular Steve", "IN MY HAND."], ["Norb", "..."], ["Norb", "Steve. That's a potato."], ["Regular Steve", "HE IS VERY GOOD. HE HAS NOT MOVED SINCE TUESDAY."], ["Norb", "What does he eat?"], ["Regular Steve", "NOTHING. HE IS THE PERFECT GUEST."]]],
		["Regular Steve", [["Regular Steve", "DOG IS UNWELL. HE HAS GROWN ARMS."], ["Norb", "Those are sprouts."], ["Regular Steve", "HE IS REACHING FOR ME, NORBERT. IN THE NIGHT."]],
			["\"He's becoming more.\"", "\"Take him to a vet.\"", "\"He needs butter.\""], [[["Regular Steve", "MORE WHAT."], ["Norb", "Nobody KNOWS, Steve. That's the thing about potatoes."]], [["Regular Steve", "YES. A PROFESSIONAL. I WILL PUT HIM IN HIS COAT."], ["Norb", "He's got a coat?"], ["Regular Steve", "IT IS A JACKET. I AM TOLD THAT IS FUNNY."]], [["Regular Steve", "DOG CANNOT HEAR YOU. I HAVE COVERED HIS EYES."], ["Regular Steve", "THERE ARE ELEVEN."]]]],
		["Regular Steve", [["Regular Steve", "I TOOK DOG TO THE VET. THE VET WAS QUIET FOR A LONG TIME."], ["Regular Steve", "THEN HE CHARGED ME FORTY DOLLARS."], ["Norb", "What did he say?"], ["Regular Steve", "HE SAID, \"YOU COULD BURY IT\"."], ["Norb", "...Oh, Steve."], ["Regular Steve", "WILL YOU COME? I DO NOT KNOW THE WORDS."], ["Norb", "I'll bring my good hat."]]],
		["Regular Steve", [["Regular Steve", "IT IS TIME."], [null, "shake"], ["Regular Steve", "HE IS IN HIS SHOEBOX. HE HAS HIS JACKET ON."], ["Norb", "I'll say something."]],
			["\"He was a good boy.\"", "\"He never once barked.\"", "\"We come from the ground. HE came from the ground a lot.\""], [[["Regular Steve", "HE WAS A GOOD BOY."], ["Norb", "..."], ["Norb", "That's more than they'll say about me."]], [["Regular Steve", "NOT ONCE. ELEVEN DAYS. I NEVER HAD TO SAY \"DOWN\"."]], [["Regular Steve", "THAT IS TRUE. HE WAS MOSTLY FROM THERE."], ["Norb", "He's gone home, Steve."]]]],
		["Regular Steve", [["Regular Steve", "NORBERT. SOMETHING IS COMING OUT OF DOG."], ["Norb", "It's got a LEAF on it."], ["Regular Steve", "HE IS WAVING."], ["Norb", "It's a plant, Steve. He's turned into a plant."], ["Regular Steve", "I DID NOT KNOW THEY COULD DO THAT. NOBODY TOLD ME THEY COULD DO THAT."], ["Regular Steve", "DOES EVERYBODY DO THAT?"], ["Norb", "...Water him, Steve."]]],
		["Regular Steve", [["Regular Steve", "NORBERT."], ["Regular Steve", "DOG HAS HAD PUPPIES."], ["Norb", "..."], ["Regular Steve", "THERE ARE FOURTEEN. I HAVE NAMED THEM ALL DOG."], ["Norb", "They've got his eyes."], ["Regular Steve", "THIS ONE IS FOR YOU. HE IS THE QUIET ONE."], ["Norb", "Nobody's ever given me a... Hello, Dog."], ["Regular Steve", "HE LIKES YOU. LOOK. HE IS NOT DOING ANYTHING."]]]]},
	"soup": {"title": "Soup Of The Day", "parts": [
		["Wanda", [["Wanda", "Soup of the day's tomato."], ["Norb", "It was tomato yesterday."], ["Wanda", "It was tomato in 1996, hon."], ["Norb", "That's not a soup of the DAY, Wanda. That's a soup of the era."], ["Wanda", "Well, what would you have?"]],
			["\"Tender soup. With a tender in it.\"", "\"Corn. It's Ohio.\"", "\"Cheese. Just hot cheese.\""], [[["Wanda", "In the soup?"], ["Norb", "He's having a BATH, Wanda. He's earned it."], ["Wanda", "I'll try anything once."]], [["Wanda", "Gus'll be pleased. He's got a barn of it."], ["Norb", "He's got a barn of NOTHING else."]], [["Wanda", "That's fondue, sugar."], ["Norb", "Not if you've got a spoon."]]]],
		["Wanda", [["Wanda", "I put your soup on. Nine bowls went out."], ["Norb", "And?"], ["Wanda", "Nine came back. One of them came back fuller."], ["Norb", "Somebody added to it?"], ["Wanda", "Gus said it needed something. He put in his toast. And his egg."], ["Norb", "The public isn't ready."]]],
		["Wanda", [["Wanda", "Tried a cold one. There's a Spanish fella does it cold."], ["Norb", "Cold soup's a SMOOTHIE that gave up."], ["Wanda", "Brad had it. He said it was \"clean\"."], ["Norb", "That's what you say about a floor."], ["Wanda", "Mm. I've put tomato back. Just for now."]]],
		["Wanda", [["Norb", "Wanda. Why's it always tomato?"], ["Wanda", "..."], ["Wanda", "First day I opened, I could do pie. That was all I could do. So my mother came in, and she stood right there, and she made a pot of soup."], ["Wanda", "Tomato. She did it every day till Christmas. And then she wasn't well."], ["Wanda", "I just kept writing it on the board, hon. Feels like she's out the back."], ["Norb", "..."], ["Norb", "I said it was a soup of the era."], ["Wanda", "Well. It is."]]],
		["Wanda", [["Norb", "One tomato soup, please."], ["Wanda", "You don't like tomatoes. You had one taken off a picture."], ["Norb", "ONE. Tomato. Soup."], [null, "munch"], ["Norb", "..."], ["Norb", "It tastes like being off school."], ["Wanda", "That's the pepper."], ["Norb", "It tastes like somebody's put a BLANKET on me. How do you put a blanket in a soup?"], ["Wanda", "I'll tell her you said so."]]],
		["Wanda", [["Norb", "I've been thinking about your sign. \"Soup of the day.\" It's not accurate. I've brought a pen."], ["Wanda", "Go on, then. What should it say?"]],
			["\"SOUP OF EVERY DAY\"", "\"TODAY'S SOUP: HERS\"", "\"TOMATO. ON PURPOSE\""], [[["Wanda", "\"Soup of every day.\" ...Oh, that's just right."], ["Norb", "It's only a correction."]], [["Wanda", "..."], ["Wanda", "Give me a second, sugar. It's the onions."], ["Norb", "There aren't any onions."], ["Wanda", "Give me a second anyway."]], [["Wanda", "On purpose. Yes. It was. All of it was."], ["Norb", "I underlined it."], ["Wanda", "I can see you did, hon. You've gone through the board."]]]]]},
	"hedge": {"title": "The Hedge", "parts": [
		["Mrs. Hendershot", [["Mrs. Hendershot", "Your side's five foot four, Norbert. My side's level."], ["Norb", "My side IS level. It's the ground that's wrong."], ["Mrs. Hendershot", "I've got a spirit level."], ["Norb", "I've got a legal pad."], ["Mrs. Hendershot", "Then I'll see you in the hedge."]]],
		["Mrs. Hendershot", [["Mrs. Hendershot", "Somebody measured my hedge in the night. They left the tape measure. It's got \"N.P.\" on it."], ["Norb", "That could be anybody."], ["Mrs. Hendershot", "Such as?"]],
			["\"Nigel. Nigel Pipes.\"", "\"It stands for NO PROBLEM.\"", "\"...Can I have it back?\""], [[["Mrs. Hendershot", "And where does Mr. Pipes live?"], ["Norb", "...Underground. It's a PIPE thing."]], [["Mrs. Hendershot", "It is a problem. It was four in the morning, and you sang."]], [["Mrs. Hendershot", "You can have it back when it's level."]]]],
		["Mrs. Hendershot", [["Mrs. Hendershot", "I've had a letter. From a lawyer. \"A. Lawyer.\""], ["Norb", "He's very good."], ["Mrs. Hendershot", "It's in green crayon. He's asking for a million dollars, or a cookie."], ["Norb", "He's prepared to settle."], ["Mrs. Hendershot", "They're oatmeal."], ["Norb", "...He'll need to speak to his client."], [null, "munch"], ["Norb", "His client says it's a start."]]],
		["Mrs. Hendershot", [["Norb", "You've cut it! It's five foot two! I had it at five foot FOUR!"], ["Mrs. Hendershot", "I wanted to see your window."], ["Norb", "That's spying."], ["Mrs. Hendershot", "You didn't put your light on, on Sunday. It's always on by six. I had the telephone in my hand."], ["Norb", "I'd fallen asleep in the beanbag."], ["Mrs. Hendershot", "Well. I didn't know that, did I?"], ["Norb", "..."], ["Norb", "I'll put it on by six."]]],
		["Mrs. Hendershot", [["Norb", "I've been counting. It's forty one steps for you to come around by the road. And you've got a hip."], ["Mrs. Hendershot", "I've got two, dear."], ["Norb", "It'd be six if you came through. I've drawn a plan."]],
			["\"A gate.\"", "\"A tunnel.\"", "\"A zip line.\""], [[["Mrs. Hendershot", "A gate would be very nice."]], [["Mrs. Hendershot", "Shall we start with a gate, and see how we feel?"]], [["Mrs. Hendershot", "I did that in the war. Let's have a gate."], ["Norb", "You did what in the war?"]]]],
		["Mrs. Hendershot", [["Norb", "It's done. There's a latch and everything. ...It's not level."], ["Mrs. Hendershot", "No."], ["Norb", "I can fix it. I've got a wedge. I've got a diagram."], ["Mrs. Hendershot", "Leave it, Norbert."], ["Norb", "But you've got a spirit level."], ["Mrs. Hendershot", "I've put it away, dear. {clock}. \"Norbert built me a gate.\" I've underlined it. Twice."]]]]},
	"ticket": {"title": "Parking Violations", "parts": [
		["Dot", [["Dot", "I got a parking ticket. At my OWN pump. Read that."], ["Norb", "\"Your truck is red. Its bumper's bent. You're in two spaces. That's four cents.\""], ["Norb", "...It rhymes."], ["Dot", "They've all rhymed. Since March."]]],
		["Sheriff Buckley", [["Norb", "You've been writing POEMS, Dale."], ["Sheriff Buckley", "That's official county paperwork."], ["Norb", "\"Its bumper's BENT\"?"], ["Sheriff Buckley", "...You try and find a rhyme for \"violation\"."]],
			["\"Constellation. Medication. TENDER STATION.\"", "\"You LIKE her.\"", "\"Does she know?\""], [[["Sheriff Buckley", "...Slow down. How are you spelling \"tender\"?"]], [["Sheriff Buckley", "I like all the road users of this county. Equally."], ["Norb", "You drew a FLOWER on it."], ["Sheriff Buckley", "That's a map."]], [["Sheriff Buckley", "She knows she owes the county a dollar sixty."]]]],
		["Dot", [["Dot", "I've started parking worse."], ["Norb", "On purpose?"], ["Dot", "Tuesday I parked on the roof of the car wash."], ["Norb", "HOW?"], ["Dot", "I've got a tow truck."], ["Dot", "It was a long one. It had three verses. He used the word \"moonlit\"."]]],
		["Sheriff Buckley", [["Sheriff Buckley", "She's got forty one tickets. I'm running out of ways to say \"red\"."], ["Sheriff Buckley", "You're good with words, Norbert. You've got a lot of them. Could you do me one?"]],
			["\"Your hubcaps shine like moons I've BEEN to.\"", "\"Roses are red. So is the curb.\"", "\"Dot. I think about your slush machine.\""], [[["Sheriff Buckley", "That's... I don't know what that is. I've got a lump in my throat."], ["Norb", "There's a footnote. It's four pages."]], [["Sheriff Buckley", "It's romantic, AND it's the law."]], [["Sheriff Buckley", "...I do, though."]]]],
		["Dot", [["Dot", "This one isn't his."], ["Norb", "What? How can you tell?"], ["Dot", "It's got a footnote."], ["Norb", "..."], ["Dot", "I liked the others. He spells \"bumper\" with two Ps, and then he crosses one out, and then he puts it back."], ["Dot", "Tell him to do his own."]]],
		["Sheriff Buckley", [["Norb", "She says do your own."], ["Sheriff Buckley", "What do I SAY to her?"], ["Norb", "...I don't know, Dale. I've written eleven thousand posts. I don't think I've ever told anybody anything."], ["Sheriff Buckley", "..."], [null, "paper"], ["Sheriff Buckley", "\"No violation. I just like it when you're here.\""], ["Norb", "It doesn't rhyme."], ["Sheriff Buckley", "No."]]],
		["Dot", [["Dot", "He left one on the pump. It says I'm not in violation of anything."], ["Norb", "What are you going to do?"], ["Dot", "I've stuck it on the hot dog machine. So I can see it from the register."], ["Dot", "I've put two chairs out. I'm taking him a slush, when he clocks off. What color's he like?"], ["Norb", "...Blue. He's a blue."], ["Dot", "Yeah. I thought blue."]]]]},
	"overdue": {"title": "Overdue", "parts": [
		["Ms. Quill", [["Ms. Quill", "Mr. Plunkett. I've found a card with your name on it. \"The Little Blue Truck Goes To Sleep.\" Due back on the third of November, 1994."], ["Norb", "I've never SEEN that book."], ["Ms. Quill", "It's five cents a day."], ["Norb", "That's... carry the one... that's over four hundred dollars."], ["Ms. Quill", "Yes. I'd stop saying it out loud."]]],
		["Ms. Quill", [["Norb", "I can explain. It's evidence. The truck goes to sleep. WHY? Who told it to?"], ["Ms. Quill", "Have you still got it?"], ["Norb", "It's in a secure location."], ["Ms. Quill", "Is it under your pillow?"], ["Norb", "..."], ["Norb", "It's a SECURE pillow."]]],
		["Ms. Quill", [["Ms. Quill", "You could work it off. Story time, on Saturdays. There are nine of them. The oldest's six."], ["Norb", "CHILDREN? They ask QUESTIONS! They don't STOP!"], ["Ms. Quill", "I thought you'd have that in common. What will you read them?"]],
			["\"The one about the truck.\"", "\"My report on the Moon.\"", "\"'The Brim: A History.' Volume one.\""], [[["Ms. Quill", "I hoped you'd say that. Bring your own copy."]], [["Ms. Quill", "Has it got pictures?"], ["Norb", "It's got a chart."], ["Ms. Quill", "Perhaps the truck, Mr. Plunkett."]], [["Ms. Quill", "It's an hour, not a sentence. The truck."]]]],
		["Ms. Quill", [["Ms. Quill", "And how do you think it went?"], ["Norb", "One of them asked who the truck's MOTHER is. I've read that book four hundred times. I'd never thought about it."], ["Norb", "I've started a board."], ["Ms. Quill", "They'd like to know if the truck man's coming back. They've made him a chair."], ["Norb", "...They asked for me?"]]],
		["Ms. Quill", [["Ms. Quill", "Little Maisie wouldn't go home until she'd heard the end."], ["Norb", "It goes to sleep. That's all it is. It isn't a cover-up. It's had a long day, and somebody turns its lights off."], ["Norb", "I did the voice."], ["Ms. Quill", "I heard the voice. I had to go and stand in Biography."]]],
		["Ms. Quill", [["Ms. Quill", "That's the last Saturday. You're paid up. I'll take the book now, please."], ["Norb", "...Do I have to?"], ["Ms. Quill", "It belongs to the library, Mr. Plunkett."], ["Norb", "Okay. Okay. Mind his corner. It's soft. I used to... it got chewed."], [null, "stamp"], ["Ms. Quill", "There. Look inside."], ["Norb", "\"WITHDRAWN. PROPERTY OF N. PLUNKETT. TO BE READ OUT LOUD.\""], ["Norb", "..."], ["Ms. Quill", "Saturday, then. Ten o'clock. Shh."]]]]}}

static var TALES := FIRST.merged(NeighborsMore.TALES).merged(NeighborsAcross.TALES).merged(NeighborsRound.TALES).merged(NeighborsCrossed.TALES).merged(NeighborsSilly.TALES).merged(NeighborsKept.TALES).merged(NeighborsBarrow.TALES)

const MEDALS := {"neighbors": ["Neighborhood Watch", "Five people. I listened to ALL of it. I hardly corrected anybody.", "See the first five neighbors' stories to the end."],
	"block": ["The Whole Block", "Ten of them. I know about the lettuce. I know about the sneeze.", "See the first ten neighbors' stories to the end."],
	"across": ["Party Line", "Four stories, and everybody had one piece. All they needed was somebody nosy.", "Follow four stories from one neighbor to the next."],
	"around": ["Full Circle", "Three stories. They all ended up where they started. So did I.", "Find out about the poster, the dish and the whispering."],
	"crossed": ["Crossed Wires", "A spoon, a sleeve, and a man called Don. Nobody in this town asks. I'm the only one who asks.", "Find out about the spoons, the man who waves, and Don."],
	"kept": ["Good Keeping", "A jar, a gray coat and a card. Somebody's been looking after this whole town. NOBODY confessed.", "Find out who's in the jar, who's in the third row, and who knows what you did."],
	"silly": ["Nobody Learned Anything", "A jar of beans, a man with my name, and nine birthdays. I looked for the meaning. There was pie.", "Find out how many beans there were, who the other N. Plunkett is, and how old Gus is."]}


static func box() -> Dictionary:
	return Extras.box("neighbors")


static func at(id: String) -> int:
	return int(box().get(id, 0))


## What people say in the story that stops being so, once one of these has got this far: {which: [how far, a bit of the line]}
const STALE := {"hedge": [3, "five foot four on your side"], "soup": [1, "been tomato since 1996"]}
static func stale(line: String) -> bool: return STALE.keys().any(func(k: String) -> bool: return at(k) >= STALE[k][0] and STALE[k][1] in line)


static func over(id: String) -> bool:
	return at(id) >= TALES[id].parts.size()


static func medal(id: String) -> bool:
	return id == "neighbors" and FIRST.keys().all(over) or id == "block" and NeighborsMore.TALES.keys().all(over) and FIRST.keys().all(over) or id == "across" and NeighborsAcross.TALES.keys().all(over) or id == "around" and NeighborsRound.TALES.keys().all(over) or id == "crossed" and NeighborsCrossed.TALES.keys().all(over) or id == "kept" and NeighborsKept.TALES.keys().all(over) or id == "silly" and NeighborsSilly.TALES.keys().all(over)


## Which place the next bit of it's told in.
static func where(id: String) -> String:
	return TALES[id].get("at", {}).get(at(id), TALES[id].get("in", "pudding"))


## One he's carrying from one of them to the next: it can go straight on, if he does.
static func _warm(id: String) -> bool:
	return (NeighborsAcross.TALES.has(id) or NeighborsRound.TALES.has(id) or NeighborsCrossed.TALES.has(id) or NeighborsKept.TALES.has(id) or NeighborsSilly.TALES.has(id) or NeighborsBarrow.TALES.has(id)) and at(id) > 0 and at(id) not in TALES[id].slow


## The story somebody's got the next bit of, if it's time for it.
static func ready(who: String) -> String:
	if not G.place in ["pudding", "farm", "basement", "hill"] or G.hero != "Norb" or G.special != "" or G.chapter < 2 or not Game.me.story.cases_open() or G.flags.has("resume"): return ""
	var breath := G.seconds < float(box().get("breath", 0.0))
	for id: String in TALES:
		if over(id) or breath and not _warm(id) or where(id) != G.place or not Game.me.story.at_least(TALES[id].get("after", "wake")): continue
		if not _open(id): continue
		if TALES[id].parts[at(id)][0] == who and G.seconds >= float(box().get("t_" + id, 0.0)): return id
	return ""


## Whether it's this one's turn: some of them only start when another one's over.
static func _open(id: String) -> bool:
	if at(id) > 0: return true
	if [NeighborsCrossed.TALES, NeighborsKept.TALES, NeighborsSilly.TALES, NeighborsBarrow.TALES].any(func(l: Dictionary) -> bool: return l.has(id) and l.keys().any(func(k: String) -> bool: return at(k) > 0 and not over(k))): return false # each of these three go one at a time
	if id == "barrow" and not NeighborsBarrow.can(): return false
	return not AFTER.has(id) or over(AFTER[id])


## The first one with a bit he could go and hear now, and "" if there isn't one.
static func due() -> String:
	var breath := G.seconds < float(box().get("breath", 0.0))
	for id: String in TALES:
		if over(id) or breath and not _warm(id) or not Game.me.story.at_least(TALES[id].get("after", "wake")) or not _open(id): continue
		if Today._been(where(id)) and G.seconds >= float(box().get("t_" + id, 0.0)): return id
	return ""


## Somebody he might only know by where they work.
static func _whom(who: String) -> String:
	return who + {"Loretta": ", at the dentist's,", "Odessa": ", at the post office,", "Otto": ", at the bakery,", "Flo": ", at the ice cream place,"}.get(who, "")


## Two of them have a marker at a time. The others have something to say too, to anybody who says hello.
static func wants(id: String) -> bool:
	var mine := ready(id.substr(1)) if id.begins_with("@") else ""
	if mine == "": return false
	var ahead := 0
	for k: String in TALES:
		if k == mine: break
		if over(k): continue
		var who: String = TALES[k].parts[at(k)][0]
		if ready(who) == k and Game.me.place.folk.has(who): ahead += 1
	return ahead < 2


static func hello(s: Story, who: String) -> bool:
	if not s.g.place.folk.has(who): return false # just gone home
	var id := ready(who)
	if id == "": return false
	var t: Dictionary = TALES[id]
	var n := at(id)
	var part: Array = t.parts[n]
	var g := s.g
	if id == "dog" and n == 4: await _bury(g)
	g.face(g.place.folk[who], g.norb)
	await s._case_talk(NeighborsKept.told(id, n, NeighborsCrossed.told(id, n, part[1])))
	if part.size() > 2:
		g.lock()
		var i := await g.ask(part[2])
		g.hush()
		g.loose()
		box()["%s_%d" % [id, n]] = i
		await s._case_talk(part[3][i])
	if id == "spoon" and n == 5: await NeighborsSpoon.go(g)
	if id == "don" and n == 5: await NeighborsDon.go(g)
	if id == "wave" and n == 4: await NeighborsHose.go(g)
	if id == "jar" and n == 5: await NeighborsJars.go(g)
	if id == "gus" and n == 6: await NeighborsBulb.go(g)
	box()[id] = n + 1
	box()["t_" + id] = G.seconds + (3.0 if not over(id) and _warm(id) else GAP)
	box()["breath"] = G.seconds + BREATH
	G.nerve = minf(1.0, G.nerve + 0.1)
	if over(id):
		G.cred += 3
		Sound.play("win")
		g.ui.toast("The end: " + t.title, {"dog": "He's in the basement, by the couch. He hasn't moved.", "soup": "There's a new sign outside the diner. It's in my handwriting.", "hedge": "There's a gate in the hedge. It isn't level.", "ticket": "There are two chairs by the pumps. One's reserved.", "overdue": "Story time, Saturdays at ten. My HAT's on the sign."}.get(id, t.get("end", "")), UI.AMBER)
	elif t.has("slow"): g.ui.toast(t.title, "%s might know more." % _whom(t.parts[n + 1][0]) if _warm(id) else "That's all for now. Give it a while, and then see %s." % _whom(t.parts[n + 1][0]).trim_suffix(","), UI.AMBER)
	elif t.parts[n + 1][0] != who: g.ui.toast(t.title, "There's more to this. Give it a while, and then see %s." % _whom(t.parts[n + 1][0]).trim_suffix(","), UI.AMBER)
	elif n == 0: g.ui.toast(t.title, "There's more to this. It'll keep. Say hello again in a while.", UI.AMBER)
	else: Sound.play("clue", -8.0)
	people(g.place)
	G.save()
	return true


static func _bury(g: Game) -> void:
	g.lock()
	await g.ui.fade(1.0, 0.5)
	G.flags["nb_grave"] = true
	people(g.place)
	await g.wait(0.3)
	await g.ui.fade(0.0, 0.6)
	g.loose()


static func people(p: Place) -> void:
	if p.key == "basement" and G.hero == "Norb" and over("dog") and not p.things.has("nb_pup"):
		p.put("nb_pup", 3.6, 8.2, 200, {}, Places.u("nb_pup", "Dog", "\"SIT.\" ...Good boy. \"STAY.\" ...He's a genius.", {"reach": 1.4}))
		p._mark_paths()
	if G.hero != "Norb" or G.special != "": return
	var add := func(id: String, kind: String, x: float, z: float, o: Dictionary, name_: String, look: Variant) -> void:
		if p.things.has(id):
			if p.things[id].get("made", "") == str(o): return
			p.remove(id)
		p.put(kind, x, z, 0, o, UpPlaces.u(id, name_, look))
		p.things[id]["made"] = str(o)
		p._mark_paths()
	NeighborsMore.furnish(p, add, over, func(k: String) -> int: return int(box().get(k, 0)))
	NeighborsAcross.furnish(p, add, over, func(k: String) -> int: return int(box().get(k, 0)))
	NeighborsRound.furnish(p, add, over, func(k: String) -> int: return int(box().get(k, 0)))
	NeighborsCrossed.furnish(p, add, over, func(k: String) -> int: return int(box().get(k, 0)))
	NeighborsKept.furnish(p, add, over, func(k: String) -> int: return int(box().get(k, 0)))
	NeighborsSilly.furnish(p, add, over, func(k: String) -> int: return int(box().get(k, 0)))
	if p.key != "pudding": return
	if at("dog") >= 5 or G.did("nb_grave"):
		var n := clampi(at("dog") - 4, 0, 3)
		add.call("nb_dog", "nb_dog", 50.9, 33.0, {"n": n}, "Dog", ["\"DOG. HE WAS GOOD.\" There's a lamp on it. Of course there's a lamp on it.", "\"DOG. HE WAS GOOD.\" There's a lamp on it. Of course there's a lamp on it.", "He's waving. It's the wind. ...Hello, Dog.", "Fourteen puppies. They're all called Dog. They all know their name."][n])
	if over("soup"):
		add.call("nb_soup", "sign", 17.6, 64.5, {"t": ["SOUP OF\nEVERY DAY", "TODAY'S SOUP:\nHERS", "TOMATO.\nON PURPOSE."][int(box().get("soup_5", 0))], "w": 1.7, "h": 0.8, "y": 0.6, "px": 0.24, "c": "8a2f2a"}, "Wanda's sign", "That's MY handwriting. On a sign. And nobody's crossed it out.")
	if over("hedge"): add.call("nb_gate", "nb_gate", 24.2, 35.0, {}, "The gate", "It's an inch and a quarter out. I've been told to LEAVE it.")
	if over("ticket"):
		add.call("nb_chair", "lawnchair", 33.4, 63.4, {}, "A chair for Dot", "\"RESERVED: DOT.\" There's a slush in the cup holder.")
		add.call("nb_chair2", "lawnchair", 34.8, 63.4, {"c": "a8946c"}, "A chair for Dale", "\"RESERVED: POLICE BUSINESS.\" He's got a cushion.")
	if over("overdue"): add.call("nb_story", "sign", 69.6, 36.2, {"t": "STORY TIME\nSATURDAYS AT 10\nWITH THE MAN IN\nTHE HAT", "w": 1.8, "h": 1.0, "y": 0.6, "px": 0.19, "c": "6a7a4a"}, "Story time", "\"WITH THE MAN IN THE HAT.\" That's me. I'm the man. In the hat.")


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"nb_dog":
			m.size = Vector3(1.4, 0.8, 1.0)
			var n: int = int(o.get("n", 0))
			m.ball(Vector3(0, 0, 0), Vector3(0.6, 0.18, 0.42), Color("6a4a30"), 12).box(Vector3(0, 0.4, -0.4), Vector3(0.7, 0.55, 0.07), Color("a8845a"), 1).say(Vector3(0, 0.48, -0.36), Vector3.ZERO, "DOG", 0.2, Color("2a1c10"), "hand").say(Vector3(0, 0.3, -0.36), Vector3.ZERO, "HE WAS GOOD", 0.09, Color("2a1c10"), "hand")
			m.cyl(Vector3(0.62, 0, -0.3), 0.1, 0.1, 0.03, Color("5a4a3a")).bar(Vector3(0.62, 0, -0.3), Vector3(0.62, 0.6, -0.3), 0.02, Color("8c9296")).cyl(Vector3(0.62, 0.55, -0.3), 0.17, 0.08, 0.2, Color("ffe0a0"), 0, 0.9).light(Vector3(0.62, 0.8, 0), Color("ffe0a0"), 0.6, 2.6)
			if n >= 2:
				for i in 7: m.bar(Vector3(0, 0.12, 0), Vector3(cos(i * 0.9) * 0.24, 0.42 + (i % 3) * 0.08, sin(i * 0.9) * 0.2), 0.015, Color("5a8a3a")).ball(Vector3(cos(i * 0.9) * 0.26, 0.44 + (i % 3) * 0.08, sin(i * 0.9) * 0.22), Vector3(0.1, 0.03, 0.07), Color("6aa04a"), 15)
				m.ball(Vector3(0, 0.66, 0), Vector3(0.06, 0.05, 0.06), Color("e8d8f0"))
			if n >= 3:
				for i in 13: m.ball(Vector3(-0.55 + (i % 5) * 0.27, 0.12 + (i / 5) * 0.11, 0.32 - (i / 5) * 0.07), Vector3(0.11, 0.08, 0.085), Color("c8a468").darkened((i % 3) * 0.06), 15)
		"nb_pup":
			m.size = Vector3(0.5, 0.3, 0.4)
			m.ball(Vector3(0, 0.05, 0), Vector3(0.3, 0.07, 0.24), Color("8a4a5a"), 15).ball(Vector3(0, 0.15, 0), Vector3(0.16, 0.11, 0.12), Color("c8a468"), 15).bar(Vector3(0.13, 0.12, 0.08), Vector3(0.13, 0.2, 0.08), 0.03, Color("c8382e")).box(Vector3(0, 0.08, 0.25), Vector3(0.2, 0.08, 0.02), Color("e8e4d8")).say(Vector3(0, 0.08, 0.265), Vector3.ZERO, "DOG", 0.07, Color("2a1c10"), "hand")
		"nb_gate":
			m.size = Vector3(0.2, 1.1, 1.2)
			for z: float in [-0.62, 0.62]: m.box(Vector3(0, 0.6, z), Vector3(0.12, 1.2, 0.12), Color("e8e4d8"), 1).ball(Vector3(0, 1.24, z), Vector3(0.09, 0.09, 0.09), Color("e8e4d8"))
			m.at(Vector3(0, 0.05, 0), Vector3(3, 0, 0))
			for i in 5: m.box(Vector3(0, 0.5, -0.42 + i * 0.21), Vector3(0.05, 0.9, 0.13), Color("f0ece0"), 1)
			for y: float in [0.25, 0.75]: m.box(Vector3(0.03, y, 0), Vector3(0.04, 0.09, 1.08), Color("e0dcd0"), 1)
			m.ball(Vector3(0.07, 0.6, 0.42), Vector3(0.04, 0.04, 0.04), Color("d8b050")).at()
		_: return false
	return true


## Every bit of every story, one after the other.
static func robot(g: Game) -> void:
	var s := g.story
	for c: Dictionary in Cases.LIST + Chores.LIST: G.cases[c.id] = -1
	Extras.box("sides")["next"] = 1e12 # whoever has a mission for him says that first
	for k: String in Afters.CODA: Afters.box()["told_" + k] = 1 # what came of a case is said first, and it's been said
	for id: String in TALES:
		if TALES[id].parts[0][0] == "Dad" and G.place != "basement": await g.go("basement", "room")
		if TALES[id].parts[0][0] == "Dad" and not g.place.folk.has("Dad"): g.place.person("Dad", 12.2, 2.4, 180)
		box()["t_" + id] = 0.0
		for n: int in TALES[id].parts.size():
			var who: String = TALES[id].parts[n][0]
			if G.place != where(id): await g.go(where(id), {"pudding": "square", "farm": "arrive", "basement": "room", "hill": "bus"}[where(id)])
			if who == "Dad" and not g.place.folk.has("Dad"): g.place.person("Dad", 12.2, 2.4, 180)
			G.seconds += GAP + 1.0
			G.hour = 12.0 # everybody's open
			for q: GDScript in [Eats, Shops, Services]: q.people(g.place)
			for k: String in g.place.get_meta("shops", {}): Shops._see_to(g.place, k, g.norb.position)
			for q: GDScript in [Eats, Shops, Services]:
				for k: String in q.all(): q.sub("met")[k] = true # and he's been in before
			for k: String in TALES: # the others can wait
				if k != id: box()["t_" + k] = G.seconds + 9999.0
			if ready(who) != id: push_error("ROBOT FAILED: %s has nothing to say about %s" % [who, id])
			if not wants("@" + who): push_error("ROBOT FAILED: nobody could tell that %s has" % who)
			await s.use("@" + who)
			if at(id) != n + 1: push_error("ROBOT FAILED: %s stuck at %d" % [id, n])
			if ready(who) != "": push_error("ROBOT FAILED: %s doesn't stop" % who)
			G.extra = JSON.parse_string(JSON.stringify(G.extra))
		print("TALE ", id)
	await g.go("basement", "room")
	await g.go("pudding", "square")
	for id: String in ["nb_dog", "nb_soup", "nb_gate", "nb_chair", "nb_story", "nb_tape", "nb_kale", "nb_truck", "nb_bench", "nb_papers", "nb_poster", "nb_pans", "nb_spoons", "nb_wiper", "nb_don", "nb_jars", "nb_ends", "nb_card", "nb_voice", "nb_barrow", "nb_pickles", "nb_gusday"]:
		if not g.place.things.has(id): push_error("ROBOT FAILED: no " + id)
	if not Medals.earned("across"): push_error("ROBOT FAILED: no medal for the four that go across town")
	if not Medals.earned("around"): push_error("ROBOT FAILED: no medal for the three that go in a circle")
	if not Medals.earned("crossed"): push_error("ROBOT FAILED: no medal for the three that never happened")
	for k: String in STALE: # and each of those is still a line of somebody's
		if not str(Story.CHATS).contains(STALE[k][1]): push_error("ROBOT FAILED: nobody says that any more: " + STALE[k][1])
	if not Medals.earned("barrow"): push_error("ROBOT FAILED: no medal for the wheelbarrow")
	if not Medals.earned("kept"): push_error("ROBOT FAILED: no medal for the three that somebody kept going")
	if not Medals.earned("block"): push_error("ROBOT FAILED: no medal for all ten")
	if not Medals.earned("neighbors"): push_error("ROBOT FAILED: no medal")

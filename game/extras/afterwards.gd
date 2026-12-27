class_name Afterwards
extends RefCounted
## SPOILERS. What people around town have to say about the later chapters, once they're over. One each, the next time he says hello.
## Anybody else's stories come first; these will keep. A new one is a row in SAID: [the case that has to be closed, who, the lines].

const SAID := [
	["ch7", "Dot", [["Dot", "They filmed me. For the TV."], ["Norb", "What did you have to do?"], ["Dot", "\"Act natural.\""], ["Norb", "And what did you do?"], ["Dot", "Nothing."], ["Dot", "They said, \"Less.\""]]],
	["ch7", "Mrs. Hendershot", [["Mrs. Hendershot", "That television man never paid his ticket, dear."], ["Norb", "They've left town, Ida."], ["Mrs. Hendershot", "I know. I've written to Nebraska."]]],
	["ch7", "Brad", [["Brad", "I was in it, you know. In the background. Four seconds."], ["Norb", "I saw. You blinked."], ["Brad", "..."], ["Brad", "You saw it?"]]],
	["ch7", "Sheriff Buckley", [["Sheriff Buckley", "The TV folks left a light stand behind. By the crosswalk."], ["Norb", "What's it doing?"], ["Sheriff Buckley", "Directing traffic, son. People slow right down for it. I've given it a whistle."]]],
	["ch8", "Regular Steve", [["Regular Steve", "HELLO, NORBERT. HOW ARE YOU."], ["Norb", "Fine. And yourself?"], ["Regular Steve", "..."], ["Regular Steve", "NOBODY HAS EVER GOTTEN THAT FAR. I DID NOT LEARN THE NEXT PART."]]],
	["ch8", "Kiran", [["Kiran", "I left the pigeon off an extra day. He just seemed really into it."], ["Norb", "He's a CAMERA, Kiran."], ["Kiran", "Everybody needs a weekend, man."]]],
	["ch8", "Wanda", [["Wanda", "I've joined the league, hon. Thursdays, lane six."], ["Norb", "You didn't know which END to hold!"], ["Wanda", "I still don't. They've made me captain."]]],
	["ch8", "Ms. Quill", [["Ms. Quill", "Somebody asked for the tax section. I've had to move everything again."], ["Norb", "Move it where?"], ["Ms. Quill", "Poetry."], ["Norb", "Is it safe there?"], ["Ms. Quill", "Nobody's come in for poetry since 1998, Norbert. ...I'd made a display."]]],
	["dayoff", "Mrs. Hendershot", [["Mrs. Hendershot", "I've had it framed, dear. \"STAYED ANYWAY.\" It's over the fireplace."], ["Norb", "Next to Harold?"], ["Mrs. Hendershot", "Over Harold. He'd have wanted to read it."]]],
	["dayoff", "Sheriff Buckley", [["Sheriff Buckley", "I kept the duck, son."], ["Norb", "The wooden one?"], ["Sheriff Buckley", "He rides in the front. He's got his own seat belt."]]],
	["dayoff", "Wanda", [["Wanda", "Your friend mailed me the rest of that tip, sugar. In triplicate."], ["Norb", "Three forms?"], ["Wanda", "Three tips. I hope he never learns."]]],
	["dayoff", "Gus", [["Gus", "They asked me back. On the kazoo."], ["Norb", "WHO did?"], ["Gus", "The electric company."]]],
	["whospoon", "Mrs. Hendershot", [["Mrs. Hendershot", "Your hum stopped on Friday, dear. I've got it down as a power cut."], ["Norb", "It was a present."], ["Mrs. Hendershot", "Oh. Then it's in the wrong column."]]],
	["whospoon", "Some Kid", [["Some Kid", "My walkie-talkie said \"clink\"."], ["Norb", "What did you say?"], ["Some Kid", "Nothing. I'm not supposed to talk to strangers."], ["Norb", "...You could clink back."]]],
	["escaped", "Dot", [["Dot", "Your mom bought four quarts of oil. She says it's for a friend."], ["Norb", "It is."], ["Dot", "..."], ["Dot", "How many wheels has this friend got?"]]],
	["escaped", "Dad", [["Dad", "Your mother's hair was all blown back last night."], ["Norb", "What did she say?"], ["Dad", "She said it's a very drafty bowling alley."]]]]

## What people say while a later chapter's going on, to somebody who stops to ask: [the steps it's true in, who, the lines]. Once each.
const DURING := [
	[["tv_arrive", "tv_tour"], "Sheriff Buckley", [["Sheriff Buckley", "I've been on the television, son. They interviewed me."], ["Norb", "What did you say?"], ["Sheriff Buckley", "Swamp gas."], ["Norb", "What did they ask?"], ["Sheriff Buckley", "My name."]]],
	[["tv_arrive", "tv_tour"], "Kiran", [["Kiran", "TV guy asked if I'd ever seen anything weird in here, man."], ["Norb", "What did you tell him?"], ["Kiran", "I said, \"What time?\""]]],
	[["tv_arrive", "tv_tour"], "Some Kid", [["Some Kid", "Is he famous?"], ["Norb", "That's REX VERITY."], ["Some Kid", "Is he famous to OTHER people?"], ["Norb", "...Go home, kid."]]],
	[["tv_arrive", "tv_tour"], "Brad", [["Brad", "I'm not even bothered, bro. Anybody can be on TV. You just need a face."], ["Norb", "You've GOT a face, Brad."], ["Brad", "..."], ["Brad", "Thanks, man."]]],
	[["tv_arrive", "tv_tour"], "Ms. Quill", [["Ms. Quill", "I've told the television people they may film in the library, Mr. Plunkett."], ["Norb", "That's GREAT!"], ["Ms. Quill", "Without lights, and without sound. They've gone away to think about it."]]],
	[["tv_arrive", "tv_tour"], "Gus", [["Gus", "They want one of my cows. For the background."], ["Norb", "Which one?"], ["Gus", "Thirty Two. I told her, just stand there, like you always do."], ["Gus", "...She's OVERTHINKING it."]]],
	[["cn_town"], "Kiran", [["Kiran", "I'd go with batteries. Nobody ever GIVES you batteries, man. You've always got to get your own."], ["Norb", "It's her BIRTHDAY, Kiran."], ["Kiran", "The good ones, then."]]],
	[["cn_town"], "Some Kid", [["Some Kid", "I made my mom a card. It had a horse on it."], ["Norb", "Does she like horses?"], ["Some Kid", "It was supposed to be her."]]],
	[["cn_town"], "Ms. Quill", [["Ms. Quill", "Your mother's had the same book out since 1994. \"A Quiet Weekend In Vermont.\""], ["Norb", "Is it any good?"], ["Ms. Quill", "I couldn't say, Mr. Plunkett. She's on page nine."]]],
	[["cn_town"], "Dot", [["Dot", "She comes in for the paper, your mom. Asks me how I am."], ["Norb", "And how ARE you?"], ["Dot", "..."], ["Dot", "She waits for the answer, is what I mean."]]],
	[["cn_town"], "Brad", [["Brad", "I get my mom socks, bro. Every year."], ["Norb", "Does she like them?"], ["Brad", "She puts them all on at once. For the whole day."]]],
	[["cn_town"], "Gus", [["Gus", "You can't go wrong with a calf."], ["Norb", "Where would she put it?"], ["Gus", "Well. You've got a basement."]]],
	[["ao_off"], "Kiran", [["Kiran", "Who's the tall dude, man? He asked me if I was adequate."], ["Norb", "What did you say?"], ["Kiran", "I said I'd get back to him. I've been thinking about it ever since."]]],
	[["ao_off"], "Some Kid", [["Some Kid", "Your friend says I'm a minor irregularity."], ["Norb", "Are you all right?"], ["Some Kid", "I'm getting it on a shirt."]]],
	[["ao_off"], "Ms. Quill", [["Ms. Quill", "The gentleman in the cardigan has put my card index in order."], ["Norb", "I'm SORRY, Ms. Quill."], ["Ms. Quill", "It was in order already. It's in order TWICE now. I've never felt so understood."]]],
	[["ao_off"], "Brad", [["Brad", "Your friend just told me my hair was \"within limits\"."], ["Norb", "He doesn't say that to EVERYBODY, Brad."], ["Brad", "I know, man. I could tell."]]]]


## Something he picked a long way back, and who hasn't forgotten: [the case that has to be closed, who, the choice, [what they say to each of the answers; [] if it's nothing to do with them]]].
## Comes after everything in SAID, and a couple of ordinary hellos, so it's always been a while. DRIVE is only true while he still doesn't know where Mom goes on Thursdays.
const RECALL := [
	["", "Mom", "ending", [
		[["Mom", "I took a casserole over to your apartment, hon. On Thursday. I knocked."], ["Norb", "Who answered?"], ["Mom", "Nobody. But the dish was clean when I went back for it. And there was string on it."]],
		[["Mom", "I changed the sheets in your old room, hon."], ["Norb", "I've only been SITTING on it, Mother. By the window."], ["Mom", "I know. I like doing them."]],
		[["Mom", "There was a call for the ambassador, hon."], ["Norb", "WHO was it? What did they want?"], ["Mom", "They wanted to know what time we have supper."], ["Norb", "That's classified."], ["Mom", "I said six."]]]],
	["", "Zib", "purpose", [
		[["Zib", "They've put your form up at the school, Norb. \"What are humans for? Snacks.\""], ["Norb", "What do the kids think?"], ["Zib", "Little Vleem brought in enough for everybody."]],
		[["Zib", "My aunt read your form, Norb. \"What are humans for? Company.\""], ["Norb", "What did she say?"], ["Zib", "Nothing. She went next door. She's never BEEN next door."]],
		[["Zib", "They never did ink your form in, Norb. \"What are humans for?\" It's still in pencil."], ["Norb", "I'm still looking."], ["Zib", "That's what it says."]]]],
	["ch7", "Mrs. Hendershot", "tv_ida", [
		[["Mrs. Hendershot", "I've had letters, dear. About my recipes."], ["Norb", "I had to tell him something."], ["Mrs. Hendershot", "They'd all like the one for \"Brown Van, 4:10, Did Not Signal\"."]],
		[["Mrs. Hendershot", "You told that man it was the most boring book in Ohio, dear."], ["Norb", "It was to PROTECT it."], ["Mrs. Hendershot", "I know. I was very touched. I've put it on the cover."]],
		[["Mrs. Hendershot", "You told that man my writing looked like a spider, dear."], ["Norb", "It was to PROTECT you."], ["Mrs. Hendershot", "I've been practicing. That's an L."], ["Norb", "...It's got legs."]]]],
	["ch7", "Regular Steve", "tv_steve", [
		[["Regular Steve", "I HAVE BEEN PRACTICING CANADA."], ["Norb", "How's it going?"], ["Regular Steve", "SORRY."], ["Norb", "...That's very good, Steve."]],
		[["Regular Steve", "YOU SAID I AM AN ACCOUNTANT. THREE PEOPLE HAVE BROUGHT ME A SHOEBOX OF RECEIPTS."], ["Norb", "What did you do?"], ["Regular Steve", "I COUNTED THEM. THREE."]],
		[["Regular Steve", "YOU SAID I AM SHY. NOW EVERYBODY WAVES FROM FARTHER AWAY."], ["Norb", "Is that all right?"], ["Regular Steve", "IT IS MY FAVORITE DISTANCE."]]]],
	["ch8", "Regular Steve", "cu_q1", [
		[["Regular Steve", "I HAVE SAID \"FINE\" ELEVEN TIMES TODAY."], ["Norb", "And were you?"], ["Regular Steve", "SEVEN."]],
		[["Regular Steve", "THE MAILMAN SAID \"HOW ARE YOU\". I SAID, \"COMPARED TO WHAT?\""], ["Norb", "And what did he say?"], ["Regular Steve", "HE SAT DOWN. WE ARE UP TO HIS CHILDHOOD."]],
		[["Regular Steve", "I TOLD WANDA ABOUT THE KNEE."], ["Norb", "How did it go?"], ["Regular Steve", "SHE HAS ONE TOO."]]]],
	["ch9", "Mom", "lv_reply", [ # the second one. The first's pinned up in the basement (live.gd)
		[["Mom", "There's another one for you, hon. It's got Nebraska on it."], ["Norb", "It's Greg. He writes on Fridays."], ["Norb", "\"It WAS green.\" That's the whole letter. He's underlined it nine times."], ["Mom", "Well. He's had nobody to say it to."]],
		[["Mom", "There's another one for you, hon. It's got Nebraska on it."], ["Norb", "It's Greg. He's sent me notes. On part forty one. There's eleven pages."], ["Mom", "Are they nice ones?"], ["Norb", "He thinks I'm wrong about nearly ALL of it."], ["Norb", "...It's the best letter I've ever had."]],
		[["Mom", "There's another one for you, hon. It rattles."], ["Norb", "It's from Greg. There's no letter. It's a refill."], ["Mom", "What does it say on it?"], ["Norb", "\"Medium.\""], ["Norb", "...He's got so much AUTHORITY, Mother."]]]],
	["ch10", "Wanda", "cn_wanda", [
		[["Wanda", "I tried that cake again, sugar. All ends. I made one just for one person."], ["Norb", "How big is it?"], ["Wanda", "It's a cookie, hon."]],
		[["Wanda", "Your mother came in, sugar. And I gave her her own menu."], ["Norb", "What did she have?"], ["Wanda", "She's still reading it. I told her there's no rush."]],
		[["Wanda", "I dropped a soup on Tuesday, sugar. Just the one. And your mother looked at it, and she looked at me."], ["Norb", "What did you say?"], ["Wanda", "I said, \"Barb, don't you DARE.\""]]]],
	["ch10", "Sheriff Buckley", "cn_dale", [
		[["Sheriff Buckley", "I've been asking folks that, son. What they'd like."], ["Norb", "What do they say?"], ["Sheriff Buckley", "Mostly they'd like me to move the car."]],
		[["Sheriff Buckley", "I've been telling folks that, son. \"It's not just you.\""], ["Norb", "When you're giving them a ticket?"], ["Sheriff Buckley", "One fella hugged me."]],
		[["Sheriff Buckley", "I wasn't crying, son. At your mother's party."], ["Norb", "I never said you were."], ["Sheriff Buckley", "It was the onions."], ["Norb", "It was CAKE, Dale."], ["Sheriff Buckley", "Well. Then somebody ought to look into that."]]]],
	["ch10", "Mrs. Hendershot", "cn_ida", [
		[["Mrs. Hendershot", "You asked me if she ever looked sad, dear. So I went back and checked."], ["Norb", "In the notebook?"], ["Mrs. Hendershot", "Thirty Octobers. I'd put \"fine\". I've crossed them out, and put \"waiting\"."]],
		[["Mrs. Hendershot", "I think I know what she wished for, dear."], ["Norb", "WHAT?"], ["Mrs. Hendershot", "Oh, I'm not going to say."], ["Mrs. Hendershot", "It took you long enough."]],
		[["Mrs. Hendershot", "I went over, dear. On Sunday. In my slippers."], ["Norb", "What for?"], ["Mrs. Hendershot", "That's what she said. I said, \"Nothing.\" And she put the kettle on."]]]],
	["ch10", "Glorna", "cn_glorna", [
		[["Glorna", "I ask her now, dear. What she'd like. Every Thursday."], ["Norb", "What does she say?"], ["Glorna", "Last week it was a left turn."], ["Norb", "...At bowling?"], ["Glorna", "It's a very long lane, dear."]],
		[["Glorna", "She finished one, dear! On Thursday. \"I'd like...\" And I held my breath."], ["Norb", "And what?"], ["Glorna", "\"...the window down.\""], ["Norb", "There's no windows at the bowling."], ["Glorna", "No, dear. That's what I said."]],
		[["Glorna", "Your mother liked something on Thursday, dear. Right out loud."], ["Norb", "What was it?"], ["Glorna", "A cone."], ["Norb", "At bowling?"], ["Glorna", "They're like pins, dear. For slower people."]]], "DRIVE"],
	["ch11", "Vleem", "ev_mine", [
		[["Vleem", "We've kept your signature, sir. From the desk. It's in the big drawer."], ["Norb", "What for?"], ["Vleem", "So that there's always somebody to call."]],
		[["Vleem", "I ran into the cone, sir. The other candidate."], ["Norb", "How's it taking it?"], ["Vleem", "Very upright, sir."]],
		[["Vleem", "I say it myself now, sir. \"They're with me.\" I said it to a parking attendant."], ["Norb", "Who was with you?"], ["Vleem", "Nobody. It was just nice to say."]]]],
	["dayoff", "Some Kid", "ao_fold", [
		[["Some Kid", "Your friend gave me a boat. It says \"WAIT, HOLD ON\" on the side."], ["Norb", "That's its name."], ["Some Kid", "It's a good name for a boat."]],
		[["Some Kid", "Your friend gave me a paper hat. It's got a hole in the bottom."], ["Norb", "That's where YOU go."], ["Some Kid", "...Ohhh."]],
		[["Some Kid", "Your friend gave me a boat."], ["Norb", "That's a trilby."], ["Some Kid", "It floats."], ["Norb", "..."], ["Norb", "It's a boat."]]]],
	["dayoff", "Mrs. Hendershot", "ao_hint", [
		[["Mrs. Hendershot", "The hedge has been different, dear. Since your friend said it was a nice one."], ["Norb", "It looks the same."], ["Mrs. Hendershot", "It's standing up straighter."]],
		[["Mrs. Hendershot", "Nobody'd ever asked how the hedge has been, dear. I've given it its own page."], ["Norb", "What does it say?"], ["Mrs. Hendershot", "\"Tuesday. Up.\""]],
		[["Mrs. Hendershot", "I said \"some weather\" to the mailman, dear. The way your friend does it."], ["Norb", "All in capitals?"], ["Mrs. Hendershot", "He saluted."]]]],
	["escaped", "Guard", "he_who", [
		[["Guard", "I heard you thought it was me, sir. Because I was sweating."], ["Norb", "I'm sorry. It was only a theory."], ["Guard", "It WAS me, sir."], ["Guard", "...I'd never been in a theory before."]], [], []]],
	["escaped", "Professor Gloob", "he_who", [
		[], [["Professor Gloob", "I understand I was a suspect."], ["Norb", "Only for a minute, Professor."], ["Professor Gloob", "I've put it on my card. Look. \"Expert. Author. Suspect.\""]], []]],
	["escaped", "Zib", "he_who", [
		[], [], [["Zib", "I've been thinking about your master criminal, Norb. With the short route."], ["Norb", "It was our MOTHERS, Zib."], ["Zib", "I know. ...They ARE good, though."]]]]]


static func box() -> Dictionary: return Extras.box("afterwards")


## What came of where he said he'd live. He's still in the basement for every chapter after it, so there's a sign up, and it says why.
const LIVES := {
	"zib": ["BRANCH\nOFFICE", "\"BRANCH OFFICE.\" The main office is over Circuit Barn. The string's got both bedrooms. I've got a couch."],
	"upstairs": ["BACK AT\nBEDTIME", "\"BACK AT BEDTIME.\" I've got a WINDOW up there. I look out of it in the daytime. There's a tree."],
	"ambassador": ["EMBASSY\nOF EARTH", "\"EMBASSY OF EARTH. PLEASE WIPE YOUR FEET, IF ANY.\" Mother wipes hers. I didn't even have to ask."]}


static func people(p: Place) -> void:
	if p.key != "basement" or not G.did("after_in") or not LIVES.has(G.flags.get("ending", "")) or G.special != "": return
	if G.step_id != "after": # there's a party on, or a cover-up. It'd be in the way
		if p.things.has("af_lives"): p.remove("af_lives")
		return
	if p.things.has("af_lives"): return
	var q: Array = LIVES[G.flags["ending"]]
	p.put("sign", 7.7, 7.4, 0, {"t": q[0], "w": 1.3, "h": 0.7, "y": 0.45, "px": 0.2, "c": "3a4a5a"}, Places.u("af_lives", "My sign", q[1], {"reach": 1.3}))
	p._mark_paths()


## The first thing they haven't told him yet, or -1.
static func _next(who: String) -> int:
	if G.hero != "Norb" or G.special != "": return -1
	for i in SAID.size():
		if SAID[i][1] == who and int(G.cases.get(SAID[i][0], 0)) == -1 and not box().get(SAID[i][0] + "_" + who, false): return i
	return -1


static func _during(s: Story, who: String) -> int:
	if G.hero != "Norb" or G.special != "" or s.now.is_empty(): return -1
	for i in DURING.size():
		if DURING[i][1] == who and s.now.id in DURING[i][0] and not box().get("%s_%s" % [DURING[i][0][0], who], false): return i
	return -1


## Which of the three he said, or -1. Where he said he'd live is a word, and it's a flag.
static func _picked(what: String) -> int:
	if what == "ending": return ["zib", "upstairs", "ambassador"].find(G.flags.get("ending", ""))
	return clampi(int(G.choices[what]), 0, 2) if G.choices.has(what) else -1


## Something he once said that they've been keeping, or -1.
static func _kept(who: String) -> int:
	if G.hero != "Norb" or G.special != "": return -1
	for i in RECALL.size():
		var q: Array = RECALL[i]
		if q[1] != who or (int(G.cases.get(q[0], 0)) != -1 if q[0] != "" else not G.did("after_in")) or box().get("r_%s_%s" % [q[2], who], false) or _picked(q[2]) < 0: continue
		if q.size() > 4 and Escaped.over(): continue
		if not (q[3][_picked(q[2])] as Array).is_empty(): return i
	return -1


static func recall(s: Story, who: String) -> bool:
	var i := _kept(who)
	if i < 0: return false
	var q: Array = RECALL[i]
	var w := "w_%s_%s" % [q[2], who]
	box()[w] = int(box().get(w, 0)) + 1
	if box()[w] < 3: return false # he's got to have forgotten it himself
	box()["r_%s_%s" % [q[2], who]] = true
	await s._case_talk(q[3][_picked(q[2])])
	s.parted = true
	return true


static func hello(s: Story, who: String) -> bool:
	var d := _during(s, who)
	if d >= 0:
		box()["%s_%s" % [DURING[d][0][0], who]] = true
		await s._case_talk(DURING[d][2])
		return true
	if _next(who) < 0 and _kept(who) < 0: return false
	for f: GDScript in Extras.having("hello"):
		if f not in [Afterwards, Everybody, Candle] and await f.call("hello", s, who): return true
	if _next(who) < 0: return await recall(s, who)
	var q: Array = SAID[_next(who)]
	box()[q[0] + "_" + who] = true
	await s._case_talk(q[2])
	return true


static func robot(g: Game) -> void:
	Blocking.anywhere = true # everybody's lines, one after another, from wherever he is
	var was: Dictionary = g.story.now
	for q: Array in DURING:
		for id: String in q[0]:
			var it: Array = g.story.steps.filter(func(k: Dictionary) -> bool: return k.id == id)
			if it.is_empty(): push_error("ROBOT FAILED: there's no step called %s" % id)
			elif not box().get("%s_%s" % [q[0][0], q[1]], false):
				g.story.now = it[0]
				await hello(g.story, q[1])
				if not box().get("%s_%s" % [q[0][0], q[1]], false): push_error("ROBOT FAILED: %s never got to say it, %s" % [q[1], id])
	g.story.now = was
	for q: Array in SAID: G.cases[q[0]] = -1
	for q: Array in SAID:
		if not g.place.folk.has(q[1]): g.place.person(q[1], 96.0, 38.0)
		for i in 60: # whatever else they've got to say goes first
			if box().get(q[0] + "_" + q[1], false): break
			await hello(g.story, q[1])
		if not box().get(q[0] + "_" + q[1], false): push_error("ROBOT FAILED: %s never got to say it, %s" % [q[1], q[0]])
	for q: Array in RECALL:
		if q[0] != "": G.cases[q[0]] = -1
		G.flags["after_in"] = true
		var c: Dictionary = {"ch7": Tv, "ch8": Cover, "ch9": Live, "ch10": Candle, "ch11": Everybody, "dayoff": DayOff, "escaped": Escaped, "": Story}
		var code: String = (c[q[0]] as GDScript).source_code # there's none of it in the built game
		if code != "" and not code.contains("\"%s\"" % q[2]): push_error("ROBOT FAILED: nobody ever asks him %s" % q[2])
		for k in 3:
			for l: Array in q[3][k]: if (l[1] as String).length() > 175: push_error("ROBOT FAILED too long: " + l[1])
			if (q[3][k] as Array).is_empty(): continue
			if q[2] == "ending": G.flags["ending"] = ["zib", "upstairs", "ambassador"][k]
			else: G.choices[q[2]] = k
			box().erase("r_%s_%s" % [q[2], q[1]])
			var before := int(G.cases.get("escaped", 0))
			if q.size() > 4: G.cases["escaped"] = 0
			box().erase("w_%s_%s" % [q[2], q[1]])
			await recall(g.story, q[1])
			await recall(g.story, q[1])
			if not await recall(g.story, q[1]): push_error("ROBOT FAILED: %s has forgotten %s" % [q[1], q[2]])
			G.cases["escaped"] = before

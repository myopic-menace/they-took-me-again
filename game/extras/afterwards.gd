class_name Afterwards
extends RefCounted
## SPOILERS. What people around town have to say about the later chapters, once they're over. One each, the next time he says hello.
## Anybody else's stories come first; these will keep. A new one is a row in SAID: [the case that has to be closed, who, the lines].

const SAID := [
	["ch7", "Dot", [["Dot", "They filmed me. For the TV."], ["Norb", "What did you have to DO?"], ["Dot", "\"Act natural.\""], ["Norb", "And what did you do?"], ["Dot", "Nothing."], ["Dot", "They said, \"Less.\""]]],
	["ch7", "Mrs. Hendershot", [["Mrs. Hendershot", "That television man never paid his ticket, dear."], ["Norb", "They've left town, Ida."], ["Mrs. Hendershot", "I know. I've written to Nebraska."]]],
	["ch7", "Brad", [["Brad", "I was in it, you know. In the background. Four seconds."], ["Norb", "I saw. You BLINKED."], ["Brad", "..."], ["Brad", "You saw it?"]]],
	["ch7", "Sheriff Buckley", [["Sheriff Buckley", "The TV folks left a light stand behind. By the crosswalk."], ["Norb", "What's it DOING?"], ["Sheriff Buckley", "Directing traffic, son. People slow right down for it. I've given it a whistle."]]],
	["ch8", "Regular Steve", [["Regular Steve", "HELLO, NORBERT. HOW ARE YOU."], ["Norb", "Fine. And yourself?"], ["Regular Steve", "..."], ["Regular Steve", "NOBODY HAS EVER GOTTEN THAT FAR. I DID NOT LEARN THE NEXT PART."]]],
	["ch8", "Kiran", [["Kiran", "I left the pigeon off an extra day. He just seemed really into it."], ["Norb", "He's a CAMERA, Kiran."], ["Kiran", "Everybody needs a weekend, man."]]],
	["ch8", "Wanda", [["Wanda", "I've joined the league, hon. Thursdays, lane six."], ["Norb", "You didn't know which END to hold!"], ["Wanda", "I still don't. They've made me captain."]]],
	["ch8", "Ms. Quill", [["Ms. Quill", "Somebody asked for the tax section. I've had to move everything again."], ["Norb", "Move it WHERE?"], ["Ms. Quill", "Poetry."], ["Norb", "Is it SAFE there?"], ["Ms. Quill", "Nobody's come in for poetry since 1998, Norbert. ...I'd made a display."]]],
	["dayoff", "Mrs. Hendershot", [["Mrs. Hendershot", "I've had it framed, dear. \"STAYED ANYWAY.\" It's over the fireplace."], ["Norb", "Next to Harold?"], ["Mrs. Hendershot", "Over Harold. He'd have wanted to read it."]]],
	["dayoff", "Sheriff Buckley", [["Sheriff Buckley", "I kept the duck, son."], ["Norb", "The WOODEN one?"], ["Sheriff Buckley", "He rides in the front. He's got his own seat belt."]]],
	["dayoff", "Wanda", [["Wanda", "Your friend mailed me the rest of that tip, sugar. In TRIPLICATE."], ["Norb", "Three FORMS?"], ["Wanda", "Three TIPS. I hope he never learns."]]],
	["dayoff", "Gus", [["Gus", "They asked me back. On the kazoo."], ["Norb", "WHO did?"], ["Gus", "The electric company."]]],
	["whospoon", "Mrs. Hendershot", [["Mrs. Hendershot", "Your hum stopped on Friday, dear. I've got it down as a power cut."], ["Norb", "It was a PRESENT."], ["Mrs. Hendershot", "Oh. Then it's in the wrong column."]]],
	["whospoon", "Some Kid", [["Some Kid", "My walkie-talkie said \"clink\"."], ["Norb", "What did you say?"], ["Some Kid", "Nothing. I'm not supposed to talk to strangers."], ["Norb", "...You could clink BACK."]]],
	["escaped", "Dot", [["Dot", "Your mom bought four quarts of oil. She says it's for a friend."], ["Norb", "It IS."], ["Dot", "..."], ["Dot", "How many wheels has this friend got?"]]],
	["escaped", "Dad", [["Dad", "Your mother's hair was all blown back last night."], ["Norb", "What did she SAY?"], ["Dad", "She said it's a very drafty bowling alley."]]]]

## What people say while a later chapter's going on, to somebody who stops to ask: [the steps it's true in, who, the lines]. Once each.
const DURING := [
	[["tv_arrive", "tv_tour"], "Sheriff Buckley", [["Sheriff Buckley", "I've been on the television, son. They interviewed me."], ["Norb", "What did you SAY?"], ["Sheriff Buckley", "Swamp gas."], ["Norb", "What did they ASK?"], ["Sheriff Buckley", "My name."]]],
	[["tv_arrive", "tv_tour"], "Kiran", [["Kiran", "TV guy asked if I'd ever seen anything weird in here, man."], ["Norb", "What did you TELL him?"], ["Kiran", "I said, \"What time?\""]]],
	[["tv_arrive", "tv_tour"], "Some Kid", [["Some Kid", "Is he famous?"], ["Norb", "That's REX VERITY."], ["Some Kid", "Is he famous to OTHER people?"], ["Norb", "...Go home, kid."]]],
	[["tv_arrive", "tv_tour"], "Brad", [["Brad", "I'm not even bothered, bro. Anybody can be on TV. You just need a face."], ["Norb", "You've GOT a face, Brad."], ["Brad", "..."], ["Brad", "Thanks, man."]]],
	[["tv_arrive", "tv_tour"], "Ms. Quill", [["Ms. Quill", "I've told the television people they may film in the library, Mr. Plunkett."], ["Norb", "That's GREAT!"], ["Ms. Quill", "Without lights, and without sound. They've gone away to think about it."]]],
	[["tv_arrive", "tv_tour"], "Gus", [["Gus", "They want one of my cows. For the background."], ["Norb", "Which one?"], ["Gus", "Thirty Two. I told her, just stand there, like you always do."], ["Gus", "...She's OVERTHINKING it."]]],
	[["cn_town"], "Kiran", [["Kiran", "I'd go with batteries. Nobody ever GIVES you batteries, man. You've always got to get your own."], ["Norb", "It's her BIRTHDAY, Kiran."], ["Kiran", "The good ones, then."]]],
	[["cn_town"], "Some Kid", [["Some Kid", "I made my mom a card. It had a horse on it."], ["Norb", "Does she like horses?"], ["Some Kid", "It was supposed to be HER."]]],
	[["cn_town"], "Ms. Quill", [["Ms. Quill", "Your mother's had the same book out since 1994. \"A Quiet Weekend In Vermont.\""], ["Norb", "Is it any GOOD?"], ["Ms. Quill", "I couldn't say, Mr. Plunkett. She's on page nine."]]],
	[["cn_town"], "Dot", [["Dot", "She comes in for the paper, your mom. Asks me how I am."], ["Norb", "And how ARE you?"], ["Dot", "..."], ["Dot", "She waits for the answer, is what I mean."]]],
	[["cn_town"], "Brad", [["Brad", "I get my mom socks, bro. Every year."], ["Norb", "Does she LIKE them?"], ["Brad", "She puts them all on at once. For the whole day."]]],
	[["cn_town"], "Gus", [["Gus", "You can't go wrong with a calf."], ["Norb", "Where would she PUT it?"], ["Gus", "Well. You've got a basement."]]],
	[["ao_off"], "Kiran", [["Kiran", "Who's the tall dude, man? He asked me if I was adequate."], ["Norb", "What did you SAY?"], ["Kiran", "I said I'd get back to him. I've been thinking about it ever since."]]],
	[["ao_off"], "Some Kid", [["Some Kid", "Your friend says I'm a minor irregularity."], ["Norb", "Are you all right?"], ["Some Kid", "I'm getting it on a SHIRT."]]],
	[["ao_off"], "Ms. Quill", [["Ms. Quill", "The gentleman in the cardigan has put my card index in order."], ["Norb", "I'm SORRY, Ms. Quill."], ["Ms. Quill", "It was in order already. It's in order TWICE now. I've never felt so understood."]]],
	[["ao_off"], "Brad", [["Brad", "Your friend just told me my hair was \"within limits\"."], ["Norb", "He doesn't say that to EVERYBODY, Brad."], ["Brad", "I KNOW, man. I could tell."]]]]


static func box() -> Dictionary: return Extras.box("afterwards")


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


static func hello(s: Story, who: String) -> bool:
	var d := _during(s, who)
	if d >= 0:
		box()["%s_%s" % [DURING[d][0][0], who]] = true
		await s._case_talk(DURING[d][2])
		return true
	if _next(who) < 0: return false
	for f: GDScript in Extras.having("hello"):
		if f not in [Afterwards, Everybody, Candle] and await f.call("hello", s, who): return true
	var q: Array = SAID[_next(who)]
	box()[q[0] + "_" + who] = true
	await s._case_talk(q[2])
	return true


static func robot(g: Game) -> void:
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

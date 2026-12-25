class_name WordAround
extends RefCounted
## SPOILERS. A small town: a few minutes after a quick case is closed, somebody it wasn't about has heard of it, and has their own
## end of it to tell. Afters is for the one it was about, and Gossip for the big ones. Each is told once, and nobody calls out for it.

const WAIT := 260.0 # seconds since it was closed, so whoever it was about gets to tell him first
const REST := 180.0 # and between two of these

## By case: [who, what's said, the case after which it's not so any more, or the step].
const SAID := {
	"pie": [
		["Mrs. Hendershot", [["Mrs. Hendershot", "Ten to two, every night, the cruiser goes down to the diner with its lights off, dear. I've put \"patrol\"."], ["Norb", "It IS patrol, Ida."], ["Mrs. Hendershot", "I know it is. I've put it in pen."]]],
		["Dot", [["Dot", "Heard you staked out a pie."], ["Norb", "FORTY pies."], ["Dot", "I've got pies. They're in plastic. Door's open."]]]],
	"tenders": [
		["Kiran", [["Kiran", "I heard there wasn't one tender in the whole town, man."], ["Norb", "It was a DARK time."], ["Kiran", "I had a fish stick. I didn't know how to tell you."], ["Norb", "..."], ["Norb", "How was it?"], ["Kiran", "It was the right shape."]]],
		["Gus", [["Gus", "Chickens heard you were lookin'."], ["Norb", "What did they say?"], ["Gus", "Moved the coop."]]]],
	"loaf": [
		["Mrs. Hendershot", [["Mrs. Hendershot", "I heard your mother through the wall, dear. The whole street hums that song when they cook."], ["Norb", "Does it work?"], ["Mrs. Hendershot", "No. But the time goes by very nicely."]]],
		["Sheriff Buckley", [["Sheriff Buckley", "Your mother wrote me out that meatloaf once, son. Beef, onion, egg, ketchup."], ["Norb", "How did it come out?"], ["Sheriff Buckley", "Like a list."]]]],
	"fedora": [
		["Gus", [["Gus", "Got one of them hats."], ["Norb", "It's a seven and three EIGHTHS, Gus. Does it fit?"], ["Gus", "Fits the fence post."]], "party"]],
	"pump": [
		["Kiran", [["Kiran", "I went and tried pump four, man. Just to, like, see."], ["Norb", "And?"], ["Kiran", "I sold a guy a toaster in that voice. He said I seemed really happy."]]]],
	"mayor": [
		["Ms. Quill", [["Ms. Quill", "The mayor has held a library card for twenty years, Mr. Plunkett. He has never once been late."], ["Norb", "He's never once borrowed a book."], ["Ms. Quill", "I did say that he was my favorite."]], "vote"],
		["Mom", [["Mom", "I went to see the mayor once, hon. About the streetlight. He heard me right out to the end."], ["Norb", "He's CARDBOARD, Mother."], ["Mom", "Well, they fixed the light."]], "vote"]],
	"el1": [
		["Wanda", [["Wanda", "Ten, and one more to be safe? Sugar, that's a dozen, with somebody eating on the way home."], ["Norb", "...Who's eating?"], ["Wanda", "You've met you, hon."]]]],
	"shower": [
		["Mrs. Hendershot", [["Mrs. Hendershot", "You took the high part very well, dear."], ["Norb", "That was a PRIVATE shower."], ["Mrs. Hendershot", "The bus waited for the end of it. Two people got off to clap."]]]],
	"crunch": [
		["Wanda", [["Wanda", "My salad fella finished one, sugar. The whole bowl."], ["Norb", "WHY?"], ["Wanda", "I don't know, hon. He said somebody'd been nice about his writing. He wanted to see what else he could do."]]]],
	"star": [
		["Sheriff Buckley", [["Sheriff Buckley", "I was at that buffet, son. July of '84. I was next in line behind your mother."], ["Norb", "Did you get any?"], ["Sheriff Buckley", "I got a roll. It was worth it, for the view."]]]],
	"klaus": [
		["Wanda", [["Wanda", "Fifteen years I've been pouring that woman free coffee, sugar. On account of Klaus."], ["Norb", "She KNEW the whole time."], ["Wanda", "I asked her about that. She said it's very good coffee."]]],
		["Kiran", [["Kiran", "I went over and told her about Easter, man. She already had it in writing."], ["Norb", "Was she mad?"], ["Kiran", "She gave me back my glue. She'd, like, saved it for me."]]]],
	"aisle9": [
		["Mom", [["Mom", "I went to Oodlemart for napkins, hon. I asked the boy which aisle, and he went white as a sheet."], ["Norb", "What did he say?"], ["Mom", "\"Not nine.\" So I tried ten."]]]],
	"birds": [
		["Mrs. Hendershot", [["Mrs. Hendershot", "That bird of Kiran's was at my feeder this morning, dear."], ["Norb", "He runs on BATTERIES, Ida."], ["Mrs. Hendershot", "Well, I know that now. I've put two out. He's only looked at them."]]]],
	"line": [
		["Kiran", [["Kiran", "I was in that line, man. In the square."], ["Norb", "I was last. I never saw you."], ["Kiran", "I was behind you. You turned around and said, \"This is the end.\" So, like, I went home."]]],
		["Lyle", [["Lyle", "I still go and stand there some mornings, friend. Before I open up."], ["Norb", "At the grass?"], ["Lyle", "There's nobody in front of me now. It isn't the same."]]]],
	"gator": [
		["Mrs. Hendershot", [["Mrs. Hendershot", "Something in my drains says good night to me, dear. It has for years."], ["Norb", "That's Linda."], ["Mrs. Hendershot", "Is it? I'd put \"pipes, polite\". I'll go back and fix it."]]]],
	"holdthis": [
		["Sheriff Buckley", [["Sheriff Buckley", "That boy with the string came by, son. He wants me for another study."], ["Norb", "What do you have to do?"], ["Sheriff Buckley", "He won't say. He had a vest on this time. I said yes."]]]],
	"roast": [
		["Wanda", [["Wanda", "I called that turkey line, sugar. Was that you on there?"], ["Norb", "I told you twenty minutes a pound."], ["Wanda", "You did, hon. You also told me not to look straight at it."]]]]}
const FACTS := ["News goes around this town in nine minutes. I've TIMED it. The long way is through Gus."]


static func box() -> Dictionary: return Extras.box("word_around")


## [case, which one] that this person's heard about, or nothing.
static func due(who: String) -> Array:
	if G.hero != "Norb" or G.special != "" or G.seconds < float(box().get("last", -REST)) + REST: return []
	for k: String in SAID:
		if int(G.cases.get(k, 0)) != -1 or Plus.changed(k) or G.seconds < float(Afters.box().get("shut_" + k, INF)) + WAIT: continue
		for i in SAID[k].size():
			var q: Array = SAID[k][i]
			if q[0] == who and not box().has("%s_%d" % [k, i]) and not (q.size() > 2 and (G.did(q[2]) or int(G.cases.get(q[2], 0)) < 0)): return [k, i]
	return []


static func hello(s: Story, who: String) -> bool:
	if not s.cases_open() or not s.g.place.folk.has(who): return false
	var q := due(who)
	if q.is_empty(): return false
	box()["%s_%d" % q] = 1
	box()["last"] = G.seconds
	s.g.face(s.g.place.folk[who], s.g.norb)
	await s._case_talk(SAID[q[0]][q[1]][1])
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: word_around, " + t)
	var cases := G.cases.duplicate()
	var was := box().duplicate(true)
	var shut := Afters.box().duplicate(true)
	var t := G.seconds
	var n := 0
	await g.go("pudding", "porch")
	for k: String in SAID:
		if Cases.find(k).is_empty(): bad.call("there's no case called " + k)
		for q: Array in SAID[k]:
			if Afters.CODA.has(k) and Afters.CODA[k].who == q[0]: bad.call("%s has had their say about %s" % [q[0], k])
			for l: Array in q[1]:
				if l[0] not in ["Norb", q[0]]: bad.call("%s talks in what %s says about %s" % [l[0], q[0], k])
				if (l[1] as String).length() > 150: bad.call("%s goes on for %d letters" % [k, (l[1] as String).length()])
			# not while it's open, not the minute it's closed, once later on, and never again
			box().clear()
			G.cases[k] = 1
			if not due(q[0]).is_empty(): bad.call("%s knows about %s before it's over" % [q[0], k])
			for other: String in SAID: G.cases[other] = 0
			G.cases[k] = -1
			Afters.box()["shut_" + k] = G.seconds
			if not due(q[0]).is_empty(): bad.call("%s heard about %s very fast" % [q[0], k])
			G.seconds += WAIT + 1.0
			if q.size() > 2 and (G.did(q[2]) or int(G.cases.get(q[2], 0)) < 0): continue
			if Plus.changed(k): continue
			if due(q[0]).is_empty(): bad.call("%s never heard about %s" % [q[0], k])
			elif g.place.folk.has(q[0]):
				if not await hello(g.story, q[0]): bad.call("%s wouldn't say it" % q[0])
				n += 1
			else: continue # he's got a shop in the other part of town
			G.seconds += REST + 1.0
			if not due(q[0]).is_empty(): bad.call("%s says it again, about %s" % [q[0], k])
	G.cases = cases
	box().clear()
	box().merge(was)
	Afters.box().clear()
	Afters.box().merge(shut)
	G.seconds = t
	print("WORD AROUND: %d cases, %d told" % [SAID.size(), n])

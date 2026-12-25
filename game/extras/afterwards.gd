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
	["dayoff", "Gus", [["Gus", "They asked me back. On the kazoo."], ["Norb", "WHO did?"], ["Gus", "The electric company."]]]]


static func box() -> Dictionary: return Extras.box("afterwards")


## The first thing they haven't told him yet, or -1.
static func _next(who: String) -> int:
	if G.hero != "Norb" or G.special != "": return -1
	for i in SAID.size():
		if SAID[i][1] == who and int(G.cases.get(SAID[i][0], 0)) == -1 and not box().get(SAID[i][0] + "_" + who, false): return i
	return -1


static func hello(s: Story, who: String) -> bool:
	if _next(who) < 0: return false
	for f: GDScript in Extras.having("hello"):
		if f not in [Afterwards, Everybody, Candle] and await f.call("hello", s, who): return true
	var q: Array = SAID[_next(who)]
	box()[q[0] + "_" + who] = true
	await s._case_talk(q[2])
	return true


static func robot(g: Game) -> void:
	for q: Array in SAID: G.cases[q[0]] = -1
	for q: Array in SAID:
		for i in 60: # whatever else they've got to say goes first
			if box().get(q[0] + "_" + q[1], false): break
			await hello(g.story, q[1])
		if not box().get(q[0] + "_" + q[1], false): push_error("ROBOT FAILED: %s never got to say it, %s" % [q[1], q[0]])

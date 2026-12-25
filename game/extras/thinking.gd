class_name Thinking
extends RefCounted
## What goes through Norb's head when he's been standing still for a while (Story.muse). None of it leads anywhere. It goes by
## where he is, and a line can start with one of SmallTalk's marks ("#night", "#day", "#rain", "#busy"), or "#dad" for once his
## father's home. Nothing here is kept in a save.

## Wherever he is.
const ANY := [
	"If you say \"probably\" in front of something, nobody can sue you. I've looked into it. Probably.",
	"I've got nine theories, and they all start with a Tuesday. That's not my fault. That's Tuesday's.",
	"Somebody has to be the first one to notice. After that it's only paperwork.",
	"I held a door for a man once and he RAN to it. I've felt bad about that for six years.",
	"You never see a pigeon arrive. They're just there. Like a second cousin.",
	"I bet there's a drawer in Washington with nothing in it but my letters. I hope it's a good drawer.",
	"Every map says NORTH on it. Who asked north to go first?",
	"I don't have a five year plan. I've got a five year grudge. It's got the same number of steps.",
	"They put the little plastic tip on a shoelace, and it's got a name, and they never TOLD anybody. It's \"aglet\". You're welcome.",
	"If I'm wrong about everything, then I've had a lot of very good exercise. For my finger.",
	"Nobody's ever asked me for directions. I've had them ready since 2009.",
	"I'm a people person. I just like them one at a time. With a table in between.",
	"I should call somebody. ...I'll think about who. That'll be most of the day.",
	"\"Have a nice day.\" That's an order. Listen to it. That's got no \"please\" in it.",
	"I once stared at a word so long it stopped being a word. It was \"spoon\". They've got a whole LANE of it.",
	"They say you use ten percent of your brain. I'd like to see the RECEIPT for the rest.",
	"It's always \"the authorities\". Nobody's ever \"an authority\". They travel in groups.",
	"I'm not slouching. I'm giving the satellites less to work with.",
	"There's a song in my head, and I don't know who put it there. I know when. I've got the time written down.",
	"I've never seen two mailmen in one room. I'm only saying.",
	"#day", "The sun's ninety three million miles away, and it still found the gap in the curtain.",
	"#day", "Look at everybody, walking around in broad daylight. With their FACES on.",
	"#night", "Everybody's asleep. I'm sort of in charge.",
	"#night", "There's one light on, way over there. Somebody else is up. ...Good. Hello.",
	"#night", "The streetlights all come on together. Who says \"now\"? Somebody says \"NOW\".",
	"#rain", "It only rains on days I've got somewhere to stand.",
	"#rain", "Rain's just the sky doing the dishes. I read that. No, I didn't. I SAID that. That's mine.",
	"#busy", "A lot of people around here know my name now. I used to have to make them guess.",
	"#busy", "I cracked another one, and nobody fainted. I always thought there'd be more fainting.",
	"#dad", "There's two coffee cups in the sink most mornings. I count them. It's always two.",
	"#dad", "He whistles when he's fixing something. I do that. I thought I'd made it up.",
]

## Where he is.
const AT := {
	"basement": [
		"The boiler's got four noises. Three of them are weather. I'm still working on the fourth.",
		"If I move the chair two inches left, I can see the stairs, the screen and the snacks. That's called Command.",
		"That's a good wall. You can say anything to that wall. It just takes the thumbtack.",
		"It's always sixty four degrees down here. You know who else lives at sixty four degrees? WINE.",
		"I know every step on those stairs by the creak. Mom's is a G. The laundry's is a G with a sigh.",
		"People say I should get a window. I've GOT a window. It's got my shed in it, and some ankles.",
		"The string's holding up. Red for facts, white for theories. I've run out of white.",
		"I vacuumed. Nobody's going to know. I'm going to know.",
		"I could tidy that shelf. But then I'd have to remember a different shelf.",
		"The fridge just stopped humming. ...It's started again. We don't talk about it.",
		"I've got my whole life down here. It fits. That's either sad, or it's very good packing.",
		"#night", "I can hear the house settling. It's had since 1961. How long does it need?",
		"#night", "Mom's turned the porch light on. She does that whether I'm out or not. She likes it on.",
		"#dad", "He came down and looked at the wall for an hour. He said, \"You missed a bit.\" He was right."],
	"pudding": [
		"This town's got more benches than it's got people sitting down. So who are they WAITING for?",
		"Somebody waved. I waved back. It wasn't at me. I've committed to it now.",
		"I know who lives in that one. I know what they had delivered. I don't know their name. It's gone on too long to ask.",
		"Every lawn's the same height. They've never had a meeting about it. That's what WORRIES me.",
		"I'm standing on a sidewalk. That's all I'm doing. You'd be amazed how many people that bothers.",
		"There's a dog behind that fence who thinks I'm somebody. I've never told him otherwise.",
		"You can smell four different dinners from here. One of them's going well.",
		"There's a hydrant. There's always a hydrant. They've got us surrounded.",
		"A car went past slowly. Then it parked. Then a lady got out with a cake. ...I'm not ruling it out.",
		"I used to think the whole town was watching me. It turns out they've got jobs.",
		"Somebody's left a chair out by the curb with a sign on it that says \"FREE\". It doesn't LOOK free. It looks sad.",
		"The wind's from the west. It's got pudding in it.",
		"#rain", "That's my coat, wet. It weighs nine pounds dry. I'm basically a piano.",
		"#night", "It's a different town at night. It's the same town. It's just got its SHOES off.",
		"#day", "There's a cloud up there shaped like Ohio. Everything's shaped like Ohio, if you turn it."],
	"farm": [
		"A cow's got four stomachs. That's not a stomach. That's a filing system.",
		"They all stopped chewing at the same time. Then they all started again. Who gave the signal?",
		"There's nothing out here to hide behind but grass. And they're EATING it.",
		"You can see for miles. I don't care for it.",
		"It smells like hay, and mud, and honesty."],
	"mall": [
		"There's no clocks in here. There's no windows. It's a CASINO, for socks.",
		"That music doesn't have a tune. It's got a mood. I didn't agree to a mood.",
		"They've got a map that says \"YOU ARE HERE\". How long has it known?",
		"I've been past that pretzel stand three times. It's not me walking in circles. It's the pretzel.",
		"Four stores in a row, all selling candles. That's not a business. That's a plan.",
		"I sat on one of the benches. It's shaped so you can't stay. I stayed. I've got a LOT of experience."],
	"lake": [
		"It's very flat. Something's holding it down.",
		"I skipped a stone. It went twice. The second one was more of a shrug.",
		"Mosquitoes can smell you from a hundred feet. That's better than the FBI.",
		"Listen to that. No cars, no phones. ...I should've told somebody where I am.",
		"There's fish in there who've never heard of me. It's sort of a relief."],
	"hill": [
		"You can see the whole town from here. It's smaller than my CHART of it.",
		"That's my house. That's my dish. It's pointing at me.",
		"It's quiet up here. That's just what quiet would say."],
	"fair": [
		"Everything's on a stick. They've put a whole MEAL on a stick. Nobody's asked what happened to the plates.",
		"The rides go around, and they let you off where you got on. I could've SAVED people the ticket.",
		"That goldfish has been in a bag since noon. He's handling it better than I would."],
	"school": [
		"It's the smell. It's floor wax and pencils. My shoulders just went up by themselves.",
		"I sat right there. They called on me once. I had the answer. I had TOO MUCH of the answer.",
		"They've got the same clock. It's still slow. It was never me."],
	"con": [
		"There's a whole room full of people in hats. I don't have to EXPLAIN anything. I might need to sit down.",
		"Somebody said \"nice coat\", and it wasn't a joke.",
		"I've got a badge with my name on it. I might never take it off."],
	"museum": [
		"Everything in here's got a rope around it. I should get a rope.",
		"\"PLEASE DO NOT TOUCH.\" I wasn't going to. Now it's all I can THINK about."],
	"moon": [
		"That's the Earth. It's got everybody on it. Except for me. I should've made them all wave.",
		"There's no sound up here. I said \"hello\", and it stayed in the hat.",
		"I weigh thirty eight pounds. I've never been so available."],
	"ship": [
		"Every door goes \"whoosh\". It doesn't need to. Somebody ASKED for that.",
		"I've dreamed about this for twenty seven years. I didn't dream there'd be a waiting room.",
		"There's a poster about washing your hands. It's got nine hands on it.",
		"I'm standing in a spaceship, and I'm worried I left the soldering iron on."],
	"home": [
		"The sky's the wrong color, and everybody's being very NORMAL about it.",
		"I'm the alien. I'm the one they've got a blurry PICTURE of.",
		"They've got sidewalks. They've got mailboxes. They came all that way, and we've got the same hedges.",
		"Somebody asked if I was from around here. I've waited my whole life to say no."],
	"bunker": [
		"There's a cooler, and everybody stands around it. It's the only warm spot in the building.",
		"They've all got the same shoes. I looked at mine. They looked at mine.",
		"I'd be good at this job. I've got the coat. I've already got the trust issues.",
		"Somebody left their lunch in the fridge with a note on it. It's been redacted."],
	"east": [
		"It's a truck stop. Everybody here's on the way to somewhere else. It's the most relaxed I've ever felt around strangers.",
		"That sign's been buzzing since we got here. Two long, one short. ...It's just buzzing.",
		"I bet that truck's been to forty states. I've been to one and a half."],
}


## In somebody's house, off the street.
const INSIDE := [
	"I'm in somebody's living room, and nobody's screaming. This is going very well.",
	"You can tell a lot from a doormat. You can tell MORE from a fridge.",
	"I don't know where to stand. There's a rug. Is it that kind of rug?",
	"It's got its own smell. Every house does. Nobody can smell their own. I've WARNED people.",
	"There's a clock ticking somewhere. In my house that'd be a briefing.",
	"If they offer me something, I say \"no, thank you\", and then I say \"well\". Mom taught me that.",
	"They've got coasters, and they USE them. I'm among professionals.",
]


## What he could be thinking here and now, on top of what's already on the list.
static func with(s: Story, l: Array) -> Array:
	return l + _now(s, ANY, s.g.weather.outside() and s.g.place.inside < 0) + _now(s, _here(s.g))


## What goes with where he's standing. A spaceship and his own basement are built out of rooms as well, and they've got thoughts
## of their own. The ones for a stranger's living room are only for a stranger's living room, not for a diner, and not for home.
static func _here(g: Game) -> Array:
	var p := g.place
	if p == null or not p.sky or p.inside_house == "": return AT.get(G.place, [])
	return INSIDE if p.inside_house in ["ida", "steve", "glorna"] or HsHomes.home_now(g) != "" or p.key == "hm_court" else []


## sky: whether there's any day, night or rain to see where he is.
static func _now(s: Story, l: Array, sky := true) -> Array:
	var out: Array = []
	for i in l.size():
		if l[i][0] == "#": continue
		var mark: String = l[i - 1] if i > 0 and l[i - 1][0] == "#" else ""
		if mark == "#dad" and int(G.cases.get("solder", 0)) >= 0 or mark != "" and mark != "#dad" and not SmallTalk.now(s.g, mark): continue
		if not sky and mark in ["#day", "#night", "#rain"]: continue
		out.append(l[i])
	return out


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: thinking, " + t)
	var seen := {}
	for l: Array in [ANY, INSIDE] + AT.values():
		for i in l.size():
			var t: String = l[i]
			if t[0] == "#":
				if t != "#dad" and t not in SmallTalk.WHEN or i + 1 == l.size() or l[i + 1][0] == "#": bad.call("a mark with nothing after it: " + t)
				continue
			if t.length() > 150: bad.call("%d letters: %s" % [t.length(), t])
			if seen.has(t): bad.call("twice: " + t)
			seen[t] = true
	for q: Array in [["pudding", "kitchen", []], ["pudding", "ida", INSIDE], ["ship", "lab", AT.ship], ["basement", "room", AT.basement], ["pudding", "porch", AT.pudding]]:
		if q[0] == "pudding" and not g.get_place("pudding").spots.has(q[1]): bad.call("no such spot: " + q[1]); continue
		await g.go(q[0], q[1])
		await g.wait(0.3)
		if _here(g) != q[2]: bad.call("the wrong thoughts at " + q[1])
	var said := {}
	for n in 40:
		var t: String = g.story.muse()
		if said.has(t): bad.call("only %d thoughts before one came back" % n)
		said[t] = true
		if n < 3: g.bark(t); await g.wait(0.5)

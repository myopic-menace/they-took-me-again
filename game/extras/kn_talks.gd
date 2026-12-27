class_name KnTalks
extends RefCounted
## Explaining (knacks.gd): there's a microphone by the bandstand in Custard Park, and people stop for him. A talk is four parts. Before
## each, somebody in the crowd wants something, and he picks what to say. If it isn't what they wanted, some of them nod off.
## SPOILERS: docs/spoilers/knacks-SPOILERS.md

const MIC := Vector2(60.4, 22.4) # in the park, from its corner
## "asks" is [who, what they want, [[the button, what he says], ...]]. The first one's what they wanted, and they're shuffled.
const LIST := [
	{"id": "talk_mail", "at": 2, "n": 8, "name": "WHAT YOUR MAILBOX KNOWS", "pay": 6, "end": ["Lady With A Full Cup", "I'm going to write to my sister. She'll think somebody's died."], "asks": [
		["Lady With A Full Cup", "Is it long, dear? I'm carrying.", [["Four minutes. No maps", "Four minutes. I've taken the maps out. I'll miss the maps."], ["It's in nine parts", "It's in nine parts. Part one's about the other eight."],
			["Long compared to what?", "Long compared to what? If you're a mayfly, a minute's a career. Let's talk about mayflies."]]],
		["Man With One Tomato", "Is this about us?", [["It's about YOUR mailbox", "It's about your mailbox. You put the flag up when you've got something to say. When did it last ask how you are?"], ["It's about Nebraska", "Nebraska has a mailbox for every cow. I'll begin with the western half."],
			["It's mostly about me", "It's about me. I was three weeks early. I've been sorting my mail since."]]],
		["Woman With Daffodils", "Can you show us, dear?", [["Hold up an envelope", "This is an envelope. See the little window? They can see in. Now, where's your window?"], ["Describe an envelope", "Picture a rectangle. Now picture a rectangle that's a bit longer. Stay with me."],
			["Read the footnotes", "Footnote one. \"See footnote six.\" Footnote six. \"Ibid.\""]]],
		["Kid In A Cape", "So what do we DO?", [["Write somebody a letter", "Write to somebody you like. Then tomorrow there's one thing in there that isn't a bill."], ["Trust nobody", "Trust nobody. That includes me. Good night. It's broad daylight, but good night."],
			["That's in part two", "That's all in part two. Part two's longer. I'll need a table."]]]]},
	{"id": "talk_penny", "at": 5, "n": 12, "name": "WHERE THE PENNY GOES", "pay": 10, "end": ["Man With A Deck Chair", "I've found one! It was in my shoe! It's been in there since the boardwalk!"], "asks": [
		["Man With A Deck Chair", "SPEAK UP! You can't hear a thing over that surf!", [["Louder, and shorter", "NINE DOLLARS AND NINETY NINE CENTS! WHERE'S THE PENNY?"], ["Whisper. They'll lean in", "...ninety nine... ...penny... ...and that's how they did it."],
			["Start over, from the top", "Good afternoon. Good afternoon again. It's still me."]]],
		["Lady With A Cart", "I charge four dollars even. What's that make me?", [["The last honest price in Ohio", "Four dollars even. Ma'am, that's the last honest price in Ohio. Everybody, turn around and look at her."],
			["Part of the problem", "It makes you part of it. That's what the penny people would say. Word for word."], ["A rounding error", "In my chart you're a rounding error. It's a technical term. It's page nine."]]],
		["Woman On Skates", "Is there a part for me? I can't stop!", [["You're the penny", "You're the penny! Go around the back! There. Everybody saw her leave. Who saw where she went?"], ["Please stand still", "Could you stand still, please? I'll wait. ...I'll wait on this side as well."],
			["There's a handout", "There's a handout. It's got a diagram of somebody standing still."]]],
		["Kid In A Cape", "Where does it go?", [["I don't know. Yet", "I don't know. I've got nineteen notebooks, and I don't know. If you find one, look at the date, and call me."], ["Switzerland", "Switzerland. I can't prove it. I can't spell it, either."],
			["Ask me when you're older", "I'll tell you when you're thirty four. It doesn't help, but I'll tell you."]]]]},
	{"id": "talk_all", "at": 8, "n": 18, "name": "EVERYTHING, BRIEFLY", "pay": 14, "end": ["Kid In A Cape", "What are we looking at?"], "last": "Good question. Keep looking.", "asks": [
		["Retired Pilot", "Thirty one years up there, son. I never saw one.", [["What DID you see?", "What did you see, then? ...A barn. In the wrong place. Write that down, everybody. A barn."], ["You weren't looking", "Then you weren't looking. I've got slides of you not looking."],
			["That's what a pilot WOULD say", "That's what a pilot would say. It's in the manual. I haven't read the manual. That's in it, too."]]],
		["Beekeeper", "Keep it low. There's two hundred bees in this hat.", [["Do the next part in a hum", "Hmm. Hmm hmm. Hmmmmm, hm hm. ...And that was the federal budget."], ["Do the next part louder", "THE FEDERAL BUDGET! ...One of them's looking at me."],
			["Bring up wasps", "Let's talk about wasps. I'm told that's a word you don't use in front of them."]]],
		["Town Mime", "...", [["Let him finish", "...  ...  He makes a very good point."], ["Finish it for him", "He says he's stuck in a box. It so happens I've got an hour on boxes."], ["Take the next question", "Next question. ...He's still going. He's going around me."]]],
		["Grandpa On A Bench", "I've lost the thread, son. What's it all about?", [["Say it in one line", "Everybody here thinks they're the only one who looks up. ...Well? Look around."], ["Go back to 1947", "To answer that, we go back to 1947. Get comfortable. There's a sheep."],
			["Unroll the chart", "It's all on the chart. Could you four hold that end? And you six? And whoever's in the pond?"]]]]},
]
const CROWD := ["Lady With A Full Cup", "Man With One Tomato", "Woman With Daffodils", "Kid In A Cape", "Man With A Deck Chair", "Lady With A Cart", "Woman On Skates", "Retired Pilot", "Beekeeper", "Town Mime", "Grandpa On A Bench", "Woman In Flippers", "Substitute Teacher", "Teenager",
	"Retired Crossing Guard", "Piano Tuner", "Woman With A Petition", "Man With Two Cups", "Woman Who's New Here", "Real Estate Agent"]
const STAY := ["They're still awake. All of them!", "Nobody's gone. I've got their attention. What do I do with it?", "A man just said \"huh\". That's applause, around here."]
const GONE := ["That's a snore. I know a snore.", "The back row's gone. They looked so peaceful.", "I've lost some. They're not sick. They're resting."]


static func now() -> Dictionary: # the best one he can give that he hasn't done well, or else the last
	var best := {}
	for q: Dictionary in LIST:
		if not Knacks.can("explain", q.at): break
		best = q
		if not full(q): return q
	return best


static func full(q: Dictionary) -> bool: return Knacks.num("best_" + q.id) >= q.n
static func _mic(p: Place) -> Vector3: return Parks.at(p, "big", [MIC.x, MIC.y])


static func people(p: Place) -> void:
	if p.key != "pudding" or p.things.has("kn_mic") or not p.has_meta("parks") or not Parks.has_(p, "big"): return
	var at := _mic(p)
	p.put("micstand", at.x, at.z, 0, {}, Places.u("kn_mic", "A microphone", "", {"reach": 1.3}))


static func verb(id: String) -> String:
	return "" if id != "kn_mic" else "Give a talk" + Knacks.how("explain", 2)


static func use(s: Story, id: String) -> bool:
	if id != "kn_mic": return false
	var g := s.g
	if not Knacks.can("explain", 2):
		g.bark(Fresh.of(["It's on. I said \"testing\". A pigeon left. I need more practice on people.", "I'd need them to stay awake. I haven't got anybody to stay awake yet."]))
		return true
	if not s.cases_open(): return false
	if g.hour < 8.0 or g.hour > 17.5:
		g.bark("There's nobody here to explain it to. I'd want an afternoon crowd." if g.hour > 21.5 or g.hour < 8.0 else "The quartet's got it in the evenings. Afternoons are mine.")
		return true
	var q := now()
	if full(q) and G.seconds < float(Knacks.box().get("talk_next", 0.0)):
		var more: int = Knacks.AT.filter(func(n: int) -> bool: return not Knacks.can("explain", n)).size()
		g.bark("They've had that one. They're still thinking about it." + (" I'd need a bigger talk." if more > 0 else ""))
		return true
	g.lock()
	await g.say("Norb", "\"%s.\" By me." % q.name)
	var i := await g.ask(["Give the talk", "Not today"])
	g.hush()
	g.loose()
	if i == 0: await give(s, q)
	return true


## Where the crowd stands: in rows in front of him, wider toward the back, and nobody on top of anybody.
static func _spots(p: Place, n: int) -> Array:
	var l: Array = []
	var from := _mic(p)
	for r in 6:
		for i in 5 + r % 2:
			var at := from + Vector3((i - (4 + r % 2) / 2.0) * 1.35, 0, 2.9 + r * 1.25)
			if not p.hits(at, 0.25) and l.size() < n: l.append(at)
	return l


static func give(s: Story, q: Dictionary) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	await g.ui.fade(1.0, 0.4)
	Sides.aside(p, _mic(p) + Vector3(0, 0, 5), 15.0, [])
	var speakers: Array = []
	for a: Array in q.asks: if a[0] not in speakers: speakers.append(a[0])
	var who := speakers + CROWD.filter(func(k: String) -> bool: return k not in speakers)
	var crowd: Array = []
	var spots := _spots(p, mini(q.n, who.size()))
	for i in spots.size(): crowd.append(KnFolk.bring(p, who[i], spots[i], PI)) # the ones who've got something to say are at the front
	g.norb.position = _mic(p) + Vector3(0, 0, -0.45)
	g.norb.turn(0.0, true)
	g.stage.focus = g.norb.position + Vector3(0, 0.8, 2.0)
	await g.ui.fade(0.0, 0.4)
	var awake := crowd.duplicate()
	var each := ceili(crowd.size() / 4.0)
	for k in q.asks.size():
		var a: Array = q.asks[k]
		var later: Array = q.asks.slice(k + 1).map(func(o: Array) -> String: return KnFolk.NAME + o[0]) # they've still got something to say
		await g.say(a[0], a[1])
		var l: Array = a[2].duplicate()
		l.shuffle()
		s.right = l.find(a[2][0])
		var i := await g.ask(l.map(func(o: Array) -> String: return o[0]))
		s.right = -1
		g.norb.pose = "lecture"
		await g.say("Norb", l[i][1])
		g.norb.pose = "stand"
		if l[i] == a[2][0]:
			Sound.play("clue", -8.0)
			var glad: Array = awake.filter(func(_n: Person) -> bool: return randf() < 0.3)
			for n: Person in glad: n.pose = "cheer"
			g.get_tree().create_timer(1.6, false).timeout.connect(func() -> void:
				for n: Variant in glad: if is_instance_valid(n) and n.pose == "cheer": n.pose = "stand")
			g.bark(Fresh.of(STAY))
		else:
			Sound.play("sleep", -4.0)
			var off := awake.filter(func(n: Person) -> bool: return n.who not in later)
			off.shuffle()
			for n: Person in off.slice(0, each):
				n.pose = "asleep"
				awake.erase(n)
			g.bark(Fresh.of(GONE))
		await g.wait(0.9)
	var best := Knacks.num("best_" + q.id)
	var all := awake.size() == crowd.size()
	var got: int = q.n if all else awake.size()
	if all:
		Sound.play("win")
		if q.has("last"): for n: Person in crowd: n.act = "there"
		await g.say(q.end[0], q.end[1])
		if q.has("last"): await g.say("Norb", q.last)
	else:
		await g.say("Norb", "Thank you. Don't wake them. They've come a long way. (%d of %d still awake)" % [awake.size(), crowd.size()])
	g.hush()
	var pay := roundi(float(q.pay) * got / q.n) - roundi(float(q.pay) * best / q.n)
	if got > best:
		Knacks.box()["best_" + q.id] = got
		G.listeners += got - best
	await g.ui.fade(1.0, 0.4)
	KnFolk.away()
	Sides.back()
	g.norb.position = p.nearest_free(_mic(p) + Vector3(0, 0, 1.0))
	await g.ui.fade(0.0, 0.4)
	g.loose()
	Knacks.box()["talk_next"] = G.seconds + 300.0
	Traits.learn("explain", 10.0)
	if pay > 0: Purse.earn(g, pay, "In the hat, at the front. Somebody left a button, too." if all else "From the ones who stayed awake.")
	if all: Knacks.done(q.id)
	G.save()


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: talks, " + t)
	await g.go("pudding", "square")
	g.set_hour(14.0, true)
	Knacks.box().clear()
	G.skills["explain"] = 0.0
	await g.story.use("kn_mic")
	if not now().is_empty(): bad.call("he can talk at nothing")
	for q: Dictionary in LIST:
		G.skills["explain"] = Traits.need(q.at)
		if _spots(g.place, q.n).size() < q.n: bad.call("room for %d of %d" % [_spots(g.place, q.n).size(), q.n])
		var had := Purse.cash()
		await give(g.story, q)
		if not Knacks.did(q.id) or Purse.cash() != had + q.pay: bad.call("%s came to %d, and $%d" % [q.id, Knacks.num("best_" + q.id), Purse.cash() - had])
		await give(g.story, q)
		if Purse.cash() != had + q.pay: bad.call("paid twice")
		if g.busy != 0 or g.place.folk.keys().any(func(k: String) -> bool: return k.begins_with(KnFolk.NAME)): bad.call("it isn't over")
	print("TALKS: %d" % LIST.size())

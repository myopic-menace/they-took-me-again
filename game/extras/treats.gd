class_name Treats
extends RefCounted
## The rest of Mom's chart: what Good Boy Points are for, once he's got the hats and the lamps. A few things worth saving up
## for, no two of the same kind: some make every day a little better, some are half an hour with Mom, and the jar's there for
## good, so a point's never worth nothing. What he's had is in G.owned. The page itself is Chores.Page.

## [id, name, points, words, kind: "good" for good, "mom" for a scene, "jar" as often as he likes]
const LIST := [
	["tr_allow1", "An allowance", 8, "Everything on today's list pays $6, not $4. It's not an allowance. It's a retainer.", "good"],
	["tr_cards", "A game of cards", 8, "Go Fish, with Mom. I've got a system. It's a face. I don't make one.", "mom"],
	["tr_soles", "New soles for his sandals", 10, "He can run a third longer before he has to stop. They're cut from a tire.", "good"],
	["tr_lunch", "A packed lunch", 10, "It's in the coat, every day he goes out. When he's nearly out of fizz, it's like starting over. She cuts the crusts off. He's asked her not to tell people.", "good"],
	["tr_hem", "The coat, taken up an inch", 12, "It doesn't swish any more. Guards have to be closer to notice him. There's an inch of evidence left over.", "good"],
	["tr_tires", "Air in his bicycle tires", 12, "The bicycle's a good bit faster. It turns out it isn't supposed to be the same air since 1988.", "good"],
	["tr_cocoa", "Cocoa at the window", 14, "Two mugs. One street. She says it isn't a stakeout. We'll see.", "mom"],
	["tr_allow2", "A raise", 20, "Everything on today's list pays $8. I made a chart about it. She put a star on the chart.", "good"],
	["tr_curtain", "A curtain for the basement window", 22, "He sleeps. So whatever he does teaches him more, and his skills go up a third faster. The street lamp's taking it badly.", "good"],
	["tr_cake", "A cake with his name on", 25, "It isn't his birthday. That's what makes it suspicious.", "mom"],
	["tr_jar", "$5, out of the jar", 5, "Real money, for stars. It's the best exchange rate in the county.", "jar"]]
const JAR := 5
const ALL := ["tr_all", "The whole jar", 5, "Every five stars that he's got, for $5 each, in one go. She'll need a bigger jar.", "jar"]
const SAYS := {"tr_allow1": "\"Don't spend it all on one little man, hon.\"", "tr_allow2": "\"You drive a hard bargain, sweetheart.\"", "tr_soles": "\"Lift your foot. The other one.\"", "tr_all": "\"That was the good jar, sweetie.\"", "tr_tires": "\"I used the pump from the air mattress.\"", "tr_lunch": "\"There's a note in it, hon. Read it when you're out.\"", "tr_hem": "\"Stand up straight. ...That's straight?\"", "tr_curtain": "\"It was a tablecloth. Don't look for the gravy.\"", "tr_jar": "\"There you are, hon. It's a bit sticky.\""}
const SCENES := {
	"tr_cards": [["Mom", "Have you got any sevens, sweetheart?"], ["Norb", "..."], ["Norb", "How did you know?"], ["Mom", "You looked at your sevens, hon."], ["Norb", "I've got my hat DOWN now. ...Have you got any queens?"], ["Mom", "Go fish."],
		["Norb", "You've got three. I can see them in your glasses."], ["Mom", "Then that's cheating, Norbert."], ["Norb", "That's INTELLIGENCE."], ["Mom", "And have you got any fours?"], ["Norb", "..."], ["Norb", "I'd like a lawyer."]],
	"tr_cocoa": [["Mom", "There. Two marshmallows. I counted."], ["Norb", "You've got three."], ["Mom", "I made it, hon."], ["Norb", "What are we watching?"], ["Mom", "The street."], ["Norb", "What's it doing?"], ["Mom", "Nothing. That's the nice part."],
		["Norb", "That car's gone by twice. Either it's a tail, or he's lost."], ["Mom", "Which do you think?"], ["Norb", "..."], ["Norb", "Can he be lost? Just while there's cocoa?"], ["Mom", "Of course he can, sweetheart."]],
	"tr_cake": [["Mom", "It's lemon. It's got your name on."], ["Norb", "It says \"NORBE\"."], ["Mom", "I ran out of cake, hon."], ["Norb", "What's it for? It isn't my birthday. I've checked."], ["Mom", "It isn't for anything."], ["Norb", "Nobody bakes for NOTHING, Mother. What do you want?"],
		["Mom", "A corner piece."], ["Norb", "..."], ["Norb", "Have the \"N\". It's got the most icing."]]}
const FACTS := ["Go Fish has got fifty two cards and one rule. It's the only game where you have to tell them what you're after.", "Marshmallows used to be a plant. It grew in a marsh. Nobody was hiding anything, for once.",
	"The first piggy banks weren't pigs. \"Pygg\" was a kind of clay. Then somebody got the wrong idea, and it was a BETTER idea."]


static func has(id: String) -> bool: return id in G.owned
static func find(id: String) -> Array:
	for q: Array in LIST + [ALL]: if q[0] == id: return q
	return []


## What's on the chart now. Nothing that wouldn't do anything for him yet.
static func offers() -> Array:
	return LIST.filter(func(q: Array) -> bool:
		match q[0]:
			"tr_allow1": return Today.ready()
			"tr_allow2": return Today.ready() and has("tr_allow1")
			"tr_tires": return Bike.built()
		return true) + ([ALL] if G.points >= JAR * 3 else [])


static func cost(r: Array) -> int: return G.points / JAR * JAR if r[0] == "tr_all" else int(r[2]) if not find(r[0]).is_empty() else NewTown.price(r[0])


## What each thing on today's list pays.
static func daily() -> int: return Today.PAY + 2 * (int(has("tr_allow1")) + int(has("tr_allow2")))
## How much longer he can run, and how much faster it rolls.
static func soles() -> float: return 1.33 if has("tr_soles") else 1.0
static func tires() -> float: return 1.15 if has("tr_tires") else 1.0
static func hem() -> float: return 0.85 if has("tr_hem") else 1.0
static func curtain() -> float: return 1.33 if has("tr_curtain") else 1.0


const LUNCH := 600.0 # seconds of walking about, from one lunch to the next
const NOTES := ["The note says, \"Wear the hat. It's windy. Mom.\" I'm WEARING the hat.", "The note says, \"There's a cookie at the bottom.\" There was. That's a good source.", "The note says, \"Did you call your aunt?\" I ate the note.", "The note says, \"You don't have to finish it.\" I finished it.",
	"There's no note. ...There's a drawing of a sandwich. It says, \"In case.\"", "The note says, \"Share it with somebody.\" I showed it to a bird.", "The note says, \"Home by supper.\" That's a threat, with crusts off."]
static var _t := 0.0

## He eats it when he needs it, wherever he is, and without being told.
static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 1.0: return
	_t = 0.0
	if not has("tr_lunch") or G.fizz > 0.2 or G.hero != "Norb" or G.special != "" or g.busy > 0 or g.tied() or not g.guards.is_empty() or G.place == "basement": return
	var b := Extras.box("treats")
	var next := float(b.get("lunch", 0.0))
	if G.seconds < next and next < G.seconds + LUNCH + 1.0: return
	b["lunch"] = G.seconds + LUNCH
	b["n"] = int(b.get("n", 0)) + 1
	G.fizz = 1.0
	G.nerve = 1.0
	Sound.play("item")
	g.ui.toast("A packed lunch", "Full of fizz again. There'll be another one later.", Purse.GREEN)
	g.bark(NOTES[(int(b.n) - 1) % NOTES.size()])


## He can pay for it, and he's picked it. What Mom says, or "" if there's a scene to come, and the page shuts for it.
static func take(id: String) -> String:
	var q := find(id)
	if q[4] == "mom" and not Game.me.place.folk.has("Mom"): return "Mom's out. It wouldn't be the same with an empty chair."
	var n := cost(q)
	G.points -= n
	Sound.play("win")
	if q[4] == "jar": Purse.earn(Game.me, n)
	else: G.owned.append(id)
	return SAYS.get(id, "")


## Half an hour with Mom.
static func scene(s: Story, id: String) -> void:
	if not SCENES.has(id): return
	await Workshop.say(s, SCENES[id])
	G.nerve = 1.0
	G.fizz = 1.0
	G.save()


static func robot(g: Game) -> void:
	var s := g.story
	var need := func(ok: bool, what: String) -> void: if not ok: push_error("ROBOT FAILED: the chart, " + what)
	await g.go("pudding", "kitchen" if g.get_place("pudding").spots.has("kitchen") else "porch")
	g.ui.fade(0.0, 0.0)
	Extras.box("purse").clear()
	for q: Array in LIST: G.owned.erase(q[0])
	var breath := Wind.lasts()
	need.call(daily() == Today.PAY and not offers().any(func(q: Array) -> bool: return q[0] == "tr_allow2"), "a raise before there's anything to raise")
	if not g.place.folk.has("Mom"): g.place.person("Mom", 18.6, 29.5, 200, "stand")
	for q: Array in LIST:
		var page := Chores.Page.new({"shop": true})
		g.ui.over.add_child(page)
		page.shop = true
		var i := page.rows().find(q)
		if i < 0:
			need.call(q[0] == "tr_tires" and not Bike.built(), "%s isn't on it" % q[0])
			page.queue_free()
			continue
		page.at_ = i
		G.points = int(q[2]) - 1
		page.choose()
		need.call(not has(q[0]) and G.points == int(q[2]) - 1 and Purse.cash() == 0, "%s for less than it costs" % q[0])
		G.points = int(q[2])
		page.choose()
		need.call(G.points == 0 and (has(q[0]) or q[4] == "jar") and (page.after == q[0]) == (q[4] == "mom"), "%s didn't work" % q[0])
		var then: String = page.after
		page.queue_free()
		await g.get_tree().process_frame
		await scene(s, then)
	var had := Purse.cash()
	G.points = 43
	take("tr_all")
	need.call(G.points == 3 and Purse.cash() == had + 40 and ALL not in offers(), "the whole jar")
	Extras.box("purse").clear()
	Purse.earn(g, JAR)
	need.call(daily() == 8 and Purse.cash() == JAR and Wind.lasts() > breath * 1.25, "it doesn't do what it says")
	# what he couldn't afford is what he's saving for
	Extras.box("purse").clear()
	Purse.earn(g, 10)
	need.call(Purse.saving().is_empty() and not Purse.spend(30, "The Gong") and Purse.saving() == ["The Gong", 30], "nothing to save up for")
	need.call(Purse.so_far() == "$10 of $30 for The Gong", "how far he's got: " + Purse.so_far())
	Purse.earn(g, 25, "")
	need.call(Purse.so_far() == "he's got $35" and Purse.spend(30, "The Gong") and Purse.saving().is_empty() and Purse.cash() == 5, "he's got it, and he's still saving")
	G.place = "pudding"
	Extras.box("treats").clear()
	for i in 2: # one, and then not another one straight away
		G.fizz = 0.1
		_t = 1.0
		tick(g, 0.1)
		need.call((G.fizz == 1.0) == (i == 0), "lunch, number %d" % i)
	print("TREATS all ", LIST.size())

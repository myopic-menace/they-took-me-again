class_name Grapevine
extends RefCounted
## What happens in the street gets around. Whoever he helped (or didn't) brings it up the next time they talk, whoever saw it says so,
## and somebody he's helped three times has something for him. The goose keeps count as well.
## And three more things that can turn up, that go on from one time to the next: a tourist, a balloon and a parade. See trouble.gd.
##
## Extras.box("grapevine"): "did" {who: [[kind, what, helped, when, said]]}, "goose" times he's caught it, "friend", "gave" [who],
## "tourist" [visits, right, the last place, was it right], "parade" times he's marched, "balloon" times he's caught it

const LOOKS := {"The Tourist": {"skin": "e8b8a0", "hair": "b8925e", "hair_style": "short", "top": "e8703a", "legs": "c8b890", "shoes": "8a6a4a", "belly": 0.3},
	"The Parade": {"skin": "c08a68", "hair": "3a2a20", "hair_style": "short", "top": "c8382e", "coat": "c8382e", "legs": "f0ece0", "belly": 0.35, "tall": 1.04}}
const NAMES := {"The Tourist": "ffb880", "The Parade": "ff9a8a"}
const MEDALS := {"gv_postcard": ["Local Guide", "He got there. In the end. He went by way of Indiana.", "See the tourist off."], "gv_parade": ["Grand Marshal", "It started as one man. Now it's a problem.", "March in the parade five times."]}
const FACTS := ["The first parade had one float. It was a man who'd been told to move.", "Balloons go up because they're lighter than air. So's a rumor. That's why you never catch either.", "A goose never forgets a face. It's got a list.",
	["pudding", "If somebody asks you the way, point. Always point. It doesn't matter where. They only want to see an arm."]]

## What they say about it later. %s is the thing.
const SAID := {
	"goose": [["You got it back for me. From a goose. I've been telling everybody.", "It's got a bite out of it now, %s. I wouldn't change it.", "I still can't get over it. You went after that goose like it owed you money."], ["That goose has still got %s. I saw it. It's taken to it.", "You had a good view of that goose, didn't you. Going the other way."]],
	"roll": [["You stood in front of it. On purpose. People mostly stand behind me.", "I look at %s now, and I think of your stomach.", "I tell it as a story. You were taller, in the story."], ["It's still rolling, for all I know, %s. It had such a good start.", "You stepped out of the way. I'd have done the same. I'd have LIED about it, though."]],
	"paper": [["I counted them twice. You only bent the ones that needed it.", "I've put a brick on them now. I've put your name on the brick.", "You ran about after %s like a kitten, dear. It was lovely."], ["I found one in a tree. I've left it. It looks happy.", "They're still turning up, %s. There was one in my soup."]],
}
const SEEN := ["I saw you, with %s. The whole STREET saw you with %s.", "That was you, wasn't it. With %s. I said to myself, there goes somebody.", "Word gets around, you know. It's got as far as me. %s, eh?"]
## The third time somebody's glad of him.
const GIFTS := {
	"Wanda": ["That's three times, sugar. Here. It's out of the tip jar. Don't look at me like that, it's MY tip jar.", 14], "Sheriff Buckley": ["Three times, son. There's a fund. It's for informants. You've never once told me anything useful, but you've run.", 15],
	"Mrs. Hendershot": ["I keep a page for people who are a nuisance, Norbert. I've had to start you a second one. This is from the first.", 12], "Kiran": ["Dude. Three times. I ran it past the register, and the register's cool with it.", 14],
	"Ms. Quill": ["You've had fines since 1998, Mr. Plunkett. I've added it all up, and I find that I owe you.", 13], "Dot": ["There's a jar. It says FIRST AID. It's never been for first aid.", 13],
	"Mom": ["Three times this month, sweetheart. I was saving it for your birthday. It's still for your birthday. It's only early.", 11], "Gus": ["Here.", 16],
	"Otis": ["I bet a man you'd do it a third time. I won. You're in for half.", 12], "Gladys": ["The department voted, son. It was unanimous. It's just me. It was still close.", 14],
	"Desmond": ["It's from the lost and found. Nobody's found it in nine years. So now you have.", 12], "Ranger Pip": ["There's a form for this! I've never got to USE this form!", 13],
	"The Mattress King": ["KNEEL. No, not on that one, that one's a display model. Arise. Here's some money.", 18], "Ranger Peg": ["I had a budget line for geese. You are my budget line for geese.", 13],
	"Chuck": ["I'd carve you, but you'd only melt. Take this.", 12], "Nan": ["That's the prize money, dear. I only do it for the ribbon.", 15],
	"Odell": ["Welcome to... you know what, you know where you are. That's off the top of register two.", 13], "Noreen": ["All in quarters. You know why. It's a laundromat.", 12],
	"Marlene": ["It's a dollar and twelve cents. And then it's ten more, from me. Don't tell the bank. I AM the bank.", 11], "Monty": ["Sir! A fee! It's scale! It's the very bottom of the scale!", 12],
}

## Where he wants to be: [what he calls it, the spot, what he says when he's been, what he says when he hasn't]
const WAY := [
	["the diner", [15.4, 61.6], "It had a TENDER in it. It was the shape of a dinosaur.", "I didn't find the diner. I found a bench. I ate the map."],
	["the library", [70.4, 33.0], "It was very quiet. I bought a sandwich. No, I didn't. That was a book.", "I never found the library. I found a man with a leaf blower. He was VERY loud."],
	["the Sheriff's", [80.4, 33.6], "I wanted a photo of the cells. I've seen the cells. I've seen them from the inside.", "I never found the Sheriff. He found me."],
	["the town square", [96.5, 33.5], "It isn't square. I've written to somebody.", "I never found the square. I went around a triangle for an hour."],
	["the bus stop", [60.4, 65.7], "I found the stop! I didn't get on. I'm having such a nice time.", "I missed it. It was going to the airport. My FAMILY'S at the airport."],
	["Circuit Barn", [110.0, 31.5], "I bought an adapter. It's for a plug they don't have. ANYWHERE.", "I found a barn. There was a cow in it. She didn't stock batteries."],
]
const HELLOS := ["Excuse me! Hello! I'm a TOURIST! Which way's %s?", "It's you! It's the man with the HAT! Which way's %s?", "I've been here two days! It was meant to be an afternoon! Which way's %s?",
	"I sent my wife a postcard! She sent one BACK! Which way's %s?", "I've got a library card now! I live at the INN! Which way's %s?", "One more! One more, and then I really must go home! Which way's %s?"]
const VISITS := 6
const MARCH := 11.0


static func box() -> Dictionary: return Extras.box("grapevine")
static func num(k: String) -> int: return int(box().get(k, 0))
static func trip() -> Array: return box().get_or_add("tourist", [0, 0, "", true])


static func medal(id: String) -> bool: return num("parade") >= 5 if id == "gv_parade" else int(trip()[0]) >= VISITS


# ================================================================ who did what

## Told by Trouble when something's over.
static func note(ev: Dictionary, ok: bool) -> void:
	if ev.kind == "goose" and ok: box()["goose"] = num("goose") + 1
	if ev.kind not in SAID or typeof(ev.get("q")) != TYPE_ARRAY or ev.has("friend"): return
	var l: Array = box().get_or_add("did", {}).get_or_add(ev.q[0], [])
	l.append([ev.kind, ev.q[1], ok, G.seconds, false])
	if l.size() > 8: l.pop_front()
	box()["talk"] = [ev.q[0], ev.q[1], ok, G.seconds]


static func helped(who: String, kind := "") -> int:
	return box().get("did", {}).get(who, []).filter(func(q: Array) -> bool: return q[2] and (kind == "" or q[0] == kind)).size()


## What somebody shouts, when it's happened to them before, and who came.
static func shout(who: String, kind: String, words: String) -> String:
	if helped(who, kind) == 0: return words
	return ["NORBERT! It's happened AGAIN!", "You! You're good at this! It's happened AGAIN!", "Not AGAIN! Where's the one in the robe?", "Oh, thank goodness. It's you. It's THAT again!", "Hey! HAT! We've got another one!"][(helped(who) + words.length()) % 5]


static func hello(s: Story, who: String) -> bool:
	if G.special != "" or G.hero != "Norb" or s.now.get("no_cases", false) or not s.cases_open(): return false
	var g := s.g
	var mine: Array = box().get("did", {}).get(who, [])
	if helped(who) >= 3 and GIFTS.has(who) and who not in box().get("gave", []):
		box().get_or_add("gave", []).append(who)
		await g.talk([[who, GIFTS[who][0]], ["Norb", Fresh.of(["I didn't do it for the money. I'll take the money.", "I'd have done it for nothing. I nearly did.", "I'm putting this toward something. I don't know what. It's got LIGHTS on it."])]])
		G.points += 1
		Purse.earn(g, GIFTS[who][1], "From %s. For the third time." % who)
		G.save()
		return true
	for q: Array in mine:
		if q[4] or G.seconds - float(q[3]) < 100.0: continue
		q[4] = true
		var l: Array = SAID[q[0]][0 if q[2] else 1]
		var w: String = l[(who.length() + mine.size()) % l.size()]
		await g.talk([[who, w % q[1] if "%s" in w else w]])
		return true
	var t: Array = box().get("talk", [])
	if t.size() == 4 and t[2] and t[0] != who and who in Astir.FOLK and G.seconds - float(t[3]) > 60.0:
		box().erase("talk") # it's only news once
		var w: String = SEEN[who.length() % SEEN.size()].replace("%s", str(t[1]))
		await g.talk([[who, w[0].to_upper() + w.substr(1)]])
		return true
	return false


# ================================================================ three more things

static func start(g: Game, ev: Dictionary) -> bool:
	var p := g.place
	var me := g.norb.position
	match ev.kind:
		"tourist":
			var v := trip()
			if int(v[0]) >= VISITS: return false
			var l := WAY.filter(func(q: Array) -> bool: return absf(q[1][0] - me.x) > 14.0 and q[0] != v[2])
			if l.is_empty(): return false
			ev.to = l.pick_random()
			ev.limit = 110.0
			var at := g.life._near(8.0)
			ev.p = p.person("The Tourist", at.x, at.z)
			ev.p.speed = 0.0
			ev.nodes.append(Trouble._mark(ev.p, 2.35))
			Sound.play("camera")
			Trouble.announce("A tourist", "He's lost. He's been lost since %s. Go and see what he wants." % ["lunch", "yesterday", "Tuesday", "the weekend", "the spring", "for ever"][int(v[0])])
			g.bark("He's got a camera. He's got TWO cameras. He's either a tourist or he's very bad at this.")
		"parade":
			var line: Array = Trouble.LINES[p.key][0]
			for q: Array in Trouble.LINES[p.key]: if absf(q[0] - me.z) < absf(line[0] - me.z): line = q
			ev.end = float(line[1]) - 3.0
			ev.way = 1.0 if me.x < line[1] / 2.0 else -1.0
			ev.limit = 90.0
			ev.with = 0.0
			ev.walkers = []
			var n := num("parade")
			for i in 1 + mini(n, 6): # as long as he's made it
				var who := Person.make("The Parade", LOOKS["The Parade"] if i == 0 else {"skin": ["e0b090", "8a5a3c", "c08a68"][i % 3], "hair": ["3a2a20", "d8d4d0", "a86a3a"][i % 3], "hair_style": ["bun", "short", "long"][i % 3], "top": ["3a7ab8", "e8b83a", "5aa06a", "b86ab0", "e8703a", "4a4a5a"][i % 6], "legs": "4a4a52", "tall": 0.92 + (i * 7 % 5) * 0.04})
				p.add_child(who)
				who.position = Vector3(clampf(me.x - ev.way * (10.0 + i * 1.3), 3.0, ev.end), 0, line[0])
				ev.walkers.append(who)
				ev.nodes.append(who)
			Trouble._mark(ev.walkers[-1], 2.35)
			Sound.play("thump")
			Trouble.announce("A parade" if n == 0 else "The parade's back", "It's one man. Get behind him, and stay in step." if n == 0 else "It's %d people now. That's your fault. Get in behind." % (1 + mini(n, 6)))
			g.bark("It's a parade. It's one man. That's the saddest parade I've ever seen. I'm going in." if n == 0 else "It's them. They've got longer.")
		"balloon":
			var n := Node3D.new()
			var m := Kit.Mesher.new()
			m.ball(Vector3(0, 0.0, 0), Vector3(0.27, 0.33, 0.27), Color(["ff5a5a", "5ab8ff", "ffd84a", "a86aff"][num("balloon") % 4]), 0, 0.5).cyl(Vector3(0, -0.36, 0), 0.05, 0.01, 0.06, Color("e8e4da"))
			m.box(Vector3(0, -0.85, 0), Vector3(0.015, 1.0, 0.015), Color("f4f0e6"))
			n.add_child(Kit.show(m.done()))
			p.add_child(n)
			n.position = g.life._near(6.0) + Vector3(0, 2.7, 0)
			ev.n = n
			ev.limit = 75.0
			ev.wind = randf() * TAU
			ev.nodes.append(n)
			Trouble._mark(n, 0.75)
			Sound.play("pop", -8.0)
			Trouble.announce("Somebody's lost a balloon" if num("balloon") == 0 else "The balloon's got out", "It's drifting, and every so often it dips. Be under it when it does.")
			g.bark(["There's a balloon. There's a small, sad VOICE, and there's a balloon.", "It's the same kid. It's the SAME BALLOON.", "He let go of it ON PURPOSE. I saw his face.", "He's not even pretending now. He waved."][mini(num("balloon"), 3)])
	return true


static func go(g: Game, ev: Dictionary, dt: float) -> void:
	var me := g.norb.position
	match ev.kind:
		"tourist":
			var w: Person = ev.p
			if not is_instance_valid(w): return Trouble._over()
			w.face_to(me)
			if ev.say <= 0.0 and w.position.distance_to(me) < 9.0 and g.norb.talking <= 0.0:
				ev.say = 11.0
				g.bark(Fresh.of(["Excuse me! Yoo-hoo!", "Is this Main Street? Is ANYTHING Main Street?", "I've got a map! It's of BELGIUM!"]), w)
			if ev.t > ev.limit: _gone(g, "There was a tourist. He asked me the way. I told him it depends what he's done.", "He's asked a mailbox. It's more help than I'd have been.")
		"parade":
			var lead: Person = ev.walkers[0]
			var pace := 1.45
			lead.position.x += ev.way * pace * dt
			for i in ev.walkers.size():
				var w: Person = ev.walkers[i]
				w.speed = pace
				if i > 0: w.position.x = move_toward(w.position.x, lead.position.x - ev.way * 1.25 * i, pace * 1.2 * dt)
				w.turn(PI / 2 * ev.way)
			if fmod(ev.t, 1.1) < dt: Sound.play("thump", -8.0, 1.0 if fmod(ev.t, 2.2) < 1.1 else 1.3)
			var tail: Vector3 = ev.walkers[-1].position
			var behind: float = (tail.x - me.x) * ev.way
			var on := behind > 0.2 and behind < 4.2 and absf(me.z - tail.z) < 1.8
			if on: ev.with += dt
			if ev.say <= 0.0 and on:
				ev.say = 4.6
				g.bark(Fresh.of(["Left. Left. The OTHER left.", "I don't know what it's for. I've signed for it. I signed twice.", "Wave. You've got to wave. Nobody's there. Wave anyway.", "I can hear a tuba. There isn't a tuba. I'm the tuba."]))
			if ev.with > MARCH:
				box()["parade"] = num("parade") + 1
				var n := num("parade")
				g.bark(["He shook my hand. He said, \"Same time next week.\" I said, \"What's it in AID of?\" He cried.", "Somebody's joined on behind me. I'm the middle. I've never been the middle.", "There's a man with a cake. He doesn't know why, either.", "We passed the Sheriff's. He took his hat off. For US.", "I've been made Grand Marshal. There's a sash. I'm not allowed to keep the sash."][mini(n - 1, 4)])
				return Trouble.won(g, "", "He marched", "There'll be %d of them, next time." % (1 + mini(n, 6)))
			if lead.position.x < 3.0 or lead.position.x > ev.end or ev.t > ev.limit:
				Trouble.missed(g, "There was a parade. It was over before I'd found my flag." if num("parade") == 0 else "The parade came by again. It's getting so you can't cross the road.", "It's gone around the corner. I can still hear it. It's one man, humming." if ev.with <= 0.0 else "They've gone on ahead. I had a stitch.")
		"balloon":
			var n: Node3D = ev.n
			ev.wind += dt * sin(ev.t * 0.6) * 0.7
			var to := Vector3(cos(ev.wind), 0, sin(ev.wind)) * Settings.by(1.2, 1.6) * dt
			if ((n.position - me) * Vector3(1, 0, 1)).length() > 11.0: to = ((me - n.position) * Vector3(1, 0, 1)).normalized() * 1.6 * dt # the wind's on his side, a bit
			n.position += to
			var dip := pow(maxf(0.0, sin(ev.t * TAU / 5.5)), 3.0)
			n.position.y = 2.75 - dip * 1.25
			n.rotation.z = sin(ev.t * 2.0) * 0.12
			if ((n.position - me) * Vector3(1, 0, 1)).length() < 0.95 and n.position.y < 1.95:
				box()["balloon"] = num("balloon") + 1
				Sound.play("squeak", -4.0, 1.4)
				g.bark(["Got it. By the string. It's still trying to leave.", "Here. HOLD it. With your hand.", "I've tied it to him. I've tied it to his shoe.", "He says I'm the best one at it. He's tried it on everybody."][mini(num("balloon") - 1, 3)])
				return Trouble.won(g, "", "Caught the balloon", "It's been given back to a kid who said, \"Again.\"")
			if ev.t > ev.limit: Trouble.missed(g, "A balloon went over. It looked in at my window. I drew the curtain.", "It's gone up. It's with the others now.")


static func _gone(g: Game, words: String, bark: String) -> void:
	if g.place.folk.has("The Tourist"): g.place.drop("The Tourist")
	Trouble.missed(g, words, bark)


static func use(s: Story, id: String) -> bool:
	if id != "@The Tourist": return false
	var g := s.g
	var ev: Dictionary = Trouble.ev
	if ev.get("kind", "") != "tourist":
		await g.talk([["The Tourist", "I'm just taking a rest! I'm on VACATION!"]])
		return true
	ev.limit = 9999.0 # he'll wait for the end of the sentence
	var v := trip()
	var to: Array = ev.to
	var n := int(v[0])
	var last: Array = WAY.filter(func(q: Array) -> bool: return q[0] == v[2])
	if not last.is_empty(): await g.talk([["The Tourist", last[0][2 if v[3] else 3]]])
	await g.talk([["The Tourist", HELLOS[mini(n, HELLOS.size() - 1)] % to[0]]])
	var east: bool = to[1][0] > g.norb.position.x
	s.right = (0 if east else 1) if g.robot else -1
	var i := await g.ask(["East. That way, where the numbers go up.", "West. Back toward the farm.", "Trust nobody. Not even the signs."])
	s.right = -1
	g.hush()
	var ok := i < 2 and (i == 0) == east
	await g.talk([["The Tourist", ["That way! Thank you! You've got a very honest BEARD!", "Marvelous! I'll tell them who SENT me!", "Off I go! If I'm not back in an hour, I'm HAPPY!", "Left at the donut! I'll REMEMBER that!", "You're a landmark, sir! I'm marking you on the MAP!"][n % 5]] if i < 2 else ["The Tourist", "Not the signs? ...That explains so much."]])
	v[0] = n + 1
	v[1] = int(v[1]) + (1 if ok else 0)
	v[2] = to[0]
	v[3] = ok
	var w: Person = ev.p
	if g.place.folk.has("The Tourist"): g.place.drop("The Tourist")
	if v[0] >= VISITS:
		await g.talk([["Norb", "He's left something. It's a postcard. It's of here."], ["Norb", "\"DEAR ALL. HAVE MET THE MOST WONDERFUL MAN. HE KNOWS WHERE EVERYTHING IS.\"" if int(v[1]) >= 4 else "\"DEAR ALL. HAVE MET THE MOST WONDERFUL MAN. HE HAS NO IDEA WHERE ANYTHING IS.\""], ["Norb", "...He's put a STAMP on it. He never sent it. I'm keeping it."]])
		Purse.earn(g, 20, "It was under the stamp.")
	if ok: Trouble.won(g, "", "He's on his way", "It's the right way, too. He took a photo of your arm.")
	else:
		Trouble.box()["n"] = Trouble.num("n") + (1 if i == 2 else 0)
		Trouble.missed(g, "I saw the tourist go by. Then I saw him go by the other way.", "...It's the other way. It's the OTHER way. He's gone." if i < 2 else "I've done him a favor. It'll take him years to see it.")
	if is_instance_valid(w) and not w.is_queued_for_deletion(): w.queue_free()
	G.save()
	return true


static func wants(id: String) -> bool: return id == "@The Tourist" and Trouble.ev.get("kind", "") == "tourist"


static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED grapevine: " + w)
	Pace.sub("on")["trouble"] = 1
	Pace.sub("on")["astir"] = 1
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	for q: Array in Trouble.GOOSE + Trouble.ROLL + Trouble.PAPER: if not GIFTS.has(q[0]): bad.call("nothing from %s" % q[0])
	for n in VISITS + 1:
		g.norb.position = Vector3(40, 0, 37.2)
		Trouble.start(g, "tourist")
		if n == VISITS:
			if not Trouble.ev.is_empty(): bad.call("he never goes home")
			break
		if not g.place.folk.has("The Tourist"): bad.call("no tourist")
		await use(g.story, "@The Tourist")
		if not Trouble.ev.is_empty() or g.place.folk.has("The Tourist"): bad.call("he's still here")
	if int(trip()[1]) != VISITS: bad.call("the right way isn't: %s" % [trip()])
	for n in 7:
		g.norb.position = Vector3(40, 0, 37.2)
		Trouble.start(g, "parade")
		var was := num("parade")
		for i in 3000:
			if Trouble.ev.is_empty(): break
			g.norb.position = Trouble.ev.walkers[-1].position - Vector3(Trouble.ev.way * 1.5, 0, 0)
			Trouble._go(g, 0.05)
		if num("parade") != was + 1: bad.call("nobody can march")
		Trouble.start(g, "balloon")
		was = num("balloon")
		for i in 3000:
			if Trouble.ev.is_empty(): break
			g.norb.position = Trouble.ev.n.position * Vector3(1, 0, 1)
			Trouble._go(g, 0.05)
		if num("balloon") != was + 1: bad.call("nobody can catch it")
	# three times for Wanda, and she says so, and then she's got something for him
	for i in 3: note({"kind": "roll", "q": ["Wanda", "a wheel of cheese"]}, true)
	note({"kind": "paper", "q": ["Dot", "receipts"]}, false)
	G.seconds += 400.0
	var had := Purse.cash()
	if not await hello(g.story, "Wanda") or Purse.cash() <= had: bad.call("nothing from Wanda")
	for i in 3: if not await hello(g.story, "Wanda"): bad.call("she's forgotten")
	if await hello(g.story, "Wanda"): bad.call("she says it for ever")
	if not await hello(g.story, "Dot"): bad.call("Dot's let it go")
	box()["goose"] = 5
	Trouble.start(g, "goose")
	for i in 3000:
		if Trouble.ev.is_empty(): break
		Trouble._go(g, 0.05)
	if not box().has("friend"): bad.call("the goose doesn't care")

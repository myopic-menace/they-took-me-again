class_name Quest
extends RefCounted
## SPOILERS. Roll For Suspicion: game night. Somebody's taken his lucky twenty, and nobody can lie while they're in character.
## It runs from the case "Roll For Suspicion" (cases.gd), in the middle of whatever else he was doing, and then puts him back there.
## The quest is made of whatever was on the table. Everybody in it who isn't one of the players is him, doing a voice.
## Steps work as in story.gd.

const ROUND := {"Sheriff Buckley": [4.05, 4.4, 90], "Mrs. Hendershot": [5.3, 3.45, 0], "Brad": [6.75, 4.3, 270], "Kiran": [6.55, 5.5, 235]}
const PARTY := ["Skullcrusher", "Brad, level one", "Not The Sheriff"]
const PLATES := {"rs_plate0": Vector3(66.6, 0, 23.0), "rs_plate1": Vector3(70.0, 0, 28.6), "rs_plate2": Vector3(73.4, 0, 23.0)}

var s: Story
var g: Game:
	get: return s.g
var trail: Array[Vector3] = []
var stood := {} # who's on which plate


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


## Lines, noises ([null, "bonk"]) and things that happen ([func]).
func talk(lines: Array) -> void:
	g.lock()
	_still()
	for l: Array in lines:
		if l[0] is Callable: await l[0].call()
		elif l[0] == null: Sound.play(l[1])
		else: await say(l[0], l[1])
	g.hush()
	g.loose()


func _put(who: String, x: float, z: float, turn: float, pose := "stand") -> Person:
	return g.place.person(who, x, z, turn, pose)


# ================================================================ round the table

func _table() -> void:
	if G.place != "basement": return
	var p := g.place
	for n: String in p.folk.keys(): p.drop(n)
	if not p.things.has("rs_table"):
		p.put("rs_table", 5.4, 4.7, 0, {}, Places.u("rs_table", "The game", "", {"reach": 1.9}))
		for q: Array in [[4.05, 4.4, 90], [5.3, 3.45, 0], [6.75, 4.3, 270], [6.55, 5.5, 235]]: p.put("chair", q[0], q[1], q[2], {}, {"free": true})
		p._mark_paths()
	for who: String in ROUND:
		_put(who, ROUND[who][0], ROUND[who][1], ROUND[who][2], "sit")
	if s.now.id == "rs_table" and ROUND.keys().all(func(q: String) -> bool: return G.did("rs_met_" + q)): _all_met() # he's come back to it


func _met(who: String, lines: Array) -> void:
	await talk(lines)
	if G.did("rs_met_" + who): return
	G.flags["rs_met_" + who] = true
	Sound.play("item", -5.0)
	for q: String in ROUND:
		if not G.did("rs_met_" + q): return
	_all_met()
	g.ui.goal(s.now.goal, s.now.sub)
	await talk([["Norb", "Everybody got a character? Everybody happy? DON'T answer that."]])


func _all_met() -> void:
	s.now["goal"] = "Start the game"
	s.now["sub"] = "Nobody can lie while they're in character. It's in the rules."


# ================================================================ everybody else in the quest

func folk() -> void:
	if G.place != "quest": return
	var p := g.place
	for n: String in p.folk.keys(): p.drop(n)
	trail.clear()
	var id: String = s.now.id
	if id == "rs_village":
		_put("The Barmaid (Norb)", 14.4, 10.6, 20)
		if not G.did("rs_dead1"): _put("The Old Man (Norb)", 15.6, 14.4, 270, "sit")
		_put("The Guard (Norb)", 24.4, 26.6, 270)
	if id == "rs_river": _put("The Troll (Norb)", 33.0, 21.5, 270, "arms")
	if id == "rs_dragon": p.unlock("rs_d3")
	if id in ["rs_mirror", "rs_dragon"]: p.unlock("rs_d2")
	_gather()


## Everybody close behind him.
func _gather() -> void:
	var at := g.norb.position if g.norb else Vector3.ZERO
	for i in 3:
		var q := g.place.nearest_free(at + Vector3(-1.2 - i * 0.6, 0, -1.0 + i))
		var a := _put(PARTY[i], q.x, q.z, 90)
		a.position = q
	_chair(g.place.nearest_free(at + Vector3(-1.0, 0, 1.6)))


func _chair(at: Vector3) -> void:
	var p := g.place
	if not p.things.has("rs_chair"): p.put("rs_chair", at.x, at.z, 90, {}, Places.u("rs_chair", "Kiran", "", {"free": true, "reach": 1.4}))
	p.things["rs_chair"]["at"] = at
	p.things["rs_chair"]["node"].position = at


## Anybody who's been left behind is here after all.
func _near(at: Vector3) -> void:
	for i in 3:
		if not g.place.folk.has(PARTY[i]): continue
		var p: Person = g.place.folk[PARTY[i]]
		if p.position.distance_to(at) > 4.0 or absf(p.position.x - 77.0) < 0.8: p.position = g.place.nearest_free(at + Vector3(-1.4 + i * 0.3, 0, -2.2 + i * 1.9))
		p.face_to(at + Vector3(3, 0, 0))
	if g.place.things.has("rs_chair") and g.place.things["rs_chair"]["node"].position.distance_to(at) > 4.0: _chair(g.place.nearest_free(at + Vector3(-1.0, 0, 3.0)))


func _still() -> void:
	if g.place == null: return
	for who: String in PARTY:
		if g.place.folk.has(who): g.place.folk[who].speed = 0.0
	if g.place.things.has("rs_chair"): g.place.things["rs_chair"]["node"].position.y = 0.0


## They follow him about, in a line, arguing.
func tick(dt: float) -> void:
	if g.place.key != "quest": return
	var me := g.norb.position
	if trail.is_empty() or trail[-1].distance_to(me) > 0.3:
		trail.append(me)
		if trail.size() > 60: trail.pop_front()
	for i in 4:
		var chair := i == 3
		var who: String = "rs_chair" if chair else PARTY[i]
		if stood.has(who): continue
		if not (g.place.things if chair else g.place.folk).has(who): continue
		var n: Node3D = g.place.things[who]["node"] if chair else g.place.folk[who]
		var to: Vector3 = trail[maxi(0, trail.size() - 1 - (i + 1) * 4)]
		var d := to - n.position
		d.y = 0.0
		var v := clampf((d.length() - 0.2) * 3.0, 0.0, 6.5)
		if n.position.distance_to(me) < 1.0: v = 0.0
		n.position = g.place.slide(n.position, d.normalized() * v * dt) if d.length() < 3.0 else n.position + d.normalized() * v * dt
		for j in i: # not in each other, when he's doubled back
			var o: Person = g.place.folk.get(PARTY[j])
			var off: Vector3 = (n.position - o.position) * Vector3(1, 0, 1) if o else Vector3.RIGHT
			if off.length() < 0.6: n.position = g.place.slide(n.position, (off.normalized() if off.length() > 0.02 else Vector3.RIGHT) * dt * 2.5)
		if chair: # one hop at a time
			n.position.y = absf(sin(Time.get_ticks_msec() * 0.011)) * 0.28 if v > 0.4 else 0.0
			if v > 0.4: n.rotation.y = lerp_angle(n.rotation.y, atan2(d.x, d.z), dt * 6.0)
			g.place.things[who]["at"] = Vector3(n.position.x, 0, n.position.z)
		else:
			(n as Person).speed = v
			if v > 0.2: (n as Person).face_to(to)


## Out of nowhere, because he said so.
func _pop(kind: String, id: String, x: float, z: float, turn := 0.0, big := 1.0, noise := "pop", use := {}) -> Node3D:
	var n := g.place.put(kind, x, z, turn, {}, Places.u(id, id, "", use))
	g.place._mark_paths()
	n.scale = Vector3.ONE * 0.05
	Sound.play(noise)
	g.create_tween().tween_property(n, "scale", Vector3.ONE * big, 0.45).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	return n


func _gone(who: String) -> void:
	if not g.place.folk.has(who): return
	var p: Person = g.place.folk[who]
	p.pose = "lie"
	Sound.play("bonk")
	Sound.play("thud")
	g.stage.shake = 0.35
	await g.wait(0.7)
	g.place.drop(who)


func steps() -> Array:
	var talkers := {
		"@Skullcrusher": func() -> void: await _chat("Skullcrusher"),
		"@Brad, level one": func() -> void: await _chat("Brad, level one"),
		"@Not The Sheriff": func() -> void: await _chat("Not The Sheriff"),
		"rs_chair": func() -> void: await _chat("rs_chair")}
	return [
	{"id": "rs_table", "aside": true, "no_cases": true, "place": "basement", "spot": Vector3(5.4, 0, 6.6), "turn": 180.0, "hour": 20.0, "title": ["THE COMMAND CENTER, 8 PM.", "Roll For Suspicion"], "goal": "Meet the party", "sub": "Four suspects. Four character sheets. One plate of nachos.", "at": func() -> String:
			for q: String in ROUND:
				if not G.did("rs_met_" + q): return "@" + q
			return "rs_table",
		"need": ["rs_begun"],
		"cast": _table,
		"run": func() -> void:
			g.lock()
			g.norb.face_to(Vector3(5.4, 0, 4.0))
			g.ui.fade(0.0, 0.8)
			await g.wait(1.0)
			await say("Norb", "Welcome to Basements And Badgers. I'll be your Basement Master.")
			await say("Norb", "Nineteen years I've run this game. And for nineteen years I've rolled one die. Old Twenty. It lives in this box.")
			Sound.play("creak")
			await say("Norb", "It's an EMPTY box.")
			await say("Kiran", "Whoa.")
			await say("Norb", "Somebody at this table took it. And I can't just ASK you. You'd lie.")
			await say("Norb", "But nobody can lie while they're in character. That's rule nine. So we're going to play. And I'll be watching.")
			await say("Mrs. Hendershot", "Will there be a break, dear? For the bathroom?")
			await say("Norb", "...There'll be a break.")
			g.hush()
			g.loose(),
		"on": {
			"@Kiran": func() -> void: await _met("Kiran", [["Norb", "Who are you playing?"], ["Kiran", "I'm a chair."], ["Norb", "You can't be a chair."], ["Kiran", "Page two hundred and six, man. \"Animated Furniture.\" Four hundred hit points. Can't be frightened. Can't be surprised. Never has to sleep."], ["Norb", "What can it DO?"], ["Kiran", "You can sit on it."], ["Norb", "..."], ["Norb", "That's the best character anybody's ever brought to this table. I HATE it."]]),
			"@Mrs. Hendershot": func() -> void: await _met("Mrs. Hendershot", [["Norb", "And you, Mrs. Hendershot? A nice cleric? A lady with a harp?"], ["Mrs. Hendershot", "I'm Skullcrusher."], ["Norb", "..."], ["Mrs. Hendershot", "I was raised by wolves. Then I ate the wolves."], ["Norb", "It says here you've got NINE axes."], ["Mrs. Hendershot", "One for each day of the week, dear. And two for best."]]),
			"@Brad": func() -> void: await _met("Brad", [["Brad", "I'm Brad."], ["Norb", "No. Who are you in the game?"], ["Brad", "Brad. He's an accountant. He's level one. He doesn't believe in magic, because it isn't real."], ["Norb", "You're in a world with a DRAGON in it."], ["Brad", "Allegedly."]]),
			"@Sheriff Buckley": func() -> void: await _met("Sheriff Buckley", [["Sheriff Buckley", "I'm a thief."], ["Norb", "AHA!"], ["Sheriff Buckley", "In the GAME, Norbert."], ["Norb", "...What's his name?"], ["Sheriff Buckley", "Not The Sheriff."], ["Norb", "His name."], ["Sheriff Buckley", "That's it. That's what it says on the sheet. \"Not The Sheriff.\" So nobody suspects."], ["Norb", "He's still wearing the hat."], ["Sheriff Buckley", "It's a disguise."]]),
			"rs_table": func() -> void:
				if G.did("rs_begun"): return
				for q: String in ROUND:
					if not G.did("rs_met_" + q):
						g.bark("They've each got to tell me who they are. I can't start without a chair, apparently.")
						return
				await talk([["Norb", "It is a dark age. An age of swords. Of sorcery. Of..."], ["Mrs. Hendershot", "Is there a coaster, dear?"], ["Norb", "...of coasters. And into this world come four brave heroes. And with them, a stranger. Tall. Lean. All his own teeth."], ["Brad", "Is that you?"], ["Norb", "Nobody KNOWS who it is, Brad. He's MYSTERIOUS."]])
				s.done("rs_begun")}},

	{"id": "rs_village", "aside": true, "no_cases": true, "place": "quest", "spot": "village", "turn": 45.0, "hour": 23.0, "title": ["THE VILLAGE OF LOWER CRUMBLY", "Population: Norb"], "goal": "Find somebody with a quest", "sub": "It'll be an old man, in a tavern. It's ALWAYS an old man in a tavern.", "at": "@The Old Man (Norb)", "need": ["rs_quest"], "tick": tick,
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			Sound.play("boom")
			g.stage.shake = 0.3
			await g.wait(0.9)
			await say("Norb", "It's the dead of night. There's a storm. The rain comes down like nails.")
			await say("Skullcrusher", "Oh, not with my knee, dear.")
			await say("Norb", "...")
			await say("Norb", "It's a pleasant afternoon.")
			g.set_hour(15.0, true)
			Sound.play("ding")
			await g.wait(1.2)
			await say("Brad, level one", "You can't just change the weather.")
			await say("Norb", "I'm the Basement Master. I can do anything. Watch. There's a statue. Of me.")
			_pop("rs_statue", "rs_statue", 20.6, 21.4, 20, 1.0, "thump", {"reach": 1.6})
			await g.wait(0.9)
			await say("The Chair", "Dude. Bigger.")
			g.create_tween().tween_property(g.place.things["rs_statue"]["node"], "scale", Vector3.ONE * 2.1, 0.6).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
			Sound.play("thump")
			g.stage.shake = 0.3
			await g.wait(0.9)
			await say("Norb", "...I LIKE you, chair.")
			g.hush()
			g.loose(),
		"on": _with(talkers, {
			"@The Barmaid (Norb)": func() -> void: await talk([["The Barmaid (Norb)", "Well hello there, handsome strangers! What'll it be?"], ["Skullcrusher", "Is that YOU, dear?"], ["Norb", "It's a Barmaid."], ["Skullcrusher", "She's got your voice."], ["Norb", "She's got a cold."], ["Brad, level one", "What do you have that's gluten free?"], ["The Barmaid (Norb)", "GRUEL."], ["The Chair", "Can I get a cushion?"], ["The Barmaid (Norb)", "...That's plus two comfort. That's a very RARE cushion. Take it."]]),
			"@The Guard (Norb)": func() -> void: await talk([["The Guard (Norb)", "HALT! Who goes there?"], ["Not The Sheriff", "Not the Sheriff."], ["The Guard (Norb)", "...I didn't say you were."], ["Not The Sheriff", "Good. Because I'm not."], ["Norb", "He's not even being questioned."]]),
			"rs_statue": func() -> void: await talk([["Norb", "\"TO THE STRANGER. WHOEVER HE IS. NICE HAT.\" The villagers put it up. I had nothing to DO with it."]]),
			"@The Old Man (Norb)": _old_man})},

	{"id": "rs_river", "aside": true, "no_cases": true, "place": "quest", "back": "village", "hour": 16.0, "goal": "Cross the Sticky River", "sub": "It's wide. It's brown. It's fizzing.", "at": "@The Troll (Norb)", "need": ["rs_crossed"], "tick": tick,
		"cast": folk,
		"on": _with(talkers, {"@The Troll (Norb)": _troll,
			"rs_river": func() -> void: await talk([["Norb", "The Sticky River. Nobody knows how deep it is. Nobody knows where it comes from."], ["The Chair", "I knocked my soda over, man. Sorry."], ["Norb", "It comes from the chair."]])})},

	{"id": "rs_forest", "aside": true, "no_cases": true, "place": "quest", "back": "bridge", "hour": 18.6, "goal": "Go through the Forest of Number Twos", "sub": "They're pencils. It's what it says on the side.", "at": "rs_clearing", "need": ["rs_fought"], "tick": func(dt: float) -> void:
			tick(dt)
			if g.norb.position.x > 51.0 and not G.did("rs_fought"): _ambush(),
		"cast": folk,
		"on": _with(talkers, {"rs_clearing": _ambush,
			"rs_broc": func() -> void: await talk([["Norb", "The Great Green Oak. A thousand years old."], ["Skullcrusher", "That's broccoli."], ["Norb", "Mom puts it on the table. I've got to use it for something."]])})},

	{"id": "rs_plates", "aside": true, "no_cases": true, "place": "quest", "back": "forest", "hour": 20.0, "goal": "Get into the dungeon", "sub": "Three coasters. All of them have to be stood on. At once.", "at": func() -> String:
			for k: String in PLATES:
				if not stood.values().has(k): return k
			return "rs_plate0",
		"need": ["rs_stood"], "tick": tick,
		"cast": func() -> void:
			stood.clear()
			folk(),
		"arrive": func(_p: String) -> void: pass,
		"on": _with(talkers, {"rs_plate0": func() -> void: await _plate("rs_plate0"),
			"rs_plate1": func() -> void: await _plate("rs_plate1"),
			"rs_plate2": func() -> void: await _plate("rs_plate2"),
			"rs_books": func() -> void: await talk([["Norb", "The walls are made of ancient tomes. \"Prophecy\". \"Doom\". \"Doom, Volume Two\"."], ["Skullcrusher", "This one says \"Microwave Cooking For One\"."], ["Norb", "...That's the SADDEST prophecy."]])})},

	{"id": "rs_mirror", "aside": true, "no_cases": true, "place": "quest", "back": "hall", "hour": 21.0, "goal": "Ask them, one at a time", "sub": "The Mirror of Truth. It cracks when somebody lies. It cost me four dollars.", "at": func() -> String:
			for who: String in ["@Skullcrusher", "@Brad, level one", "rs_chair", "@Not The Sheriff"]:
				if not G.did("rs_asked_" + who): return who
			return "rs_disc",
		"need": ["rs_cracked"], "tick": tick,
		"cast": folk,
		"run": func() -> void:
			g.lock()
			await say("Norb", "Beyond the hall there's a room. In the room there's a mirror. In the mirror there's the truth.")
			await say("Brad, level one", "That's a CD.")
			await say("Norb", "It's a MIRROR, Brad. It's got a hole in it so the truth can get out.")
			g.hush()
			g.loose(),
		"on": {
			"rs_disc": func() -> void: await talk([["Norb", "Mirror, mirror, on the... leaning on the other mirror. Show me a liar."], ["Norb", "It's showing me a tall man with all his own teeth. It's not WARMED UP yet."], ["Norb", "I'll question them. Here. In front of it."]]),
			"@Skullcrusher": func() -> void: await _asked("@Skullcrusher", [["Norb", "Skullcrusher. Look in the mirror. Have you ever taken something that wasn't yours?"], ["Skullcrusher", "I took a village once."], ["Norb", "From MY HOUSE."], ["Skullcrusher", "...I read your mail, dear. All of it. Since 1991."], ["Norb", "WHAT?"], ["Skullcrusher", "I steam it. You write a lovely letter to the cereal people."], ["Norb", "The mirror's not cracked. She MEANS it."]]),
			"@Brad, level one": func() -> void: await _asked("@Brad, level one", [["Norb", "Brad the accountant. The mirror sees all. What are you hiding?"], ["Brad, level one", "Nothing."], [null, "tick"], ["Norb", "It ticked. That's a warning tick."], ["Brad, level one", "..."], ["Brad, level one", "I own a fedora."], ["Norb", "..."], ["Brad, level one", "It's in a box. I've only tried it on. In the car."], ["Norb", "...How did it feel?"], ["Brad, level one", "Like coming home."], ["Norb", "I'll never speak of it. Except constantly."]]),
			"rs_chair": func() -> void: await _asked("rs_chair", [["Norb", "Chair. Where were you on Friday night?"], ["The Chair", "Under somebody."], ["Norb", "What's your secret?"], ["The Chair", "Man. Okay. You know the tinfoil I sell you? The military stuff?"], ["Norb", "The Shield Nine."], ["The Chair", "It's from the grocery store. I take it out of the box."], ["Norb", "...That's why the SANDWICHES tasted right."]]),
			"@Not The Sheriff": func() -> void:
				if not (G.did("rs_asked_@Skullcrusher") and G.did("rs_asked_@Brad, level one") and G.did("rs_asked_rs_chair")):
					await talk([["Not The Sheriff", "I'll go last. I've got a... I'm guarding this bit of wall."]])
					return
				await _crack()}},

	{"id": "rs_dragon", "aside": true, "no_cases": true, "place": "quest", "back": "mirror", "hour": 22.0, "goal": "Face the dragon", "sub": "I've been building to this for NINETEEN YEARS.", "at": "rs_dragon", "need": ["rs_beaten"], "tick": tick,
		"cast": folk,
		"on": _with(talkers, {"rs_dragon": _dragon})},

	{"id": "rs_roll", "aside": true, "no_cases": true, "place": "basement", "spot": Vector3(5.4, 0, 6.6), "turn": 180.0, "hour": 23.5, "goal": "Roll", "sub": "One die. It's from the pharmacy. It came with a thermometer.", "at": "rs_table", "need": ["rs_rolled"],
		"cast": _table,
		"run": func() -> void:
			g.lock()
			g.norb.face_to(Vector3(5.4, 0, 4.0))
			g.ui.fade(0.0, 0.6)
			await g.wait(0.7)
			await say("Norb", "It's down to one roll. Nineteen years, and it's down to one roll. Nothing but a TWENTY kills the dragon.")
			await say("Norb", "And I don't have Old Twenty. I've got this. It's beige.")
			await say("Brad", "What if it's not a twenty?")
			await say("Norb", "Then the dragon wins. Everybody's dead. The village, the barmaid, the chair. It's the rules.")
			g.hush()
			g.loose(),
		"on": {"rs_table": _last_roll},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 0.6)
			if not g.robot:
				await g.ui.title("A NATURAL TWENTY", "Everybody Saw It.", 2.8)
			for id: String in ["rs_table"]:
				if g.place.things.has(id): g.place.remove(id)
			for n: String in ROUND: g.place.drop(n)
			g.loose()
			s.come_back()}]


func _with(a: Dictionary, b: Dictionary) -> Dictionary:
	var c := a.duplicate()
	c.merge(b, true)
	return c


## What they say if you just want a word.
func _chat(who: String) -> void:
	var id: String = s.now.id
	var n := int(G.flags.get("rs_c" + who, 0))
	G.flags["rs_c" + who] = n + 1
	match who:
		"Skullcrusher": await talk([[["Skullcrusher", "Can I hit something yet, dear?"], ["Norb", "SOON."]], [["Skullcrusher", "I've named all the axes. This one's Keith."]], [["Skullcrusher", "What's my charisma?"], ["Norb", "Four."], ["Skullcrusher", "I'll take it out of somebody else."]]][n % 3])
		"Brad, level one": await talk([[["Brad, level one", "Can I claim this as a business trip?"]], [["Brad, level one", "There's no way a village this size supports a tavern. Who's the customer?"], ["Norb", "YOU ARE, Brad."]], [["Brad, level one", "I'd like to roll to not believe in this."], ["Norb", "You rolled a three."], ["Brad, level one", "...It's quite well lit, for a dream."]]][n % 3])
		"Not The Sheriff": await talk([[["Not The Sheriff", "Evening. I'm a criminal."], ["Norb", "I know. You keep saying."]], [["Not The Sheriff", "I picked a lock back there. Then I locked it again. You can't be too careful."]], [["Not The Sheriff", "I've stolen nine gold pieces."], ["Norb", "From who?"], ["Not The Sheriff", "I've left a receipt."]]][n % 3])
		_: await talk([[["The Chair", "I'm good, man. I'm just sitting."], ["Norb", "You're being SAT ON. It's different."]], [["Norb", "How are you even walking?"], ["The Chair", "Page two oh seven."]], [["The Chair", "Does anybody want to sit down? It's kind of my whole deal."]]][n % 3])
	if id == "rs_plates" and stood.has(who): await talk([["Norb", "STAY there."]])


# ================================================================ what happens

## You can always tell which one's got the quest. She hits him first.
func _old_man() -> void:
	g.lock()
	_still()
	var old: Person = g.place.folk["The Old Man (Norb)"]
	var her: Person = g.place.folk["Skullcrusher"]
	if not G.did("rs_dead1"):
		await say("The Old Man (Norb)", "Gather round, adventurers. I am old. I am wise. I have a QUEST for...")
		await g.walk(her, g.place.nearest_free(old.position + Vector3(-1.1, 0, 0.3)), 5.0)
		g.face(her, old)
		await say("Skullcrusher", "I hit him with an axe.")
		await say("Norb", "What? NO!")
		await _gone("The Old Man (Norb)")
		G.flags["rs_dead1"] = true
		await say("Norb", "He was the QUEST! He was going to tell you the QUEST!")
		await say("Skullcrusher", "He was looking at my axe, dear.")
	await say("Norb", "...Luckily. LUCKILY. He had a twin.")
	_put("The Twin (Norb)", 15.6, 12.6, 270)
	Sound.play("pop")
	await g.wait(0.5)
	await say("The Twin (Norb)", "Brother! No! ...Anyway. Adventurers. I too have a quest. Far to the east there is a dungeon, and in it...")
	await g.walk(her, g.place.nearest_free(Vector3(14.5, 0, 12.9)), 5.0)
	await say("Skullcrusher", "I hit him with Keith.")
	await _gone("The Twin (Norb)")
	await say("Norb", "MRS. HENDERSHOT!")
	await say("Skullcrusher", "Skullcrusher, dear.")
	await say("The Chair", "This is the best game I've ever been in.")
	await say("Norb", "They were TRIPLETS.")
	var third := _put("The Triplet (Norb)", 17.0, 11.2, 270, "cower")
	Sound.play("pop")
	await g.wait(0.5)
	await say("The Triplet (Norb)", "There's a dungeon! It's east! Over the river, through the pencils! There's a dragon! It's got the Golden Twenty! DON'T HIT ME!")
	await say("Skullcrusher", "Now, was that so hard?")
	await say("Norb", "The Golden Twenty. STOLEN. From a very handsome man. By somebody he trusted. ...Did anybody just look at the floor?")
	await say("Not The Sheriff", "I dropped a chip.")
	third.pose = "stand"
	g.hush()
	g.loose()
	s.done("rs_quest")


func _troll() -> void:
	if G.did("rs_crossed"): return
	g.lock()
	_still()
	await say("The Troll (Norb)", "NONE SHALL PASS! Unless you answer my riddle!")
	await say("The Troll (Norb)", "I'm full of holes. I'm warm in winter. I cost a dollar. And I've been on your foot since March. WHAT AM I?")
	var i := await g.ask(["\"A sock.\"", "\"Is it love?\"", "\"Do you have a permit for this bridge?\""])
	match i:
		0:
			await say("The Troll (Norb)", "...That's a good guess. That's a very good... who TOLD you?")
			await say("Skullcrusher", "They're on the radiator, dear.")
			await say("The Troll (Norb)", "RIGHT. New rule. You've also got to be CHARMING.")
		1:
			await say("The Troll (Norb)", "...")
			await say("The Troll (Norb)", "It was a sock. But now I'm a bit upset.")
			await say("The Chair", "Offer him a seat.")
			await say("The Troll (Norb)", "You'll have to ROLL for that.")
		2:
			await say("Not The Sheriff", "That's a public right of way. You'll need a form BR-4. And an orange vest.")
			await say("The Troll (Norb)", "I'm a TROLL!")
			await say("Not The Sheriff", "Then it's a BR-4T.")
			await say("The Troll (Norb)", "Will somebody please just ROLL something?")
	g.hush()
	g.loose()
	await g.play(Roll.new({"need": 15, "title": "CHARM THE TROLL", "plus": [[2, "HAT"], [3, "THE CHAIR'S VERY COMFORTABLE"], [-4, "WELL, ACTUALLY"], [1, "GOT ALL HIS OWN TEETH"], [5, "SKULLCRUSHER'S STARING"]]}))
	g.lock()
	await say("The Troll (Norb)", "...You may cross. But not because of the lady. I was going to let you anyway.")
	await say("Skullcrusher", "Good boy.")
	var t: Person = g.place.folk["The Troll (Norb)"]
	await g.walk(t, Vector3(32.4, 0, 25.0), 2.4)
	g.hush()
	g.loose()
	s.done("rs_crossed")


func _ambush() -> void:
	if G.did("rs_fought") or g.busy > 0: return
	g.lock()
	_still()
	await say("Norb", "Suddenly! From the shadows! A rustling! It's...")
	for i in 3:
		if not g.place.things.has("rs_badger%d" % i): _pop("rs_badger", "rs_badger%d" % i, 56.4 + (i % 2) * 1.2, 19.2 + i * 2.2, 270, 1.0, "pop")
		await g.wait(0.25)
	await say("Norb", "...BADGERS! It's in the TITLE! You should have seen this coming!")
	await say("Brad, level one", "Are they real badgers, or people who THINK they saw badgers?")
	g.hush()
	g.loose()
	await g.play(Battle.new({"foe": "badgers"}))
	g.lock()
	for i in 3:
		if g.place.things.has("rs_badger%d" % i): g.place.remove("rs_badger%d" % i)
	Sound.play("pop")
	await say("Skullcrusher", "Can we do that one again?")
	await say("Norb", "You each get a hundred experience points. And the badgers dropped eleven gold, and a small hat.")
	await say("The Chair", "I went up a level. I'm a recliner.")
	g.hush()
	g.loose()
	s.done("rs_fought")


## Somebody's got to stand on each of them. The chair can't. He's a chair.
func _plate(id: String) -> void:
	if stood.values().has(id):
		g.bark("That one's down. Nobody move.")
		return
	var left := []
	for who: String in PARTY + ["rs_chair"]:
		if not stood.has(who): left.append(who)
	var names := {"Skullcrusher": "\"Skullcrusher. STAND on it. Don't hit it.\"", "Brad, level one": "\"Brad. Stand there. Don't ask why.\"", "Not The Sheriff": "\"Not The Sheriff. You're up.\"", "rs_chair": "\"Put the chair on it.\""}
	g.lock()
	_still()
	await say("Norb", ["A coaster of ANCIENT STONE. It goes down if somebody stands on it.", "Another one. There's got to be somebody on EVERY one.", "The last coaster. Choose WISELY."][stood.size()])
	g.hush()
	var opts := []
	for who: String in left: opts.append(names[who])
	var who: String = left[await g.ask(opts)]
	var at: Vector3 = PLATES[id]
	if who == "rs_chair":
		await say("The Chair", "I can't go on my own, man. I'm furniture. Somebody's got to LIFT me.")
		await say("Norb", "...Fine. The stranger lifts the chair. Easily. With ONE hand.")
		g.hush()
		var n: Node3D = g.place.things["rs_chair"]["node"]
		var tw := g.create_tween()
		tw.tween_property(n, "position", (n.position + at) / 2 + Vector3(0, 2.0, 0), 0.35)
		tw.tween_property(n, "position", at + Vector3(0, 0.06, 0), 0.3)
		await tw.finished
		g.place.things["rs_chair"]["at"] = at + Vector3(0.7, 0, 0.7)
	else:
		g.hush()
		await g.walk(g.place.folk[who], at, 4.0)
	stood[who] = id
	Sound.play("clunk")
	g.place.things[id]["node"].position.y = -0.06
	match who:
		"Skullcrusher": await say("Skullcrusher", "It's a coaster, dear. I've got the same ones. With the lighthouses.")
		"Brad, level one": await say("Brad, level one", "Why would anybody build this? Who SIGNED OFF on this?")
		"Not The Sheriff": await say("Not The Sheriff", "I'm standing on it. In a criminal way.")
		_: await say("The Chair", "I'm helping.")
	g.hush()
	g.loose()
	if stood.size() < 3: return
	g.lock()
	g.stage.shake = 0.4
	Sound.play("creak")
	Sound.play("ding")
	g.place.unlock("rs_d2")
	await say("Norb", "The door grinds open. It hasn't been opened in a THOUSAND YEARS.")
	await say("Brad, level one", "Then who does the dusting?")
	g.hush()
	stood.clear()
	for k: String in PLATES: g.place.things[k]["node"].position.y = 0.0
	g.loose()
	s.done("rs_stood")


func _asked(who: String, lines: Array) -> void:
	await talk(lines)
	if G.did("rs_asked_" + who): return
	G.flags["rs_asked_" + who] = true
	Sound.play("item", -5.0)


func _crack() -> void:
	g.lock()
	_still()
	await say("Norb", "Not The Sheriff. Look in the mirror. Did you take the Golden Twenty?")
	await say("Not The Sheriff", "...")
	await say("Not The Sheriff", "No.")
	await g.wait(0.4)
	Sound.play("snip")
	Sound.play("boom")
	g.stage.shake = 0.5
	g.place.things["rs_disc"]["node"].get_node("Crack").show()
	await g.wait(1.0)
	await say("Norb", "IT CRACKED!")
	await say("Not The Sheriff", "That was the chair. He leaned on it.")
	await say("The Chair", "I did not lean.")
	await say("Norb", "It was YOU! The thief is the THIEF! It was SO OBVIOUS I didn't even look at it!")
	await say("Not The Sheriff", "I can't tell you why, Norbert. It's an ongoing matter.")
	await say("Norb", "In the game, or in REAL LIFE?")
	await say("Not The Sheriff", "...What's behind that door?")
	await say("Norb", "Don't change the... oh, it's the dragon. It's really good. Come and see the dragon.")
	g.hush()
	g.place.unlock("rs_d3")
	Sound.play("creak")
	g.loose()
	s.done("rs_cracked")


func _dragon() -> void:
	if G.did("rs_beaten"): return
	g.lock()
	_still()
	var d: Node3D = g.place.things["rs_dragon"]["node"]
	g.cam(Vector3(83.0, 0, 15.0), 11.0)
	_near(g.norb.position)
	await say("Norb", "And there, on a hoard of loose change, lies mittens. Eater of Kings. Terror of the North. Safe up to four hundred and fifty degrees.")
	Sound.play("groan", 0.0, 0.6)
	g.stage.shake = 0.5
	var tw := g.create_tween().set_loops(3)
	tw.tween_property(d, "scale", Vector3(1.06, 1.12, 1.06), 0.12)
	tw.tween_property(d, "scale", Vector3.ONE, 0.16)
	await g.wait(0.8)
	await say("The Dragon (Norb)", "WHO DARES WAKE MITTENS?")
	await say("Brad, level one", "That's an oven mitt.")
	await say("The Dragon (Norb)", "THAT'S WHAT THE LAST GUY SAID.")
	await say("Skullcrusher", "Oh, he's lovely. Which end do I hit?")
	g.hush()
	g.loose()
	await g.play(Battle.new({"foe": "dragon"}))
	g.lock()
	await say("The Dragon (Norb)", "YOU HAVE WOUNDED MITTENS! NOW FEEL THE FULL FURY OF...")
	await say("Mom", "NORBERT! I'VE MADE SOME TENDERS!")
	await say("Norb", "Not now, Mother! I'm being a DRAGON!")
	var hand := g.place.put("rs_hand", 86.4, 17.8, 0, {}, {"free": true})
	hand.position.y = 9.0
	Sound.play("steps")
	var ht := g.create_tween()
	ht.tween_property(hand, "position:y", 1.9, 1.3).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	await ht.finished
	Sound.play("thump")
	g.stage.shake = 0.7
	d.scale = Vector3(1.15, 0.45, 1.15)
	for who: String in PARTY: g.place.folk[who].pose = "panic"
	await g.wait(0.9)
	await say("Mom", "There. Careful, hon. The plate's hot.")
	for who: String in PARTY: g.place.folk[who].pose = "stand"
	await say("Norb", "MOTHER! You put it on the DRAGON!")
	await say("Mom", "Is that my oven mitt?")
	await say("The Chair", "Does she get the experience points?")
	await say("Norb", "...She killed it with lunch. She's gone up nine levels. She's a level ninety mom.")
	await say("Mom", "That's nice, hon. There's ranch.")
	var up := g.create_tween()
	up.tween_property(hand, "position:y", 9.0, 1.0)
	await g.wait(0.6)
	await say("Norb", "...But the dragon's not dead. Under the plate, one eye opens. It's only MOSTLY flat. There's got to be a final blow.")
	await say("Skullcrusher", "I'll do it.")
	await say("Norb", "No. The stranger. It's got to be the stranger. And he's got to roll for it. In real life.")
	g.hush()
	await g.ui.fade(1.0, 0.7)
	g.cam_back()
	g.loose()
	s.done("rs_beaten")


## It isn't a twenty.
func _last_roll() -> void:
	if G.did("rs_rolled"): return
	g.lock()
	await say("Norb", "Here goes. Come on. Come ON. For the barmaid.")
	g.hush()
	g.loose()
	await g.play(Roll.new({"need": 20, "title": "THE FINAL BLOW", "plus": [], "fixed": 1}))
	g.lock()
	await g.wait(1.2)
	await say("Norb", "...")
	await say("Norb", "That's a one.")
	await g.wait(0.8)
	await say("Norb", "That's a one. I've never rolled a one. Old Twenty never... I've never rolled anything but...")
	await say("Norb", "...Well. That's it. That's the rules. Everybody's...")
	await say("Mrs. Hendershot", "I don't have my good glasses, dear. But that looks like a twenty to me.")
	await say("Norb", "What? No. It's a...")
	await say("Kiran", "I'm the closest. I'm a chair. Chair says twenty.")
	await say("Sheriff Buckley", "I'm an officer of the law, Norbert. I'll put it in writing. That's a twenty.")
	await say("Norb", "...Brad?")
	await g.wait(0.5)
	await say("Brad", "Let me see it.")
	g.place.folk["Brad"].pose = "point"
	await g.wait(1.2)
	await say("Brad", "I've looked at four hundred photos of UFOs. I've called every one of them a fake.")
	await say("Brad", "...")
	await say("Brad", "That's a twenty.")
	g.place.folk["Brad"].pose = "sit"
	await g.wait(0.8)
	await say("Norb", "...")
	await say("Norb", "It IS a twenty. It's just a very narrow one.")
	Sound.play("win")
	for who: String in ROUND: g.place.folk[who].pose = "cheer"
	g.norb.pose = "cheer"
	await g.wait(1.2)
	await say("Norb", "And the stranger raised his katana. And the dragon fell. And the village was saved. And they all said, \"Who WAS that man?\"")
	await say("Mrs. Hendershot", "And did they live happily ever after?")
	await say("Norb", "Same time next Friday.")
	g.norb.pose = "stand"
	g.hush()
	g.loose()
	s.done("rs_rolled")


# ================================================================ two small games

static func play(which: String) -> Mini:
	match which:
		"roll": return Roll.new({"need": 15, "title": "CHARM THE TROLL", "plus": [[2, "HAT"], [3, "THE CHAIR'S VERY COMFORTABLE"], [-4, "WELL, ACTUALLY"], [1, "GOT ALL HIS OWN TEETH"], [5, "SKULLCRUSHER'S STARING"]]})
		"dragon": return Battle.new({"foe": "dragon"})
	return Battle.new({"foe": "badgers"})


class Roll extends Mini:
	## Shake it, let go of it, and argue about what it says.
	var need := 15
	var title := ""
	var plus := []
	var fixed := 0
	var shake := 0.0
	var state := 0 # shaking, rolling, adding, done
	var n := 20
	var at := Vector2.ZERO
	var v := Vector2.ZERO
	var spin := 0.0
	var since := 0.0
	var total := 0
	var shown := 0
	var turned := 0.0

	func begin() -> void:
		at = Vector2(250, 230)
		need = o.get("need", 15)
		title = o.get("title", "")
		plus = (o.get("plus", []) as Array).duplicate()
		fixed = o.get("fixed", 0)

	func auto() -> void:
		end()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or state != 0 or not Mini.pressed(e): return
		state = 1
		since = 0.0
		v = Vector2(620 + 300 * absf(sin(t * 3.0)), -260 + 420 * absf(sin(t * 2.3)))
		Sound.play("roll")

	func step(dt: float) -> void:
		since += dt
		if state >= 2 and not plus.is_empty(): at.x = lerpf(at.x, maxf(at.x, 612.0), 1.0 - exp(-dt * 7.0)) # out from under what it all adds up to
		match state:
			0:
				shake += dt
				at = Vector2(250 + sin(t * 31.0) * 12, 230 + cos(t * 27.0) * 10)
				spin = sin(t * 23.0) * 0.4
			1:
				at += v * dt
				if at.x > 620 and v.x > 0 or at.x < 90 and v.x < 0:
					v.x *= -0.8
					Sound.play("tick", -4.0)
				if at.y > 330 and v.y > 0 or at.y < 80 and v.y < 0:
					v.y *= -0.8
					Sound.play("tick", -4.0)
				v *= exp(-dt * 1.15)
				spin += v.length() * dt * 0.016
				turned -= dt * v.length() * 0.03
				if turned < 0.0:
					turned = 1.0
					n = randi_range(1, 20)
				if v.length() < 46.0:
					state = 2
					since = 0.0
					n = fixed if fixed else randi_range(maxi(6, need - 11), 14)
					spin = 0.0
					total = n
					Sound.play("thud", -6.0)
			2:
				if fixed:
					if since > 2.2: end(1.0, 0.2)
				elif since > 0.9:
					since = 0.0
					if shown < plus.size():
						total += int(plus[shown][0])
						Sound.play("good" if int(plus[shown][0]) > 0 else "bad", -8.0)
						shown += 1
					else:
						state = 3
						if total < need: # he can't have that
							plus.append([need - total, "BECAUSE I SAID SO"])
							total = need
							shown += 1
						Sound.play("win")
			3:
				if since > 1.6: end(1.0, 0.2)

	func die(c: Vector2, r: float, a: float, num: int) -> void:
		var pts := PackedVector2Array()
		for i in 6: pts.append(c + Vector2.from_angle(a + i * TAU / 6 - PI / 2) * r)
		var col := Color("d8c8a4") if fixed else Color("8a3ac8")
		draw_colored_polygon(pts, col)
		var tri := PackedVector2Array()
		for i in 3: tri.append(c + Vector2.from_angle(a + i * TAU / 3 - PI / 2) * r * 0.62)
		for i in 6:
			draw_colored_polygon(PackedVector2Array([c, pts[i], pts[(i + 1) % 6]]), col.darkened(0.08 * i))
			draw_line(pts[i], pts[(i + 1) % 6], col.lightened(0.35), 3)
		draw_colored_polygon(tri, col.lightened(0.18))
		for i in 3:
			draw_line(tri[i], tri[(i + 1) % 3], col.lightened(0.45), 3)
			draw_line(tri[i], pts[i * 2], col.lightened(0.35), 2)
		draw_set_transform(c, a)
		var w := Kit.bold.get_string_size(str(num), HORIZONTAL_ALIGNMENT_LEFT, -1, int(r * 0.6)).x
		draw_string(Kit.bold, Vector2(-w / 2, r * 0.2), str(num), HORIZONTAL_ALIGNMENT_LEFT, -1, int(r * 0.6), Color("2a2018") if fixed else Color.WHITE)
		draw_set_transform(Vector2.ZERO)

	func _draw() -> void:
		frame(title, "%s to roll." % Controls.key("use") if state == 0 else "")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		Solid.table(self, r, Color("7a5236"))
		draw_rect(Rect2(r.position + Vector2(40, 42), Vector2(650, 348)), Color(0, 0, 0, 0.3))
		Solid.table(self, Rect2(r.position + Vector2(34, 34), Vector2(652, 352)), Color("2c6650"), 15, Color("5a3820"), 14.0)
		# a bowl, a sheet, and a ring where a soda was
		draw_arc(r.position + Vector2(770, 350), 44, 0, TAU, 32, Color("3a2414", 0.6), 6)
		draw_set_transform(r.position + Vector2(702, 60), 0.05); draw_rect(Rect2(0, 0, 120, 150), Color("f0e8d4")); for i in 6: draw_line(Vector2(12, 34 + i * 18), Vector2(106 - i * 9 % 30, 34 + i * 18), Color("8a8272"), 2)
		draw_string(Kit.hand, Vector2(12, 24), "ME, BUT TALL", HORIZONTAL_ALIGNMENT_LEFT, -1, Mini.fit(Kit.hand, "ME, BUT TALL", 15, 98), Color("4a2a2a")); draw_set_transform(Vector2.ZERO)
		var c := r.position + at
		draw_circle(c + Vector2(8, 16), 52, Color(0, 0, 0, 0.3))
		die(c, 56 if state != 0 else 52, spin, n if state != 0 else 20)
		if state >= 2:
			for i in shown:
				var q: Array = plus[i]
				text(r.position + Vector2(66, 82 + i * (34 if plus.size() < 5 or at.y > 270.0 else 27)), "%+d  %s" % [q[0], q[1]], 25, UI.GREEN if int(q[0]) > 0 else Color("ff8a7a"), Kit.bold)
			if not fixed: middle(r.position + Vector2(360, 356), "%d.  Needs %d." % [total, need] if state == 2 else "%d!  IT'S A HIT." % total, 34, UI.AMBER if state == 2 else UI.GREEN, Kit.bold)


class Battle extends Mini:
	## Take turns. Say what you do. The Basement Master decides what happens, and nobody's allowed to die.
	const HEROES := [
		{"n": "THE STRANGER", "c": "3a3440", "hp": 30, "moves": [["MAIL ORDER KATANA", "One big hit.", 9, "\"It's folded a THOUSAND times. The receipt says so.\""], ["WELL, ACTUALLY", "Bores all of them a bit.", -5, "\"The sting is, they KNOW he's right.\""]]},
		{"n": "SKULLCRUSHER", "c": "8a5a3a", "hp": 40, "moves": [["CRUSH SKULL", "A very big hit.", 14, "\"She's HUMMING while she does it.\""], ["A NICE CUP OF TEA", "Everybody feels better.", 99, "\"There's a cookie. Plus eight.\""]]},
		{"n": "BRAD", "c": "e8e8ee", "hp": 18, "moves": [["AUDIT", "Hurts more than it looks.", 7, "\"They kept no records. They're finished.\""], ["DOESN'T BELIEVE IN IT", "Its next go does nothing.", 50, "\"You can't be bitten by an ALLEGATION.\""]]},
		{"n": "NOT THE SHERIFF", "c": "2a2a34", "hp": 26, "moves": [["SNEAK ATTACK", "Enormous. Or nothing.", 0, ""], ["PARKING TICKET", "A hit, and it misses a turn.", 51, "\"Forty gold. Payable at the desk.\""]]},
		{"n": "THE CHAIR", "c": "a8743a", "hp": 60, "moves": [["BE SAT ON", "One of us gets a REAL rest.", 98, "\"Oh, that's lovely. That's lumbar.\""], ["BE A CHAIR", "It'll trip over him.", 6, "\"It never SAW him. It just thought, 'chair'.\""]]}]
	const BITES := {"badgers": ["The badger bites %s. It's not even angry. It's just thorough.", "The badger does paperwork at %s.", "The badger stands on %s's foot, and doesn't say sorry.", "The badger tells %s about its week."],
		"dragon": ["Mittens breathes fire on %s. It's more of a warm draft.", "Mittens CLAPS on %s. With the thumb.", "Mittens takes %s's tray out of the oven too early.", "Mittens looks at %s like a dad."]}
	var foe := "badgers"
	var foes: Array[Dictionary] = []
	var hp: Array[float] = []
	var who := 0
	var pick := 0
	var said := ""
	var wait := 0.0
	var state := "in"
	var hit := -1
	var hurt := -1
	var hop := 0.0
	var skip := 0
	var bite := 0
	var next: Callable

	func begin() -> void:
		foe = o.get("foe", "badgers")
		for h: Dictionary in HEROES: hp.append(float(h.hp))
		if foe == "badgers":
			for i in 3: foes.append({"n": ["BADGER", "OTHER BADGER", "BADGER'S MANAGER"][i], "hp": [14.0, 14.0, 20.0][i], "max": [14.0, 14.0, 20.0][i]})
		else: foes.append({"n": "MITTENS, EATER OF KINGS", "hp": 92.0, "max": 92.0})
		_say("Three badgers. One of them's got a clipboard." if foe == "badgers" else "Mittens. She's nine feet of flame-proof cotton.", func() -> void: state = "pick")

	func auto() -> void:
		end()

	func _say(w: String, then: Callable) -> void:
		said = w
		state = "say"
		wait = 0.7 + w.length() * 0.033
		next = then

	func step(dt: float) -> void:
		hop = maxf(0.0, hop - dt)
		if ended: return
		if state == "say":
			wait -= dt
			if wait <= 0.0:
				hit = -1
				hurt = -1
				next.call()

	func alive() -> int:
		for i in foes.size():
			if foes[i].hp > 0.0: return i
		return -1

	func _hurt(i: int, n: float) -> void:
		foes[i].hp = maxf(0.0, foes[i].hp - n)
		hit = i
		hop = 0.45
		Sound.play("bonk", -3.0, randf_range(0.9, 1.15))

	func move_at(i: int) -> Rect2: return Rect2(area.position + Vector2(34, 410 + i * 33), Vector2(812, 31))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5: return
		if state == "say":
			if Mini.pressed(e): wait = minf(wait, 0.05)
			return
		if state != "pick": return
		if e.is_action_pressed("g_up") or e.is_action_pressed("g_down"):
			pick = 1 - pick
			Sound.play("tick", -8.0)
		elif e is InputEventMouseMotion:
			for i in 2: if move_at(i).has_point(mouse_at(e)): pick = i
		elif e is InputEventMouseButton and not move_at(pick).has_point(mouse_at(e)): return
		elif Mini.pressed(e): _go(HEROES[who].moves[pick])

	func _go(m: Array) -> void:
		var k: int = m[2]
		var words: String = m[3]
		var at := alive()
		hop = 0.45
		match k:
			-5:
				for i in foes.size(): if foes[i].hp > 0.0: _hurt(i, 5 if foe == "badgers" else 8)
			99:
				for i in hp.size(): hp[i] = minf(HEROES[i].hp, hp[i] + 8)
				Sound.play("good")
			98:
				var low := 0
				for i in hp.size(): if hp[i] / HEROES[i].hp < hp[low] / HEROES[low].hp: low = i
				hp[low] = HEROES[low].hp
				Sound.play("good")
			50:
				skip = 1
				Sound.play("ding")
			51:
				skip = 1
				_hurt(at, 5)
			0:
				if randf() < Settings.by(0.7, 0.55):
					_hurt(at, 20)
					words = "\"From BEHIND! He says 'freeze' first, but STILL!\""
				else: words = "\"He trips on his own badge. It's very loud.\""
			_: _hurt(at, k + randi_range(-1, 3))
		if at >= 0 and foes[at].hp <= 0.0 and alive() >= 0: words += "  That's the %s down." % foes[at].n
		_say(words, _after)

	func _after() -> void:
		if alive() < 0:
			state = "won"
			said = "\"The badgers have asked for a meeting.\"" if foe == "badgers" else "\"Mittens is SINGED. She's angry. She's getting UP!\""
			Sound.play("win")
			end(1.0, 1.8)
			return
		pick = 0
		who += 1
		if who == 2 or who >= HEROES.size(): _bite.call_deferred() # they get two goes a round
		if who >= HEROES.size(): who = 0
		if state == "say" and said != "": state = "pick"

	func _bite() -> void:
		if skip > 0:
			skip -= 1
			_say(Fresh.of(["\"The badger's looking for its pen.\"", "\"It's thinking about what Brad said.\""]) if foe == "badgers" else "\"Mittens has gone a bit quiet.\"", func() -> void: state = "pick")
			return
		var i := randi() % HEROES.size()
		var n := randi_range(5, 9) if foe == "badgers" else randi_range(8, 13)
		n = int(n * Settings.by(0.67, 1.0))
		hp[i] -= n
		hurt = i
		var w: String = BITES[foe][bite % 4] % HEROES[i].n.capitalize()
		bite += 1
		Sound.play("thud", -4.0)
		if hp[i] <= 0.0:
			hp[i] = HEROES[i].hp * 0.5
			w = "%s is dead. ...No they're not. I've just decided. They've got half." % HEROES[i].n.capitalize()
			if i == 4: w = "The chair's BROKEN! ...It folds out. It was a folding chair. It's fine."
		_say(w, func() -> void: state = "pick")

	func hero(i: int, c: Vector2) -> void:
		var col := Color(HEROES[i].c)
		var skin := Color("ecc4aa")
		draw_circle(c + Vector2(0, 46), 26, Color(0, 0, 0, 0.25))
		if i == 4:
			bits.chair.stand(self, c + Vector2(0, 50))
			return
		var foot := c + Vector2(0, 47)
		match i:
			0:
				Dolls.draw(self, "The Stranger", foot, 0.86, {"face": 1.0, "right": c + Vector2(24, 4)})
				bits.sword.stand(self, c + Vector2(38, 16))
			1:
				bits.axe.stand(self, c + Vector2(38, 44))
				Dolls.draw(self, "Skullcrusher", foot, 0.86, {"face": 1.0, "right": c + Vector2(28, 14)})
			2:
				Dolls.draw(self, "Brad, level one", foot, 0.86, {"face": 1.0, "right": c + Vector2(28, 14)})
				bits.briefcase.stand(self, c + Vector2(31, 38))
			3: Dolls.draw(self, "Not The Sheriff", foot, 0.86, {"face": 1.0})

	func badger(c: Vector2, boss: bool) -> void:
		(bits.boss if boss else bits.badger).stand(self, c + Vector2(0, 48 + absf(sin(t * 3.0 + c.x)) * -3.0))

	func mitt(c: Vector2) -> void:
		bits.mitt.stand(self, c + Vector2(0, 106))
		for x: float in [-30.0, 26.0]: draw_circle(c + Vector2(x - 6 + sin(t * 2.0) * 4, -62), 9, Color.BLACK)
		if hurt >= 0 and foe == "dragon":
			for i in 14: draw_circle(c + Vector2(-90 - i * 22 - fmod(t * 200, 22), 0 + sin(i * 1.7 + t * 9) * (4 + i * 2.5)), 8 + i * 1.7, [Color("ffd84a", 0.8), Color("ff8a2a", 0.75), Color("ff4a2a", 0.65)][i % 3])

	var table: Scenery
	var bits := {}

	func _table() -> void: # it's all going on on top of one
		table = Scenery.new(self, Vector2(840, 304), 184, {"tilt": 30.0, "sky": Color("2a3a34") if foe == "badgers" else Color("3a2430")})
		table.m.box(table.wall_at(420, 60, -1.4), Vector3(13, 7, 0.1), Color("4a6a5a") if foe == "badgers" else Color("5a3a48"), 8)
		table.ground(Color("9a6a40"), 1, 1.2)
		if foe == "badgers": # the forest
			for i in 11:
				var at := table.floor_at(16 + i * 82, 178 - (i % 2) * 14)
				var c := Color("e8b83a").darkened((i % 3) * 0.12)
				table.m.cyl(at, 0.15, 0.15, 0.16, Color("e88a9a"), 0, 0, 6).cyl(at + Vector3(0, 0.16, 0), 0.16, 0.16, 0.12, Color("b8bcc4"), 0, 0, 6).cyl(at + Vector3(0, 0.28, 0), 0.155, 0.155, 1.9, c, 0, 0, 6).cyl(at + Vector3(0, 2.18, 0), 0.155, 0.03, 0.36, Color("e8d0a8"), 0, 0, 6).cyl(at + Vector3(0, 2.46, 0), 0.05, 0.0, 0.1, Color("2a2628"), 0, 0, 6)
		else: # books
			var x := 0.0
			for i in 17:
				var w := 0.5 + ((i * 37) % 30) / 90.0
				var tall := 1.8 + ((i * 53) % 60) / 90.0
				var c: Color = [Color("8a4a5a"), Color("4a5a8a"), Color("7a7a4a"), Color("5a7a6a"), Color("9a6a3a")][i % 5]
				table.m.soft(table.floor_at(0, 176) + Vector3(x + w / 2.0, tall / 2.0, -0.2), Vector3(w - 0.03, tall, 0.8), 0.04, c, 15).box(table.floor_at(0, 176) + Vector3(x + w / 2.0, tall * 0.76, 0.205), Vector3(w - 0.03, 0.07, 0.02), Color("d8b860")).box(table.floor_at(0, 176) + Vector3(x + w / 2.0, tall * 0.24, 0.205), Vector3(w - 0.03, 0.05, 0.02), Color("d8b860"))
				x += w
		for q: Array in [[474, 206, 0.24, "c83a44"], [500, 288, 0.2, "3a6ab8"]]: table.m.at(table.floor_at(q[0], q[1]) + Vector3(0, float(q[2]) / 2.0, 0), Vector3(0, 28, 0)).box(Vector3.ZERO, Vector3.ONE * float(q[2]), Color(q[3])).ball(Vector3(0, float(q[2]) / 2.0, 0), Vector3(0.04, 0.02, 0.04), Color.WHITE).at()
		var b := Kit.Mesher.new()
		var w_ := Color("a8743a")
		for q: Array in [[-0.26, -0.24, 1.26], [-0.26, 0.2, 0.44], [0.26, -0.24, 1.26], [0.26, 0.2, 0.44]]: b.bar(Vector3(q[0], 0, q[1]), Vector3(q[0], q[2], q[1]), 0.05, w_, 1)
		b.soft(Vector3(0, 0.52, 0), Vector3(0.68, 0.14, 0.6), 0.05, Color("b83a4a"), 15).box(Vector3(0, 1.14, -0.24), Vector3(0.62, 0.2, 0.06), w_.lightened(0.1), 1).box(Vector3(0, 0.8, -0.24), Vector3(0.62, 0.12, 0.06), w_.lightened(0.1), 1)
		for x: float in [-0.13, 0.13]: b.ball(Vector3(x, 1.14, -0.18), Vector3.ONE * 0.085, Color.WHITE, 0, 0.3).ball(Vector3(x + 0.03, 1.14, -0.1), Vector3.ONE * 0.035, Color.BLACK)
		var seat := Kit.show(b.done())
		seat.rotation_degrees.y = 24
		var all := Node3D.new()
		all.add_child(seat)
		bits.chair = Scenery.alone(self, all, Vector2(130, 120))
		bits.sword = Scenery.alone(self, Kit.show(Kit.Mesher.new().bar(Vector3(-0.24, 0.08, 0), Vector3(-0.13, 0.24, 0), 0.035, Color("5a3a24")).bar(Vector3(-0.24, 0.28, 0), Vector3(0.0, 0.14, 0), 0.035, Color("c8a040")).bar(Vector3(-0.12, 0.22, 0), Vector3(0.24, 0.78, 0), 0.05, Color("dfe8f0"), 0, 0.2, 4, 0.015).done()), Vector2(130, 80), {"tilt": 0.0})
		bits.axe = Scenery.alone(self, Kit.show(Kit.Mesher.new().bar(Vector3(-0.14, 0.0, 0), Vector3(-0.05, 1.06, 0), 0.04, Color("7a5432"), 1).soft(Vector3(0.1, 0.92, 0), Vector3(0.3, 0.36, 0.06), 0.03, Color("b8c0c8")).box(Vector3(0.26, 0.92, 0), Vector3(0.05, 0.46, 0.03), Color("e8f0f4"), 0, 0.1).done()), Vector2(130, 110), {"tilt": 0.0})
		bits.briefcase = Scenery.alone(self, Kit.show(Kit.Mesher.new().soft(Vector3(0, 0.15, 0), Vector3(0.42, 0.29, 0.14), 0.03, Color("5a3a24")).bar(Vector3(-0.08, 0.3, 0), Vector3(-0.08, 0.36, 0), 0.02, Color("3a2414")).bar(Vector3(0.08, 0.3, 0), Vector3(0.08, 0.36, 0), 0.02, Color("3a2414")).bar(Vector3(-0.08, 0.36, 0), Vector3(0.08, 0.36, 0), 0.02, Color("3a2414")).box(Vector3(0, 0.2, 0.08), Vector3(0.07, 0.05, 0.02), Color("d8b050")).done()), Vector2(130, 70), {"tilt": 0.0})
		for boss in 2:
			b = Kit.Mesher.new().ball(Vector3(0.14, 0.42, 0), Vector3(0.5, 0.38, 0.32), Color("6a6a72"), 15).ball(Vector3(0.36, 0.36, 0), Vector3(0.34, 0.32, 0.3), Color("5a5a62"), 15).ball(Vector3(-0.3, 0.58, 0.06), Vector3(0.28, 0.25, 0.24), Color("f0f0ee")).bar(Vector3(-0.4, 0.54, 0.1), Vector3(-0.62, 0.48, 0.14), 0.16, Color("f0f0ee"), 0, 0, 12, 0.08).ball(Vector3(-0.64, 0.49, 0.15), Vector3.ONE * 0.06, Color("1a1a20"))
			for z: float in [-0.09, 0.2]: b.bar(Vector3(-0.54, 0.56, z), Vector3(-0.14, 0.76, z + 0.02), 0.06, Color("22222a"), 0, 0, 8, 0.09)
			for z: float in [-0.12, 0.16]: b.ball(Vector3(-0.12, 0.82, z), Vector3(0.07, 0.08, 0.05), Color("22222a"))
			b.ball(Vector3(-0.38, 0.65, 0.255), Vector3.ONE * 0.045, Color.WHITE, 0, 0.5).ball(Vector3(-0.4, 0.65, 0.29), Vector3.ONE * 0.022, Color.BLACK)
			for x: float in [-0.12, 0.42]: for z: float in [-0.14, 0.16]: b.bar(Vector3(x, 0.24, z), Vector3(x, 0.05, z), 0.08, Color("22222a"))
			if boss: b.box(Vector3(-0.24, 0.24, 0.34), Vector3(0.36, 0.46, 0.03), Color("8a6a4a")).box(Vector3(-0.24, 0.23, 0.36), Vector3(0.28, 0.36, 0.02), Color.WHITE).box(Vector3(-0.24, 0.46, 0.36), Vector3(0.12, 0.05, 0.03), Color("b8bcc4")).bar(Vector3(0.02, 0.44, 0.3), Vector3(0.06, 0.12, 0.34), 0.05, Color("a83a32"))
			bits["boss" if boss else "badger"] = Scenery.alone(self, Kit.show(b.done()), Vector2(140, 100))
		if foe == "badgers": return
		var red := Color("c83a34") # the mitten
		b = Kit.Mesher.new().ball(Vector3(0, 2.05, 0), Vector3(1.02, 1.02, 0.5), red, 15, 0, 14, 28).soft(Vector3(0, 1.2, 0), Vector3(2.04, 1.76, 1.0), 0.3, red, 15).bar(Vector3(0.66, 0.66, 0.05), Vector3(1.14, 1.36, 0.05), 0.4, red, 15, 0, 16, 0.42).ball(Vector3(1.16, 1.42, 0.05), Vector3(0.42, 0.42, 0.4), red, 15)
		for i in 11: b.bar(Vector3(-1.0 + i * 0.2, 0.06, 0.1), Vector3(-1.0 + i * 0.2, 0.42, 0.1), 0.13, Color("f0e8d8"), 15, 0, 10).bar(Vector3(-1.0 + i * 0.2, 0.06, 0.42), Vector3(-1.0 + i * 0.2, 0.42, 0.42), 0.13, Color("f0e8d8"), 15, 0, 10)
		for x: float in [-0.4, 0.35]: b.ball(Vector3(x, 2.26, 0.42), Vector3(0.28, 0.28, 0.16), Color.WHITE, 0, 0.2)
		b.soft(Vector3(0, 1.5, 0.5), Vector3(1.56, 0.5, 0.06), 0.1, Color("4a0e12"))
		for i in 6:
			b.at(Vector3(-0.64 + i * 0.257, 1.74, 0.56), Vector3(0, 0, 180)).cyl(Vector3.ZERO, 0.12, 0.0, 0.25, Color.WHITE, 0, 0.1, 6).at()
			b.cyl(Vector3(-0.64 + i * 0.257, 1.27, 0.56), 0.12, 0.0, 0.22, Color.WHITE, 0, 0.1, 6)
		bits.mitt = Scenery.alone(self, Kit.show(b.done()), Vector2(270, 270), {"tilt": 4.0})

	func _draw() -> void:
		frame("BADGERS!" if foe == "badgers" else "MITTENS", "Up and down to choose. %s to do it." % Controls.key("use") if state == "pick" else "")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		if table == null: _table()
		table.show(self, r.position)
		for i in 5:
			var c := r.position + Vector2(66 + i * 82 + (i % 2) * 6, 196 + (i % 2) * 44)
			if state == "say" and hop > 0.0 and i == who and hurt < 0: c += Vector2(sin(hop / 0.45 * PI) * 46, -sin(hop / 0.45 * PI) * 20)
			if i == hurt: c += Vector2(sin(t * 60.0) * 5, 0)
			if state == "pick" and i == who: draw_colored_polygon(PackedVector2Array([c + Vector2(-9, -92 + sin(t * 6) * 4), c + Vector2(9, -92 + sin(t * 6) * 4), c + Vector2(0, -78 + sin(t * 6) * 4)]), UI.AMBER)
			hero(i, c)
			draw_rect(Rect2(c + Vector2(-30, 56), Vector2(60, 7)), Color(0, 0, 0, 0.5)); draw_rect(Rect2(c + Vector2(-30, 56), Vector2(60 * clampf(hp[i] / HEROES[i].hp, 0, 1), 7)), UI.GREEN if hp[i] > HEROES[i].hp * 0.35 else Color("ff7a5a"))
		for i in foes.size():
			var f := foes[i]
			var c := r.position + (Vector2(560 + i * 108, 190 + (i % 2) * 46) if foe == "badgers" else Vector2(670, 160))
			if i == hit: c += Vector2(sin(t * 60.0) * 7, 0)
			if f.hp > 0.0 or i == hit:
				if foe == "badgers": badger(c, i == 2)
				else: mitt(c)
			if f.hp > 0.0:
				var w := 76.0 if foe == "badgers" else 300.0
				var b := c + (Vector2(-w / 2, 58) if foe == "badgers" else Vector2(-w / 2, -148))
				draw_rect(Rect2(b, Vector2(w, 8)), Color(0, 0, 0, 0.5)); draw_rect(Rect2(b, Vector2(w * f.hp / f.max, 8)), Color("ff6a5a"))
		var box := Rect2(r.position + Vector2(0, 304), Vector2(840, 116))
		draw_rect(box, Color("0e1014")); draw_rect(box, UI.LINE, false, 2)
		if state == "pick":
			text(box.position + Vector2(20, 34), HEROES[who].n, 25, UI.AMBER, Kit.bold)
			for i in 2:
				var m: Array = HEROES[who].moves[i]
				var on := i == pick
				if on: draw_rect(move_at(i), Color(1, 1, 1, 0.09))
				text(box.position + Vector2(28, 70 + i * 33), ("> " if on else "  ") + m[0], 24, UI.GREEN if on else UI.TEXT, Kit.bold)
				text(box.position + Vector2(430, 70 + i * 33), m[1], 21, UI.TEXT if on else UI.DIM)
		else:
			draw_multiline_string(Kit.bold, box.position + Vector2(24, 46), said, HORIZONTAL_ALIGNMENT_LEFT, 790, 26, 3, UI.TEXT)

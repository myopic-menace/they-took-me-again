class_name Sim
extends RefCounted
## SPOILERS. None Of This Is Real: he tries on a headset, takes it off, and walks out into a town that isn't finished.
## It runs from the case "None Of This Is Real" (cases.gd), in the middle of whatever else he was doing, and then puts him back there.
## Steps work as in story.gd.

const ODD := ["sm_loop", "sm_tree", "sm_car", "sm_cow"]
const SLIDES := ["sm_s0", "sm_s1", "sm_s2", "sm_s3"]

var s: Story
var many: Array[Person] = []
var bulb: Node3D # on Mrs. Hendershot's porch
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


## Lines, noises ([null, "bonk"]) and things that happen ([func]).
func talk(lines: Array) -> void:
	g.lock()
	for l: Array in lines:
		if l[0] is Callable: await l[0].call()
		elif l[0] == null: Sound.play(l[1])
		else: await say(l[0], l[1])
	g.hush()
	g.loose()


func _put(who: String, x: float, z: float, turn: float, pose := "stand") -> Person:
	return g.place.person(who, x, z, turn, pose)


func folk() -> void:
	if G.place != "sim": return
	var id: String = s.now.id
	var p := g.place
	for n: String in p.folk.keys(): p.drop(n)
	g.stage.glitch = 1.0
	match id:
		"sm_out": pass
		"sm_street", "sm_corner":
			_put("Mrs. Hendershot", 17.0, 23.0, 0, "tee")
			_put("Wanda", 28.6, 21.0, 40, "tee")
			_put("Sheriff Buckley", 8.0, 24.2, 90, "tee")
			var j := _put("Jogging Man", 32.2, 26.2, 90)
			j.speed = 3.0
			_shake()
		"sm_back", "sm_duel":
			_put("Blorb", 57.6, 14.4, 60)
			_put("Dog, unfinished", 60.4, 15.8, 200)
			_put("Guard 2", 66.0, 9.0, 160, "tee")
			_put("Mom, version 1", 70.4, 13.6, 230, "tee")
			_put("Gus", 74.0, 17.0, 250, "asleep")
		"sm_options":
			p.unlock("sm_gate")
			_put("Blorb", 60.2, 30.4, 60)
			p.remove("sm_tutor")
	if id == "sm_options": _slides()


# ================================================================ a normal walk home

func _next_odd() -> String:
	for k: String in ODD:
		if not G.did(k): return {"sm_loop": "@Mrs. Hendershot"}.get(k, k)
	return "@Mrs. Hendershot"


func _odd(k: String) -> void:
	G.flags[k] = true
	var n := ODD.filter(func(q: String) -> bool: return G.did(q)).size()
	if n < ODD.size(): return
	g.lock()
	await g.wait(0.6)
	await say("Norb", "She's on a loop. The tree's a PLACEHOLDER. The car's stuck in the wall. The cow's on the roof, SIDEWAYS.")
	await say("Norb", "...")
	g.norb.pose = "lecture"
	await say("Norb", "I KNEW IT. It's a SIMULATION. The whole TOWN. I posted about this in 2009! I got one reply! It said \"ok\"!")
	g.norb.pose = "stand"
	await say("Norb", "I've got to get to the EDGE. There's always an edge. They never finish the CORNERS.")
	g.hush()
	g.loose()
	s.done("sm_knows")


func steps() -> Array:
	return [
	{"id": "sm_street", "aside": true, "no_cases": true, "place": "sim", "spot": "street", "turn": 0.0, "hour": 14.0, "title": ["PUDDING FALLS, 2 PM. PROBABLY.", "None Of This Is Real"], "goal": "Walk home like a normal person", "sub": "Something's off. I can't put my finger on it.", "at": _next_odd, "need": ["sm_knows"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			await g.wait(1.0)
			await say("Norb", "Well, that was GARBAGE. I took it off after four seconds.")
			await say("Norb", "\"A game about a man who lives in a basement.\" Who'd believe THAT? The hat was all wrong. He had no neck. He had too MUCH neck.")
			await say("Norb", "Fresh air. That's what I need. Real, honest, boring... huh.")
			await say("Norb", "Has the grass always been that GREEN?")
			g.hush()
			g.loose(),
		"on": {
			"@Mrs. Hendershot": func() -> void:
				var h: Person = g.place.folk["Mrs. Hendershot"]
				await talk([["Norb", "Mrs. Hendershot. You've got your arms out."], ["Mrs. Hendershot", "Nice weather we're having."], ["Norb", "Your porch light's on. It's two in the AFTERNOON."], ["Mrs. Hendershot", "Nice weather we're having."], ["Norb", "What's nine times SEVEN?"], ["Mrs. Hendershot", "Have you heard about the sewers?"], ["Norb", "...What ABOUT the sewers?"], [func() -> void:
					h.turn(h.rotation.y + PI)
					await g.wait(0.7)], ["Mrs. Hendershot", "Nice weather we're having."]])
				await _odd("sm_loop"),
			"sm_tree": func() -> void:
				await talk([["Norb", "\"TREE. ART TO COME.\" It's PINK. It's pink and black SQUARES."], ["Norb", "I leaned on it. I fell through. It's a tree, and I'm the one who's hollow."]])
				await _odd("sm_tree"),
			"sm_car": func() -> void:
				await talk([["Norb", "That car's in the wall. It's half IN the wall. It's shaking. It's TRYING."], ["Norb", "I've been there, buddy."]])
				await _odd("sm_car"),
			"sm_cow": func() -> void:
				await talk([["Norb", "There's a cow on the roof."], ["Norb", "That's normal. That's happened. She's SIDEWAYS, though."], [null, "moo"], ["Norb", "She's not even looking where she's FALLING."]])
				await _odd("sm_cow"),
			"@Wanda": func() -> void: await talk([["Wanda", "WANDA GREETING 3."], ["Norb", "...What did you say?"], ["Wanda", "WANDA GREETING 3. CHECK WITH KIRAN."]]),
			"@Sheriff Buckley": func() -> void: await talk([["Sheriff Buckley", "I'm the law in these parts. I'm the law in these parts. I'm the law in these parts."], ["Norb", "How MANY parts?"], ["Sheriff Buckley", "Swamp gas."], ["Norb", "Okay. That one's just HIM."]]),
			"@Jogging Man": func() -> void: await talk([["Norb", "He's jogging into a lamppost. He's not getting anywhere. He looks HAPPY."]])}},

	{"id": "sm_corner", "aside": true, "no_cases": true, "place": "sim", "back": "street", "goal": "Get out through the corner", "sub": "Where the fence meets the wall, by the mailbox. They never finish the corners.", "at": "sm_gap", "need": ["sm_through"],
		"cast": folk,
		"on": {"sm_gap": func() -> void:
			g.lock()
			await talk([["Norb", "There. A gap. The width of one PIXEL. I'm nine hundred pixels, easily. It's about the WIGGLE."], ["Mrs. Hendershot", "You can't get out that way, dear."], ["Norb", "...That's a THIRD line. You've only got two."], ["Mrs. Hendershot", "You're walking into a SHELF."], ["Norb", "They don't want me to leave. They've started IMPROVISING."]])
			await g.play(Wiggle.new())
			Sound.play("whoosh")
			g.stage.shake = 0.8
			await g.ui.fade(1.0, 0.3)
			await talk([["Norb", "I'm through! I'm in the wall! I'm... there's no FLOOR. Why's there no..."], [null, "scream"]])
			g.loose()
			s.done("sm_through"),
			"@Mrs. Hendershot": func() -> void: await talk([["Norb", "Nobody here is REAL. You're just saying what he told you to say."], ["Mrs. Hendershot", "Have you heard about the sewers?"], ["Norb", "I told YOU about the sewers. In 2011. You're quoting ME."], ["Mrs. Hendershot", "Nice weather we're having."], ["Norb", "...I'm losing an argument to a WEATHER report."]])}},

	{"id": "sm_back", "aside": true, "no_cases": true, "place": "sim", "spot": "back", "turn": 40.0, "goal": "Find somebody who's real", "sub": "Behind everything. It's all held up with STICKS.", "at": "@Blorb", "need": ["sm_blorb"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.norb.pose = "float"
			g.ui.fade(0.0, 0.6)
			await g.wait(1.0)
			g.norb.pose = "lie"
			Sound.play("thud")
			g.stage.shake = 0.4
			await g.wait(0.9)
			g.norb.pose = "stand"
			await say("Norb", "I'm BEHIND it. I'm behind the TOWN. The diner's got no back. The library's a DRAWING of a library.")
			await say("Norb", "I always said Maple Street was a front. I meant it as a METAPHOR.")
			g.hush()
			g.loose(),
		"on": {"@Blorb": _blorb,
			"@Dog, unfinished": func() -> void: await talk([["Norb", "Who's a good boy?"], ["Norb", "It's a box. It's a brown box, with \"DOG\" on it. ...It WAGGED."]]),
			"@Guard 2": func() -> void: await talk([["Guard 2", "I was going to be in the prison part."], ["Norb", "There's no prison part."], ["Guard 2", "Not any MORE there isn't."]]),
			"@Mom, version 1": func() -> void: await talk([["Mom, version 1", "HELLO SON. I AM MOTHER. EAT."], ["Norb", "...She's not RIGHT."], ["Mom, version 1", "MEATLOAF. MEATLOAF. MEATLOAF."], ["Norb", "She's not THAT wrong."]]),
			"@Gus": func() -> void: await talk([["Norb", "That's Gus. That's the real one. He's not a spare. He's just ASLEEP back here."], ["Gus", "...Mm? They needed the field."]])}},

	{"id": "sm_duel", "aside": true, "no_cases": true, "place": "sim", "back": "back", "goal": "Get past the Tutorial", "sub": "Blorb's right. It's floating in front of the door. It's got a face.", "at": "sm_tutor", "need": ["sm_won"],
		"cast": folk,
		"on": {"sm_tutor": _duel,
			"@Blorb": func() -> void: await talk([["Blorb", "Don't let it start on JUMPING. You'll be there all week."]])}},

	{"id": "sm_options", "aside": true, "no_cases": true, "place": "sim", "spot": "options", "turn": 180.0, "goal": "Try the sliders", "sub": "The Options Room. This is where it's all RUN from.", "at": func() -> String:
			for k: String in SLIDES:
				if not G.did(k): return k
			return "sm_quit", "need": ["sm_quitted"],
		"cast": folk,
		"run": func() -> void:
			g.ui.fade(0.0, 0.6)
			await g.wait(0.7)
			await talk([["Norb", "The OPTIONS room. The controls. The hand on the TILLER."], ["Blorb", "I'm not allowed in here. I touched \"Fog\" once. There was just fog. For a YEAR."]]),
		"on": {"sm_s0": _slide.bind(0), "sm_s1": _slide.bind(1), "sm_s2": _slide.bind(2), "sm_s3": _slide.bind(3), "sm_quit": _quit,
			"sm_norender": func() -> void: await talk([["Norb", "\"BINGO HALL. DO NOT RENDER. SHE ASKED ME NICELY. TUESDAY. N.P.\""], ["Norb", "There's a room they're HIDING. From ME. In my own SIMULATION. What's in a BINGO hall?"]]),
			"@Blorb": func() -> void: await talk([["Blorb", "If you ever see him. The one who makes it all. Tell him I'm still here."], ["Norb", "I'll tell him, Blorb."]])}},

	{"id": "sm_out", "aside": true, "no_cases": true, "place": "pudding", "spot": "circuit", "turn": 180.0, "hour": 23.0, "goal": "Ask Kiran if he's real", "sub": "Gently.", "at": "@Kiran", "need": ["sm_told"],
		"cast": func() -> void: _put("Kiran", 111.4, 28.5, 0),
		"run": func() -> void:
			g.lock()
			g.stage.glitch = 1.0
			g.norb.face_to(g.place.folk["Kiran"].position)
			g.norb.pose = "panic"
			g.ui.fade(0.0, 0.3)
			await g.wait(0.8)
			await say("Kiran", "Norb. NORB. Hold still, man. I'm taking it off.")
			Sound.play("pop")
			g.stage.glitch = 0.0
			g.norb.pose = "stand"
			await g.wait(0.9)
			await say("Norb", "...Kiran? Is it you? What's nine times SEVEN?")
			await say("Kiran", "Sixty... four?")
			await say("Norb", "It's REALLY you.")
			g.hush()
			g.loose(),
		"on": {"@Kiran": func() -> void:
			await talk([["Norb", "I took it OFF, Kiran. After four seconds. I took it off, and I walked out."], ["Kiran", "You took off your GLASSES, man."], ["Norb", "..."], ["Kiran", "You've been standing there for nine hours. I've had to dust around you. Mrs. Hendershot came in for batteries. She said you were walking into my shelf."], ["Norb", "That was HER? ...That was the third line."], ["Kiran", "And a lady tried to buy you."],
				["Norb", "How MUCH?"], ["Kiran", "Eleven dollars."], ["Norb", "...So it's all real. The town. The cows. The whole..."], ["Kiran", "I mean, I THINK so. How'd you like the game?"], ["Norb", "It's about a man who won't stop explaining things, and he gets on everybody's nerves."], ["Kiran", "Yeah."],
				["Norb", "It's not very REALISTIC."], ["Kiran", "..."], ["Kiran", "No. I'll fix that."], ["Norb", "You put a note on Mrs. Hendershot. About her porch light."], ["Kiran", "I just wrote down what it does, man. I drive home past it. It's on, and then you go in, and it's off."], ["Norb", "When WHO goes in?"], ["Kiran", "...It's eleven o'clock, Norb. Go look."], ["Norb", "Kiran. There's a guy in there. Behind everything. He's called Blorb. He's got no neck."], ["Kiran", "The first one? I thought I DELETED him."], ["Norb", "Put him in. Give him a hat. A GOOD one."], ["Kiran", "...Okay, man. Sure."]])
			s.done("sm_told")}},

	{"id": "sm_light", "aside": true, "no_cases": true, "place": "pudding", "back": "circuit", "hour": 23.1, "goal": "Look at Mrs. Hendershot's porch", "sub": "It's a loose bulb. It's a LOOSE BULB, and I can prove it.", "at": func() -> String: return "sm_home" if G.did("sm_saw") else "sm_porch", "need": ["sm_saw", "sm_proved"],
		"goals": [["sm_saw", "Look at Mrs. Hendershot's porch", "It's a loose bulb. It's a LOOSE BULB, and I can prove it.", "sm_porch"], ["sm_proved", "Go home, and shut the door", "Then open it again. That's how SCIENCE is done.", "sm_home"]],
		"verbs": {"sm_home": "Go in, and come out again"},
		"cast": func() -> void:
			if is_instance_valid(bulb): return
			var p := g.place
			bulb = p.put("hs_lamp", 30.3, 34.12, 0, {}, Places.u("sm_porch", "Mrs. Hendershot's porch light", "", {"reach": 2.0}))
			p.put("hs_mat", 11.5, 34.7, 0, {}, Places.u("sm_home", "My own front door", "", {"reach": 1.6}))
			p._mark_paths(),
		"on": {"sm_porch": func() -> void:
				if G.did("sm_saw"):
					g.bark("It's ON. I'm not touching it. I'm going to go home and be SCIENTIFIC.")
					return
				await talk([["Norb", "It's on. It's past eleven, and it's ON."], ["Norb", "One minute past ten, every night. I've never known what the MINUTE'S for. But some nights it's half past one. Some nights it's four."], ["Norb", "I know what I was doing on those nights. I was up on the roof, with a radio. That's NOTHING to do with it."], ["Norb", "I'll go in. I'll shut the door. And NOTHING will happen."]])
				s.done("sm_saw"),
			"sm_home": _in_and_out},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 1.0)
			if not g.robot:
				await g.ui.title("NONE OF THIS IS REAL", "Except The Cow. And One Bulb.", 2.8)
			bulb = null
			for id: String in ["sm_porch", "sm_home"]: g.place.remove(id)
			g.loose()
			s.come_back()}]


## In, and it goes out. Out, and it comes on. He has to do it more than once to be sure.
func _in_and_out() -> void:
	if not G.did("sm_saw"):
		g.bark("Not yet. I want to see that PORCH first.")
		return
	var n := int(G.flags.get("sm_tries", 0)) + 1
	G.flags["sm_tries"] = n
	g.lock()
	g.norb.position = g.place.nearest_free(g.place.spots.porch)
	Sound.play("door", -4.0)
	g.norb.visible = n == 3 # one foot
	g.cam(Vector3(25.0, 0, 35.0), 15.0)
	await g.wait(0.9)
	_bulb(false)
	await g.wait(1.0)
	g.norb.visible = true
	Sound.play("door", -6.0, 1.2)
	await g.wait(0.7)
	_bulb(true)
	await g.wait(0.7)
	match n:
		1: await say("Norb", "I went in, and it went out. I came out, and it came ON. That's a coincidence. Those happen.")
		2: await say("Norb", "Twice. Once is a bulb. Twice is a PATTERN.")
		_:
			await say("Norb", "I only put one FOOT in that time. It FLICKERED.")
			await say("Mrs. Hendershot", "NORBERT! In or OUT! I've got gnomes to turn in the morning!")
			await say("Norb", "...IN, Mrs. Hendershot!")
			await say("Mrs. Hendershot", "Then SHUT it! You're letting the night in!")
			g.norb.visible = false
			Sound.play("thud")
			await g.wait(1.4)
			_bulb(false)
			await g.wait(1.2)
			await say("Norb", "Fourteen years of notes on that light. It's a whole binder. And it's about ME.")
			await say("Norb", "I don't think I'll read it tonight.")
			await g.ui.fade(1.0, 0.8)
			g.norb.visible = true
	g.cam_back()
	g.hush()
	g.loose()
	if n >= 3: s.done("sm_proved")


func _bulb(on: bool) -> void:
	Sound.play("tick", 0.0, 1.0 if on else 0.8)
	if is_instance_valid(bulb): bulb.visible = on # there's nothing to see of it in the dark


func _blorb() -> void:
	if G.did("sm_blorb"):
		await talk([["Blorb", "It's just over there. It KNOWS you're here. It's got a tip."]])
		return
	g.lock()
	await talk([["Blorb", "You can see me? Nobody's supposed to see me. I'm not ticked."], ["Norb", "You're a CUBE. You're a cube, in MY hat."], ["Blorb", "I'm Blorb. I'm you. I'm the first one. They made me on a Tuesday, and then they had a better idea."], ["Norb", "...What was wrong with you?"],
		["Blorb", "They said nobody'd believe the hat."], ["Norb", "..."], ["Norb", "It's a great hat, Blorb."], ["Blorb", "I had a whole song. About a swamp."], ["Norb", "Who's in CHARGE here? Where do I go to turn it all OFF?"], ["Blorb", "The Options Room. Past the gate. But the Tutorial's on the door."],
		["Norb", "I'm not scared of a TUTORIAL."], ["Blorb", "It explains things. It doesn't stop. It doesn't even breathe. It once explained a door to me for six DAYS."], ["Norb", "..."], ["Norb", "Blorb. I've got eleven years' EXPERIENCE."]])
	g.loose()
	s.done("sm_blorb")


func _duel() -> void:
	g.lock()
	await g.walk(g.norb, Vector3(64.9, 0, 20.4), 2.0)
	g.norb.face_to(Vector3(62.5, 0, 21.4))
	await talk([["The Tutorial", "WELCOME! It looks like you're trying to WALK! Would you like some HELP with that?"], ["Norb", "No. Open the door."], ["The Tutorial", "Doors are a great way to go from ONE PLACE to ANOTHER PLACE! To open a door, first, find a DOOR!"], ["Norb", "I know what a door IS."], ["The Tutorial", "Did you KNOW? You can look at things by using your EYES!"],
		["Norb", "..."], [func() -> void:
			g.norb.pose = "lecture"
			await g.wait(0.6)], ["Norb", "Well, ACTUALLY."]])
	await g.play(Duel.new())
	g.norb.pose = "stand"
	await talk([["The Tutorial", "But... but that's... I had a TIP about that. I had it in a BOX."], ["Norb", "It's a \"tip\" if it's helpful. What you've got is a HABIT."], ["The Tutorial", "Do people... not LIKE it? When you explain things?"], ["Norb", "..."], ["Norb", "I'm going to need to sit down."], ["The Tutorial", "Sitting is a great way to..."], ["Norb", "Don't."], ["The Tutorial", "...The door's open."], [func() -> void:
			g.place.remove("sm_tutor")
			Sound.play("pop")
			await g.wait(0.5)]])
	g.loose()
	s.done("sm_won")


## The car's still trying.
func _shake() -> void:
	if not g.place.things.has("sm_car"): return
	var n: Node3D = g.place.things["sm_car"]["node"]
	var tw := n.create_tween().set_loops()
	tw.tween_property(n, "rotation:z", 0.05, 0.05)
	tw.tween_property(n, "rotation:z", -0.05, 0.05)
	tw.tween_property(n, "position:z", 16.75, 0.06)
	tw.tween_property(n, "position:z", 16.9, 0.06)


func _slides() -> void:
	for i in 4:
		if i not in [1, 2] and G.did(SLIDES[i]): _knob(i, true)


func _knob(i: int, on: bool) -> void:
	var knob: Node3D = g.place.get_meta("knob%d" % i)
	var tw := g.create_tween()
	tw.tween_property(knob, "position:x", 1.0 if on else -1.0, 0.5)


func _slide(i: int) -> void:
	if G.did(SLIDES[i]):
		g.bark("I'm not touching that one again.")
		return
	g.lock()
	g.norb.pose = "hold"
	Sound.play("clunk")
	_knob(i, true)
	await g.wait(0.6)
	g.norb.pose = "stand"
	match i:
		0:
			await say("Norb", "\"MOM VOLUME.\" It's at three. I'll put it up. She's always so far AWAY.")
			g.stage.shake = 1.2
			await say("Mom", "NORBERT! ARE YOU WARM ENOUGH! HAVE YOU EATEN! ARE YOU WEARING THE GOOD SOCKS!")
			await say("Norb", "TOO MUCH! TOO MUCH MOM! ...How's she that loud on THREE?")
		1:
			await say("Norb", "\"BEING RIGHT.\" It's at two PERCENT. I knew it. I KNEW somebody was holding me back.")
			g.stage.shake = 0.5
			Sound.play("ding")
			await talk([["Norb", "There. A hundred. Blorb! The moon's a LID."], ["Blorb", "It is."], ["Norb", "...Pigeons run on batteries."], ["Blorb", "Two each."], ["Norb", "They put something in the TENDERS."], ["Blorb", "They do. It's love."],
				["Norb", "..."], ["Norb", "Aren't you going to ARGUE?"], ["Blorb", "You're right. I should."], ["Norb", "I hadn't finished! I've got a PAMPHLET! There's a DIAGRAM!"], ["Blorb", "I don't need it. You're right."]])
			await say("Norb", "...Put it back. Put it back to two. I've got nothing to DO in here.")
			Sound.play("clunk")
			_knob(1, false)
		2:
			await say("Norb", "\"NUMBER OF NORBS.\" It's set to one. Well. That's a WASTE.")
			for k in 9:
				var a := k * TAU / 9.0
				var q := Person.make("Norb %d" % (k + 2), Game.norb_look())
				q.position = g.place.nearest_free(g.norb.position + Vector3(cos(a) * 2.6, 0, sin(a) * 2.2))
				g.place.add_child(q)
				q.face_to(g.norb.position)
				many.append(q)
				Sound.play("pop", -5.0, 0.8 + k * 0.08)
				await g.wait(0.13)
			await say("Norb", "FINALLY. Some decent CONVERSATION.")
			for q in many: q.pose = "lecture"
			await say("Norbs", "Well, ACTUALLY...")
			await g.wait(0.5)
			await say("Norb", "...Is this what it's LIKE?")
			Sound.play("whoosh")
			for q in many: q.queue_free()
			many.clear()
			_knob(2, false)
			await say("Norb", "One's plenty. One's a LOT.")
		3:
			await say("Norb", "\"DIFFICULTY.\" It's all the way up. It's been all the way up the WHOLE TIME.")
			await say("Norb", "...")
			await say("Norb", "That explains so MUCH.")
			await say("Norb", "I've put it to \"Medium\". Let's not go mad.")
	g.hush()
	g.loose()
	G.flags[SLIDES[i]] = true
	Sound.play("item", -5.0)


func _quit() -> void:
	for k: String in SLIDES:
		if not G.did(k):
			g.bark("\"QUIT.\" Not yet. I've got SETTINGS to look at.")
			return
	g.lock()
	await talk([["Norb", "\"QUIT.\" It's a big red button. It's just... there."], ["Norb", "If I press it, what's on the other SIDE? What if there's nothing? What if I'm a brain, in a JAR? What if it's not even a good JAR?"], ["Blorb", "I've got the notes. He writes one down for everybody, before he makes them. Do you want to hear one?"], ["Blorb", "\"MRS. HENDERSHOT. LIKES: gnomes. PORCH LIGHT: off at 10:01. Stays on if he's still out.\""], ["Norb", "If WHO'S still out?"], ["Blorb", "It just says \"he\". It's on now."],
		["Norb", "That light's a SIGNAL. I've got a binder about that light. Fourteen YEARS. I've never cracked it."], ["Norb", "...What kind of simulation knows something I DON'T?"], ["Blorb", "What did you have for dinner last night?"], ["Norb", "Meatloaf. It had the crispy bit. She always gives me the crispy bit."],
		["Blorb", "Nobody'd program that."], ["Norb", "..."], ["Norb", "No. They wouldn't, would they?"], ["Norb", "Thanks, Blorb."], [null, "clunk"]])
	await g.play(Saving.new())
	Sound.play("static")
	await g.ui.fade(1.0, 0.3, Color.WHITE)
	g.loose()
	s.done("sm_quitted")


# ================================================================ three small games

static func play(which: String) -> Mini:
	return {"wiggle": Wiggle, "duel": Duel, "saving": Saving}[which].new()


static func squares(m: Mini, r: Rect2, n: int, off: float) -> void:
	for i in n:
		var x := r.position.x + i * r.size.x / n
		m.draw_line(Vector2(x, r.position.y), Vector2(x, r.end.y), Color("1c4a3a"), 1)
	for i in int(n * r.size.y / r.size.x) + 1:
		var y := r.position.y + fposmod(i * r.size.x / n + off, r.size.y)
		m.draw_line(Vector2(r.position.x, y), Vector2(r.end.x, y), Color("1c4a3a"), 1)


class Wiggle extends Mini:
	## Left, right, left, right. It's how he gets into the bath.
	var k := 0.0
	var last := ""
	var tilt := 0.0
	var stuck := 0.0
	var said := "It's a matter of FAITH. And hips."
	var n := 0
	var gulps := [randf_range(0.24, 0.34), randf_range(0.5, 0.6), randf_range(0.78, 0.86)] # where it gets tight, and he has to breathe in
	var gulp := 0.0 # how long he's got to do it

	func matters() -> int: return 1

	func auto() -> void:
		end()

	func step(dt: float) -> void:
		tilt = lerpf(tilt, 0.0, 1.0 - exp(-dt * 7.0))
		stuck = maxf(0.0, stuck - dt)
		if gulp > 0.0:
			gulp -= dt
			if gulp <= 0.0: said = "I breathed OUT. That's the wrong WAY."
		elif not ended and not gulps.is_empty() and k > float(gulps[0]):
			gulps.pop_front()
			gulp = 1.7
			said = ""
			Sound.play("whoosh", -10.0, 1.3)
		if not ended and t > 0.6: k = maxf(0.0, k - dt * Settings.by(0.035, 0.06))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5: return
		if gulp > 0.0 and e.is_action_pressed("g_use"):
			gulp = 0.0
			k = minf(0.99, k + 0.09)
			said = ["In. IN. All of it. IN.", "I'm a PENCIL. I'm a very wide pencil.", "I haven't been this thin since THURSDAY."][gulps.size()]
			Sound.play("good", -6.0)
			poof(area.position + Vector2(320 + k * 240.0, 200), "SLIM!", UI.AMBER, 16)
			return
		var d := "l" if e.is_action_pressed("g_left") else "r" if e.is_action_pressed("g_right") else ""
		if e is InputEventMouseButton and e.pressed: d = "l" if e.button_index == MOUSE_BUTTON_LEFT else "r" if e.button_index == MOUSE_BUTTON_RIGHT else ""
		if d == "" or stuck > 0.0: return
		if d == last:
			stuck = 0.3
			said = ["Not the same side TWICE. I'm not a CRAB.", "Ow. That's a RIB. I've got a rib!", "I'm wedged. I'm wedged in REALITY."][n % 3]
			n += 1
			Sound.play("bonk", -10.0)
			return
		last = d
		tilt = -0.28 if d == "l" else 0.28
		k += 0.034
		Sound.play("squeak" if int(k * 30.0) % 4 == 0 else "tick", -10.0, 0.8 + k * 0.5)
		if k > 0.33 and k < 0.37: said = "My arm's through! I can feel the... it's just COLD."
		if k > 0.63 and k < 0.67: said = "The belly's the hard part. It's ALWAYS been the hard part."
		if k >= 1.0:
			said = "POP."
			Sound.play("pop")
			end(clampf(1.2 - t / 60.0, 0.4, 1.0), 0.5)

	func _draw() -> void:
		frame("THE CORNER", "Left, right, left, right. Wiggle.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("06100c"))
		Sim.squares(self, r, 24, 0.0)
		draw_rect(Rect2(r.position, Vector2(400, 420)), Color("6ac848"))
		for i in 6: draw_rect(Rect2(r.position + Vector2(0, i * 70), Vector2(400, 3)), Color("5ab83a"))
		var c := r.position + Vector2(300 + k * 240.0, 240)
		draw_set_transform(c, tilt, Vector2(1.0 - 0.25 * sin(k * PI), 1.0 + 0.12 * sin(k * PI)))
		for x: float in [-1.0, 1.0]: draw_rect(Rect2(x * 26 - 13, 80, 26, 56), Color("ecc4aa")); draw_rect(Rect2(x * 26 - 18, 130, 38, 14), Color("5a3c26"))
		draw_circle(Vector2(0, 40), 70, Color("5a6a7a")); draw_rect(Rect2(-72, -30, 144, 120), Color("2b2a30")); draw_rect(Rect2(-30, -30, 60, 110), Color("5a6a7a"))
		draw_circle(Vector2(0, -70), 42, Color("ecc4aa")); draw_circle(Vector2(0, -44), 30, Color("7a5434")); draw_circle(Vector2(0, -60), 28, Color("ecc4aa"))
		for x: float in [-1.0, 1.0]: draw_circle(Vector2(x * 16, -74), 12, Color.WHITE); draw_circle(Vector2(x * 16 + 4, -74), 4, Color.BLACK); draw_arc(Vector2(x * 16, -74), 12, 0, TAU, 16, Color("20202a"), 3)
		if not Worn.on(self, Vector2(0, -102), 124): draw_rect(Rect2(-62, -112, 124, 10), Color("2c2a32")); draw_rect(Rect2(-36, -150, 72, 40), Color("2c2a32")); draw_rect(Rect2(-36, -120, 72, 9), Color("8a2f36"))
		draw_set_transform(Vector2.ZERO)
		draw_rect(Rect2(r.position + Vector2(400, 0), Vector2(26, 420)), Color("c85a4a"))
		for i in 21: draw_rect(Rect2(r.position + Vector2(400 + (i % 2) * 13, i * 20), Vector2(12, 18)), Color("b84a3c"))
		draw_rect(Rect2(r.position + Vector2(426, 0), Vector2(3, 420)), Color("5affb8"))
		for i in 26: # bits of him, coming through as numbers
			if i > k * 26.0: break
			text(r.position + Vector2(450 + (i * 67) % 340, 90 + (i * 41 + int(t * 60.0)) % 310), str((i * 7 + int(t * 6.0)) % 10), 24, Color("5affb8", 0.8), Kit.bold)
		bar(r.position + Vector2(20, 14), 800, k, UI.GREEN)
		draw_rect(Rect2(r.position + Vector2(130, 380), Vector2(580, 34)), Color(0, 0, 0, 0.75))
		middle(r.position + Vector2(420, 404), said if gulp <= 0.0 else "It's TIGHT. %s: breathe in!" % Controls.key("use"), 22, UI.TEXT if gulp <= 0.0 else UI.AMBER, Kit.ui if gulp <= 0.0 else Kit.bold)


class Duel extends Mini:
	## It explains. He explains back. One of them is going to have to stop.
	const TIPS := [["\"To JUMP, press the JUMP button!\"", ["Okay! Thanks!", "Well, ACTUALLY, nobody over thirty JUMPS. It's a controlled STEP.", "How high?"], 1, "It BLINKED."],
		["\"Water is WET! Try not to DROWN!\"", ["Good tip!", "I can't swim.", "Well, ACTUALLY, water isn't wet. It makes OTHER things wet. I've got a pamphlet."], 2, "It's shaking. You brought a PAMPHLET."],
		["\"Talk to people to make FRIENDS!\"", ["Well, ACTUALLY, that's never once worked. I've got DATA.", "Really? How?", "...Do you want to be friends?"], 0, "That one hurt BOTH of you."],
		["\"Eat FOOD to get HEALTH! Yum!\"", ["Yum!", "Well, ACTUALLY, it's a tender. It's not \"food\". It's a FOUNDATION.", "What about nuggets?"], 1, "\"Nuggets\" would've been the end of you."],
		["\"If you are STUCK, ask for a HINT!\"", ["Can I have a hint?", "Is this a trick?", "Well, ACTUALLY. I've never been stuck. I've been EARLY."], 2, "It's got no tips left. It's just a BOX now."]]
	var round_ := 0
	var pick := 0
	var mine := 1.0
	var its := 1.0
	var left := 9.0
	var wait := 0.0
	var said := ""
	var hurt := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end()

	func step(dt: float) -> void:
		hurt = maxf(0.0, hurt - dt * 2.0)
		if ended or t < 0.6: return
		if wait > 0.0:
			wait -= dt
			if wait <= 0.0:
				said = ""
				left = 9.0
				pick = 0
				if its <= 0.01: end(clampf(0.4 + mine * 0.6, 0.3, 1.0))
			return
		left -= dt * Settings.by(0.6, 1.0)
		if left <= 0.0: answer(-1)

	func answer(i: int) -> void:
		if wait > 0.0 or ended: return
		wait = 2.2
		if i == TIPS[round_][2]:
			its -= 0.2
			said = TIPS[round_][3]
			hurt = 1.0
			round_ = mini(round_ + 1, TIPS.size() - 1) if its > 0.01 else round_
			Sound.play("good", -4.0)
		else:
			mine = maxf(0.1, mine - 0.18)
			said = "Too SLOW. It's explained it AGAIN. With a diagram." if i < 0 else "It LIKED that. It's got BIGGER."
			Sound.play("bad", -6.0)

	func box(i: int) -> Rect2:
		return Rect2(area.position + Vector2(150, 300 + i * 52), Vector2(580, 44))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6: return
		if e.is_action_pressed("g_up"): pick = (pick + 2) % 3
		elif e.is_action_pressed("g_down"): pick = (pick + 1) % 3
		elif e.is_action_pressed("g_use"): answer(pick)
		elif e is InputEventMouse:
			for i in 3:
				if box(i).has_point(mouse_at(e)):
					pick = i
					if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: answer(i)

	func _draw() -> void:
		frame("NORB  VS.  THE TUTORIAL", "Up and down choose. %s explains." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("0a1420"))
		Sim.squares(self, r, 28, t * 12.0)
		text(r.position + Vector2(20, 30), "NORB", 22, UI.GREEN, Kit.bold); bar(r.position + Vector2(20, 38), 300, mine, UI.GREEN)
		text(r.position + Vector2(610, 30), "THE TUTORIAL", 22, UI.AMBER, Kit.bold); bar(r.position + Vector2(520, 38), 300, its, UI.AMBER)
		var c := r.position + Vector2(690 + sin(t * 40.0) * 8.0 * hurt, 135 + sin(t * 2.0) * 7)
		var k := 1.0 + (1.0 - mine) * 0.35
		draw_rect(Rect2(c - Vector2(52, 52) * k, Vector2(104, 104) * k), Color("ffc83a") if hurt < 0.3 else Color("ff7a5a")); draw_rect(Rect2(c - Vector2(52, 52) * k, Vector2(104, 104) * k), Color("a86a10"), false, 5)
		for x: float in [-1.0, 1.0]: draw_circle(c + Vector2(x * 22, -10), 13, Color.WHITE); draw_circle(c + Vector2(x * 22 - 5, -9), 5, Color.BLACK)
		if hurt > 0.0 or its < 0.3: draw_arc(c + Vector2(0, 36), 16, PI, TAU, 12, Color("5a2a10"), 5)
		else: draw_arc(c + Vector2(0, 14), 20, 0.2, PI - 0.2, 12, Color("5a2a10"), 5)
		var n := r.position + Vector2(108, 238)
		Noir.man(self, n, 1.25, Color("2b2a30")); draw_circle(n + Vector2(0, -122), 15, Color("ecc4aa")); draw_line(n + Vector2(16, -98), n + Vector2(48, -140 + sin(t * 9.0) * 6), Color("2b2a30"), 11); draw_line(n + Vector2(48, -140 + sin(t * 9.0) * 6), n + Vector2(50, -160 + sin(t * 9.0) * 6), Color("ecc4aa"), 6)
		draw_rect(Rect2(r.position + Vector2(190, 84), Vector2(400, 74)), Color("fff4c8")); draw_colored_polygon(PackedVector2Array([r.position + Vector2(588, 108), r.position + Vector2(628, 122), r.position + Vector2(588, 136)]), Color("fff4c8"))
		middle(r.position + Vector2(390, 128), TIPS[round_][0] if said == "" else "\"...\"", 20, Color("3a2a10"))
		if said != "":
			draw_rect(Rect2(r.position + Vector2(110, 270), Vector2(620, 60)), Color(0, 0, 0, 0.8))
			middle(r.position + Vector2(420, 308), said, 24, UI.AMBER)
			return
		bar(r.position + Vector2(190, 168), 400, left / 9.0, Color("c8c8c0"))
		for i in 3:
			var b := box(i)
			draw_rect(b, Color("2a4a3e") if i == pick else Color("16222a")); draw_rect(b, UI.GREEN if i == pick else UI.LINE, false, 2)
			middle(b.get_center() + Vector2(0, 7), TIPS[round_][1][i], 20, UI.TEXT if i == pick else UI.DIM)


class Saving extends Mini:
	## Don't turn it off. Don't touch it. Don't even LOOK at it.
	const SAYS := [[0.0, "SAVING NORB..."], [0.12, "Folding coat..."], [0.24, "Counting tenders eaten... still counting..."], [0.4, "ERROR: opinion too large"], [0.5, "Making opinion smaller..."], [0.58, "Opinion has grown."], [0.7, "Leaving opinion behind..."], [0.8, "He's gone back for it."], [0.9, "Almost there. Do NOT touch anything."], [0.99, "99%... 99%... 99%..."]]
	var k := 0.0
	var poke := 0
	var jolt := 0.0
	var stop := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end()

	func step(dt: float) -> void:
		jolt = maxf(0.0, jolt - dt)
		if ended or t < 0.6: return
		if jolt <= 0.0:
			if k < 0.99: k = minf(0.99, k + dt * (0.055 if fmod(t, 3.0) > 0.8 else 0.0))
			else: stop += dt
		if stop > 3.2:
			k = 1.0
			Sound.play("ding")
			end(clampf(1.0 - poke * 0.1, 0.3, 1.0), 0.8)

	func _input(e: InputEvent) -> void:
		if ended or t < 1.2 or jolt > 0.0 or not Mini.pressed(e): return
		poke += 1
		jolt = 1.4
		k = maxf(0.0, k - 0.07)
		stop = 0.0
		Sound.play("bad", -6.0)

	func _draw() -> void:
		frame("DO NOT TURN OFF THE NORB", "Don't press anything. ANYTHING.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("0a1420"))
		Sim.squares(self, r, 28, t * 20.0)
		var c := r.position + Vector2(420, 130)
		for i in 8: draw_circle(c + Vector2.from_angle(i * TAU / 8 + floorf(t * 8.0) * TAU / 8) * 46, 5.0 + i, Color("5affb8", 0.15 + i * 0.11))
		draw_rect(Rect2(c + Vector2(-24, -4), Vector2(48, 7)), Color("2c2a32").lightened(0.2)); draw_rect(Rect2(c + Vector2(-14, -20), Vector2(28, 18)), Color("2c2a32").lightened(0.2)); draw_rect(Rect2(c + Vector2(-14, -8), Vector2(28, 5)), Color("c83a42"))
		draw_rect(Rect2(r.position + Vector2(120, 230), Vector2(600, 34)), Color("16222a")); draw_rect(Rect2(r.position + Vector2(124, 234), Vector2(592 * k, 26)), Color("5affb8")); draw_rect(Rect2(r.position + Vector2(120, 230), Vector2(600, 34)), Color("5affb8"), false, 2)
		var w: String = SAYS[0][1]
		for q: Array in SAYS:
			if k >= q[0]: w = q[1]
		if jolt > 0.0: w = ["I SAID don't. It's lost your left ELBOW.", "It's started again. It's lost 1997.", "Hands. In. POCKETS."][(poke - 1) % 3]
		middle(r.position + Vector2(420, 312), w, 25, Color("ff8a7a") if jolt > 0.0 else UI.TEXT)
		middle(r.position + Vector2(420, 352), "%d%%" % int(k * 100.0), 25, Color("5affb8"), Kit.bold)

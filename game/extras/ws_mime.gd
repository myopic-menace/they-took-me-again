class_name WsMime
extends RefCounted
## The Mime's new act. SPOILERS: docs/spoilers/mime-SPOILERS.md
## Up on the roof, once he's given back the aerial, he'd like somebody to try things out on. Six at a time: he does it,
## and Norb has to say what it is. The quicker, the better. He can't help saying something afterwards.
##
## Extras.box("mime"): shows, best (stars), got_<id> (guessed), last (the finale's done).

const FACTS := ["A mime can talk. He's just winning.", ["@The Mime", "I'll do the talking. That's how this works. That's how it's ALWAYS worked."]]
const WHO := "The Mime, off duty"
const BOX := "He's trapped in a box"
## which, what it is, what it isn't, and what he says when he's allowed to
const ACTS := [
	["fish", "Fishing, and it's a small one", ["Flying a kite", "Ringing a very big bell"], "I threw it back. Did you see? I always throw it back. He's got a family."],
	["drive", "Stuck in traffic", ["Playing the piano", "A captain, at the wheel"], "Forty minutes, for a cone! I got out and I SPOKE to the cone."],
	["row", "Rowing a boat", ["Doing his sit ups", "Pulling up a carrot"], "And I'm facing backwards! You never see where you're going! It's the only sport that's like life."],
	["sweep", "Sweeping up", ["Playing golf", "Stirring a big pot"], "My mother swept. She talked the whole time she swept. That's the BRUSH talking."],
	["paint", "Painting a wall", ["Waving at a ship", "Petting a giraffe"], "It's magnolia. I wanted to do it in red, but you can't always tell with an audience."],
	["weights", "Lifting something heavy, once", ["Putting a hat on a shelf", "Asking a cloud a question"], "I really did put my back out. For art. Is there anything on my back? Is it still there?"],
	["teeth", "Brushing his teeth", ["Playing the harmonica", "Eating a kebab"], "Two whole minutes, and you can't TALK! It's the worst two minutes of my day!"],
	["bee", "There's a bee", ["He's lost a contact lens", "He's conducting a band"], "It was a REAL bee. I hadn't started yet. I was going to do a teapot."],
	["ladder", "Going up a ladder", ["Climbing out of a well", "Swimming, but upward"], "I learned that one off the man over there. He's very good. He's only got the one direction."],
	["corn", "Corn on the cob", ["Playing the flute", "Telling a mouse a secret"], "BUTTER! All down my wrist! I could feel it! Did you feel it?"],
	["drums", "Playing the drums", ["Chopping a lot of carrots", "Knocking on two doors"], "People complained about the noise. There WASN'T any! That's how good it was!"],
	["violin", "Playing the violin", ["Sawing his own arm off", "Putting on a long glove"], "That was the sad one. I did the happy one once, and everybody asked what was wrong."],
	["window", "Cleaning a window", [BOX, "Stopping the traffic"], "Everybody says box! I put a little squeak in for you. Could you hear my squeak?"],
	["umbrella", "An umbrella, in a wind", ["Hailing a cab", "Holding on to a balloon"], "I lost it. It went over the Gulp 'n' Go. It was my good one."],
	["dog", "Walking a big dog", ["Water skiing", "Opening a stuck door"], "His name's Philippe. He isn't there. He's never once been there, and I still miss him on weekends."],
	["jar", "A jar that won't open", ["Wringing out a sock", "Giving a snake a hug"], "And then somebody ELSE does it, first go, and they say \"you must've loosened it\". I did loosen it!"],
	["bowl", "Bowling, badly", ["Letting a cat out", "Feeding a duck"], "Straight in the gutter! We're right above it, you know. I can hear them being better than me."],
	["baby", "Getting a baby to sleep", ["Carrying the shopping", "Polishing a trophy"], "Shh. SHH! ...Sorry. I got carried away. Don't wake him. He's got my eyes."],
	["selfie", "Taking a picture of himself", ["Changing a light bulb", "Asking to leave the room"], "Did you get who it was? It's Brad. I did it for Brad. He took a picture of it."],
	["push", "Pushing a car", ["Leaning on a wall", BOX], "It was the handbrake. It's always the handbrake. I got to the bottom of the hill before I looked."],
	["swim", "Swimming", ["Looking for his glasses", "Fighting off a goose"], "I'm wet through. In here. In my head. Have you got a towel? You don't have to have a towel. Just do the towel."],
	["rope", "A tightrope", ["He's a plane", "Measuring a sofa"], "I did that one on the plank. For real. I told the plank everything. The plank took it very well."],
	["juggle", "Juggling", ["Weighing two melons", "A hot potato"], "Three! THREE of them! I can only do two with real ones."],
	["box", BOX, ["Cleaning a window", "Feeling for a light switch"], "It IS the box! It was finally the box! Oh, I've waited so long for somebody to be right!"]]
const HATS := [["wm_nohat", "The Invisible Trilby", "It's there. I can feel the brim. It's felt. I can feel the felt.", "won"]]
const MEDALS := {"wm_all": ["A Good Audience", "He sat through all of it. And he KNEW what it was.", "Guess everything the Mime can do, up on the roof."]}


static func at(k: String) -> int:
	return int(Extras.box("mime").get(k, 0))


static func put(k: String, n := 1) -> void:
	Extras.box("mime")[k] = n


static func got() -> int:
	return ACTS.filter(func(q: Array) -> bool: return at("got_" + q[0]) > 0).size()


static func medal(id: String) -> bool:
	return id == "wm_all" and at("last") > 0


static func of(id: String) -> Array:
	for q: Array in ACTS:
		if q[0] == id: return q
	return []


## Tonight's six: the ones Norb hasn't got yet come first, and the box is kept till late.
static func bill() -> Array:
	var new: Array = ACTS.filter(func(q: Array) -> bool: return at("got_" + q[0]) == 0 and q[0] != "box").map(func(q: Array) -> String: return q[0])
	var old: Array = ACTS.filter(func(q: Array) -> bool: return at("got_" + q[0]) > 0).map(func(q: Array) -> String: return q[0])
	new.shuffle()
	old.shuffle()
	if at("got_box") == 0 and new.size() < 6: new.append("box")
	var l: Array = (new + old).slice(0, 6)
	if l.size() < 6: l.append("box")
	return l


## When he's talked to, after the aerial. True if there was a show.
static func offer(s: Story) -> bool:
	var g := s.g
	if at("shows") == 0:
		await Workshop.say(s, [[WHO, "You're BACK! Sit there. No, there. I've got new ones. I've got twenty four. I've had nobody to try them on, except the kettle, and it's had enough."], ["Norb", "Twenty four?"], [WHO, "Six at a time. I do it, you say what it is. If you're quick, I know it's good. If you say \"box\", I'll cry, but only on the inside. That's where I keep it."]])
	elif at("last") == 0 and got() == ACTS.size():
		await _last(s)
		return true
	var i := await Workshop.choose(s, ["Watch the act.", "Just say hello."])
	if i != 0: return false
	var m := Show.new({"bill": bill()})
	var stars := int(await g.play(m))
	stars = g.fair(stars)
	put("shows", at("shows") + 1)
	G.points += maxi(0, stars - at("best")) # once for each star, so the act isn't a job
	put("best", maxi(at("best"), stars))
	G.nerve = 1.0
	Sound.play("cheer" if stars > 1 else "clunk")
	await Workshop.say(s, [[WHO, ["You got THREE of them wrong. That's not you, that's me. It's me. Is it my elbows? It's my elbows.", "You got there! I could see you getting there. It was like watching somebody park.", "Oh, you're good. Did you see my knees go? You did. You're looking right at my knees.", "You had it before I'd STARTED! I've never been so understood in my life! I'm going to have to go home and talk about it!"][stars]]])
	g.ui.toast("The act: " + ("%d stars" % stars if stars != 1 else "one star") if stars > 0 else "The act", "%d of %d acts" % [got(), ACTS.size()] if got() < ACTS.size() else "That's all of them. He's gone a bit quiet. Talk to him.", UI.GREEN if stars > 1 else UI.AMBER)
	G.save()
	return true


static func _last(s: Story) -> void:
	await Workshop.say(s, [[WHO, "That's all twenty four. You've seen all of it. Nobody's EVER seen all of it."], ["Norb", "Is there any more?"], [WHO, "..."], [WHO, "There's one. I don't do it in the park."]])
	await s.g.play(Show.new({"bill": ["norb"], "last": true}))
	await Workshop.say(s, [["Norb", "He's sat down. He's leaning forward. He's not doing anything."], ["Norb", "He's nodding. He's laughing. He's pointing at somebody. He's got his hands on his knees. He's not going anywhere."], ["Norb", "..."], ["Norb", "Is that ME?"], [WHO, "It's called \"Somebody Listening\"."], [WHO, "It's the hardest one there is. I couldn't get it right. I'd never seen it done."],
		["Norb", "..."], ["Norb", "I'm VERY good at it."], [WHO, "You are! You interrupted seventeen times, and I didn't mind ONE of them! Here. It's from the act. Put it on. It suits you. Watch the brim."]])
	put("last")
	await s._new_hat("wm_nohat")
	G.save()


static func play(w: String) -> Mini:
	if not w.begins_with("wm_"): return null
	return Show.new({"bill": [w.substr(3)], "still": true, "last": w == "wm_norb", "at": 2.0})


static func hat(which: String, _m: Kit.Mesher, _y: float) -> bool:
	return which == "wm_nohat" # there. Mind the brim


## Where everything on him is, so far into it: arms, elbows, legs, knees (left, right), hips, chest, head, how low, how far along.
static func pose(id: String, t: float) -> Dictionary:
	var a0 := Vector3(0, 0, -0.1)
	var a1 := Vector3(0, 0, 0.1)
	var f0 := Vector3(-0.15, 0, 0)
	var f1 := Vector3(-0.15, 0, 0)
	var l0 := Vector3(0, 0, -0.06)
	var l1 := Vector3(0, 0, 0.06)
	var s0 := Vector3.ZERO
	var s1 := Vector3.ZERO
	var tor := Vector3.ZERO
	var head := Vector3.ZERO
	var y := 0.0
	var x := 0.0
	var hips := Vector3.ZERO
	var w := sin(t * 5.0)
	match id:
		"fish": # over his shoulder, and out, and then he winds
			var c := fmod(t, 5.0)
			if c < 0.8:
				a1 = Vector3(-2.9, 0, 0.2); f1 = Vector3(-1.2, 0, 0); a0 = Vector3(-2.4, 0, 0.1); f0 = Vector3(-1.2, 0, 0); tor.x = -0.2
			elif c < 1.6:
				a1 = Vector3(-1.4, 0, 0); f1 = Vector3(-0.1, 0, 0); a0 = Vector3(-1.1, 0, 0.3); f0 = Vector3(-0.5, 0, 0); tor.x = 0.25
			else:
				a1 = Vector3(-1.1, 0, 0); f1 = Vector3(-0.7, 0, 0)
				a0 = Vector3(-0.8 + sin(t * 12.0) * 0.18, 0, 0.35); f0 = Vector3(-1.2 + cos(t * 12.0) * 0.3, 0, 0); tor.x = -0.1; head.x = 0.1
			if c > 4.2: # there he is. He's this big
				a0 = Vector3(-0.9, 0, 0.2); a1 = Vector3(-0.9, 0, -0.2); f0 = Vector3(-1.1, 0, 0); f1 = Vector3(-1.1, 0, 0); head.x = 0.4
		"drive":
			y = -0.26; l0.x = -1.5; l1.x = -1.5; s0.x = 1.3; s1.x = 1.3
			a0 = Vector3(-1.2 + w * 0.12, 0, 0.1); a1 = Vector3(-1.2 - w * 0.12, 0, -0.1); f0.x = -0.4; f1.x = -0.4
			var c := fmod(t, 4.0)
			if c > 2.2: # he leans on the horn, and then he leans out
				a1 = Vector3(-1.4 + sin(t * 22.0) * 0.12, 0, -0.35); f1.x = -0.1; head.x = -0.2
				if c > 3.0: a0 = Vector3(-2.2 + sin(t * 14.0) * 0.4, 0, -0.9); tor.z = -0.25; head.z = 0.2
		"row":
			y = -0.42; l0.x = -1.35; l1.x = -1.35; s0.x = 0.6; s1.x = 0.6
			var c := sin(t * 2.6)
			tor.x = c * 0.42; a0 = Vector3(-1.05 - c * 0.45, 0, 0.05); a1 = Vector3(-1.05 - c * 0.45, 0, -0.05); f0.x = -0.8 + c * 0.75; f1.x = -0.8 + c * 0.75
		"sweep":
			var c := sin(t * 3.4)
			tor = Vector3(0.3, c * 0.45, 0); a0 = Vector3(-0.95, 0, 0.3 + c * 0.2); a1 = Vector3(-0.55, 0, -0.35 + c * 0.2); f0.x = -0.7; f1.x = -0.5; head.x = 0.35; x = c * 0.12
		"paint":
			var c := sin(t * 2.6)
			a1 = Vector3(-1.75 - c * 0.85, 0, 0.0); f1.x = -0.35 + c * 0.25; head.x = -c * 0.35; a0 = Vector3(-0.5, 0, -0.1); f0.x = -1.0
			x = floorf(fmod(t, 7.0) / 2.42) * 0.2 - 0.2
		"weights":
			var c := fmod(t, 6.0)
			if c < 1.4:
				y = -0.27; l0 = Vector3(-1.2, 0, -0.35); l1 = Vector3(-1.2, 0, 0.35); s0.x = 1.7; s1.x = 1.7; tor.x = 0.7; a0 = Vector3(-0.9, 0, -0.3); a1 = Vector3(-0.9, 0, 0.3); f0.x = 0.0; f1.x = 0.0
			elif c < 2.8:
				var shake := sin(t * 34.0) * 0.04
				y = -0.03; l0.z = -0.3; l1.z = 0.3; a0 = Vector3(-0.8, 0, -0.5 + shake); a1 = Vector3(-0.8, 0, 0.5 + shake); f0.x = -2.2; f1.x = -2.2; head.x = -0.2
			elif c < 4.8:
				var shake := sin(t * 38.0) * 0.07
				l0.z = -0.3; l1.z = 0.3; a0 = Vector3(-2.95, 0, -0.35 + shake); a1 = Vector3(-2.95, 0, 0.35 + shake); f0.x = 0.0; f1.x = 0.0; tor.z = shake; head.x = -0.3
			else: # ow
				tor.x = 0.7; a0 = Vector3(0.6, 0, 0.1); f0 = Vector3(-1.0, 0, 0.7); a1 = Vector3(0.5, 0, -0.1); f1 = Vector3(-1.0, 0, -0.7); head.x = -0.3
		"teeth":
			var c := fmod(t, 5.0)
			a0 = Vector3(-0.2, 0, -0.1)
			if c < 3.6: a1 = Vector3(-1.15, 0, 0.12 + sin(t * 19.0) * 0.14); f1 = Vector3(-1.95, 0, -0.78); head.y = sin(t * 19.0) * 0.05
			elif c < 4.3: head.x = -0.6; a1 = Vector3(-1.4, 0, 0.1); f1.x = -1.6
			else: tor.x = 0.7; head.x = 0.4
		"bee":
			var c := fmod(t, 4.4)
			head = Vector3(-0.2 + sin(t * 3.1) * 0.3, sin(t * 2.3) * 0.9, 0)
			if c > 1.8 and c < 3.4:
				a0 = Vector3(-2.2 + sin(t * 17.0) * 0.8, 0, -0.4 + sin(t * 11.0) * 0.5); a1 = Vector3(-2.0 + cos(t * 15.0) * 0.8, 0, 0.4 + sin(t * 13.0) * 0.5); f0.x = -0.9; f1.x = -0.9; x = sin(t * 9.0) * 0.12
				l0.x = sin(t * 12.0) * 0.4; l1.x = -l0.x
			elif c >= 3.4: a0 = Vector3(-1.8, 0, 0.5); f0.x = -2.2; tor.x = 0.25; head = Vector3(0.3, 0, 0) # it's got him on the nose
			else: a0.z = -0.02; a1.z = 0.02
		"ladder":
			var c := sin(t * 4.2)
			a0 = Vector3(-2.35 - c * 0.5, 0, 0.0); a1 = Vector3(-2.35 + c * 0.5, 0, 0.0); f0.x = -0.7 + c * 0.55; f1.x = -0.7 - c * 0.55
			l0.x = -0.5 + c * 0.5; l1.x = -0.5 - c * 0.5; s0.x = 0.9 - c * 0.8; s1.x = 0.9 + c * 0.8; head.x = -0.35; y = 0.05 + absf(c) * 0.05
		"corn":
			var c := fposmod(t * 0.7, 1.0) * 2.0 - 1.0
			a0 = Vector3(-1.12, 0, -0.16 + c * 0.2); a1 = Vector3(-1.12, 0, 0.16 + c * 0.2); f0 = Vector3(-1.95, 0, 0.5); f1 = Vector3(-1.95, 0, -0.5); head = Vector3(0.12 + sin(t * 26.0) * 0.05, -c * 0.3, 0)
		"drums":
			y = -0.26; l0 = Vector3(-1.4, 0, -0.35); l1 = Vector3(-1.4 + absf(sin(t * 7.0)) * 0.12, 0, 0.35); s0.x = 1.3; s1.x = 1.3
			a0 = Vector3(-0.85 + sin(t * 14.0) * 0.4, 0, -0.1 + sin(t * 2.0) * 0.35); a1 = Vector3(-0.85 - sin(t * 14.0) * 0.4, 0, 0.1 + sin(t * 2.0) * 0.35); f0.x = -0.7; f1.x = -0.7; head.x = sin(t * 14.0) * 0.16
			if fmod(t, 4.0) > 3.4: a1 = Vector3(-2.3, 0, 0.8); head.y = -0.4
		"violin":
			var c := sin(t * 3.0)
			a0 = Vector3(-1.45, 0, -0.5); f0 = Vector3(-0.85 + sin(t * 16.0) * 0.04, 0, 0); head = Vector3(0.1, 0.25, 0.42)
			a1 = Vector3(-1.1, 0, 0.45 + c * 0.35); f1 = Vector3(-1.2 - c * 0.35, 0, -0.7); tor.z = c * 0.08
		"window":
			var r := t * 4.0
			a1 = Vector3(-1.75 + sin(r) * 0.32, 0, cos(r) * 0.32); f1.x = -0.12; a0 = Vector3(0.15, 0, -0.5); f0 = Vector3(-0.6, 0, 1.0); head = Vector3(-sin(r) * 0.12, cos(r) * 0.12, 0)
			if fmod(t, 5.0) > 4.0: a1 = Vector3(-1.0, 0, 0.1); f1.x = -2.0; tor.x = 0.22; head = Vector3(0.05, 0, 0) # a breath on it, and a look
		"umbrella":
			var c := sin(t * 1.9) * 0.5 + sin(t * 4.7) * 0.25
			a1 = Vector3(-2.6 + c * 0.3, 0, 0.1 - c * 0.7); f1.x = -0.35; a0 = Vector3(-2.2, 0, 0.5); f0.x = -0.8; tor = Vector3(0.18, 0, c * 0.4); x = -c * 0.3; l0.x = c * 0.5; l1.x = -c * 0.5
			if fmod(t, 6.0) > 5.0: a0 = Vector3(-2.7, 0, -0.5); a1 = Vector3(-2.7, 0, 0.5); head.x = -0.5
		"dog":
			var c := maxf(0.0, sin(t * 2.4))
			a1 = Vector3(-1.45, 0, -0.1); f1.x = -0.05; a0 = Vector3(-1.2 * c, 0, 0.2); tor.x = -0.32 + c * 0.75; l0.x = -0.35 + sin(t * 9.0) * 0.45; l1.x = -0.35 - sin(t * 9.0) * 0.45; s0.x = 0.4; s1.x = 0.4; x = c * 0.16
			if fmod(t, 5.2) > 4.0: tor.x = 0.1; l0.x = 0; l1.x = 0; s0.x = 0; s1.x = 0; a1 = Vector3(-0.8, 0, 0.1); a0 = Vector3(0.2, 0, -0.6); f0 = Vector3(-0.5, 0, 1.2); head = Vector3(0.1, 0.9, 0) # he's stopped at something. We wait
		"jar":
			var c := fmod(t, 5.0)
			var shake := sin(t * 40.0) * 0.05
			a0 = Vector3(-0.75, 0, 0.35 + shake); f0 = Vector3(-1.35, 0, 0.3); a1 = Vector3(-0.95, 0, -0.4 - shake); f1 = Vector3(-1.2, 0, -0.35); tor = Vector3(0.12, 0, shake); head.x = 0.35
			if c > 2.0 and c < 3.6: tor = Vector3(0.5, sin(t * 3.0) * 0.4, shake); y = -0.07; l0.x = -0.6; l1.x = -0.6; s0.x = 0.9; s1.x = 0.9
			elif c >= 3.6: a1 = Vector3(-0.3, 0, 0.6); f1.x = -0.4 + sin(t * 20.0) * 0.4; a0 = Vector3(-1.3, 0, -0.3); f0.x = -0.3; head.x = 0.0
		"bowl":
			var c := fmod(t, 4.6)
			a0 = Vector3(0, 0, -0.5)
			if c < 0.9: a1 = Vector3(-1.0, 0, 0); f1.x = -1.5; head.x = 0.1
			elif c < 1.5: a1 = Vector3(1.0, 0, 0.1); f1.x = 0.0; tor.x = 0.3
			elif c < 2.3: a1 = Vector3(-1.5, 0, 0); f1.x = 0.0; tor.x = 0.65; y = -0.22; l0.x = -1.0; s0.x = 1.0; l1.x = 0.7; s1.x = 0.3; head.x = -0.4
			elif c < 3.5: a0 = Vector3(-0.6, 0, -0.5); a1 = Vector3(-0.6, 0, 0.5); tor.z = (c - 2.3) * 0.5; head = Vector3(0, 0, (c - 2.3) * 0.3); l0.z = -0.3 # come ON
			else: tor.x = 0.4; head.x = 0.6; a0.z = 0; a1.z = 0
		"baby":
			var c := sin(t * 1.9)
			a0 = Vector3(-0.8, 0, 0.35); f0 = Vector3(-1.3, 0, 0.7); a1 = Vector3(-0.65, 0, -0.35); f1 = Vector3(-1.2, 0, -0.75); tor = Vector3(0.1, c * 0.22, c * 0.1); head = Vector3(0.45, -0.2, 0.18); x = c * 0.07
			if fmod(t, 6.0) > 4.8: a1 = Vector3(-1.2, 0, -0.05); f1 = Vector3(-1.95, 0, -0.2); head = Vector3(0, 0.3, 0) # shh
		"selfie":
			a1 = Vector3(-2.1, 0, 0.35); f1.x = -0.1; head = Vector3(-0.22, -0.3, 0.2 + sin(t * 1.6) * 0.22); tor.z = -0.12
			a0 = Vector3(-1.0, 0, -0.5); f0 = Vector3(-2.1, 0, 0.0); l0.x = -0.25; s0.x = 0.5
			if fmod(t, 4.0) > 3.0: a1 = Vector3(-1.1, 0, -0.1); f1.x = -1.2; head = Vector3(0.45, 0, 0); a0 = Vector3(-1.0, 0, 0.3); f0 = Vector3(-1.0 + sin(t * 12.0) * 0.1, 0, 0.3)
		"push":
			var c := sin(t * 2.6)
			tor.x = 0.62; a0 = Vector3(-1.95, 0, 0.0); a1 = Vector3(-1.95, 0, 0.0); f0.x = -0.3 - c * 0.1; f1.x = -0.3 - c * 0.1; head.x = 0.3; y = -0.02
			l0.x = -0.35 + c * 0.6; l1.x = -0.35 - c * 0.6 + 0.4; s0.x = 0.7 - c * 0.4; s1.x = 0.5 + c * 0.4; x = sin(t * 0.8) * 0.12
		"swim":
			tor.x = 1.0; head = Vector3(-0.5, sin(t * 3.4) * 0.8, 0); a0 = Vector3(-1.6 - fmod(t * 3.4, TAU), 0, -0.1); a1 = Vector3(-1.6 - fmod(t * 3.4 + PI, TAU), 0, 0.1); f0.x = -0.2; f1.x = -0.2; l0.x = 0.1; l1.x = -0.3; s1.x = 0.5
		"rope":
			var c := sin(t * 2.2) * 0.3 + sin(t * 5.1) * 0.12
			a0 = Vector3(0, 0, -1.5 + c); a1 = Vector3(0, 0, 1.5 + c); f0.x = 0.0; f1.x = 0.0; tor.z = -c * 0.7; head.x = 0.3
			l0 = Vector3(-0.5 * maxf(0, sin(t * 1.5)), 0, 0); l1 = Vector3(-0.5 * maxf(0, -sin(t * 1.5)), 0, 0); s0.x = -l0.x * 1.3; s1.x = -l1.x * 1.3
		"juggle":
			a0 = Vector3(-0.35 - maxf(0.0, sin(t * 8.0)) * 0.7, 0, -0.15); a1 = Vector3(-0.35 - maxf(0.0, -sin(t * 8.0)) * 0.7, 0, 0.15); f0.x = -1.2 - maxf(0.0, sin(t * 8.0)) * 0.4; f1.x = -1.2 - maxf(0.0, -sin(t * 8.0)) * 0.4; head = Vector3(-0.4 + sin(t * 8.0) * 0.06, sin(t * 4.0) * 0.4, 0)
		"box":
			var c := int(t * 0.9) % 4
			var up: float = [-1.7, -1.7, -1.55, -2.9][c]
			var side: float = [0.0, 0.0, 0.9, 0.2][c]
			var pat := absf(sin(t * 5.6)) * 0.14
			a0 = Vector3(up + pat, 0, -side); a1 = Vector3(up + (0.14 - pat), 0, side); f0.x = -0.35; f1.x = -0.35; head = Vector3(-0.35 if c == 3 else 0.0, [0.4, -0.4, 0.0, 0.0][c], 0)
		"norb":
			y = -0.26; l0 = Vector3(-1.5, 0, -0.14); l1 = Vector3(-1.5, 0, 0.14); s0.x = 1.45; s1.x = 1.45; tor.x = 0.32; a0 = Vector3(-0.85, 0, -0.05); a1 = Vector3(-0.85, 0, 0.05); f0.x = -0.35; f1.x = -0.35
			head = Vector3(-0.1 + sin(t * 3.0) * 0.14, 0.15, 0.1)
			var c := fmod(t, 7.0)
			if c > 3.0 and c < 4.2: tor.x = 0.05; head.x = -0.35 + sin(t * 16.0) * 0.08
			elif c > 5.0 and c < 6.2: a1 = Vector3(-1.5 + sin(t * 9.0) * 0.12, 0, -0.1); f1.x = -0.1
	return {"a0": a0, "a1": a1, "f0": f0, "f1": f1, "l0": l0, "l1": l1, "s0": s0, "s1": s1, "tor": tor, "head": head, "hips": hips, "y": y, "x": x}


class Show extends Mini:
	var view: SubViewport
	var mime: Person
	var n := 0
	var on := 0.0 # how long this one's been going
	var pick := 0
	var opts: Array = []
	var said := ""
	var ok := false
	var rest := 0.0
	var score := 0
	var marks: Array = []

	func _init(o_ := {}) -> void:
		super(o_)
		if o_.get("last", false): page_only = true

	func begin() -> void:
		_deal()

	func act() -> Array:
		return WsMime.of(o.bill[n])

	func long() -> float: # how long he's got before it's just staring
		return Settings.by(20.0, 13.0)

	func _deal() -> void:
		on = 0.0
		pick = 0
		if o.get("last", false): return
		opts = [act()[1]] + act()[2]
		if WsMime.BOX not in opts: opts.append(WsMime.BOX)
		else: opts.append("Waiting for a bus")
		opts.shuffle()

	func auto() -> void:
		robot = true
		if o.get("last", false):
			if t > 0.8: end(1.0)
			return
		if rest <= 0.0 and on > 0.2 and n < o.bill.size():
			pick = opts.find(act()[1]) if randf() < 0.8 else randi() % 4
			_answer()

	func _answer() -> void:
		ok = pick >= 0 and opts[pick] == act()[1]
		var quick := on < long() * 0.5
		marks.append(0 if not ok else 2 if quick else 1)
		if ok:
			score += 2 if quick else 1
			WsMime.put("got_" + o.bill[n])
			said = act()[3]
			Sound.play("good")
		else:
			said = ("He's stopped. He's looked at his hands. It was: %s." % act()[1].to_lower()) if pick >= 0 and opts[pick] == WsMime.BOX else "He's shaken his head. He's had to TELL me. It was: %s." % act()[1].to_lower()
			Sound.play("bonk", -6.0)
		rest = 0.2 if robot else 5.5 if ok else 4.0

	func step(dt: float) -> void:
		if view == null: _stage()
		_move(dt)
		if o.get("last", false) or o.get("still", false):
			on += dt
			if o.get("last", false) and t > 9.0: end(1.0)
			return
		if ended: return
		if rest > 0.0:
			rest -= dt
			if rest <= 0.0:
				n += 1
				if n >= o.bill.size():
					n -= 1
					end(3.0 if score >= 10 else 2.0 if score >= 7 else 1.0 if score >= 4 else 0.0)
				else: _deal()
			return
		on += dt
		if on >= long():
			pick = -1
			_answer()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		if o.get("last", false):
			if Mini.pressed(e) and t > 2.0:
				get_viewport().set_input_as_handled()
				end(1.0)
			return
		if rest > 0.0:
			if Mini.pressed(e) and rest < (4.6 if ok else 3.2):
				rest = 0.01
				get_viewport().set_input_as_handled()
			return
		if e.is_action_pressed("g_down"): pick = posmod(pick + 1, 4)
		elif e.is_action_pressed("g_up"): pick = posmod(pick - 1, 4)
		elif e is InputEventMouseMotion:
			for i in 4: if _slot(i).has_point(mouse_at(e)): pick = i
			return
		elif e is InputEventMouseButton:
			if not e.pressed or e.button_index != MOUSE_BUTTON_LEFT: return
			for i in 4:
				if _slot(i).has_point(mouse_at(e)):
					pick = i
					_answer()
					break
		elif Mini.pressed(e): _answer()
		else: return
		if rest <= 0.0: Sound.play("tick", -8.0)
		get_viewport().set_input_as_handled()

	func _stage() -> void:
		view = SubViewport.new()
		view.size = Vector2i(230, 230)
		view.own_world_3d = true
		view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		add_child(view)
		var cam := Camera3D.new()
		cam.projection = Camera3D.PROJECTION_ORTHOGONAL
		cam.size = 2.5
		view.add_child(cam)
		cam.look_at_from_position(Vector3(0, 1002.2, 5.0), Vector3(0, 1000.98, 0))
		var we := WorldEnvironment.new()
		we.environment = Environment.new()
		we.environment.background_mode = Environment.BG_COLOR
		we.environment.background_color = Color("141222")
		we.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		we.environment.ambient_light_color = Color("8088b0")
		we.environment.ambient_light_energy = 0.55
		view.add_child(we)
		var sun := DirectionalLight3D.new()
		sun.rotation_degrees = Vector3(-48, 30, 0)
		sun.light_color = Color("fff0d8")
		sun.light_energy = 1.35
		sun.shadow_enabled = true
		view.add_child(sun)
		var floor_ := Kit.prop("wm_stage", {})
		floor_.position.y = 1000.0
		view.add_child(floor_)
		mime = Person.make(WsMime.WHO, Extras.table("LOOKS")[WsMime.WHO])
		mime.position = Vector3(0, 1000.06, 0)
		mime.rotation.y = 0.62
		view.add_child(mime)
		mime.set_process(false)

	func _move(dt: float) -> void:
		var q := WsMime.pose(o.bill[n], on if not o.get("last", false) else t)
		if rest > 0.0 and not o.get("still", false): # he's done. He's TALKING
			var up := sin(t * 7.0)
			q = {"a0": Vector3(-0.7 + up * 0.3, 0, -0.35), "a1": Vector3(-0.8 - up * 0.3, 0, 0.35), "f0": Vector3(-1.1, 0, 0), "f1": Vector3(-1.1, 0, 0), "l0": Vector3.ZERO, "l1": Vector3.ZERO, "s0": Vector3.ZERO, "s1": Vector3.ZERO, "tor": Vector3(0.05, up * 0.1, 0), "head": Vector3(sin(t * 9.0) * 0.08, 0, up * 0.08), "hips": Vector3.ZERO, "y": 0.0, "x": 0.0} if ok else \
				{"a0": Vector3(0, 0, -0.04), "a1": Vector3(0, 0, 0.04), "f0": Vector3.ZERO, "f1": Vector3.ZERO, "l0": Vector3.ZERO, "l1": Vector3.ZERO, "s0": Vector3.ZERO, "s1": Vector3.ZERO, "tor": Vector3(0.18, 0, 0), "head": Vector3(0.25, sin(t * 6.0) * 0.4, 0), "hips": Vector3.ZERO, "y": 0.0, "x": 0.0}
		var k := 1.0 - exp(-dt * 13.0) if t > 0.1 else 1.0
		mime._hips.position = mime._hips.position.lerp(Vector3(0, mime._hip_y + q.y, 0), k)
		mime._hips.rotation = mime._hips.rotation.lerp(q.hips, k)
		mime._torso.rotation = mime._torso.rotation.lerp(q.tor, k)
		mime._head.rotation = mime._head.rotation.lerp(q.head, k)
		for i in 2:
			var a: Vector3 = q["a%d" % i]
			if o.bill[n] == "swim" and rest <= 0.0: mime._arm[i].rotation = a # it goes all the way round
			else: mime._arm[i].rotation = mime._arm[i].rotation.lerp(a, k)
			mime._fore[i].rotation = mime._fore[i].rotation.lerp(q["f%d" % i], k)
			mime._leg[i].rotation = mime._leg[i].rotation.lerp(q["l%d" % i], k)
			mime._shin[i].rotation = mime._shin[i].rotation.lerp(q["s%d" % i], k)
		mime.position.x = lerpf(mime.position.x, q.x, k)
		mime._mouth.scale.y = 1.0 + (absf(sin(t * 13.0)) * 3.6 if rest > 0.0 and ok else 0.0)

	func _slot(i: int) -> Rect2:
		return Rect2(area.position + Vector2(496, 92 + i * 66), Vector2(364, 56))

	func _draw() -> void:
		var last: bool = o.get("last", false)
		frame("THE ACT" if not last else "ONE MORE", "" if last or rest > 0.0 or ended else "%s: choose          %s: that's what it is" % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		if view:
			texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
			draw_texture_rect(view.get_texture(), Rect2(a + (Vector2(32, 54) if not last else Vector2(222, 54)), Vector2(434, 434)), false)
		if last: return
		for i in o.bill.size():
			var c := a + Vector2(700 + i * 28, 30)
			draw_circle(c, 9.0, Color("3a4444") if i >= marks.size() else [Color("ff6a4a"), UI.AMBER, UI.GREEN][marks[i]])
		text(a + Vector2(496, 74), "What IS it?" if rest <= 0.0 else "", 26, UI.TEXT, Kit.hand)
		for i in opts.size():
			var r := _slot(i)
			var c := Color("20282a")
			if rest > 0.0 or ended:
				if opts[i] == act()[1]: c = Color("2a6a44")
				elif i == pick: c = Color("7a3028")
			elif i == pick: c = Color("34504a")
			draw_rect(r, c)
			draw_rect(r, UI.GREEN if i == pick and rest <= 0.0 else Color("4a5654"), false, 2.0)
			text(r.position + Vector2(16, 37), opts[i], 23, UI.TEXT)
		if rest > 0.0 or ended:
			draw_multiline_string(Kit.hand, a + Vector2(496, 394), said, HORIZONTAL_ALIGNMENT_LEFT, 372, fit(Kit.hand, said, 24, 372, 112), -1, UI.TEXT if ok else Color("ffb09a"))
		else:
			var left := clampf(1.0 - on / long(), 0.0, 1.0)
			bar(a + Vector2(496, 378), 364.0, left, UI.GREEN if left > 0.5 else UI.AMBER)
			text(a + Vector2(496, 424), "Quick, and it's worth two." if left > 0.5 else "He's starting again. He's doing it slower.", 20, UI.DIM)


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "wm_stage": return false
	m.size = Vector3.ZERO
	m.box(Vector3(0, -0.02, 0), Vector3(6, 0.04, 5), Color("6a6a72"), 13)
	m.cyl(Vector3(0, 0.03, 0), 0.95, 0.95, 0.05, Color("8a7a9a"), 15, 0, 28) # a rug, for the light to be on
	m.box(Vector3(0, 0.42, -1.5), Vector3(6, 0.84, 0.2), Color("7a5a50"), 9).box(Vector3(0, 0.87, -1.5), Vector3(6.1, 0.08, 0.28), Color("a89a88"))
	for i in 9: m.ball(Vector3(-2.0 + i * 0.5, 1.55 + absf(i - 4) * 0.05, -1.45), Vector3(0.07, 0.09, 0.07), Color("ffe0a0"), 0, 1.0)
	return true


static func robot(g: Game) -> void:
	var s := g.story
	var need := func(ok: bool, what: String) -> bool:
		if not ok: push_error("ROBOT FAILED the act: " + what)
		return ok
	while s.now.get("id", "") != "after" or g.busy > 0: await g.get_tree().process_frame
	Extras.box("mime").clear()
	Extras.box("shop")["mime"] = 1
	Extras.box("shop")["part_hook"] = 1
	Extras.box("shop")["cross_w"] = 1
	for q: Array in ACTS:
		if not need.call(q[2].size() == 2 and q[1] not in q[2] and str(pose(q[0], 1.0)) != str(pose("", 1.0)), "nothing in " + q[0]): return
	await g.go("ws_roof", "west")
	g.ui.fade(0.0, 0.0)
	for i in 40:
		if at("last") > 0: break
		await s.use("@" + WHO)
		if not need.call(g.busy == 0, "stuck in the show"): return
	print("GADGET act: ", at("shows"), " shows, best ", at("best"), ", ", got(), " of ", ACTS.size())
	need.call(medal("wm_all") and "wm_nohat" in G.owned, "never saw all of it")
	await s.use("@" + WHO)

class_name EarlyOn
extends RefCounted
## SPOILERS. Five tiny things from early on that come back chapters later. Whatever he does with them, there's an answer to it.
##   penny:  the dish on Dot's counter. She's never said a word about it. She's been a penny out ever since.
##   slab:   a square of wet cement on Maple Street. It ends up behind a rope.
##   phone:  a wrong number. They want a pizza, and they go on wanting it.
##   sweets: he put MARSHMALLOWS on Ida's list, on the air, and fourteen houses have been buying them every week since.
##   fact:   something he explained to somebody goes around the whole town and comes back to him with his own name on it.
## Kept in Extras.box("early"): "<which>" how far it's got, "<which>_a" what he picked, "_ch" and "_t" when it last moved.

const LATER := 1500.0 # seconds of play between two parts of one, for each chapter it has to wait
const SLAB := Vector3(58.6, 0, 36.6)
const FIRE := Vector3(26.6, 0, 47.2)
const DOOR := "hs_k_b6" # 472 Biscuit Street, on the same street as Slice of Lies
const CALLER := "Wrong Number"
const BEHIND := "Behind The Door"


static func box() -> Dictionary: return Extras.box("early")
static func at(k: String) -> int: return int(box().get(k, 0))
static func pick(k: String) -> int: return int(box().get(k + "_a", 0))


static func on(k: String, to: int) -> void:
	box()[k] = to
	box()[k + "_ch"] = G.chapter
	box()[k + "_t"] = G.seconds
	G.save()


## Chapters later. From the last ones on, it's only a good while.
static func later(k: String, chapters := 2) -> bool:
	return G.chapter >= mini(int(box().get(k + "_ch", 0)) + chapters, 7) and G.seconds >= float(box().get(k + "_t", 0.0)) + LATER * chapters


static func idle() -> bool:
	return G.hero == "Norb" and G.special == "" and not G.flags.has("resume") and Game.me != null and Game.me.story.cases_open()


# ================================================================ out in town

const DISH := ["\"TAKE A PENNY. LEAVE A PENNY.\" It's a very trusting dish.", "\"TAKE A PENNY. LEAVE A PENNY.\" I've made my move.",
	["There's more on the card now. \"NORBERT: THE ONE WITH THE NICK IN IT.\"", "There's more on the card now. \"THAT ONE'S NORBERT'S.\" It's still there. I looked.", "There's more on the card now. \"IT'S ONLY PENNIES.\" It's underlined. She's looking at me."]]
const DRY := ["\"N.P.\" It's dry. That's permanent. I've never been permanent before.", "One hole, one finger wide. It's dry. If you put your finger in it, it's mine.", "One left sandal, in stone. They'll find that in a thousand years, and they'll wonder about the arch.", "It dried without a mark on it. You're welcome."]
const ART := ["\"N.P.\" CONCRETE. ARTIST UNKNOWN. ...It's got my initials on it! ...Good. Let them wonder.", "\"HOLE, SMALL.\" CONCRETE. ON LOAN FROM THE SIDEWALK. They've lit it from the left. That's its good side.", "\"SANDAL, LEFT.\" CONCRETE. \"THE ARTIST IS WALKING AWAY FROM SOMETHING.\" I was going to lunch.", "\"UNTITLED.\" CONCRETE. \"NOBODY TOUCHED IT. WE MAY NEVER KNOW WHY.\" I walked around it. It took restraint."]
const BAGS := "Folding chairs, a fire drum, and a sack the size of a sheep. \"TONIGHT, AFTER SIX. BRING A STICK. PLEASE. WE HAVE SO MANY.\""


static func people(p: Place) -> void:
	if p.key != "pudding" or G.special != "" or G.hero in ["Barb", OneMore.KID]: return
	_put(p, "ea_dish", str(at("penny")), func() -> void:
		var look: String = DISH[mini(at("penny"), 1)] if at("penny") < 2 else DISH[2][pick("penny")]
		p.put("ea_dish", 36.2, 59.75, 90, {"n": 1 if at("penny") > 1 else 0}, Places.u("ea_dish", "Penny dish", look, {"y": 1.05, "free": true, "reach": 1.5})))
	if at("slab") == 0 and not box().has("slab_ch"): on("slab", 0)
	if at("slab") == 0 and later("slab"): # he never went near it, and that's an answer too
		box()["slab_a"] = 3
		on("slab", 1)
	_put(p, "ea_slab", "%d%d" % [at("slab"), pick("slab")], func() -> void:
		var look: String = ["", DRY[pick("slab")], ART[pick("slab")]][at("slab")]
		p.put("ea_slab", SLAB.x, SLAB.z, 0, {"s": at("slab"), "a": pick("slab")}, Places.u("ea_slab", ["Wet cement", "A square of sidewalk", "An exhibit"][at("slab")], look, {"free": true, "reach": 1.4})))
	if _bags():
		_put(p, "ea_fire", str(at("sweets")), func() -> void:
			p.put("ea_drum", FIRE.x, FIRE.z, 0, {}, Places.u("ea_fire", "Fire drum", BAGS if at("sweets") < 1 else "Fourteen houses, one drum. I got a seat with a view of the fire. I'm told I waved my arms.", {"reach": 1.7}))
			p.put("ea_sack", FIRE.x - 1.7, FIRE.z - 0.9, 25, {"n": at("sweets")}, {"id": "ea_sack", "name": "Marshmallows", "look": "They're all the same brand. They've all got the same price on. She buys what the radio says."}))


## Puts it there, or puts it there again if it has changed.
static func _put(p: Place, id: String, how: String, make: Callable) -> void:
	if p.things.has(id):
		if p.things[id].get("made", "") == how: return
		p.remove(id)
	make.call()
	p.things[id]["made"] = how
	p.mark_new()


static func _bags() -> bool:
	return G.chapter >= 6 and int(G.cases.get("numbers", 0)) < 0


static var _t := 0.0
static var _rings := 0
static var _quiet := 0.0
static func tick(g: Game, dt: float) -> void:
	_quiet -= dt
	_t += dt
	if _t < 0.9 or g.norb == null or g.place == null: return
	_t = 0.0
	if g.place.key != "pudding" or not idle(): 
		_rings = 0
		return
	var p := g.place
	var far := func(a: Vector3) -> bool: return Vector2(a.x - g.norb.position.x, a.z - g.norb.position.z).length() > 26.0
	# the cement dries, and later on somebody finds out what they've got
	if at("slab") == 1 and later("slab") and far.call(SLAB):
		on("slab", 2)
		people(p)
	if _bags():
		if not p.things.has("ea_fire") and far.call(FIRE): people(p)
		var lit := G.hour >= 18.0 and G.hour < 23.5
		if p.things.has("ea_fire") and lit != p.things.has("ea_flame"):
			if lit: p.put("ea_flame", FIRE.x, FIRE.z, 0, {}, {"id": "ea_flame", "name": "Fire", "free": true, "reach": 0.01})
			else: p.remove("ea_flame")
	_ring(g)


# ================================================================ the telephone

static func ringing() -> bool: return _rings > 0


static func _ring(g: Game) -> void:
	var by := Vector2(g.norb.position.x - 13.4, g.norb.position.z - 28.5).length() < 9.0 and g.place.room_of(g.norb.position) >= 0
	if _rings > 0:
		_rings -= 1
		if not by: _rings = 0
		elif _rings % 3 == 0 and _rings > 0: Sound.play("ring", -5.0)
		if _rings == 0: _quiet = 240.0 # they'll try again
		return
	if not by or _quiet > 0.0 or G.hour < 8.0 or G.hour > 21.5 or g.busy > 0 or not calling() or g.story.case_at("phone") != "": return
	_rings = 28
	Sound.play("ring", -5.0)
	g.bark("The telephone. It's never for me." if at("phone") == 0 else "The telephone. It's never for me. It's been for me once.")


static func calling() -> bool:
	return at("phone") == 0 or at("phone") == 1 and later("phone") or at("phone") == 4 and later("phone", 1)


const FIRST := [[["Norb", "Forty minutes."], [CALLER, "Great! Thank you!"], ["Norb", "..."], ["Norb", "I don't have a pizza."]],
	[[CALLER, "Oh! Sorry. What's the right one?"], ["Norb", "I can't give out numbers."], [CALLER, "No, that's fair. We'll keep trying."]],
	[[CALLER, "My wife."], ["Norb", "And how much does she know?"], [CALLER, "She knows I like pepperoni."]]]
const AGAIN := [[[CALLER, "Hi. I called about a pizza. It's been a while."], ["Norb", "What did I say?"], [CALLER, "Forty minutes."], ["Norb", "...There's been some traffic."], [CALLER, "That's fine. The table's still set."]],
	[[CALLER, "Hi. Is it a pizza place now?"], ["Norb", "It's still a house."], [CALLER, "We've tried all the others. You were the nicest."]],
	[[CALLER, "Hi. My wife says that mushrooms are fine too."], ["Norb", "So she KNOWS you're calling me."], [CALLER, "She's the one who dials."]]]
const WHERE := [["Norb", "..."], ["Norb", "What's the address?"], [CALLER, "472 Biscuit Street. It's the door that nobody's come to."]]


static func _answer(s: Story) -> void:
	var g := s.g
	_rings = 0
	_quiet = 30.0
	match at("phone"):
		0:
			await g.talk([["Norb", "Plunkett residence. State your business."], [CALLER, "Hi! One large pepperoni, please."]])
			g.lock()
			var i := await g.ask(["\"Forty minutes.\"", "\"You've got the wrong number.\"", "\"Who told you to ask for that?\""])
			g.hush()
			g.loose()
			box()["phone_a"] = i
			await g.talk(FIRST[i])
			on("phone", 1)
		1:
			await g.talk(AGAIN[pick("phone")] + WHERE)
			on("phone", 2)
			g.ui.toast("One large pepperoni", "For 472 Biscuit Street. Slice of Lies is on Biscuit Street too, farther east.", UI.AMBER)
		4:
			await g.talk([["Norb", "Plunkett residence."], [CALLER, "Hi! Do you do cherry pie?"], ["Norb", "..."], ["Norb", "What size?"]])
			on("phone", 5)


static func _deliver(s: Story) -> void:
	var g := s.g
	g.lock()
	Sound.play("thud", -8.0, 1.5)
	await g.wait(0.18)
	Sound.play("thud", -8.0, 1.5)
	await g.wait(0.7)
	g.loose()
	await g.talk([[BEHIND, "Who is it?"], ["Norb", "Pizza."], [BEHIND, "..."], [BEHIND, "Honey? HONEY. He came."]]
		+ [[[BEHIND, "You said forty minutes!"], ["Norb", "I came as soon as I had one."]], [[BEHIND, "You said you were a house."], ["Norb", "I am. I brought it to another house."]], [[BEHIND, "Who told you where we live?"], ["Norb", "You did. She was listening."]]][pick("phone")]
		+ [[BEHIND, "What do we owe you?"], ["Norb", "Nothing. It was a wrong number."]])
	G.cred += 2
	on("phone", 4)
	Sound.play("ding")


# ================================================================ using things

static func use(s: Story, id: String) -> bool:
	if G.hero != "Norb" or G.special != "": return false
	var g := s.g
	match id:
		"phone":
			if not ringing(): return false
			await _answer(s)
			return true
		"@Paulie":
			if at("phone") != 2 or not idle(): return false
			await g.talk([["Norb", "One large pepperoni. To go. It isn't for me."], ["Paulie", "472 Biscuit Street?"], ["Norb", "How do you know that?"],
				["Paulie", "They call here every week. I tell them it's in the oven, it's on its way, and I've never heard of them."], ["Norb", "Which one's the lie?"], ["Paulie", "It's in the oven NOW, pal. Take it. It's been a joke long enough."]])
			on("phone", 3)
			g.ui.toast("One large pepperoni", "It's hot. 472 Biscuit Street, west of here.", UI.AMBER)
			return true
		DOOR:
			if at("phone") != 3: return false
			await _deliver(s)
			return true
		"ea_dish":
			if at("penny") > 0 or not idle(): return false
			g.lock()
			var i := await g.ask(["Take a penny", "Leave a penny", "Do neither. Think about it."])
			g.hush()
			g.loose()
			box()["penny_a"] = i
			if i < 2: Sound.play("clunk", -9.0, 1.6)
			g.bark(["It says TAKE a penny. I'm only doing what the dish says.", "I left one. Somebody'll need it, and they'll never know it was me.", "Take one, or leave one. There's no third thing. So I've done the third thing."][i])
			on("penny", 1)
			people(g.place)
			return true
		"ea_slab":
			if at("slab") > 0 or not idle(): return false
			g.lock()
			var i := await g.ask(["Write \"N.P.\"", "Poke it. Once.", "Step in it. By accident.", "Leave it alone"])
			g.hush()
			g.loose()
			box()["slab_a"] = i
			if i < 3: Sound.play("splash", -14.0, 0.7)
			g.bark(["There. Now I've been here.", "It's cold. It went right in. I feel ten feet tall.", "Oh, no. Oops. ...That's a very clear print.", "Somebody smoothed that. With a little tool. I'm going around."][i])
			on("slab", 1)
			people(g.place)
			return true
		"ea_fire", "ea_flame":
			if at("sweets") > 0 or not idle(): return false
			if G.hour < 18.0 or G.hour >= 23.5: return false
			await _toast(s)
			return true
	return false


static func verb(id: String) -> String:
	match id:
		"phone": return "Answer it" if ringing() else ""
		DOOR: return "Deliver the pizza" if at("phone") == 3 else ""
		"ea_fire": return "Pull up a chair" if at("sweets") == 0 and G.hour >= 18.0 and G.hour < 23.5 else ""
	return ""


static func wants(id: String) -> bool:
	match id:
		"phone": return ringing()
		"@Paulie": return at("phone") == 2
		DOOR: return at("phone") == 3
		"@Dot": return _dot()
		"@Some Kid", "@Brad", "@Ms. Quill": return _fact(id.substr(1)) != ""
	return false


# ================================================================ marshmallows

const SEATS := [["Mrs. Hendershot", -1.5, 0.7, 70], ["Dot", -0.6, -1.6, 20], ["Regular Steve", 0.9, -1.5, 330], ["Mom", 1.7, -0.3, 280], ["Norb", 0.5, 1.5, 200]]

static func _toast(s: Story) -> void:
	var g := s.g
	var h := G.hour
	g.lock()
	await g.ui.fade(1.0, 0.4)
	for q: Array in SEATS:
		if q[0] == "Norb":
			g.norb.position = FIRE + Vector3(q[1], 0, q[2])
			g.norb.turn(deg_to_rad(q[3]), true)
		else: g.place.person(q[0], FIRE.x + q[1], FIRE.z + q[2], q[3])
	g.cam(FIRE + Vector3(0, 0.6, 0), 6.5)
	await g.wait(0.3)
	await g.ui.fade(0.0, 0.6)
	g.loose()
	await g.talk([["Dot", "She read it out once. MARSHMALLOWS. Fourteen houses have been buying them every week since."], ["Mrs. Hendershot", "I never said marshmallows, dear. I'd have remembered. They stick."],
		["Dot", "Somebody got on her frequency. Somebody with equipment."], ["Norb", "..."], ["Norb", "That could be ANYBODY."],
		["Mom", "Have a stick, hon."], ["Regular Steve", "MINE IS ON FIRE. IS IT FINISHED."], ["Norb", "That's the best part, Steve. Now you blow it out."], ["Regular Steve", "IT WAS SO BRAVE."],
		["Mrs. Hendershot", "Thirty years of prunes, Norbert, and nobody ever lit a fire."]])
	g.lock()
	await g.ui.fade(1.0, 0.5)
	g.set_hour(minf(h + 1.0, 23.4), true)
	await g.wait(0.4)
	await g.ui.fade(0.0, 0.6)
	g.loose()
	await g.talk([["Mrs. Hendershot", "I go on at six in the morning, dear. Would you like to pick one? Since you've got the equipment."]])
	g.lock()
	var i := await g.ask(["\"Chocolate.\"", "\"Graham crackers.\"", "\"Spoons.\""])
	g.hush()
	g.loose()
	box()["sweets_a"] = i
	await g.talk([[["Dot", "Fourteen bars. I'll order fifteen."], ["Mrs. Hendershot", "Who's the other one for?"], ["Dot", "I've been standing here an hour."]],
		[["Mom", "So you squash it between two of them?"], ["Norb", "It's called ENGINEERING, Mother."], ["Mom", "It's called supper, hon. I've had four."]],
		[["Mrs. Hendershot", "..."], ["Mrs. Hendershot", "Thirty years, I've been waiting for a spoon."], ["Dot", "They've been in the back since 1988, Ida. Nobody asked."]]][i])
	on("sweets", 1)
	await g.ui.fade(1.0, 0.5)
	g.cam_back()
	await g.go("pudding", FIRE + Vector3(0.5, 0, 1.5), 200, true)
	g.ui.fade(0.0, 0.6)


# ================================================================ what people have to say about it

static func _dot() -> bool: return at("penny") == 1 and later("penny") and idle() and G.place == "pudding"


## The thing he's explained most, of the ones that anybody could pass on.
static func _said() -> String:
	var l := Explain.said()
	var best := ""
	var most := 0
	for q: Variant in Explain.all()["any"]:
		if not q is String or q.length() > 118 or not passes(q): continue
		var n := int(l.get(Explain.num(q), 0))
		if n > most:
			best = q
			most = n
	return best


## Whether it still makes sense when somebody else says it.
static func passes(line: String) -> bool:
	for w: String in [" I ", "I'", " me", " my", "Me.", "My ", " mine", "\"", "MY", "ME.", " we", "Mom", "Mother"]:
		if (" " + line).contains(w): return false
	return true


static func _fact(who: String) -> String:
	if not idle() or G.place != "pudding": return ""
	var n := at("fact")
	if n > 2 or ["Some Kid", "Brad", "Ms. Quill"][n] != who: return ""
	if n > 0: return str(box().get("line", "")) if later("fact", 1) else ""
	return _said() if G.chapter >= 3 else ""


static func hello(s: Story, who: String) -> bool:
	var g := s.g
	if not g.place.folk.has(who): return false
	if who == "Dot" and _dot():
		g.face(g.place.folk[who], g.norb)
		await s._case_talk([
			[["Dot", "You owe me a penny."], ["Norb", "It's a TAKE a penny. It was in writing."], ["Dot", "It was. I've been a penny short ever since."], ["Norb", "...Here. Now we're even."], ["Dot", "That's not the one."], ["Norb", "It's a penny, Dot."], ["Dot", "Mine had a nick in it. Take your time."]],
			[["Dot", "Your penny's still here."], ["Norb", "I left it for somebody who needed one."], ["Dot", "Plenty have. They pick it up, they say \"that's Norbert's\", and they put it back."], ["Norb", "...They could've had it."], ["Dot", "They know."]],
			[["Dot", "You ever going to decide?"], ["Norb", "About what?"], ["Dot", "The dish. You stood there a good minute, and you walked out. People saw."], ["Norb", "I was being careful."], ["Dot", "Now they're all being careful. Nobody's touched it since."]]][pick("penny")])
		on("penny", 2)
		people(g.place)
		return true
	var line := _fact(who)
	if line == "": return false
	g.face(g.place.folk[who], g.norb)
	match who:
		"Some Kid":
			box()["line"] = line
			await s._case_talk([["Some Kid", "Hey, mister. Did you know this?"], ["Some Kid", line], ["Norb", "...Where did you hear that?"], ["Some Kid", "Everybody knows it."], ["Norb", "Well. It's about time."]])
		"Brad":
			await s._case_talk([["Brad", "Bro. This one's real. I looked into it."], ["Brad", line], ["Norb", "Who's your source?"], ["Brad", "A kid. But he was, like, really sure."], ["Norb", "That's two people now. That's CONFIRMED."]])
		"Ms. Quill":
			await s._case_talk([["Ms. Quill", "Mr. Plunkett. A reader has asked me to check something. It's in the new almanac. Page nine."], ["Ms. Quill", line], ["Norb", "It's in PRINT?"], ["Ms. Quill", "There's a footnote. \"N. Plunkett.\" Is it true?"]])
			g.lock()
			var i := await g.ask(["\"It must be. It's in a book.\"", "\"I was hoping that you'd know.\""])
			g.hush()
			g.loose()
			await s._case_talk([[["Ms. Quill", "It's in the book because you said it, Mr. Plunkett."], ["Norb", "And now I'm saying it because it's in the book. That's how they BIND them."]], [["Ms. Quill", "I looked it up, Mr. Plunkett. Every road leads back to your porch."], ["Norb", "..."], ["Norb", "Is there an eraser?"], ["Ms. Quill", "For the whole town?"]]][i])
	on("fact", at("fact") + 1)
	return true


# ================================================================ things

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("ea_"): return false
	var steel := Color("8a8e92")
	match kind:
		"ea_dish":
			m.size = Vector3(0.3, 0.3, 0.3)
			m.cyl(Vector3.ZERO, 0.08, 0.15, 0.05, Color("5a8a9a"), 0, 0, 16).cyl(Vector3(0, 0.045, 0), 0.13, 0.13, 0.005, Color("3a5a68"), 0, 0, 16)
			for i in 6: m.cyl(Vector3(cos(i * 2.4) * 0.018 * i, 0.05 + i * 0.004, sin(i * 2.4) * 0.018 * i), 0.03, 0.03, 0.008, Color("c87a3a"), 0, 0.15, 10)
			m.at(Vector3(-0.27, 0.1, 0), Vector3(-14, 0, 0)).box(Vector3.ZERO, Vector3(0.26, 0.2, 0.012), Color("f4f0e6"), 0, 0.1).say(Vector3(0, 0.02, 0.01), Vector3.ZERO, "PENNY\nDISH", 0.075, Color("3a3050"))
			if int(o.get("n", 0)) > 0: m.box(Vector3(0.03, -0.14, 0.006), Vector3(0.24, 0.08, 0.012), Color("f0d060"), 0, 0.1)
			m.at()
		"ea_slab":
			m.size = Vector3(1.1, 0.4, 1.1)
			var wet := int(o.get("s", 0)) == 0
			var c := Color("7c7a76") if wet else Color("bab4a6")
			var ink := c.darkened(0.4)
			m.box(Vector3(0, 0.006, 0), Vector3(1.1, 0.012, 1.1), c.darkened(0.2)).box(Vector3(0, 0.012, 0), Vector3(1.02, 0.012, 1.02), c, 0 if wet else 14)
			if wet:
				for q: Array in [[-0.62, -0.62], [0.62, -0.62], [-0.62, 0.62], [0.62, 0.62]]: m.bar(Vector3(q[0], 0, q[1]), Vector3(q[0], 0.42, q[1]), 0.018, Color("e8782a"))
				for q: Array in [[-1, -1, 1, -1], [1, -1, 1, 1], [-1, 1, 1, 1], [-1, -1, -1, 1]]: m.bar(Vector3(q[0], 0.62, q[1]) * 0.62, Vector3(q[2], 0.62, q[3]) * 0.62, 0.012, Color("f0d060"), 0, 0.1)
				m.at(Vector3(0, 0.36, 0.63), Vector3(-6, 0, 2)).box(Vector3.ZERO, Vector3(0.66, 0.24, 0.015), Color("f4f0e6"), 0, 0.1).say(Vector3(0, 0, 0.012), Vector3.ZERO, "WET", 0.2, Color("8a2a20")).at()
			else:
				match int(o.get("a", 0)):
					0: m.say(Vector3(0, 0.022, 0), Vector3(-90, 0, 0), "N.P.", 0.42, ink, "hand")
					1: m.cyl(Vector3(0.05, 0.012, 0.02), 0.06, 0.06, 0.008, ink, 0, 0, 12)
					2:
						m.cyl(Vector3(-0.02, 0.012, -0.16), 0.13, 0.13, 0.008, ink, 0, 0, 14).box(Vector3(0, 0.016, 0.02), Vector3(0.17, 0.008, 0.3), ink).cyl(Vector3(0.01, 0.012, 0.2), 0.1, 0.1, 0.008, ink, 0, 0, 14)
			if int(o.get("s", 0)) == 2:
				for q: Array in [[-0.7, -0.7], [0.7, -0.7], [-0.7, 0.7], [0.7, 0.7]]: m.cyl(Vector3(q[0], 0, q[1]), 0.11, 0.09, 0.04, Color("c8a04a"), 0, 0.1).bar(Vector3(q[0], 0.03, q[1]), Vector3(q[0], 0.72, q[1]), 0.025, Color("c8a04a"), 0, 0.1).ball(Vector3(q[0], 0.76, q[1]), Vector3(0.05, 0.05, 0.05), Color("d8b45a"), 0, 0.15)
				for q: Array in [[-1, -1, 1, -1], [1, -1, 1, 1], [-1, 1, 1, 1], [-1, -1, -1, 1]]:
					var a := Vector3(q[0], 0, q[1]) * 0.7
					var b := Vector3(q[2], 0, q[3]) * 0.7
					for i in 6: m.bar(a.lerp(b, i / 6.0) + Vector3(0, 0.68 - sin(i / 6.0 * PI) * 0.16, 0), a.lerp(b, (i + 1) / 6.0) + Vector3(0, 0.68 - sin((i + 1) / 6.0 * PI) * 0.16, 0), 0.022, Color("a8283a"))
				m.at(Vector3(1.25, 0, -0.1)).bar(Vector3.ZERO, Vector3(0, 0.62, 0), 0.02, steel).at(Vector3(1.25, 0.7, -0.08), Vector3(-35, 0, 0)).box(Vector3.ZERO, Vector3(0.5, 0.34, 0.02), Color("f8f6f0"), 0, 0.12).say(Vector3(0, 0, 0.014), Vector3.ZERO, ["N.P.", "HOLE,\nSMALL", "SANDAL,\nLEFT", "UNTITLED"][int(o.get("a", 0))], 0.12, Color("3a3050"), "title").at()
		"ea_drum":
			m.size = Vector3(0.7, 0.8, 0.7)
			m.cyl(Vector3.ZERO, 0.34, 0.34, 0.78, Color("7a4a34"), 0, 0, 18).cyl(Vector3(0, 0.76, 0), 0.31, 0.31, 0.03, Color("1c1614"), 0, 0, 18)
			for y: float in [0.02, 0.27, 0.52, 0.75]: m.cyl(Vector3(0, y, 0), 0.355, 0.355, 0.03, Color("8a5840"), 0, 0, 18)
			for i in 5: m.box(Vector3(cos(i * 1.26 + 0.4) * 0.345, 0.16, sin(i * 1.26 + 0.4) * 0.345), Vector3(0.07, 0.07, 0.07), Color("e8782a"), 0, 0.5)
			for i in 3: m.bar(Vector3(-0.2 + i * 0.2, 0.7, 0.1), Vector3(-0.3 + i * 0.3, 1.02, -0.05), 0.04, Color("5a4030"), 1)
			for q: Array in [[-1.5, 0.7, 65.0, "b83a3a"], [-0.6, -1.6, 20.0, "3a6a9a"], [0.9, -1.5, -30.0, "4a8a5a"], [1.7, -0.3, -80.0, "c8983a"]]:
				m.at(Vector3(q[0], 0, q[1]) * 1.35, Vector3(0, q[2], 0)).box(Vector3(0, 0.42, 0), Vector3(0.46, 0.03, 0.4), Color(q[3])).box(Vector3(0, 0.74, -0.2), Vector3(0.46, 0.26, 0.03), Color(q[3]))
				for x: float in [-0.23, 0.23]: m.bar(Vector3(x, 0, 0.2), Vector3(x, 0.42, -0.16), 0.016, steel).bar(Vector3(x, 0, -0.2), Vector3(x, 0.87, -0.2), 0.016, steel).bar(Vector3(x, 0, -0.18), Vector3(x, 0.42, 0.18), 0.016, steel)
			m.at()
		"ea_flame":
			m.size = Vector3(0.1, 0.1, 0.1)
			Props9.flame(m, Vector3(0, 0.72, 0), 1.15)
			m.light(Vector3(0, 1.7, 0), Color("ff9a4a"), 3.0, 9.0)
		"ea_sack":
			m.size = Vector3(0.9, 1.1, 0.7)
			m.soft(Vector3(0, 0.45, 0), Vector3(0.85, 0.9, 0.62), 0.22, Color("e8e0d0"), 15).say(Vector3(0, 0.42, 0.32), Vector3.ZERO, "SO\nMANY", 0.2, Color("d85a7a"), "hand")
			for i in (12 if int(o.get("n", 0)) == 0 else 5): m.cyl(Vector3(cos(i * 2.4) * 0.05 * sqrt(i) * 1.6, 0.88 - i * 0.006, sin(i * 2.4) * 0.05 * sqrt(i) * 1.5), 0.07, 0.07, 0.1, Color("fffaf4"), 0, 0.12, 9)
			for i in 4: m.cyl(Vector3(0.5 + i * 0.13, 0, 0.3 - (i % 2) * 0.2), 0.065, 0.065, 0.09, Color("fffaf4"), 0, 0.12, 9)
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var s := g.story
	var ch := G.chapter
	G.hero = "Norb"
	var n := 0
	for q: Variant in Explain.all()["any"]: if q is String and q.length() <= 118 and passes(q): n += 1
	print("EARLY ", n, " things he explains could come back")
	if n < 60: push_error("ROBOT FAILED hardly anything he says can be passed on")
	for i in 4:
		G.extra.erase("early")
		G.chapter = 2
		await g.go("pudding", "porch")
		g.ui.fade(0.0, 0.0)
		if at("slab") != 0 or not g.place.things.has("ea_dish"): push_error("ROBOT FAILED it isn't there at the start")
		s.right = mini(i, 2)
		await use(s, "ea_dish")
		_quiet = 0.0
		if not calling(): push_error("ROBOT FAILED nobody rings")
		_rings = 5
		await use(s, "phone")
		s.right = i
		await use(s, "ea_slab")
		if [at("penny"), at("phone"), at("slab")] != [1, 1, 1] or pick("slab") != i: push_error("ROBOT FAILED what he picked isn't kept: %s" % [box()])
		s.right = i % 2
		if _dot() or later("slab"): push_error("ROBOT FAILED that isn't chapters later")
		var said: String = (Explain.all()["any"] as Array).filter(func(q: Variant) -> bool: return q is String and q.length() <= 118 and passes(q))[i]
		Explain.said()[Explain.num(said)] = 90 + i
		G.chapter = 6
		G.seconds += LATER * 3
		if not _dot(): push_error("ROBOT FAILED Dot's forgotten")
		_t = 1.0
		g.norb.position = Vector3(12, 0, 60)
		tick(g, 0.1)
		G.chapter = 7
		if at("slab") != 2: push_error("ROBOT FAILED nobody's found the sidewalk")
		for who: String in ["Dot", "Some Kid", "Brad", "Ms. Quill"]:
			if not g.place.folk.has(who): g.place.person(who, 14, 61, 0)
			if not wants("@" + who): push_error("ROBOT FAILED %s has nothing to say" % who)
			if not await hello(s, who): push_error("ROBOT FAILED %s didn't say it" % who)
			G.seconds += LATER * 2
		if at("fact") != 3 or at("penny") != 2: push_error("ROBOT FAILED it didn't all come back")
		_rings = 5
		await use(s, "phone")
		if not g.place.folk.has("Paulie"): g.place.person("Paulie", 14, 62, 0)
		await use(s, "@Paulie")
		if not g.place.things.has(DOOR): push_error("ROBOT FAILED there's no 472 Biscuit Street")
		await use(s, DOOR)
		G.chapter = 7
		G.seconds += LATER * 2
		_rings = 5
		await use(s, "phone")
		if at("phone") != 5: push_error("ROBOT FAILED the pizza never got there")
		G.cases["numbers"] = -1
		g.set_hour(19.0, true)
		g.norb.position = Vector3(80, 0, 62)
		_t = 1.0
		tick(g, 0.1)
		if not g.place.things.has("ea_flame"): push_error("ROBOT FAILED nobody's lit the fire")
		s.right = mini(i, 2)
		await use(s, "ea_fire")
		if at("sweets") != 1: push_error("ROBOT FAILED no marshmallows")
	s.right = -1
	G.chapter = ch
	G.cases.erase("numbers")
	G.extra.erase("early")
	Explain.said().clear()

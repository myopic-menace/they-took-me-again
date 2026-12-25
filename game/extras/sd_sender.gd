class_name SdSender
extends RefCounted
## Return To Sender. When he was sixteen, Norb mailed himself a package, and told the post office never to hand it to anybody claiming to be
## him. So he has to come back as somebody else, and get through a list of wrong facts without correcting one.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_sender"): met (Odessa's told him), tash (he's got the mustache on), out (and he's been outside in it), name (who he says he
## is), passed (he isn't him), tries, home, car, k (talks since).

const SIDE := {"id": "sd_sender", "n": 4.5, "title": "Return To Sender", "sticker": "question",
	"lead": "There's a package for me at the post office. It's been there EIGHTEEN YEARS. And it says who sent it, and it was me.",
	"truth": "I was one step ahead of me the whole time. I was sixteen. I had a curfew."}
const WHO := "Odessa"
const THEN := "Norb, Sixteen"
const NAMES := {THEN: "a8e070"}
const LOOKS := {THEN: {"skin": "ecc4aa", "hair": "7a5434", "hair_style": "long", "glasses": "2a2a2a", "top": "2a2a30", "coat": "3a3a44", "legs": "3a4a6a", "belly": 0.3, "tall": 0.96}}
const FACTS := ["If you refuse a package, it goes back to whoever sent it. That's the only law that works on everybody.", "A mustache changes four things about a face. The rest of it's confidence.",
	"You can't mail a brick house one brick at a time. Somebody did it, in 1916. A whole bank. They had to change the rules."]
const SLIP := [9.2, 36.5]
const WALL := "sh_wanted" # the wall in there, with the posters on it
const BACK := ["Good day. I'm Rick", "I'm a different man", "I'm Mr. Plunkett's lawyer"]
const SAID := [
	[["Norb", "Good day. I'm Rick."], [WHO, "Rick what?"], ["Norb", "...Just Rick. There wasn't any money left for the rest of it."]],
	[["Norb", "I'm a completely different man."], [WHO, "Different from who?"], ["Norb", "From the LAST one."]],
	[["Norb", "I represent Mr. Plunkett. I'm his lawyer."], [WHO, "What's he done?"], ["Norb", "NOTHING. That's how good I AM."]],
]
const WAYS := ["I ACCEPT the package", "My mother could pick it up", "I don't WANT it"]
const NO := [
	[["Norb", "I ACCEPT it. There's a box on the slip. I'll check it twice."], [WHO, "And who'd be accepting it?"], ["Norb", "Norbert... NOBODY."], [WHO, "Nobody can't sign for a package, baby."]],
	[["Norb", "What if my mother came for it?"], [WHO, "She did. A year or two after. There's a line about her. \"NOT HER EITHER. SHE'LL ASK NICELY.\""], ["Norb", "Did she ask nicely?"], [WHO, "She brought me a pie. I ate it, and I said no."]],
]
const HOME := ["Yes", "It's a basement. It's separate", "It's only TEMPORARY"]
const HOMES := [["Norb", "Yes. We do."], ["Norb", "It's a basement. It's got its own door. It's practically another address."], ["Norb", "It's only temporary. We're between things."]]
const CAR := ["No", "It's more of a BUS", "We walk. It's by choice"]
const CARS := [["Norb", "No. There's no car."], ["Norb", "It's more of a bus. We've got a seat we like."], ["Norb", "We walk. It's harder to tail."]]
const AFTER := [
	[[WHO, "It moved."], ["Norb", "What did?"], [WHO, "Your other one. I put it on the top shelf. This morning it's on the bottom shelf, and it's got a sticker on it. \"NICE TRY.\""], ["Norb", "...I'm really good."]],
	[["Norb", "Could I just shake it?"], [WHO, "There's a note about that."], ["Norb", "What does it say?"], [WHO, "\"HE'LL ASK TO SHAKE IT.\""]],
	[["Norb", "Did anybody else come in for it?"], [WHO, "A fella named Rick."], ["Norb", "..."], [WHO, "Nice man. Terrible mustache."]],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func can(p: Place) -> bool: return p.key == "pudding" and p.spots.has("sh_po_in") and p.things.has(WALL) and p.things.has("mailbox") and p.nearest_free(Vector3(SLIP[0], 0, SLIP[1])).distance_to(Vector3(SLIP[0], 0, SLIP[1])) < 1.2


static func note() -> Dictionary:
	var p: Place = Game.me.place
	var her := "@" + WHO if p.key != "pudding" or p.folk.has(WHO) else "sh_po_door"
	if has("passed"): return {"hint": "If I'm me, I can't have it. If I'm not me, it isn't mine. Read the slip.", "at": her}
	if has("out"): return {"hint": "I'm somebody ELSE now. I'm going back in, and I'm not going to correct anybody. (8 to 5.)", "at": her}
	if has("tash"): return {"hint": "I've got the mustache. She saw me put it on. So I've got to go outside, and come back in as him.", "at": "" if p.key == "pudding" and p.inside < 0 else "sh_po_door"}
	if has("met"): return {"hint": "I can only have it if I'm NOT me. There's got to be a disguise in the post office. There's a wall of faces.", "at": WALL if p.folk.has(WHO) or p.key != "pudding" else "sh_po_door"}
	return {"hint": "It's at the post office, downtown. It's open 8 to 5. I'll just tell her who I am. How hard can it be?", "at": her}


static func got() -> Array:
	var l: Array = ["The slip: \"CHECK ONE. ACCEPT. REFUSE. (REFUSED MAIL GOES BACK TO THE SENDER.)\" To N. Plunkett, from N. Plunkett."]
	if has("met"): l.append("The note on it: \"DO NOT GIVE THIS TO ANYBODY CLAIMING TO BE ME. THEY'LL BE VERY GOOD.\"")
	if has("passed"): l.append("I'm officially not Norbert Plunkett. I've got it in writing. So it isn't my package.")
	if Sides.at(SIDE.id) == Sides.DONE: l.append("I REFUSED it. There's nothing in his notes about the sender.")
	return l


# ================================================================ what's out there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) != Sides.WAITING or p.things.has("sd_se_slip"): return
	p.put("sd_se_slip", SLIP[0], SLIP[1], 0, {}, {"id": "sd_se_slip", "name": "A slip, on a stick", "reach": 1.4})


static func verb(id: String) -> String: return "Read it" if id == "sd_se_slip" else ""
static func wants(id: String) -> bool:
	if id == "sd_se_slip": return Sides.at(SIDE.id) == Sides.WAITING
	return Sides.on(SIDE.id) and (id == "@" + WHO and (not has("met") or has("out")) or id == WALL and has("met") and not has("tash"))


static func tick(g: Game, _dt: float) -> void:
	if g.norb == null or g.norb._head == null: return
	var on := Sides.on(SIDE.id) and has("tash") and not has("passed") and G.hero == "Norb" and G.special == ""
	var n: Node3D = g.norb._head.get_node_or_null("sd_tash")
	if not on:
		if n: n.queue_free()
		return
	if n == null: _stick(g)
	if has("out") or g.place.key != "pudding" or not g.place.spots.has("sh_po"): return
	if g.place.inside < 0 and g.norb.position.z > g.place.spots.sh_po.z - 1.1: # out of the door is enough, he may go along the wall
		sub()["out"] = 1
		g.bark("I'm out. Now I'm somebody who's just arrived.")


static func _stick(g: Game) -> void:
	var n := Kit.prop("sd_se_tash")
	n.name = "sd_tash"
	n.position = Vector3(0, 0.105, 0.215)
	g.norb._head.add_child(n)


static func use(s: Story, id: String) -> bool:
	if id != "sd_se_slip": return false
	await s.g.talk([["Norb", "\"SORRY WE MISSED YOU. ONE PACKAGE. HELD FOR...\" That's EIGHTEEN YEARS."], ["Norb", "\"TO: N. PLUNKETT. FROM: N. PLUNKETT.\""], ["Norb", "..."], ["Norb", "I've got a HISTORY of this. I'd have been sixteen. What did I know?"],
		["Norb", "\"CHECK ONE. ACCEPT. REFUSE. REFUSED MAIL GOES BACK TO THE SENDER.\" Who'd refuse a package?"]])
	s.g.place.remove("sd_se_slip")
	Sides.begin(s.g, SIDE.id)
	return true


static func first(s: Story, id: String) -> bool:
	if id == WALL and Sides.on(SIDE.id) and has("met") and not has("tash"):
		await _tash(s)
		return true
	if id != "@" + WHO: return false
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		if k >= AFTER.size(): return false
		sub()["k"] = k + 1
		await s.g.talk(AFTER[k])
	elif has("passed"): await _refuse(s)
	elif has("out"): await _back(s)
	elif has("tash"): await s.g.talk([["Norb", "Good afternoon. I've never been in here before."], [WHO, "I watched you put that on."], ["Norb", "..."], [WHO, "Go outside, baby. Then come in again."]])
	elif has("met"): await s.g.talk([["Norb", "I've got a birth certificate. I've got a library card. I've got a note from my mother."], [WHO, "That's just what somebody claiming to be you would have."]])
	else: await _meet(s)
	return true


# ================================================================ the scenes

static func _meet(s: Story) -> void:
	var g := s.g
	await g.talk([["Norb", "You've got a package for me. From me."], [WHO, "Name?"], ["Norb", "Norbert Plunkett."], [WHO, "Then I can't give it to you."], ["Norb", "What?"],
		[WHO, "There's a note taped to it. \"DO NOT GIVE THIS TO ANYBODY CLAIMING TO BE ME. THEY'LL BE VERY GOOD.\""], ["Norb", "That's airtight. Who'd do that?"], [WHO, "You did. You were sixteen. You had a cape on. You stood right there and made me read it back to you."],
		["Norb", "It's been EIGHTEEN YEARS. Why tell me now?"], [WHO, "That's on here too. \"SEND HIM A SLIP WHEN HE'S THIRTY FOUR. HE'LL HAVE IT ALL FIGURED OUT BY THEN.\""], ["Norb", "...Figured WHAT out?"], [WHO, "It doesn't say, baby."],
		["Norb", "But I AM me!"], [WHO, "That's what it says you'd say."], ["Norb", "So I can only have it if I'm NOT me."], [WHO, "If you're not you, baby, come on up to the window."]])
	sub()["met"] = 1
	Sides.found(g, SIDE.id, "I can only have it if I'm NOT me. So I need a disguise. There's a whole wall of faces in here.")


static func _tash(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "\"WANTED. ANSWERS TO 'SMILING PETE'.\" He's got a very good mustache. It's stuck on. It's a real one. I mean, it's a real FAKE one."]])
	Sound.play("snip")
	_stick(g)
	sub()["tash"] = 1
	g.norb.turn(0.0)
	g.cam(g.norb.position + Vector3(0, 0.5, 0), 4.4)
	await g.wait(0.9)
	await g.talk([["Norb", "Hello. How do you do. I like sports."], [WHO, "I'm right here, baby."], ["Norb", "...I'll come back in."]])
	g.cam_back()
	g.loose()
	Sides.found(g, SIDE.id, "I've got to go outside, and come back in as somebody else.")


static func _back(s: Story) -> void:
	var g := s.g
	g.lock()
	if has("name"): await g.talk([["Norb", "Good day. I'm that man from before."], [WHO, "Rick."] if int(sub().name) == 0 else [WHO, "So you are."]])
	else:
		await g.talk([[WHO, "Next."]])
		var i := await g.ask(BACK)
		g.hush()
		sub()["name"] = i
		await g.talk(SAID[i] + [[WHO, "And you're not Norbert Plunkett."], ["Norb", "I've never HEARD of him. He sounds very intelligent."],
			[WHO, "There's a test. He left it with the package. \"HE MIGHT COME IN DISGUISE. READ HIM THESE. HE WON'T BE ABLE TO HELP HIMSELF.\""], ["Norb", "...What are they?"], [WHO, "They're facts, it says. They're all wrong."]])
	var how := await g.play(Tongue.new())
	if how <= 0.0:
		await g.talk([["Norb", "I left something outside. It was me. I'll be right back."]])
		g.loose()
		return
	sub()["tries"] = int(sub().get("tries", 0)) + 1
	if how < 0.5 and int(sub().tries) < 3:
		await g.talk([[WHO, "That's %s you corrected." % ["", "one", "two", "three", "four", "five", "six", "seven"][clampi(roundi((1.0 - how) * Tongue.LIST.size()), 1, 7)]], ["Norb", "I'm very well read. It's a different man's hobby."], [WHO, "You want to step outside and come in again?"], ["Norb", "...Yes, please."]])
		g.loose()
		return
	await g.talk([[WHO, "..."], [WHO, "\"Nice fedora.\" And you didn't say a word."], ["Norb", "It's fine. It's a hat. They're all just hats."], [WHO, "Well. There's no way that's Norbert Plunkett."], ["Norb", "So I can have it!"],
		[WHO, "No, baby. It's his. It's got his name on the front. And you just proved you're not him."], ["Norb", "If I'm me, I can't have it. If I'm NOT me, it isn't mine."], [WHO, "He did seem pleased with himself."], ["Norb", "He was SIXTEEN! He had a CURFEW!"]])
	sub()["passed"] = 1
	g.loose()
	Sides.found(g, SIDE.id, "I've been outsmarted by a boy in a cape. There's got to be something about it on that slip.")


static func _refuse(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "It's me again. I'm Norbert Plunkett."], [WHO, "Then I can't give it to you."], ["Norb", "I know. I've been reading the slip. \"CHECK ONE. ACCEPT. REFUSE. REFUSED MAIL GOES BACK TO THE SENDER.\""], [WHO, "It's good reading."]])
	var i := await g.ask(WAYS)
	if g.robot and has("miss"): i = 2
	g.hush()
	if i < 2:
		sub()["miss"] = 1
		await g.talk(NO[i])
		g.loose()
		return
	await g.talk([["Norb", "I don't WANT it."], [WHO, "Say that again?"], ["Norb", "It's addressed to me, and I don't want it. I REFUSE it. Take it away."], [WHO, "..."]])
	Sound.play("stamp")
	await g.wait(0.6)
	await g.talk([[WHO, "\"REFUSED.\" Then it goes back to the sender."], ["Norb", "Good. I hope it's very far."], [WHO, "..."], [WHO, "Next."], ["Norb", "Hello. I'm the sender."], [WHO, "Is there a note about the sender? There is not. Sign here."]])
	Sound.play("thud", -4.0)
	var box := Kit.prop("sd_se_box")
	box.position = g.norb.position + Vector3(0, 0.95, 0) + g.norb.basis.z * 0.45
	g.place.add_child(box)
	g.norb.pose = "carry"
	await g.talk([["Norb", "I beat him. I beat me. I'm the SMARTEST PERSON I'VE ever..."], ["Norb", "There's a letter on top."]])
	await _letter(s)
	box.queue_free()
	g.norb.pose = "stand"
	await g.talk([["Norb", "Right. I need a box, and some tape, and a very big marker. This one goes to me when I'm fifty-two."], ["Norb", "\"DO NOT GIVE THIS TO ANYBODY CLAIMING TO BE ME.\""], [WHO, "\"They'll be very good.\""], ["Norb", "They'll be FANTASTIC."],
		[WHO, "I'll put it with the other one."], ["Norb", "What other one?"], [WHO, "The other one for you when you're fifty-two. From you. It's been here a while."], ["Norb", "I haven't SENT it yet!"], [WHO, "Well, that's what it says on it."]])
	await g.wait(0.6)
	await g.talk([["Norb", "\"YOU HAVEN'T SENT THIS YET. LEAVE IT ALONE.\""], ["Norb", "...That's MY handwriting."], ["Norb", "It's gotten better."]])
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 10, "It was in with the letter. \"FOR A CAB, IN CASE YOU'RE STILL HIDING.\"")


static func _letter(s: Story) -> void:
	var g := s.g
	await g.talk([[THEN, "TO ME. IF YOU'RE READING THIS, YOU TRICKED A GOVERNMENT OFFICE. GOOD. I WAS WORRIED YOU'D GET BORING."], [THEN, "ANSWER THESE. BE HONEST. I'LL KNOW."], [THEN, "NUMBER ONE. DO WE STILL LIVE AT MOM'S?"]])
	var i := await g.ask(HOME)
	g.hush()
	sub()["home"] = i
	await g.talk([HOMES[i], [THEN, "(TURN OVER.) IF IT'S YES: DOES SHE STILL DO TENDERS ON FRIDAYS?"], ["Norb", "...Yes."], [THEN, "THEN DON'T YOU DARE MOVE."], [THEN, "NUMBER TWO. DO WE HAVE A CAR?"]])
	i = await g.ask(CAR)
	g.hush()
	sub()["car"] = i
	await g.talk([CARS[i], [THEN, "IF IT'S NO: LAME. IF IT'S ANYTHING ELSE, THAT MEANS NO."], ["Norb", "He's very rude."], [WHO, "He was a delight."], [THEN, "NUMBER THREE. HAVE WE EVER LOST AN ARGUMENT?"], ["Norb", "Finally. An EASY one."]])
	i = await g.ask(["No", "NO", "Not that I've been TOLD"])
	g.hush()
	await g.talk([["Norb", ["No.", "NO. Not ONCE.", "Not that I've ever been told."][i]], [THEN, "(TURN OVER.) YOU JUST LOST ONE TO A SIXTEEN YEAR OLD."], ["Norb", "..."], [WHO, "I did say he was a delight."]])


# ================================================================ not saying it

class Tongue extends Mini:
	## Somebody's being wrong at him, out loud. Hold it in. He can't breathe while he does, so he's got to let go a little, and then it comes up.
	const LIST := [ # what she reads out, how badly it wants to be put right, and what comes out if it does
		["\"Dolphins are a kind of fish.\"", 0.3, "MAMMALS!"],
		["\"We only use ten percent of our brains.\"", 0.36, "It's all of it! Even YOURS!"],
		["\"Frankenstein was the monster.\"", 0.42, "He was the DOCTOR!"],
		["\"It's pronounced nucular.\"", 0.46, "CLEAR! It's got clear in it!"],
		["\"There's nothing up there. We've looked.\"", 0.5, "WHERE? For how long?"],
		["\"Ranch is just mayonnaise.\"", 0.55, "It's got HERBS in it!"],
		["\"Nice fedora.\"", 0.6, "It's a TRILBY!"],
	]
	const WORDS := "WELL, ACTUALLY"
	const HELD := ["Mm-hm.", "You all right?", "You want a glass of water?", "That vein's doing something.", "He said you'd go pink.", "You can blink, baby.", "..."]
	const SLIPPED := ["There it is.", "He said you'd say that.", "Mm-hm. I'm writing that down."]
	const LONG := 4.6
	var n := 0
	var urge := 0.0 # how much of it's gotten out
	var air := 1.0
	var down := false
	var left := LONG
	var gap := 1.2 # till she reads the next
	var gasp := 0.0
	var good := 0
	var says := ""
	var her := "It says here to read them slowly, and look at you."
	var out := "" # what he's just come out with
	var ease := 1.0

	func helped() -> void: ease = 0.6
	func begin() -> void:
		if Settings.easy: ease = 0.65

	func step(dt: float) -> void:
		if ended: return
		if gap > 0.0:
			gap -= dt
			air = minf(1.0, air + dt)
			urge = maxf(0.0, urge - dt)
			if gap > 0.0: return
			if n >= LIST.size():
				end(clampf(float(good) / LIST.size(), 0.1, 1.0), 0.4)
				return
			says = LIST[n][0]
			out = ""
			left = LONG
			air = 1.0
			urge = 0.12
			return
		left -= dt
		gasp = maxf(0.0, gasp - dt)
		if down and gasp <= 0.0:
			urge = maxf(0.0, urge - dt * 0.5)
			air -= dt * 0.44
			if air <= 0.0: # there's only so long
				air = 0.0
				gasp = 1.2
				her = "Breathe, baby. A LITTLE."
				Sound.play("whoosh", -8.0)
		else:
			urge += dt * LIST[n][1] * ease * (2.0 if gasp > 0.0 else 1.0)
			air = minf(1.0, air + dt * 0.8)
		if urge >= 1.0:
			out = LIST[n][2]
			her = SLIPPED[n % 3]
			Sound.play("bonk", -6.0)
			_on()
		elif left <= 0.0:
			good += 1
			her = HELD[n]
			Sound.play("good", -12.0)
			poof(area.position + Vector2(620, 180), "", UI.GREEN, 7)
			_on()

	func _on() -> void:
		n += 1
		gap = 1.6 if out != "" else 0.9

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif e.is_action("g_use"): down = e.is_pressed()
		elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT: down = e.pressed
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("DON'T SAY IT", "Hold %s to keep it in. Let go to breathe." % Controls.key("use"))
		var a := area.position
		draw_rect(Rect2(a + Vector2(24, 62), Vector2(832, 346)), Color("28303c"))
		var held := down and gasp <= 0.0 and gap <= 0.0
		var c := a + Vector2(236, 262) + (Vector2(randf_range(-2, 2), randf_range(-2, 2)) if held and air < 0.45 and Settings.jolts else Vector2.ZERO)
		var skin := Color("ecc4aa").lerp(Color("c84a5a"), (1.0 - air) * 0.85)
		var puff := (18.0 if held else 0.0) + (1.0 - air) * 14.0
		draw_rect(Rect2(c + Vector2(-92, 118), Vector2(184, 28)), Color("22222a")) # his collar
		draw_circle(c + Vector2(0, 34), 92, Color("7a5434")) # beard
		draw_circle(c, 88, skin)
		for x: float in [-1.0, 1.0]: draw_circle(c + Vector2(x * (58 + puff * 0.6), 34), 34 + puff, skin)
		draw_rect(Rect2(c + Vector2(-124, -66), Vector2(248, 15)), Color("1e1e24"))
		draw_colored_polygon(PackedVector2Array([c + Vector2(-80, -62), c + Vector2(-66, -134), c + Vector2(-14, -122), c + Vector2(14, -122), c + Vector2(66, -134), c + Vector2(80, -62)]), Color("26262e"))
		draw_rect(Rect2(c + Vector2(-79, -82), Vector2(158, 18)), Color("a83a34"))
		for x: float in [-36.0, 36.0]:
			draw_circle(c + Vector2(x, -18), 29, Color("f4f0e8"))
			draw_arc(c + Vector2(x, -18), 29, 0, TAU, 32, Color("1c1818"), 6)
			draw_circle(c + Vector2(x + (0.0 if held else 9.0), -18), 6 + (3.0 if urge > 0.6 else 0.0), Color("1c1818"))
		draw_line(c + Vector2(-8, -18), c + Vector2(8, -18), Color("1c1818"), 6)
		if out != "": draw_circle(c + Vector2(0, 62), 26, Color("5a1c20"))
		elif held: draw_line(c + Vector2(-22, 62), c + Vector2(22, 62), Color("6a3a34"), 6)
		else: draw_circle(c + Vector2(0, 62), 8 + urge * 12, Color("5a1c20"))
		for x: float in [-1.0, 1.0]: draw_colored_polygon(PackedVector2Array([c + Vector2(0, 30), c + Vector2(x * 26, 26), c + Vector2(x * 58, 44), c + Vector2(x * 30, 48), c + Vector2(0, 42)]), Color("2a1a12")) # and the mustache
		var box := Rect2(a + Vector2(424, 196), Vector2(404, 118)) # what's on its way out
		var hot := UI.GREEN.lerp(Color("ff6a4a"), clampf(urge * 1.2, 0.0, 1.0))
		draw_rect(box, Color("14181c"))
		draw_rect(box, hot, false, 3)
		draw_colored_polygon(PackedVector2Array([box.position + Vector2(0, 40), box.position + Vector2(-46, 86), box.position + Vector2(0, 74)]), hot)
		if out != "": middle(box.get_center() + Vector2(0, 11), out, fit(Kit.bold, out, 30, 380), Color("ff8a6a"), Kit.bold)
		else:
			var w := Kit.bold.get_string_size(WORDS, HORIZONTAL_ALIGNMENT_LEFT, -1, 40).x
			text(box.get_center() + Vector2(-w / 2, 14), WORDS.left(ceili(urge * WORDS.length())), 40, hot, Kit.bold)
		text(a + Vector2(424, 356), "Breath", 18, UI.TEXT, Kit.bold)
		draw_rect(Rect2(a + Vector2(504, 342), Vector2(324, 16)), Color("14181c"))
		draw_rect(Rect2(a + Vector2(504, 342), Vector2(324 * air, 16)), Color("8ad0e8") if air > 0.3 else Color("ff6a4a"))
		for i in LIST.size(): draw_circle(a + Vector2(436 + i * 26, 386), 7, UI.AMBER if i == n and gap <= 0.0 else Color(1, 1, 1, 0.35 if i < n else 0.12))
		draw_rect(Rect2(a + Vector2(424, 84), Vector2(404, 84)), Color("f0ead8")) # her card
		var px := fit(Kit.hand, says, 27, 370)
		var lines := says.split(" ")
		var one := ""
		var two := ""
		for k: String in lines:
			if two == "" and Kit.hand.get_string_size(one + k, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x < 370: one += k + " "
			else: two += k + " "
		draw_string(Kit.hand, a + Vector2(440, 120 if two != "" else 136), one, HORIZONTAL_ALIGNMENT_LEFT, -1, px, Color("2a2420"))
		if two != "": draw_string(Kit.hand, a + Vector2(440, 152), two, HORIZONTAL_ALIGNMENT_LEFT, 380, px, Color("2a2420"))
		draw_rect(Rect2(a + Vector2(24, 418), Vector2(832, 60)), Color("1c1f20"))
		text(a + Vector2(44, 456), WHO, 20, Color("a8c0f0"), Kit.bold)
		text(a + Vector2(130, 456), her, fit(Kit.hand, her, 27, 700), UI.TEXT, Kit.hand)


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("sd_se_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_se_slip":
			m.box(Vector3(0, 0.5, 0), Vector3(0.05, 1.0, 0.05), Color("8a6a48")).box(Vector3(0, 0.98, 0.04), Vector3(0.44, 0.34, 0.015), Color("f0a070"))
			m.say(Vector3(0, 1.05, 0.055), Vector3.ZERO, "SORRY WE\nMISSED YOU", 0.075, Color("2a2a4a"))
			for i in 2: m.box(Vector3(-0.12, 0.93 - i * 0.055, 0.05), Vector3(0.035, 0.035, 0.004), Color("f8f4ec")).box(Vector3(0.04, 0.93 - i * 0.055, 0.05), Vector3(0.2, 0.014, 0.004), Color("2a2a4a"))
		"sd_se_tash":
			for x: float in [-1.0, 1.0]: m.bar(Vector3(0, 0.0, 0), Vector3(x * 0.1, -0.012, -0.012), 0.027, Color("2a1a12"), 0, 0, 6).bar(Vector3(x * 0.1, -0.012, -0.012), Vector3(x * 0.15, 0.03, -0.035), 0.015, Color("2a1a12"), 0, 0, 6)
		"sd_se_box":
			m.box(Vector3.ZERO, Vector3(0.44, 0.26, 0.32), Color("b08a5a")).box(Vector3(0, 0.0, 0), Vector3(0.07, 0.265, 0.325), Color("d8c8a0")).box(Vector3(0.1, 0.135, 0.02), Vector3(0.18, 0.006, 0.14), Color("f4f0e4"))
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the package, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("there's no post office")
		print("ROBOT nothing in the mail")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	if p.path(g.norb.position, p.nearest_free(p.things.sd_se_slip.at)).is_empty(): bad.call("he can't get to the slip")
	await s.use("sd_se_slip")
	if not Sides.on(SIDE.id) or p.things.has("sd_se_slip"): bad.call("it doesn't begin")
	G.follow = SIDE.id
	Sides.nip(g, p.spots.sh_po_in)
	if not p.folk.has(WHO): return bad.call("nobody's at the window")
	Shops.sub("met")["po"] = 1
	await s.use("@" + WHO)
	if not has("met") or note().at != WALL: return bad.call("she doesn't tell him")
	await s.use("@" + WHO)
	await s.use(WALL)
	tick(g, 0.1)
	if not has("tash") or g.norb._head.get_node_or_null("sd_tash") == null: return bad.call("he hasn't got the mustache")
	await s.use("@" + WHO)
	if has("name"): bad.call("she didn't see him put it on")
	g.norb.position = p.nearest_free(p.spots.sh_po + Vector3(0, 0, 0.6))
	p.inside = -1
	tick(g, 0.1)
	if not has("out"): return bad.call("he never went out")
	Sides.nip(g, p.spots.sh_po_in)
	await s.use("@" + WHO)
	if not has("passed"): return bad.call("he's still himself")
	tick(g, 0.1)
	await g.get_tree().process_frame
	if g.norb._head.get_node_or_null("sd_tash") != null: bad.call("it's still on his face")
	for i in 8: if Sides.at(SIDE.id) != Sides.DONE: await s.use("@" + WHO)
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
	for i in AFTER.size(): await s.use("@" + WHO)
	if g.busy != 0 or g.norb.pose != "stand": bad.call("he's stuck")
	for how in 3: # kept in with a bit of care, not at all, and without ever letting go
		var m := Tongue.new()
		m.begin()
		var steps := 0
		while (m.n < Tongue.LIST.size() or m.gap <= 0.0) and steps < 6000:
			m.down = how == 2 or how == 0 and (m.urge > 0.55 if not m.down else m.urge > 0.1 and m.air > 0.12)
			m.step(0.02)
			steps += 1
		if steps >= 6000 or how == 0 and m.good < Tongue.LIST.size() - 1 or how == 1 and m.good > 0 or how == 2 and m.good > 4: bad.call("%d of them can be kept in" % m.good)
		m.free()
	print("ROBOT refused")
	G.extra.erase("sides")

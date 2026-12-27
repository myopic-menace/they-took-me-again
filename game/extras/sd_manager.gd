class_name SdManager
extends RefCounted
## Whose Mustache Is That? Somebody's drawn on the manager's picture, outside Spoon & Save, and there's another detective looking at it. The first
## one with Merritt Crane in it (crane.gd). SPOILERS: docs/spoilers/rival-SPOILERS.md
##
## Sides.sub("sd_manager"): gen, pen, box (what he's found out), k (talks with Kenny), g_ (with Geneva), and what crane.gd keeps.

const SIDE := {"id": "sd_manager", "n": 1.7, "title": "Whose Mustache Is That?", "sticker": "eye",
	"lead": "Somebody's drawn a mustache on the manager of Spoon & Save. On the picture out front. It's still wet.",
	"truth": "It was his own mustache. He was only keeping the picture up to date. We'd all been too nice to say anything."}
const CRANE := {
	"on": ["(Crane's telling people it was Geneva. They're nodding.)", "(That was Crane, on the phone to the Post. Spelling \"Geneva\".)"],
	"note": "says it was Geneva", "out": "\"CASHIER DEFACES MANAGER.\"",
	"win": ["MUSTACHE IS REAL, SAYS OWNER", "\"It's coming in,\" he confirms", "The mustache on the sign at Spoon & Save belongs to the manager. He's been adding to it by hand, so that the picture keeps up with the face. He would like people to say something. Solved by N. Plunkett, a reader."],
	"scoop": ["CASHIER DEFACES MANAGER", "CASE CLOSED, by Merritt Crane", "The mustache on the sign at Spoon & Save was drawn by a jealous cashier. She was passed over, and she owns a pen. This writer had it solved by lunch, and had lunch."],
	"fix": ["MANAGER NOT DEFACED AFTER ALL", "Correction", "This paper said that a cashier drew a mustache on her manager. It's his. He grew it. N. Plunkett was right, and has asked us to say so on the front page, in this size, with his middle initial. It's N."]}
const KENNY := "Kenny"
const BY := "Merritt, by the sign"
const IN := "Merritt, by the samples"
const NAMES := {KENNY: "a8d8b0"}
const LOOKS := {KENNY: {"skin": "e8c0a0", "hair": "3a261a", "hair_style": "messy", "beard": "wisp", "top": "f4f4ee", "tie": "3a7a4a", "apron": "3a7a4a", "legs": "3a3e4a", "badge": true, "tall": 1.03}}
const FACTS := ["Every picture of a manager is hung at the same height. They're looking at your wallet.", ["@" + KENNY, "He's had the door open for every person in this town. He's never once been asked who he is."]]

const PAPERS := ["Geneva's letter. \"You offered me manager. No thank you. It's not that kind of face.\"", "The sheet for the good pen. \"6:50 AM. Back by 6:55. Signed, MANAGEMENT.\"", "Five weeks of pictures. One more whisker a day, and never a day missed."]
const CASE := {"title": "CASE CLOSED, BY MERRITT CRANE", "who": Crane.WHO, "stamp": ["RIGHT", "WRONG"], "true": "Crane's RIGHT about that one. It hurts.", "wants": "Which of mine says it isn't so? Or is it so?",
	"how": ["Crane says something about the case.", "If one of your three finds says it's wrong, pick that.", "If none of them does, pick the green card."],
	"ask": "Crane's got an audience, and a sample. I've got three pieces of paper.", "papers": PAPERS,
	"says": [["The cashier wanted to be manager. She was passed over.", 0, "\"No thank you.\" ...It's underlined. I see. She might have mentioned it."],
		["It was done in the middle of the day, when everybody was looking at the bananas.", 1, "Ten to seven. The bananas hadn't been unwrapped. That's awkward, for the bananas."],
		["It was done with a pen.", -1, "Thank you. I was rather hoping to get one."],
		["And it was done in a temper. All at once. You can see it in the line.", 2, "A whisker a day. For five weeks. That isn't a temper. That's a garden."]],
	"no": ["That's a very nice piece of paper. It's about something else.", "I don't see it. I did look, and I looked quickly.", "Take your time. They're bringing out more cheese."]}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func all_three() -> bool: return has("gen") and has("pen") and has("box")
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func store(p: Place) -> Vector2: return Vector2(p.get_meta("shops").gr) if p.has_meta("shops") and p.get_meta("shops").has("gr") else Vector2.INF
static func can(p: Place) -> bool: return p.key == "pudding" and store(p).is_finite() and p.things.has("gr_till") and p.spots.has("sh_gr_in")
static func open() -> bool: return not Hours.whole() or G.hour >= ShGrocery.INFO.hours[0] and G.hour < ShGrocery.INFO.hours[1]


static func note() -> Dictionary:
	var late := "" if open() else " (They open at seven.)"
	if all_three(): return {"hint": "Crane's in Spoon & Save, by the free samples, telling people how it was done. And I've got three things that say it wasn't." + late + Crane.note(SIDE.id), "at": "@" + IN if Game.me.place.folk.has(IN) else "sh_gr_door"}
	var l: Array = []
	if not has("gen"): l.append("ask Geneva, at the register")
	if not has("pen"): l.append("see who's had the good pen")
	if not has("box"): l.append("look in the box by the carts")
	return {"hint": "Spoon & Save, downtown. I should " + (", and ".join([", ".join(l.slice(0, -1)), l[-1]]) if l.size() > 1 else l[0]) + "." + late + Crane.note(SIDE.id), "at": "@Geneva" if not has("gen") else "sd_ma_pen" if not has("pen") else "sd_ma_box"}


static func got() -> Array:
	var l: Array = ["\"YOUR MANAGER TODAY: KENNY.\" There's a mustache on him, in pen. It was wet at five past the hour.", "There's another detective. A flat cap, a scarf, and a bag full of notes. Merritt Crane, of the Pudding Post."]
	if has("gen"): l.append("Geneva didn't want to be manager. She's got it in writing. She said, \"The one on the picture?\" As if there's another one.")
	if has("pen"): l.append("The good pen. Out at ten to seven, back at five to. Signed, management. They've stolen his face AND his job.")
	if has("box"): l.append("The machine prints a clean one every night. By morning there's a mustache. It's one whisker bigger every day.")
	if over(): l.append("It's Kenny's. He grew it. It takes about five weeks, and one person to say so.")
	return l


# ================================================================ who's where

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not can(p): return
	var c := store(p)
	p.remove("sd_ma_sign")
	p.put("sd_ma_sign", c.x + 15.1, c.y + ShGrocery.D + 0.9, 0, {"n": 1 if over() else 0}, {"id": "sd_ma_sign", "name": "Today's manager", "reach": 1.4})
	if Sides.on(SIDE.id):
		if not p.things.has("sd_ma_box"): p.put("sd_ma_box", c.x + 19.4, c.y + ShGrocery.D + 0.9, 0, {}, {"id": "sd_ma_box", "name": "A box of old pictures", "reach": 1.4})
		if not p.things.has("sd_ma_pen"): p.put("sd_ma_pen", c.x + 23.0, c.y + 8.7, 0, {}, {"id": "sd_ma_pen", "name": "The good pen", "reach": 2.0, "free": true})
	elif over(): for id: String in ["sd_ma_box", "sd_ma_pen"]: p.remove(id)
	_who(p)


## Kenny's got the door. Merritt's got the samples.
static func _who(p: Place) -> void:
	var c := store(p)
	var me := Vector2(Game.me.norb.position.x, Game.me.norb.position.z) if Game.me != null and Game.me.norb != null else Vector2.INF
	var within := Rect2(c, Vector2(ShGrocery.W, ShGrocery.D)).has_point(me)
	for q: Array in [[KENNY, true, Vector3(c.x + 10.8, 0, c.y + ShGrocery.D - 1.2), 60.0], [IN, Sides.on(SIDE.id), Vector3(c.x + 17.2, 0, c.y + 12.4), 90.0]]:
		if q[1] and (open() or within):
			if p.folk.has(q[0]): continue
			if q[0] == IN: Crane.stand(p, q[2], q[3], IN)
			else: p.person(KENNY, q[2].x, q[2].z, q[3])
		elif p.folk.has(q[0]) and (not within or not q[1]): p.drop(q[0])


static var _t := 0.0

static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 1.0 or g.place == null or g.norb == null: return
	_t = 0.0
	if g.place.key == "pudding" and G.hero == "Norb" and G.special == "" and g.busy == 0 and Sides.at(SIDE.id) != Sides.NONE and can(g.place): _who(g.place)


static func verb(id: String) -> String: return {"sd_ma_sign": "Look at the manager", "sd_ma_box": "Look through the pictures", "sd_ma_pen": "See who's had the pen"}.get(id, "")


static func wants(id: String) -> bool:
	if id == "sd_ma_sign": return Sides.at(SIDE.id) == Sides.WAITING
	if not Sides.on(SIDE.id): return false
	return id == "@Geneva" and not has("gen") or id == "sd_ma_pen" and not has("pen") or id == "sd_ma_box" and not has("box") or id == "@" + IN and all_three()


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sd_ma_sign": await _sign(g)
		"sd_ma_box": await _box(g)
		"sd_ma_pen": await _pen(g)
		"@" + KENNY: await _kenny(g)
		"@" + IN:
			if all_three(): await _show(g)
			else: await _samples(g)
		_: return false
	return true


static func first(s: Story, id: String) -> bool:
	if id != "@Geneva" or not Sides.on(SIDE.id) or has("gen"): return false
	var g := s.g
	g.lock()
	await g.talk([["Norb", "Did you draw on the manager?"], ["Geneva", "You're the second one who's asked, hon. The first one wrote it down before I'd answered."], ["Norb", "Crane says they passed you over."], ["Geneva", "They offered it to me. It comes with a picture out front. I wrote back, and I said it's not that kind of face."], ["Norb", "Can I see the letter?"], ["Geneva", "It's under the tray. I read it when we're slow."],
		["Norb", "Has Kenny said anything? About the mustache?"], ["Geneva", "..."], ["Geneva", "The one on the picture?"], ["Norb", "What other one IS there?"], ["Geneva", "Have a grape, hon."]])
	sub()["gen"] = true
	g.loose()
	Sides.found(g, SIDE.id, "It wasn't Geneva. She never wanted the job. She's got it in writing.")
	return true


# ================================================================ out in front

static func _sign(g: Game) -> void:
	if over():
		g.bark(Fresh.of(["He's drawn a hat on it. It's on order.", "\"YOUR MANAGER TODAY.\" It's a very good likeness. It's getting better."]))
		return
	if Sides.on(SIDE.id):
		g.bark("The ink's dry now. It's a good, even line. They took their time.")
		return
	var p := g.place
	g.lock()
	var at: Vector3 = p.things.sd_ma_sign.at
	await g.talk([["Norb", "\"YOUR MANAGER TODAY: KENNY.\""], ["Norb", "Somebody's drawn a mustache on him."], ["Norb", "..."], ["Norb", "It's still wet."]])
	var w := Crane.stand(p, at + Vector3(5.5, 0, 2.6), 270, BY)
	await g.walk(w, p.nearest_free(at + Vector3(1.2, 0, 1.5)))
	g.face(w, p.things.sd_ma_sign.node)
	await g.talk([[Crane.WHO, "Ballpoint. Nine strokes. And somebody has very good posture."]])
	g.face(g.norb, w)
	g.face(w, g.norb)
	await g.talk([["Norb", "Who are YOU?"], [Crane.WHO, "Merritt Crane, of The Pudding Post. I'm the new detective. The column's called \"Case Closed\"."], ["Norb", "The Post hasn't GOT a detective. I've written to them about it. Ninety times."], [Crane.WHO, "Yes. That's how they knew they wanted one."],
		["Norb", "..."], [Crane.WHO, "This one's simple enough. The cashier was passed over for manager, and she owns a pen. I'll write it up after the samples."], ["Norb", "You haven't even gone in."], [Crane.WHO, "I read the sign. It's nearly always on the sign."]])
	await g.walk(w, p.nearest_free(p.spots.sh_gr))
	p.drop(BY)
	await g.talk([["Norb", "That's MY case. I was looking at it first."], ["Norb", "And that's a cap. Where's the BRIM on it?"]])
	g.loose()
	Sides.begin(g, SIDE.id)
	Crane.begin(SIDE.id)
	people(p)


# ================================================================ what there is to find

static func _pen(g: Game) -> void:
	if has("pen"):
		g.bark("\"PLEASE SIGN FOR THE GOOD PEN.\" It's on a string. It's got a better life than most pens.")
		return
	g.lock()
	await g.talk([["Norb", "\"PLEASE SIGN FOR THE GOOD PEN.\" There's a sheet."], ["Norb", "\"6:50 AM. Back by 6:55.\" They don't OPEN till seven. Somebody was in here in the dark."], ["Norb", "And they've signed it. \"MANAGEMENT.\""], ["Norb", "First they take his face. Now they've got his job."]])
	sub()["pen"] = true
	g.loose()
	Sides.found(g, SIDE.id, "Whoever it was had the good pen at ten to seven, before the store opened. They signed as the manager.")


static func _box(g: Game) -> void:
	if has("box"):
		g.bark("Five weeks of Kenny. He starts out clean, and he ends up like a sea captain. A young one.")
		return
	g.lock()
	await g.talk([["Norb", "\"OLD MANAGERS. RECYCLE.\" They're all Kenny."], ["Norb", "The machine prints a clean one every night. And by the time they open, he's got a mustache."], ["Norb", "They've been dropped. If I put them back in order, I'll see how this person works."]])
	if await g.play(Whiskers.new()) <= 0.0:
		g.loose()
		return
	await g.talk([["Norb", "It grows. It's one whisker a day, and they never miss a day."], ["Norb", "That isn't a prank. A prank's got a punch line. This has got patience."]])
	sub()["box"] = true
	g.loose()
	Sides.found(g, SIDE.id, "There's a new picture every day, and the mustache is always one whisker bigger than the last.")


static func _kenny(g: Game) -> void:
	var k := int(sub().get("k", 0))
	sub()["k"] = k + 1
	if over():
		await g.talk([
			[[KENNY, "A lady said, \"Nice mustache.\" Out loud. In dairy."], ["Norb", "What did you do?"], [KENNY, "I opened the door for her. She was leaving anyway, but I opened it for her."]],
			[["Norb", "You're the manager. Do you still have to hold the door?"], [KENNY, "I don't have to. I manage it."]],
			[[KENNY, "I didn't shave the neck, sir."], ["Norb", "How is it?"], [KENNY, "Warm."], ["Norb", "That's how it starts."]]][k % 3])
		return
	if not Sides.on(SIDE.id):
		await g.talk([[KENNY, "Welcome to Spoon & Save, sir. I've got the door."], ["Norb", "...So YOU'RE Kenny."], [KENNY, "Is there anything you'd like to say about the store? Or the staff? Or anybody's face?"], ["Norb", "No?"], [KENNY, "Okay."]])
		return
	await g.talk([
		[["Norb", "I'm here about the mustache."], [KENNY, "You noticed?"], ["Norb", "It's the first thing I saw."], [KENNY, "What did you think?"], ["Norb", "I think it's an outrage."], [KENNY, "..."], [KENNY, "Is it the sides?"], ["Norb", "It's ALL of it, Kenny."], [KENNY, "I'll work on it, sir."], ["Norb", "No. You leave it to me."]],
		[["Norb", "When did you first see it?"], [KENNY, "About five weeks ago. In the bathroom mirror."], ["Norb", "They got into the bathroom?"], [KENNY, "Who did?"], ["Norb", "That's what I'm going to find out."]],
		[["Norb", "Has anybody said anything to you about it?"], [KENNY, "No, sir. They look at it, and then they buy something."], ["Norb", "They're scared."], [KENNY, "Of my face?"], ["Norb", "Of what's been DONE to it."]]][k % 3])


static func _samples(g: Game) -> void:
	await g.talk(Fresh.of([
		[[Crane.WHO, "You're still at it? I admire that. I finished before the cheese."], ["Norb", "You haven't talked to anybody."], [Crane.WHO, "I talked to the lady with the tray. She has no motive at all."]],
		[["Norb", "Who's your source?"], [Crane.WHO, "The sign."], ["Norb", "And who's your OTHER source?"], [Crane.WHO, "It's a two sided sign."]],
		[[Crane.WHO, "I read your letters, you know. All ninety. The one about the pigeon was very moving."], ["Norb", "That was a warning."], [Crane.WHO, "I was warned."]]]))


# ================================================================ everybody's in the one room

static func _show(g: Game) -> void:
	var p := g.place
	var c := store(p)
	g.lock()
	var w: Person = p.folk[IN]
	var at := p.nearest_free(Vector3(c.x + 14.2, 0, c.y + 12.2))
	await g.walk(g.norb, at)
	g.face(g.norb, w)
	g.face(w, g.norb)
	g.cam(Vector3(c.x + 17.0, 0.6, c.y + 11.0), 9.4) # as far as Geneva, at her register
	await g.talk([[Crane.WHO, "Good, everybody's here. There's the cashier, the manager, and the gentleman in the coat."], [KENNY, "What's going on?"], ["Norb", "We're going to find out who drew on you, Kenny."], [KENNY, "Oh. Okay. ...Hang on."], ["Norb", "Don't be brave. Sit this one out."], [Crane.WHO, "It was Geneva."], ["Geneva", "What was?"]])
	if await g.play(Turns.Sink.new(CASE.duplicate(true))) <= 0.0:
		g.cam_back()
		g.loose()
		return
	await g.talk([[Crane.WHO, "Then it wasn't the cashier."], [Crane.WHO, "I'll be honest with you. That's never happened to me before."], ["Norb", "It happens to me every day. You keep going."], ["Norb", "So. Somebody who's in here at ten to seven. Somebody who signs as the manager. Somebody who's got one more whisker than they had yesterday."]])
	while true:
		var i := await g.ask(["Kenny, turn to the LIGHT", "It drew ITSELF", "It was the horse out front"])
		g.hush()
		if i == 0: break
		await g.talk([[], [["Norb", "It drew itself."], [Crane.WHO, "I've printed worse."], ["Norb", "...No. It had to sign for the pen."]], [["Norb", "The horse. He's been outside that door every night for years."], ["Geneva", "He's bolted down, hon."], ["Norb", "...That's what I'd say, if I was covering for a horse."]]][i])
	var k: Person = p.folk[KENNY]
	await g.walk(k, p.nearest_free(Vector3(c.x + 15.3, 0, c.y + 11.2)))
	w.position = p.nearest_free(Vector3(c.x + 16.8, 0, c.y + 10.6)) # where she can see it, and we can see her
	g.face(k, g.norb)
	g.face(g.norb, k)
	g.face(w, k)
	await g.talk([["Norb", "Kenny. Turn to the light."]])
	k.turn(deg_to_rad(45))
	g.cam(k.position + Vector3(0, 0.9, 0), 3.0)
	await g.wait(1.0)
	await g.talk([["Norb", "..."], ["Norb", "That isn't a shadow."], [KENNY, "It's coming in, right?"], ["Norb", "YOU did it. You've been drawing on YOURSELF."], [KENNY, "It says on the back. \"PICTURE MUST RESEMBLE MANAGER.\" The machine only knows the old me. So I fix it, every morning."],
		["Geneva", "I thought it was chocolate milk, hon."], [KENNY, "For five weeks?"], ["Geneva", "I thought, that boy loves his milk."]])
	g.cam(Vector3(c.x + 15.4, 0.6, c.y + 12.2), 6.0)
	await g.talk([[KENNY, "So everybody saw it. And nobody said anything."], ["Norb", "We were being NICE, Kenny."], [KENNY, "Oh."], [KENNY, "It feels a lot like the other thing."], ["Norb", "..."], [Crane.WHO, "It's a fine mustache. I should have led with that."], [KENNY, "Yours goes all the way around, sir. How did you DO it?"], ["Norb", "Get your pen, Kenny."]])
	await g.wait(0.7)
	await g.talk([["Norb", "Never shave the neck."], [KENNY, "\"Never... shave... the neck.\""], ["Geneva", "Oh, hon. No."]])
	g.cam_back()
	g.loose()
	Crane.finish(g, SIDE.id, 14, "From the Post, by way of Merritt Crane. \"For the assist.\" The assist?")
	people(p)


# ================================================================ five weeks of Kenny

class Whiskers extends Turns.Desk:
	## Seven of the old pictures, out of order. It's the same man in every one, and what's on his lip has been growing.
	const DAYS := [1, 6, 12, 18, 24, 30, 35] # how far along each of them is
	var order: Array = [3, 0, 5, 2, 6, 1, 4]
	var pick := 0
	var held := false
	var done := 0.0

	func begin() -> void: said = "Which one's first? Look at the lip."
	func matters() -> int: return 0
	func rolls() -> Array: return []

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(24 + i * 120, 140 - (18 if held and i == pick else 0)), Vector2(112, 190))

	func swap(a: int, b: int) -> void:
		var v: int = order[a]
		order[a] = order[b]
		order[b] = v
		Sound.play("paper", -8.0)

	func let_go() -> void:
		held = false
		for i in 6:
			if order[i] > order[i + 1]:
				said = "Not yet. Number %d's got more on it than number %d." % [i + 1, i + 2]
				good = false
				return
		done = 0.01
		good = true
		said = "It isn't seven drawings. It's ONE drawing, and it's in no hurry."
		Sound.play("clue")

	func auto() -> void:
		if done > 0.0: return
		for i in 6: if order[i] > order[i + 1]: return swap(i, i + 1)
		let_go()

	func _input(e: InputEvent) -> void:
		if ended or done > 0.0: return
		var w := way(e)
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif w.x != 0:
			var to := clampi(pick + w.x, 0, 6)
			if held and to != pick: swap(pick, to)
			pick = to
		elif e is InputEventMouse:
			for i in 7: if spot(i).has_point(mouse_at(e)):
				if not held: pick = i
				if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
					if held:
						if i != pick: swap(i, pick)
						pick = i
						let_go()
					else:
						held = true
						Sound.play("tick", -6.0)
		elif Mini.pressed(e):
			if held: let_go()
			else:
				held = true
				Sound.play("tick", -6.0)
		else: return
		get_viewport().set_input_as_handled()

	func step(dt: float) -> void:
		if ended or done <= 0.0: return
		done += dt
		if done > 4.6: end(1.0)

	## The picture on the sign, on a given day.
	func shot(r: Rect2, day: float, on := false) -> void:
		paper(r, Color("fbf8ee"), on)
		var k := r.size.x / 112.0
		var pic := Rect2(r.position + Vector2(7, 7) * k, Vector2(98, 128) * k)
		draw_rect(pic, Color("9ac0a4"))
		var mid := pic.position + Vector2(49, 62) * k
		Dolls.bust(self, SdManager.LOOKS[SdManager.KENNY].merged({"beard": ""}, true), mid, 27.0 * k, {"clip": pic, "slot": "big" if k > 1.5 else "small"})
		var ink := Color("1c2a5a")
		var n := 1 + int(day / 5.0)
		for i in n: # one side, and then the other
			for x: float in [-1.0, 1.0]:
				var u := (i + 0.5) / 8.0
				var from := mid + Vector2(x * (1.5 + u * 17.0), 9.5 + u * 1.5) * k
				draw_line(from, from + Vector2(x * (2.0 + day * 0.14), 3.0 + day * 0.09) * k, ink, 1.7 * k)
		if day > 28.0: for x: float in [-1.0, 1.0]: draw_arc(mid + Vector2(x * 21.0, 9.0) * k, 4.5 * k, 0.4 if x > 0.0 else PI - 0.4, (2.6 if x > 0.0 else PI - 2.6) - (PI if x > 0.0 else -PI), 10, ink, 1.6 * k)
		var big := k > 1.5 # there's no room for all of it on the small ones
		if big: block(Rect2(r.position + Vector2(4, 137) * k, Vector2(104, 20) * k), "YOUR MANAGER TODAY", Atlas.fits("YOUR MANAGER TODAY", 100.0 * k, 22), Color("3a7a4a"), Kit.bold, true)
		block(Rect2(r.position + Vector2(4, 156 if big else 146) * k, Vector2(104, 28) * k), "KENNY", int(20 * k), INK, Kit.bold, true)

	func _draw() -> void:
		frame("FIVE WEEKS OF KENNY", "" if done > 0.0 else ("%s: move it along     %s: put it down     %s leaves it" if held else "%s: pick one     %s: pick it up     %s leaves it") % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		if done > 0.0: # and now he flips through them
			shot(Rect2(area.get_center() + Vector2(-98, -208), Vector2(196, 332)), clampf((done - 0.4) / 3.2, 0.0, 1.0) * 35.0)
			return speaks(436)
		for i in 7:
			if i != pick: shot(spot(i), DAYS[order[i]])
			block(Rect2(area.position + Vector2(24 + i * 120, 344), Vector2(112, 26)), ["THE FIRST", "", "", "", "", "", "THE LAST"][i], 18, Color("fff0d0"), Kit.bold, true)
		shot(spot(pick), DAYS[order[pick]], true)
		speaks(436)


# ================================================================ things

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_ma_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_ma_sign":
			m.size = Vector3(0.8, 1.5, 0.5)
			var wood := Color("8a5a34")
			for x: float in [-0.32, 0.32]: m.bar(Vector3(x, 0, 0.16), Vector3(x * 0.6, 1.5, -0.04), 0.022, wood)
			m.bar(Vector3(0, 0, -0.3), Vector3(0, 1.4, -0.04), 0.022, wood).box(Vector3(0, 0.48, 0.12), Vector3(0.72, 0.04, 0.07), wood)
			var tilt := Vector3(-8, 0, 0)
			m.at(Vector3(0, 0.98, 0.07), tilt).box(Vector3.ZERO, Vector3(0.7, 0.94, 0.03), Color("fbf8ee")).box(Vector3(0, 0.13, 0.016), Vector3(0.58, 0.6, 0.01), Color("9ac0a4"))
			m.box(Vector3(0, -0.08, 0.024), Vector3(0.4, 0.18, 0.012), Color("f4f4ee")).box(Vector3(0, -0.08, 0.032), Vector3(0.06, 0.18, 0.01), Color("3a7a4a"))
			m.ball(Vector3(0, 0.14, 0.024), Vector3(0.12, 0.15, 0.02), Color("e8c0a0")).ball(Vector3(0, 0.26, 0.026), Vector3(0.13, 0.07, 0.022), Color("3a261a"))
			for x: float in [-1.0, 1.0]:
				m.ball(Vector3(x * 0.045, 0.16, 0.044), Vector3(0.014, 0.02, 0.008), Color("1c1a1e"))
				m.bar(Vector3(x * 0.008, 0.105, 0.05), Vector3(x * 0.085, 0.085, 0.048), 0.012, Color("1c2a5a")).bar(Vector3(x * 0.085, 0.085, 0.048), Vector3(x * 0.11, 0.12, 0.046), 0.009, Color("1c2a5a"))
			if int(o.get("n", 0)) == 1: # it's on order
				m.bar(Vector3(-0.17, 0.27, 0.052), Vector3(0.17, 0.27, 0.052), 0.012, Color("1c2a5a")).bar(Vector3(-0.09, 0.27, 0.052), Vector3(-0.07, 0.38, 0.052), 0.01, Color("1c2a5a")).bar(Vector3(-0.07, 0.38, 0.052), Vector3(0.07, 0.38, 0.052), 0.01, Color("1c2a5a")).bar(Vector3(0.07, 0.38, 0.052), Vector3(0.09, 0.27, 0.052), 0.01, Color("1c2a5a"))
			m.say(Vector3(0, -0.24, 0.022), Vector3.ZERO, "YOUR MANAGER TODAY", 0.07, Color("3a7a4a")).say(Vector3(0, -0.37, 0.022), Vector3.ZERO, "KENNY", 0.14, Color("241f1a")).at()
		"sd_ma_box":
			m.size = Vector3(0.7, 0.5, 0.5)
			var card := Color("b88a58")
			m.box(Vector3(0, 0.02, 0), Vector3(0.66, 0.04, 0.46), card)
			for z: float in [-0.22, 0.22]: m.box(Vector3(0, 0.2, z), Vector3(0.66, 0.4, 0.02), card)
			for x: float in [-0.32, 0.32]: m.box(Vector3(x, 0.2, 0), Vector3(0.02, 0.4, 0.44), card.darkened(0.08))
			for i in 6: m.at(Vector3(-0.2 + i * 0.075, 0.3, -0.03 + (i % 3) * 0.03), Vector3(-14 + i * 5, 80 + i * 7, 0)).box(Vector3.ZERO, Vector3(0.36, 0.46, 0.008), Color("fbf8ee")).box(Vector3(0, 0.06, 0.006), Vector3(0.28, 0.28, 0.004), Color("9ac0a4")).at()
			m.say(Vector3(0, 0.2, 0.235), Vector3.ZERO, "OLD MANAGERS", 0.075, Color("4a3018"))
		"sd_ma_pen":
			m.at(Vector3(0, 1.0, 0)).box(Vector3.ZERO, Vector3(0.24, 0.012, 0.32), Color("c89a5a")).box(Vector3(0, 0.009, 0.01), Vector3(0.21, 0.006, 0.27), Color("fbf8ee"))
			for i in 5: m.box(Vector3(-0.02, 0.0135, -0.08 + i * 0.045), Vector3(0.13, 0.002, 0.008), Color("5a6a9a"))
			m.bar(Vector3(0.05, 0.022, 0.1), Vector3(0.12, 0.022, -0.04), 0.009, Color("1c2a5a")).bar(Vector3(0.12, 0.022, -0.04), Vector3(0.1, 0.012, -0.15), 0.003, Color("e8e0d0")).at()
		_: return false
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the manager, " + t)
	var s := g.story
	for late in 2: # first he beats Merritt to it, and then he doesn't
		G.extra.erase("sides")
		G.extra.erase("crane")
		g.set_hour(11.0, true)
		await g.go("pudding", "porch")
		var p := g.place
		if not can(p):
			if Streets.STAGE >= 3: bad.call("there's no grocery store")
			return
		Sides.put(SIDE.id, Sides.WAITING)
		people(p)
		if p.path(g.norb.position, p.nearest_free(p.things.sd_ma_sign.at)).is_empty(): bad.call("he can't get to the sign")
		Sides.nip(g, p.things.sd_ma_sign.at + Vector3(0, 0, 1.3))
		await s.use("sd_ma_sign")
		if not Sides.on(SIDE.id) or not Sides.sub(SIDE.id).has("cr_t") or p.folk.has(BY): bad.call("it doesn't begin")
		G.follow = SIDE.id
		if late == 1:
			sub()["cr_t"] = G.seconds - 9999.0
			Crane.check(g)
			if not Crane.out(SIDE.id): bad.call("it was never printed")
		await s.use("sd_ma_sign")
		await s.use("sd_ma_box")
		Sides.nip(g, p.spots.sh_gr_in)
		_who(p)
		for id: String in ["@Geneva", "@" + KENNY, "@" + IN]: if not p.things.has(id): return bad.call("%s isn't there" % id)
		for i in 3:
			await s.use("@" + KENNY)
			await s.use("@" + IN)
		await s.use("gr_till" if late == 0 else "@Geneva") # she's at the register
		if not has("gen"): bad.call("the register only talks about the list")
		await s.use("sd_ma_pen")
		if not all_three() or note().at != "@" + IN: bad.call("he hasn't got all three")
		await s.use("@" + IN)
		if not over() or p.folk.has(IN) or p.things.has("sd_ma_box"): bad.call("it isn't over")
		if "sd_manager" + ("_fix" if late == 1 else "_win") not in Post.issues().map(func(q: Array) -> String: return q[0]): bad.call("it isn't in the paper")
		for i in 3: await s.use("@" + KENNY)
		await s.use("sd_ma_sign")
		if g.busy != 0: bad.call("he's stuck")
	var m := Whiskers.new() # by hand
	m.begin()
	for i in 7:
		m.pick = m.order.find(i)
		m.held = true
		while m.pick > i:
			m.swap(m.pick, m.pick - 1)
			m.pick -= 1
		m.let_go()
	if m.done <= 0.0: bad.call("the pictures can't be put in order")
	m.free()
	print("ROBOT one more whisker")
	G.extra.erase("sides")
	G.extra.erase("crane")

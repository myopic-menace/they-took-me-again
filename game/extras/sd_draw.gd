class_name SdDraw
extends RefCounted
## Nobody's Canoe. The firemen's raffle of 1971 was never drawn, and Bea Lockhart's had first prize on the roof of her car for forty seven
## years. The drum's in the room over the fire station, and Cyril Budge, who's the committee, sits in front of the door. There are three ways
## past him, and he can always try another: hand him a card that says "BUSY" (gear.gd: it costs money, and that's all it costs), talk (Lines, and
## Small Talk 5 helps), or hide till he does his rounds (Sneaking and the overshoes help). SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_draw"): way (how he got in: cards, talk, sneak), hiding, drum, book, tries, met, k.

const SIDE := {"id": "sd_draw", "n": 4.2, "title": "Nobody's Canoe", "sticker": "question",
	"lead": "There's a canoe on that car. It's been there forty seven years. It's first prize, and nobody's won it.",
	"truth": "The firemen's raffle. He won it, he put it back, and he sat in front of the door for forty seven years."}
const BEA := "Bea Lockhart"
const CYRIL := "Cyril Budge"
const NAMES := {BEA: "f0b888", CYRIL: "b0c0d8"}
const LOOKS := {BEA: {"skin": "e0b090", "hair": "b8b4b0", "hair_style": "waves", "glasses": "c8a040", "top": "8a3a68", "legs": "4a4a5a", "tall": 0.93},
	CYRIL: {"skin": "7a4c34", "hair": "a8a49c", "hair_style": "short", "beard": "tache", "top": "4a78a0", "tie": "e0803a", "legs": "3a3a44", "tall": 0.97}}
const FACTS := ["A raffle's a lottery with a cake in it. You can't be mad at it.", "The first raffle prize was usually a goose. The goose never got a ticket."]
const KEY := "sd_draw"
const PLACES := {KEY: {"door": "in", "out": "sd_dr_out", "zoom": 12.0, "clock": "OVER THE FIRE STATION", "notes": [[4, 9, "Stairs"], [18, 9, "Cyril"], [27, 9, "The drum"]]}}
const NEEDS := "cards"
const GOOD := 5 # at Small Talk, or at Sneaking
const CAR := [251.6, 91.2]
const DOOR := [263.4, 88.35]
const SAID := ["There's a FIRE CODE, sir. It says you.", "The raffle's closed. It's been closed the whole time.", "I heard the floorboard. I know all of them by name."]
const AFTER := [
	[[BEA, "We had it out on the lake, Sunday. We went around in a circle."], ["Norb", "Why?"], [CYRIL, "I only had the one paddle. The other one's second prize."]],
	[["Norb", "So who gets second prize?"], [CYRIL, "I'd have to do another draw."], [BEA, "No."]],
	[[BEA, "I went to the car wash yesterday. I went through it twice."], ["Norb", "What was it like?"], [BEA, "It's like being told a secret by a carpet."]]]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().get(k, "") is String and sub().get(k, "") != "" or sub().get(k, "") is bool and sub()[k]
static func front() -> Vector3: return Vector3(DOOR[0], 0, DOOR[1] + 1.6)


static func can(p: Place) -> bool: return p.key == "pudding" and p.spots.has("cv_fire") and (p.things.has("sd_dr_door") or p.clear(p.spots["cv_fire"], front()))


static func note() -> Dictionary:
	if has("drum") and has("book"): return {"hint": "I know who won it. I've got to talk to Cyril Budge, over the fire station.", "at": "@" + CYRIL if G.place == KEY else "sd_dr_door"}
	if has("way"): return {"hint": "I can get in the back room. There's the drum, and there's the book that says who bought what.", "at": ("sd_dr_book" if has("drum") else "sd_dr_drum") if G.place == KEY else "sd_dr_door"}
	if has("hiding"): return {"hint": "He's doing his rounds. Creep from one lot of coats to the next, and get to the door at the back.", "at": "sd_dr_back"}
	if not has("met"): return {"hint": "The drum's upstairs at the fire station, on Biscuit Street, in the east. There's a door by the fire engine.", "at": "sd_dr_door"}
	return {"hint": "Cyril Budge won't let anybody in the back. I could talk my way in, or hide till he does his rounds." + (" Or I could hand him one of my cards." if Gear.has(NEEDS) else " Or there's \"BUSY\" cards, $%d at %s." % [Gear.price(NEEDS), Gear.whereabouts(NEEDS)]), "at": "@" + CYRIL if G.place == KEY else "sd_dr_door"}


static func got() -> Array:
	var l: Array = ["The firemen's raffle was meant to be drawn on May 8, 1971. They said the drum had jammed. First prize was a canoe, and Bea Lockhart's been driving it around ever since."]
	if has("met"): l.append("Cyril Budge is the raffle committee. He's all of it. He sits in front of the back room.")
	if has("drum"): l.append("The drum isn't jammed. There's an envelope in the lid. \"No. 212. It's mine. I put it back.\"")
	if has("book"): l.append("The book says who had what. Four tickets for Bea Lockhart, and then 212, C. Budge.")
	return l


# ================================================================ outside

static func people(p: Place) -> void:
	if G.hero != "Norb": return
	if p.key == KEY:
		if has("way"): p.unlock("sd_dr_back")
		if has("hiding") and Game.me.guards.is_empty(): sub()["hiding"] = false # he stopped in the middle of it, and it's the desk again
		if not has("hiding") and Sides.at(SIDE.id) != Sides.DONE and not p.folk.has(CYRIL): _at_desk(p)
		return
	if p.key != "pudding" or Sides.at(SIDE.id) == Sides.NONE: return
	if not p.things.has("sd_dr_door"):
		if not can(p): return
		p.put("sd_dr_door", DOOR[0], DOOR[1] - 0.3, 0, {}, {"id": "sd_dr_door", "name": "The door by the engine", "reach": 1.8, "free": true})
		p.put("car", CAR[0], CAR[1], 90, {"c": "8aa86a"}, {"id": "sd_dr_car", "name": "A car with a canoe on it" if Sides.at(SIDE.id) != Sides.DONE else "Bea's car", "reach": 2.2})
		if Sides.at(SIDE.id) != Sides.DONE: p.put("sd_dr_canoe", CAR[0], CAR[1], 90, {}, {"free": true})
		p._mark_paths()
	if not p.folk.has(BEA): _bea(p)
	if Sides.at(SIDE.id) == Sides.DONE and not p.folk.has(CYRIL):
		var a := p.nearest_free(Vector3(CAR[0] + 3.6, 0, CAR[1] + 1.7))
		p.person(CYRIL, a.x, a.z, 320)


static func _bea(p: Place) -> void:
	var a := p.nearest_free(Vector3(CAR[0] + 1.6, 0, CAR[1] + 1.9))
	p.person(BEA, a.x, a.z, 20)


static func _at_desk(p: Place) -> void: p.person(CYRIL, 21.6, 7.4, 270, "stand")


static func verb(id: String) -> String:
	return {"sd_dr_door": "Go upstairs", "sd_dr_out": "Go down", "sd_dr_car": "Look at it", "sd_dr_drum": "Look in the drum", "sd_dr_book": "Read it", "sd_dr_board": "Read it", "sd_dr_prizes": "Look at them"}.get(id, "")


static func wants(id: String) -> bool:
	if id == "@" + BEA: return Sides.at(SIDE.id) == Sides.WAITING
	if not Sides.on(SIDE.id): return false
	match id:
		"sd_dr_door", "@" + CYRIL: return not has("way") or has("drum") and has("book")
		"sd_dr_drum": return not has("drum")
		"sd_dr_book": return not has("book")
		"sd_dr_back": return has("hiding")
	return false


# ================================================================ upstairs

static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 33, 15, Color("0c0c10"), 0)
	p.sky = false
	p.tint = Color("d8c8b0")
	p.glow = 0.85
	var wall := Color("a8a088")
	p.house("dr", 1, 1, 31, 12, {"roof": "none", "c": "181410", "p": 0})
	p.room("dr", "The hall", 1, 5, 22, 7, Color("8a6844"), 1, wall, 17)
	p.room("dr", "The back room", 23, 5, 8, 7, Color("7a6a58"), 1, wall.darkened(0.12), 17)
	for q: Array in [[5, 3, 5], [11, 3, 5], [17, 3, 5]]: # where the coats go, and he can, too
		p.room("dr", "The coats", q[0], q[1], 2, 2, Color("6a5438"), 1, wall.darkened(0.15), 17)
		p.gap(q[0], q[2], 0, 2)
	for x: float in [5.6, 11.6, 17.6]: p.put("coatrack", x, 3.5)
	p.door(23, 8, 1, {"id": "sd_dr_back", "name": "The back room", "lock": "-", "c": "7a3a30"})
	var u := func(id: String, name_: String, more := {}) -> Dictionary: return Places.u("sd_dr_" + id, name_, "", more)
	p.put("sd_dr_stairs", 1.5, 8.5, 90, {}, u.call("out", "The stairs", {"free": true, "reach": 1.6}))
	p.put("notice", 3.2, 5.08, 0, {"t": "VOLUNTEER FIREMEN'S\nRAFFLE. SATURDAY,\nMAY 8, 1971", "w": 1.9, "h": 0.9, "px": 0.14}, u.call("board", "A poster", {"free": true, "reach": 1.8}))
	p.put("notice", 14.4, 5.08, 0, {"t": "THE COMMITTEE\nIS BUSY", "w": 1.4, "h": 0.6, "px": 0.15}, {"free": true})
	p.put("table", 9.0, 11.0, 0, {"w": 2.6, "d": 0.8}, u.call("prizes", "The other prizes", {"reach": 1.7}))
	for x: float in [13.0, 14.2, 15.4]: p.put("stool", x, 11.2)
	p.put("desk", 20.4, 6.0, 0)
	for x: float in [5.7, 11.7, 17.7]: p.put("bulb", x + 0.3, 7.0, 0, {"lc": "ffdca0", "e": 0.7, "r": 6.0}, {"free": true})
	p.put("sd_dr_drum", 27.2, 7.2, 0, {}, u.call("drum", "The raffle drum", {"reach": 1.7}))
	p.put("desk", 29.6, 10.4, 0, {}, u.call("book", "The ticket book", {"reach": 1.7}))
	p.put("boxes", 24.4, 11.2, 0, {"t": "1972"})
	p.put("bulb", 27.4, 8.6, 0, {"lc": "ffdca0", "e": 0.8, "r": 6.0}, {"free": true})
	p.spots = {"in": Vector3(2.8, 0, 8.6), "desk": Vector3(20.4, 0, 8.4), "back": Vector3(25.0, 0, 8.8)}


static func _up(g: Game) -> void:
	sub()["hiding"] = false
	await g.go(KEY, "in", 90.0)
	people(g.place)
	g.ui.fade(0.0, 0.6)


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + BEA:
		await _asks(s)
		return true
	if id == "@" + CYRIL:
		if g.place.key == KEY: await _desk(s)
		else: await _asks(s)
		return true
	if id == "sd_dr_back":
		if has("way"): return false
		if not has("hiding"):
			g.bark("He's sitting right there. He's looking at my hand.")
			return true
		await _slips_in(g)
		return true
	if not id.begins_with("sd_dr_"): return false
	match id:
		"sd_dr_door":
			if Sides.on(SIDE.id): await _up(g)
			else: g.bark("\"RAFFLE. UPSTAIRS.\" The sign's from 1971. So are the stairs." if Sides.at(SIDE.id) == Sides.WAITING else "There's nobody up there now. There's a chair, and it's facing the other way.")
		"sd_dr_out":
			sub()["hiding"] = false
			g.guards.clear()
			await g.go("pudding", g.get_place("pudding").nearest_free(front()))
			g.ui.fade(0.0, 0.5)
		"sd_dr_car": g.bark(Fresh.of(["It's a canoe. It's tied on with a clothesline, and somebody's dusted it.", "The car's had three inspection stickers. The canoe's had one."]) if Sides.at(SIDE.id) != Sides.DONE else "It's four feet shorter. It looks like it got a haircut.")
		"sd_dr_board": g.bark("\"FIRST PRIZE, A CANOE. SECOND PRIZE, A PADDLE.\" That's two happy people who'll have to talk.")
		"sd_dr_prizes": g.bark("Second prize, a paddle. Third prize, a ham. It says \"HAM\", and there's a plate.")
		"sd_dr_drum": await _drum(g)
		"sd_dr_book": await _book(g)
	return true


static func _drum(g: Game) -> void:
	if has("drum"):
		g.bark("It goes around fine. It's gone around fine since 1971.")
		return
	Sound.play("creak", -6.0, 1.2)
	await g.talk([["Norb", "It's not jammed. It goes around like a ferris wheel."], ["Norb", "And there's an envelope. It's taped inside the lid, where you'd only see it if you were going to draw."],
		["...", "(\"MAY 8, 1971. NO. 212. IT'S MINE. I PUT IT BACK. I'LL TELL THEM MONDAY. C.B.\")"], ["Norb", "..."], ["Norb", "It's been a long Monday."]])
	sub()["drum"] = true
	Sound.play("clue")
	G.save()


static func _book(g: Game) -> void:
	if has("book"):
		g.bark("Four for Bea, and one for Cyril. 208 to 212.")
		return
	Sound.play("paper")
	await g.talk([["...", "(\"208, B. LOCKHART. 209, B. LOCKHART. 210, B. LOCKHART. 211, B. LOCKHART. 212, C. BUDGE.\")"], ["Norb", "That's four tickets in a row. Somebody wanted a canoe."]])
	sub()["book"] = true
	Sound.play("clue")
	G.save()


# ================================================================ three ways in

static func _desk(s: Story) -> void:
	var g := s.g
	if has("drum") and has("book"):
		await _tells(s)
		return
	if has("way"):
		await g.talk([[CYRIL, {"cards": "Take your time in there. I'd say I'm busy, but you've got the card.", "talk": "Watch the drum, %s. It's jammed. I've told you that. It's on the form.", "sneak": "I've been around twice. There's nobody here. ...Good evening."}[str(sub().way)].replace("%s", _title())]])
		return
	if not has("met"):
		await g.talk([[CYRIL, "Raffle's closed."], ["Norb", "I just want to see the drum."], [CYRIL, "The drum's jammed. It jammed on May 8, 1971, at two minutes past eight."], ["Norb", "Has anybody tried to FIX it?"],
			[CYRIL, "You'd have to ask the committee."], ["Norb", "Who's the committee?"], [CYRIL, "I'm the committee. I say no."], ["Norb", "(He's put his chair right in front of the door. The legs have worn four holes in the floor.)"]])
		sub()["met"] = true
	var i := await g.ask(["Hand him a card" + ("" if Gear.has(NEEDS) else " (Needs: %s, $%d)" % [Gear.name_of(NEEDS), Gear.price(NEEDS)]), "Talk his way in (hard)", "Say good night, and hide (hard)", "Leave it"])
	g.hush()
	match i:
		0:
			if not Gear.need(g, NEEDS): return
			g.lock()
			await g.talk([["Norb", "(He hands him a card.)"], [CYRIL, "\"BUSY.\""], [CYRIL, "..."], [CYRIL, "I haven't seen one of these since Harold. The whole committee had them."], [CYRIL, "Well, if you're BUSY, you'd better go on in. I'd only be in your way."]])
			await _in(g, "cards")
			g.loose()
		1: await _talks(g)
		2: await _hides(g)


static func _in(g: Game, way: String) -> void:
	sub()["way"] = way
	sub()["hiding"] = false
	g.place.unlock("sd_dr_back")
	Sound.play("clue")
	g.ui.toast(SIDE.title, "The back room's open. There's a drum in there, and a book.", Color("9ad0c8"))
	G.save()


static func _talks(g: Game) -> void:
	g.lock()
	await g.talk([["Norb", "I'm not here about the raffle. I'm here about... the building."], [CYRIL, "Are you? There's a form for that. I'll read it to you, and then I'll read it back."], ["Norb", "(It doesn't matter what I tell him. It matters that I tell him twice.)"]])
	var form := Lines.new()
	form.over.connect(func(_how: float) -> void: sub()["title"] = form.called()) # he'll call him that from now on
	var how := await g.play(form)
	if how > 0.0:
		await g.talk([[CYRIL, "Well, that's the same both times. Nobody's ever the same both times."], [CYRIL, "Go on in, %s. Don't touch the drum. It's jammed." % _title()]])
		Traits.learn("talk", 6.0)
		await _in(g, "talk")
		g.loose()
		return
	await g.talk([[CYRIL, "That's not what you said before. I've got it in ink."], ["Norb", "I've got a very common face. That was somebody else."], [CYRIL, "Good night, sir. Mind the third stair."]])
	await _shown_out(g)
	g.loose()


## What he told him he was, on the form.
static func _title() -> String: return str(sub().get("title", "Inspector"))


static func _shown_out(g: Game) -> void:
	sub()["tries"] = int(sub().get("tries", 0)) + 1
	await g.ui.fade(1.0, 0.4)
	await g.go("pudding", g.get_place("pudding").nearest_free(front()), 0.0, true)
	await g.ui.fade(0.0, 0.5)


## He stands behind a coat, and Cyril gets up.
static func _hides(g: Game) -> void:
	g.lock()
	await g.talk([["Norb", "Well, good night. I'm going down the stairs now. These are my feet."], [CYRIL, "Good night, sir."]])
	await g.ui.fade(1.0, 0.5)
	sub()["hiding"] = true
	g.place.drop(CYRIL)
	g.norb.position = Vector3(6.4, 0, 4.2)
	g.norb.turn(0.0, true)
	_rounds(g)
	await g.wait(0.4)
	await g.ui.fade(0.0, 0.5)
	g.loose()
	g.ui.toast("He's doing his rounds", "Hold %s to creep, from one lot of coats to the next. He'll hear a step." % Controls.key("sneak"), UI.AMBER)


static func _rounds(g: Game) -> void:
	var p := g.guard(CYRIL, CYRIL, [Vector3(20.6, 0, 8.4), Vector3(3.4, 0, 8.4)], {"reach": 7.5 if int(sub().get("tries", 0)) < 3 else 6.5, "speed": 1.5})
	p.set_meta("always", true) # he can hear where he is, so we can see it
	p.show_through()


## He knows every floorboard by name, so it's creep or nothing. There are three lots of coats to stand in, and he goes past them all.
static func tick(g: Game, dt: float) -> void:
	if g.place == null or g.place.key != KEY or g.norb == null or g.guards.is_empty() or g.tied() or g.robot: return
	if not g.norb.sneaking and g.norb.speed > 0.1: g.guards[0].saw += dt * 1.4


static func caught(s: Story) -> bool:
	var g := s.g
	if g.place == null or g.place.key != KEY or not has("hiding"): return false
	sub()["hiding"] = false
	g.guards.clear()
	if g.place.folk.has(CYRIL): await g.talk([[CYRIL, Fresh.of(SAID)]])
	g.place.drop(CYRIL)
	await _shown_out(g)
	return true


static func _slips_in(g: Game) -> void:
	g.lock()
	g.guards.clear()
	Sound.play("door", -10.0)
	await g.ui.fade(1.0, 0.3)
	g.place.drop(CYRIL)
	_at_desk(g.place)
	g.norb.position = g.place.spots["back"]
	await _in(g, "sneak")
	Traits.learn("sneak", 6.0)
	await g.ui.fade(0.0, 0.4)
	g.bark("I'm in. I was a coat for a while. I was good at it.")
	g.loose()


# ================================================================ what happened

static func _asks(s: Story) -> void:
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk(AFTER[k % AFTER.size()])
		return
	if Sides.on(SIDE.id):
		await g.talk([[BEA, "Any luck? I've got to be under a low bridge at four."]] if not has("met") else [["Norb", "He won't let anybody near the drum."], [BEA, "No. He's got very protective of it. I used to think he liked me."]])
		return
	await g.talk([["Norb", "Ma'am, there's a CANOE on your car."], [BEA, "It isn't mine, dear."], ["Norb", "...Is it your car?"], [BEA, "Oh, the car's mine. The canoe's first prize in the firemen's raffle. I drove it over for the draw, and the drum jammed. They said to come back Monday."],
		["Norb", "Which Monday?"], [BEA, "In May. It was 1971."], ["Norb", "That's FORTY SEVEN YEARS! Why don't you take it off?"], [BEA, "And put it where? It belongs to whoever's won it. I've been through three cars. It always goes on first."],
		[BEA, "I've never been in a car wash. I've never been in a drive-through. I can't go to my own sister's, because of the bridge."], [BEA, "I'm not asking for much. I'd just like to know whose canoe I've got."], ["Norb", "Where's the drum?"], [BEA, "Up those stairs. But you'll have to get past the committee."]])
	Sides.begin(g, SIDE.id)


static func _tells(s: Story) -> void:
	var g := s.g
	g.lock()
	var how: Array = {"cards": [[CYRIL, "All finished being busy?"]], "talk": [[CYRIL, "All finished, %s? How's the building?" % _title()]], "sneak": [[CYRIL, "How long have you been in there?"], ["Norb", "I was a coat first."]]}[str(sub().get("way", "cards"))]
	await g.talk(how + [["Norb", "Two hundred and twelve."], [CYRIL, "..."], [CYRIL, "I was going to tell them Monday."], ["Norb", "You won it fair. Why'd you put it back?"],
		[CYRIL, "I was the one who drew it. I had my hand in the drum, and the whole fire department was watching. And it was me."], [CYRIL, "They'd have talked. So I said it was jammed. It was one word. And then somebody asked if they could see it."],
		["Norb", "So you sat down."], [CYRIL, "Only till they went home."]])
	await g.ui.fade(1.0, 0.7)
	g.guards.clear()
	await g.go("pudding", g.get_place("pudding").nearest_free(Vector3(CAR[0] + 2.6, 0, CAR[1] + 2.7)), 320.0, true)
	var p := g.place
	people(p)
	var a := p.nearest_free(Vector3(CAR[0] + 3.8, 0, CAR[1] + 1.8))
	if not p.folk.has(CYRIL): p.person(CYRIL, a.x, a.z, 290)
	g.face(p.folk[CYRIL], p.folk[BEA])
	g.face(p.folk[BEA], p.folk[CYRIL])
	await g.ui.fade(0.0, 0.7)
	await g.talk([[CYRIL, "Beatrice. It's my canoe."], [BEA, "..."], [BEA, "Cyril Budge. I've driven that thing to three funerals."], [CYRIL, "I know. I waved."], [BEA, "What did you even want with a canoe?"],
		[CYRIL, "I didn't. We each had five to sell, and I'd only sold four."], ["Norb", "Who bought the other four?"], [CYRIL, "She did."], [BEA, "..."], [BEA, "I wanted the canoe, Cyril."],
		[CYRIL, "You never said!"], [BEA, "I bought four."], [CYRIL, "Well, then. It's yours. I'll write it down."], [BEA, "It's been on my car for forty seven years, and I never once sat in it. It wasn't mine to sit in."], [CYRIL, "I've got a paddle upstairs."]])
	await g.ui.fade(1.0, 0.6)
	for n: Node in p.get_children(): if n.get_meta("kind", "") == "sd_dr_canoe": n.queue_free()
	await g.wait(0.3)
	await g.ui.fade(0.0, 0.6)
	Sides.finish(g, SIDE.id)
	g.loose()
	Purse.earn(g, 16, "From the raffle, 1971. It's mostly dimes.")


# ================================================================ the form

class Lines extends Mini:
	## He asks five things, and any answer will do. Then he reads it back, in no order at all, and it's got to be the same.
	const WAYS := ["g_left", "g_up", "g_right"]
	const ASKS := [
		["Who sent you?", "Who was it that sent you?", ["The roof people", "The Governor", "My mother"]],
		["What's it about?", "And it's about what, again?", ["The pipes", "The moon", "A smell"]],
		["How long will it take?", "How long did you say it'd take?", ["Nine minutes", "Till Friday", "It's already over"]],
		["What's in the coat?", "What was in the coat?", ["A sandwich", "Tools", "More coat"]],
		["Do you have a title?", "I've lost your title. It was?", ["Inspector", "Captain", "Grandpa"]]]
	const EACH := 4.4
	var said: Array = [] # what he told him, by question
	var again: Array = [] # the order he reads them back in
	var n := 0
	var been := 0.0
	var slips := 0
	var order := [0, 1, 2]
	var out := -1 # which one's crossed out
	var kind := 1.0
	var words := ""
	var nice := false
	var room: Scenery

	func matters() -> int: return 1
	func teach() -> Array: return ["Tell him anything you like, and remember it.", "Then he reads it back. Say the same again, before he looks up."]
	func helped() -> void: kind = 1.5
	func begin() -> void:
		if Settings.easy: kind = 1.4
		if Traits.level("talk") >= GOOD: kind *= 1.2
		again = [0, 1, 2, 3, 4]
		again.shuffle()
		if again[0] == 4: again.reverse() # not the one he's only just said
		again += [again[1], again[3]]

	func called() -> String: return ASKS[4][2][said[4]] if said.size() > 4 else ASKS[4][2][0]
	func asking() -> bool: return said.size() < ASKS.size()
	func which() -> int: return said.size() if asking() else again[mini(n, again.size() - 1)]
	func may() -> int: return 1 if kind < 1.3 else 2

	func step(dt: float) -> void:
		if ended or asking(): return
		been += dt
		if been > EACH * kind: _wrong("\"You've gone quiet, sir. I'll put a dash.\"")

	func _wrong(t_: String) -> void:
		slips += 1
		words = t_
		nice = false
		Sound.play("bad", -10.0)
		if slips > may():
			end(0.0, 0.8 if is_inside_tree() else 0.0)
			return
		_next()

	func _next() -> void:
		been = 0.0
		if not asking():
			n += 1
			if n >= again.size():
				end(1.0 - slips * 0.2, 0.6 if is_inside_tree() else 0.0)
				return
		_deal()

	func _deal() -> void:
		out = -1
		order = [0, 1, 2]
		if asking(): return
		order.shuffle()
		if Traits.level("talk") >= GOOD:
			out = order.filter(func(i: int) -> bool: return i != said[which()]).pick_random()

	func hit(i: int) -> void:
		if ended or i < 0 or i > 2: return
		var a: int = order[i]
		if asking():
			said.append(a)
			Sound.play("paper", -8.0)
			words = ["\"Mm-hm.\"", "\"I'll put that down.\"", "\"Is that with an E?\""][said.size() % 3]
			nice = true
			been = 0.0
			if not asking(): words = "\"Right. I'll just read that back.\""
			_deal()
			return
		if a == out: return
		if a == said[which()]:
			words = "\"That's what I've got.\""
			nice = true
			Sound.play("good", -10.0)
			_next()
		else: _wrong("\"That's not what I've got.\"")

	func auto() -> void: if asking() or been > 0.4: hit(0 if asking() else order.find(said[which()]))
	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(40 + i * 272, 396), Vector2(256, 74))

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in 3: if spot(i).has_point(mouse_at(e)): hit(i)
		else:
			for i in 3:
				if e.is_action_pressed(WAYS[i]):
					hit(i)
					get_viewport().set_input_as_handled()
			return
		get_viewport().set_input_as_handled()

	func _room() -> void:
		room = Scenery.new(self, Vector2(832, 310), 176, {"tilt": 16.0, "per": 95.0})
		room.wall(Color("a8a088"), 17, Color("6a5438")).ground(Color("8a6844"), 1)
		room.panel(Rect2(210, 20, 84, 156), Color("7a3a30"), 1, 0.05)
		room.person("Norb", 90, 268, 65.0)
		room.prop("desk", 300, 262)
		room.person(CYRIL, 215, 238, 290.0)

	func _draw() -> void:
		frame("THE SAME BOTH TIMES", "%s Give up" % Controls.key("back"))
		if room == null: _room()
		var a := area.position + Vector2(24, 62)
		room.show(self, a)
		var r := Rect2(a + Vector2(440, 12), Vector2(376, 286))
		draw_rect(Rect2(r.position + Vector2(5, 6), r.size), Color(0, 0, 0, 0.4))
		draw_rect(r, Color("f0e8d0"))
		middle(r.position + Vector2(188, 34), "FORM 9: PERSONS", 26, Color("3a3028"), Kit.bold)
		for i in ASKS.size(): # it's filled in, but he's got his arm over it
			var y := r.position.y + 74 + i * 34.0
			text(Vector2(r.position.x + 20, y), ASKS[i][0], 20, Color("3a3028") if not asking() and which() == i or asking() and said.size() == i else Color("6e614e"), Kit.ui)
			if i < said.size(): draw_rect(Rect2(r.position.x + 238, y - 16, 118, 18), Color("5a6a9a"))
		middle(r.position + Vector2(188, 262), ("He's writing it down." if asking() else "Slips: %d. He'll put up with %d." % [slips, may()]), 20, Color("8a2a24") if slips > 0 else Color("3a3028"), Kit.hand)
		if words != "": shout(a + Vector2(210, 34), words, 21, UI.GREEN if nice else Color("ffb08a"), Kit.hand)
		var q: Array = ASKS[which()]
		captioned(a + Vector2(24, 292), q[0] if asking() else q[1], 23, UI.TEXT, Kit.bold)
		if not asking(): draw_rect(Rect2(a.x + 40, a.y + 312, 752 * clampf(1.0 - been / (EACH * kind), 0.0, 1.0), 5), UI.AMBER)
		for i in 3:
			var b := spot(i)
			var gone: bool = order[i] == out
			draw_rect(b, Color("2a2e30") if not gone else Color("1a1c1e"))
			draw_rect(b, UI.LINE, false, 2.0)
			middle(b.get_center() + Vector2(0, 9), "%s %s" % [Controls.key(["left", "up", "right"][i]), q[2][order[i]]], 24, UI.TEXT if not gone else UI.DIM)
			if gone: draw_line(b.position + Vector2(40, 38), b.position + Vector2(216, 38), Color("e0705a"), 3.0)


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("sd_dr_"): return false
	var red := Color("c0402e")
	m.size = Vector3.ZERO
	match kind:
		"sd_dr_door":
			m.box(Vector3(0, 1.05, 0), Vector3(1.1, 2.1, 0.1), Color("7a3a30"), 1).box(Vector3(0, 1.05, -0.02), Vector3(1.34, 2.3, 0.1), Color("d8d0bc")).ball(Vector3(0.4, 1.0, 0.09), Vector3(0.05, 0.05, 0.05), Color("d8b050"))
			m.box(Vector3(0, 2.5, 0.03), Vector3(1.5, 0.42, 0.06), Color("f4ecd4")).say(Vector3(0, 2.59, 0.07), Vector3.ZERO, "RAFFLE", 0.17, red).say(Vector3(0, 2.4, 0.07), Vector3.ZERO, "UPSTAIRS", 0.12, Color("2a2420"))
		"sd_dr_canoe": # on the roof of a car, upside down, as they go
			for i in 14:
				var z := -2.4 + i * 4.8 / 13.0
				var w := 0.42 * sqrt(maxf(0.04, 1.0 - pow(z / 2.5, 2.0)))
				m.box(Vector3(0, 1.62 + 0.12 * absf(z / 2.4), z), Vector3(w * 2.0, 0.2, 0.39), red, 1).box(Vector3(0, 1.76 + 0.12 * absf(z / 2.4), z), Vector3(w * 1.3, 0.14, 0.39), red.lightened(0.06), 1)
			for z: float in [-0.9, 0.5]: m.box(Vector3(0, 1.88, z), Vector3(0.7, 0.03, 0.05), Color("f0e8d0")).bar(Vector3(-0.35, 1.88, z), Vector3(-0.8, 1.2, z), 0.018, Color("f0e8d0")).bar(Vector3(0.35, 1.88, z), Vector3(0.8, 1.2, z), 0.018, Color("f0e8d0"))
		"sd_dr_stairs":
			m.box(Vector3(0, 0.55, 0.5), Vector3(1.3, 0.06, 0.06), Color("6a4a30"), 1)
			for x: float in [-0.62, 0.62]: m.box(Vector3(x, 0.5, 0.1), Vector3(0.08, 1.0, 0.9), Color("6a4a30"), 1)
			for i in 4: m.box(Vector3(0, 0.02 + i * 0.012, 0.4 - i * 0.26), Vector3(1.14, 0.03, 0.22), Color("3a2a1c").lightened(0.04 * i), 1)
			m.box(Vector3(0, 2.2, -0.3), Vector3(0.7, 0.24, 0.06), Color("4ad07a"), 0, 1.0).say(Vector3(0, 2.2, -0.26), Vector3.ZERO, "DOWN", 0.15, Color("ffffff"))
		"sd_dr_drum":
			m.size = Vector3(1.5, 1.5, 0.9)
			for x: float in [-0.66, 0.66]: m.bar(Vector3(x, 0, -0.35), Vector3(x, 0.95, 0), 0.05, Color("6a4a30")).bar(Vector3(x, 0, 0.35), Vector3(x, 0.95, 0), 0.05, Color("6a4a30"))
			m.bar(Vector3(-0.55, 0.95, 0), Vector3(0.55, 0.95, 0), 0.44, Color("e0b040"), 0, 0.0, 14, 0.44)
			for x: float in [-0.5, 0.0, 0.5]: m.bar(Vector3(x - 0.03, 0.95, 0), Vector3(x + 0.03, 0.95, 0), 0.46, red, 0, 0.0, 14, 0.46)
			m.bar(Vector3(0.6, 0.95, 0), Vector3(0.78, 0.95, 0), 0.03, Color("4a4a50")).bar(Vector3(0.78, 0.95, 0), Vector3(0.78, 0.65, 0.1), 0.03, Color("4a4a50"))
			m.box(Vector3(0, 1.2, 0.36), Vector3(0.36, 0.24, 0.03), Color("f4ecd4")).say(Vector3(0, 1.2, 0.38), Vector3.ZERO, "1971", 0.14, Color("2a2420"))
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: nobody's canoe, " + t)
	var s := g.story
	var skill: Variant = G.skills.get("talk", 0.0)
	for way: String in ["cards", "talk", "sneak"]:
		for k: String in ["sides", "gear"]: G.extra.erase(k)
		await g.go("basement", "chair") # so that the town's put out again
		await g.go("pudding", "porch")
		var p := g.place
		for id: String in ["sd_dr_door", "sd_dr_car"]: p.remove(id)
		if not can(p):
			if Streets.STAGE >= 3: bad.call("there's no room for it")
			return
		Sides.put(SIDE.id, Sides.WAITING)
		people(p)
		for at: Vector3 in [front(), p.folk[BEA].position]: if p.path(g.norb.position, p.nearest_free(at)).is_empty(): bad.call("he can't get to it")
		await s.use("sd_dr_door")
		if g.place.key == KEY: bad.call("he went up for no reason")
		await s.use("sd_dr_car")
		await s.use("@" + BEA)
		if not Sides.on(SIDE.id): return bad.call("she isn't asking")
		await s.use("@" + BEA)
		await s.use("sd_dr_door")
		if g.place.key != KEY: return bad.call("he can't get upstairs")
		var m := g.place
		if way != "cards": m.lock("sd_dr_back", "-") # it's the same room as last time
		for id: String in ["sd_dr_board", "sd_dr_prizes"]: await s.use(id)
		if m.path(g.norb.position, m.spots["desk"]).is_empty(): bad.call("he can't get to the desk")
		if not m.path(g.norb.position, m.spots["back"]).is_empty() and m.path(g.norb.position, m.spots["back"])[-1].distance_to(m.spots["back"]) < 1.0: bad.call("the back room's open")
		await s.use("sd_dr_back")
		if has("way"): bad.call("he walked in")
		sub()["met"] = true
		match way:
			"cards":
				Gear.give(NEEDS)
				await g.talk([])
				await _in(g, "cards")
			"talk": await _in(g, "talk")
			"sneak":
				await _hides(g)
				if not has("hiding") or g.guards.size() != 1 or note().at != "sd_dr_back": bad.call("he isn't hiding")
				if not await caught(s) or g.place.key != "pudding" or has("hiding"): bad.call("he isn't out on his ear")
				await s.use("sd_dr_door")
				if not g.place.folk.has(CYRIL) or not g.guards.is_empty(): bad.call("Cyril's still up")
				await _hides(g)
				await s.use("sd_dr_back")
		m = g.place
		if str(sub().get("way", "")) != way: return bad.call("he's not in, by " + way)
		await s.use("@" + CYRIL)
		if Sides.at(SIDE.id) == Sides.DONE: bad.call("he told him nothing, and that was that")
		for id: String in ["sd_dr_drum", "sd_dr_book"]:
			if m.path(m.spots["in"], m.nearest_free(m.things[id].at)).is_empty(): bad.call("no way to " + id)
			await s.use(id)
			await s.use(id)
		await s.use("@" + CYRIL)
		if Sides.at(SIDE.id) != Sides.DONE or g.place.key != "pudding" or g.busy != 0: return bad.call("nobody's told, by " + way)
		for i in 3: await s.use("@" + BEA)
		await s.use("@" + CYRIL)
		await s.use("sd_dr_door")
	for lvl in [0, GOOD]: # somebody who remembers, somebody who presses the left one, and somebody who's asleep
		G.skills["talk"] = Traits.need(lvl) + 0.5
		for how in 3:
			var won := 0
			for k in 60:
				var q := Lines.new()
				q.begin()
				var secs := 0.0
				while not q.ended and secs < 90.0:
					q.t += 0.1
					secs += 0.1
					if q.asking() or how == 0: q.auto()
					elif how == 1 and q.been > 0.5: q.hit(randi() % 3)
					q.step(0.1)
				if not q.ended: bad.call("the form never ends")
				if q.slips <= q.may(): won += 1
				q.free()
			if how == 0 and won != 60 or how == 1 and won > 24 or how == 2 and won > 0: bad.call("player %d wins %d of 60 at %d" % [how, won, lvl])
	G.skills["talk"] = skill
	print("ROBOT it's hers")
	for k: String in ["sides", "gear"]: G.extra.erase(k)

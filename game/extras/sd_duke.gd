class_name SdDuke
extends RefCounted
## On My Card. Twelve books are out in Norb's name, and he never took them. The ledger that says who did is under Ms. Quill's counter, and she's
## at that counter all day. She's there after dark, too (sneak_in.gd). SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_duke"): asked (she's said no), read (he's seen the ledger), fails, again.

const SIDE := {"id": "sd_duke", "n": 3.62, "title": "On My Card", "sticker": "print",
	"lead": "I've got twelve books out from the library. I've never seen one of them. Somebody's going around town being me, and they can read.",
	"truth": "A librarian can only have five books out at a time. She was up to the good part, so she borrowed me."}
const HER := "Ms. Quill"
const SNEAK := {"side": "sd_duke", "door": "libdoor", "room": Rect2(60, 24, 13, 11), "who": "Ms. Quill", "from": 20.0, "till": 7.0, "speed": 1.2, "reach": 4.6,
	"points": [Vector3(70.4, 0, 32.2), Vector3(69.0, 0, 28.0), Vector3(66.6, 0, 25.6), Vector3(64.4, 0, 28.0), Vector3(64.4, 0, 32.4), Vector3(68.6, 0, 31.8)],
	"screens": [Rect2(60.8, 26.5, 3.0, 0.7), Rect2(60.8, 28.7, 3.0, 0.7), Rect2(60.8, 30.9, 3.0, 0.7), Rect2(64.9, 26.5, 3.0, 0.7), Rect2(64.9, 28.7, 3.0, 0.7), Rect2(64.9, 30.9, 3.0, 0.7)],
	"closet": [67.4, 24.6, 0], "boards": [[66.4, 32.9, 0], [68.6, 29.6, 90]], "out": Vector3(66.5, 0, 36.6),
	"mutter": ["\"Unhand me, Your Grace!\" \"I haven't GOT you, Beatrice.\"", "\"He took off one glove. Slowly. It was the left.\"", "\"Beatrice! The carriage is on FIRE!\" \"So am I, Your Grace.\"", "\"She fainted. He caught her. She fainted again, to be sure.\"",
		"...Oh, he never.", "One more chapter. It's only four hundred pages.", "\"A duke does not climb a drainpipe,\" he said, from the drainpipe."],
	"asks": [
		["Mr. Plunkett. We are closed.", ["\"I'm returning something.\"", "...After hours? That's very conscientious. The slot's by the door."], ["\"I heard shouting.\"", "Nobody shouts in a library, Mr. Plunkett. That was the pipes. Beatrice is a pipe."], ["\"I'm not here.\"", "Then you won't mind leaving."]],
		["Did you wipe your feet?", ["\"Both of them. Twice.\"", "...Well. One can't throw out a man who wipes his feet."], ["\"Which feet?\"", "Out, Mr. Plunkett."], ["\"I didn't touch the floor.\"", "It creaked, Mr. Plunkett. It gave me your name."]],
		["What did you hear?", ["\"Nothing. I'm very unobservant.\"", "I'd noticed. ...Carry on not observing."], ["\"What happened to the carriage?\"", "What carriage? There's no carriage. Good night."], ["\"Who's Beatrice?\"", "She's in returns. She's new. Out."]]],
	"back": ["We open at eight. I'll expect you to have been outside until then.", "The door, Mr. Plunkett. It's the big one.", "Shh. ...I realize you weren't talking. It's for later."],
	"why": "He was in the library after hours, Barb. He was being quiet, I'll give him that."}
const FACTS := ["There's a library in Portugal with bats in it. They eat the bookworms. They don't even need a card.", ["night", "A shut book's just a lot of words lying on top of each other in the dark. Then somebody walks in with a lamp, and they've got to act natural."]]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func can(p: Place) -> bool: return p.key == "pudding" and G.chapter >= 4 and p.things.has("libdoor") and p.folk.has(HER)
static func sneaky() -> bool: return has("asked") and not has("read")


static func note() -> Dictionary:
	if has("read"): return {"hint": "It's a very good N. Ms. Quill's at her counter from eight in the morning, at the library on Maple Street. I've got one question, and I know how it's spelled.", "at": "@" + HER}
	if not has("asked"): return {"hint": "Ask Ms. Quill who's been being me. She's at the library, on Maple Street, till eight.", "at": "@" + HER}
	if G.hour >= 8.0 and G.hour < 20.0: return {"hint": "The ledger's under her counter, and so is she, from eight till eight. She doesn't go to lunch. It'll have to be after dark, when there's only a door in the way.", "at": "libdoor"}
	return {"hint": "The library's shut. The ledger's behind the counter, on the right.%s There's a light on in there. Nobody leaves a light on for a book." % ("" if "libkey" in G.items else " There's a rock by the bush outside that isn't much of a rock."), "at": "sd_du_ledger" if SneakIn.is_in(Game.me) else "libdoor"}


static func got() -> Array:
	var l: Array = ["An overdue notice. \"PLUNKETT, N. TWELVE BOOKS. $11.40.\" I've only ever had one book out. It's about hedges."]
	if has("asked"): l.append("She won't say who. \"A person's reading is private, Mr. Plunkett. Even from the person.\" She said it to the stapler.")
	if has("read"): l.append("The ledger. All twelve are signed \"N. Plunkett\", in purple. They've all got a duke in them. It's a lovely N. Mine looks like a chair that fell over.")
	if Sides.at(SIDE.id) == Sides.DONE: l.append("The Duke isn't who he says he is.")
	return l


static func wants(id: String) -> bool:
	if Sides.at(SIDE.id) == Sides.WAITING: return id == "sd_du_notice"
	return Sides.on(SIDE.id) and (id == "@" + HER and (has("read") or not has("asked")) or id == "sd_du_ledger" and not has("read"))


static func verb(id: String) -> String: return {"sd_du_notice": "Read the notice", "sd_du_ledger": "Open the ledger"}.get(id, "")


static func people(p: Place) -> void:
	if p.key != "pudding": return
	var how := Sides.at(SIDE.id)
	if how == Sides.WAITING and not p.things.has("sd_du_notice"): p.put("sd_du_notice", 68.3, 36.1, 0, {}, {"id": "sd_du_notice", "name": "A notice with my name on it", "reach": 1.4, "free": true})
	elif how == Sides.DONE and p.things.has("sd_du_notice") and not p.seen(p.things.sd_du_notice.at): p.remove("sd_du_notice")
	if how == Sides.ON and has("asked") and not has("read") and not p.things.has("sd_du_ledger"): p.put("sd_du_ledger", 71.2, 32.5, 180, {}, {"id": "sd_du_ledger", "name": "The ledger", "reach": 1.1, "free": true})
	elif p.things.has("sd_du_ledger") and (how == Sides.DONE or has("read")) and not SneakIn.is_in(Game.me): p.remove("sd_du_ledger")


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sd_du_notice":
			if Sides.at(SIDE.id) != Sides.WAITING:
				g.bark(Fresh.of(["\"TWELVE BOOKS.\" It's still up. Everybody's going to think I'm WELL READ.", "Eleven dollars and forty cents. For books I've never met."]))
				return true
			await g.talk([["Norb", "\"FINAL NOTICE. PLUNKETT, N. TWELVE BOOKS OVERDUE. $11.40.\""], ["Norb", "I've got ONE book out. I've had it out six times. We have an understanding."],
				["Norb", "\"The Duke Wore Gloves.\" \"The Duke Takes Them Off.\" \"A Duke In The Hand.\""], ["Norb", "Somebody's being me. They're being me in a cravat."]])
			Sides.begin(g, SIDE.id)
		"sd_du_ledger":
			if has("read"):
				g.bark("Twelve dukes. I've seen enough dukes.")
				return true
			if not SneakIn.tonight(SIDE.id):
				g.bark(Fresh.of(["She's standing right there. She's got one hand on it.", "Not in the daytime. She never leaves this counter. I've asked the counter."]))
				return true
			sub()["read"] = true
			Sound.play("paper", -10.0)
			await g.talk([["Norb", "(\"Plunkett, N.\" \"Plunkett, N.\" It's all in purple ink. There's a little flourish on the N.)"], ["Norb", "(I can't do a flourish. I've had complaints.)"],
				["Norb", "(Who's got a purple pen, and good handwriting, and never leaves this...)"], [HER, "\"Beatrice,\" said the Duke. \"There's something I've got to tell you.\""], [HER, "...Oh, I knew it. I KNEW it!"], ["Norb", "(...)"]])
			Sides.found(g, SIDE.id, "I know who's been me. Now I've got to get out of here, and come back tomorrow through the front.")
		_: return false
	return true


static func first(s: Story, id: String) -> bool:
	if id != "@" + HER or SneakIn.is_in(s.g): return false
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		if has("again") or G.seconds < float(sub().get("at", 0.0)) + 240.0: return false
		sub()["again"] = true
		await g.talk([[HER, "Your thirteenth has come in, Mr. Plunkett."], ["Norb", "Is he a duke?"], [HER, "He's a gardener."], ["Norb", "That's what he says."]])
		return true
	if not has("asked"):
		await g.talk([["Norb", "Somebody's taken out twelve books, and they've signed for them as me."], [HER, "Have they."], ["Norb", "I want to see the ledger."],
			[HER, "A person's reading is private, Mr. Plunkett. Even from the person."], ["Norb", "I'm the person!"], [HER, "Then you'll understand."], ["Norb", "Where do you keep it?"], [HER, "Under this counter. And I am always AT this counter."],
			["Norb", "...You've gone pink."], [HER, "It's the carpet."]])
		sub()["asked"] = true
		people(g.place)
		Sides.found(g, SIDE.id, "It's under her counter. She's at it from eight till eight. Then she isn't.")
		return true
	if not has("read"): return false
	await g.talk([["Norb", "It's a nice N, Ms. Quill."], [HER, "..."], ["Norb", "It's got a tail on it."], [HER, "A librarian may have five books out, Mr. Plunkett. It's in the rules. I wrote the rules."], [HER, "I was up to the drainpipe."],
		["Norb", "So you used MY card."], [HER, "I thought about it a good deal. It had to be somebody who'd never be asked why."], ["Norb", "..."], ["Norb", "That's the nicest thing anybody's ever stolen from me."],
		[HER, "I'll see to the fine, of course. And you'll want your card back."], ["Norb", "What happens to Beatrice?"], [HER, "...The Duke isn't who he says he is."], ["Norb", "I KNEW it. Put me down for thirteen."]])
	sub()["at"] = G.seconds
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 12, "From Ms. Quill. It's a dollar a duke.")
	return true


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"sd_du_notice":
			m.size = Vector3(0.7, 1.5, 0.2)
			m.box(Vector3(0, 0.6, -0.03), Vector3(0.08, 1.2, 0.06), Color("6a4a34")).box(Vector3(0, 1.1, 0), Vector3(0.84, 0.66, 0.04), Color("f4ecd8")).box(Vector3(0, 1.36, 0.022), Vector3(0.84, 0.13, 0.01), Color("a83a30"))
			m.say(Vector3(0, 1.36, 0.03), Vector3.ZERO, "OVERDUE", 0.1, Color("fff4e0")).say(Vector3(0, 1.07, 0.024), Vector3.ZERO, "PLUNKETT, N.\n12 BOOKS\n$11.40", 0.1, Color("3a2a2a"))
		"sd_du_ledger":
			m.size = Vector3.ZERO
			m.box(Vector3(0, 0.36, 0), Vector3(0.6, 0.72, 0.34), Color("5a3e2c"), 1).box(Vector3(0, 0.75, 0.02), Vector3(0.5, 0.05, 0.34), Color("6a3a7a")).box(Vector3(0, 0.785, 0.02), Vector3(0.46, 0.03, 0.3), Color("f4ecd8"))
			for i in 4: m.box(Vector3(0.1, 0.802, -0.08 + i * 0.06), Vector3(0.16, 0.004, 0.012), Color("7a4ab0"))
			m.bar(Vector3(0.16, 0.815, 0.12), Vector3(0.27, 0.86, 0.04), 0.012, Color("7a4ab0"))
		_: return false
	return true


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: on my card, " + t)
	var s := g.story
	var had: Variant = G.extra.get("sides")
	var items := G.items.duplicate()
	var level := Settings.level
	Settings.level = 1
	G.extra.erase("sides")
	g.set_hour(14.0, true)
	await g.go("pudding", "porch")
	await g.ui.fade(0.0, 0.01)
	var p := g.place
	if not can(p): return bad.call("it can't happen")
	Sides.put(SIDE.id, Sides.WAITING)
	var follow := G.follow
	G.follow = SIDE.id
	people(p)
	if p.path(g.norb.position, p.nearest_free(p.things.sd_du_notice.at)).is_empty(): bad.call("he can't get to the notice")
	await s.use("sd_du_notice")
	await s.use("@" + HER)
	if not has("asked") or SneakIn._due() != null: return bad.call("she hasn't said no, or somebody's in there by day")
	g.set_hour(21.0, true)
	AfterHours.settle(g)
	var why: String = await SneakIn.check(g, load("res://extras/sd_duke.gd"), ["sd_du_ledger"])
	if why != "": bad.call(why)
	await s.use("sd_du_ledger")
	if not has("read") or note().get("hint", "") == "": bad.call("there's nothing in the ledger")
	g.norb.position = p.nearest_free(SNEAK.out)
	SneakIn._next = 0.0
	SneakIn.tick(g, 0.3)
	if not g.guards.is_empty() or SneakIn.busy(HER) or p.folk[HER].has_meta("sneak"): bad.call("she's still reading")
	g.set_hour(9.0, true)
	AfterHours.settle(g)
	await s.use("@" + HER)
	if Sides.at(SIDE.id) != Sides.DONE or got().size() != 4 or g.busy != 0: bad.call("it doesn't end")
	print("SNEAK duke ok")
	Settings.level = level
	G.follow = follow
	G.items = items
	if had == null: G.extra.erase("sides")
	else: G.extra["sides"] = had

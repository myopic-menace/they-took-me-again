class_name SdMine
extends RefCounted
## Nothing Down There. A shaft by the old pudding works, forty lockers, and not one bit of coal. Hazel Grady's husband worked in it for three
## years, and he's left her a note. It's dark all the way down, so Norb can't go without a miner's lamp, and that's for sale (gear.gd). Down
## there he also needs a crank, and that he has to find. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_mine"): saw {what: 1}, crank, gate (open), box (he's got it), open (he looked), told (she's read it), k (talks since).

const SIDE := {"id": "sd_mine", "n": 3.45, "title": "Nothing Down There", "sticker": "question",
	"lead": "There's a coal mine by the pudding works. There's no coal in Pudding Falls. City Hall says there's no MINE, either.",
	"truth": "Forty men moved the same rocks back and forth for three years, so nobody would have to call it charity. It went all the way to the top. It's the nicest cover-up I've ever found."}
const HAZEL := "Hazel Grady"
const NAMES := {HAZEL: "e8c8b0"}
const LOOKS := {HAZEL: {"skin": "e4bfa6", "hair": "f0eeea", "hair_style": "bun", "dress": "5a7a8a", "pat": 4, "coat": "8a5a4a", "glasses": "8a5a7a", "tall": 0.84}}
const FACTS := ["Miners used to bring a canary. If the canary stopped singing, everybody left. Nobody asked the canary what it thought of the job.", "You can tell real coal by rubbing it on your hand. You can tell fake coal the same way, only you smell of paint."]
const KEY := "sd_mine"
const PLACES := {KEY: {"door": "in", "out": "sd_mi_out", "zoom": 11.0, "clock": "UNDER THE WORKS", "notes": [[4, 11, "Up"], [15, 11, "Rocks"], [14, 5, "Mugs"], [28, 11, "\"Coal\""]]}}
const AT := [292.0, 224.0]
## [what he says about it, what goes on its page]
const CLUES := {
	"seam": ["That's a lot of coal. It's very black. It's very shiny. ...There's a drip on it. This wall's been painted. He did the corners first.", "The coal's a wall, painted black. Two coats."],
	"cart": ["It's a cart full of coal. It weighs nothing. It's newspaper and paste. This lump's got a headline on it. \"PUDDING WORKS SHUTS. FORTY LAID OFF.\"", "The coal in the cart's made of old newspaper. \"PUDDING WORKS SHUTS. FORTY LAID OFF.\""],
	"mugs": ["Forty hooks. Forty mugs. They've been washed, and turned upside down. Nobody who runs a place like THIS washes up.", "Forty mugs. Washed."],
	"book": ["\"MONDAY. COAL: NONE. TUESDAY. COAL: NONE. WEDNESDAY. COAL: SOME. (IT WAS A BOOT.) FRIDAY. WAGES: FORTY. CHARGE IT TO ROADS.\" It's three years long. It's all none.", "The ledger. No coal, not ever. Forty wages, every single Friday. Charged to the roads."],
	"soot": ["There's a tin of soot, and a mirror, and a sign. \"BEFORE YOU GO UP: A LITTLE ON THE CHIN. NOT TOO MUCH, FRANK.\" They were in DISGUISE.", "A tin of soot, by the mirror. They put it on to go home."],
	"sheet": ["\"NOISES. 8:00, PICKS. 8:30, CART. 9:00, SOMEBODY COUGH.\" It's a timetable. For noises. They were making the noise of a mine. The last line's in different writing.", "A timetable of noises. So that up top, they'd hear a mine."]}
const REST := {
	"cal": "It's a calendar. \"MAY 17, 1974.\" It's a Friday. Somebody's written \"LAST ONE\" on it, and somebody else has written \"DINER?\"",
	"tools": "It's a board for tools. There's a painted outline where each one goes. \"GATE CRANK. IF IT'S NOT HERE, GRADY HAS IT.\" It's not here.",
	"dents": "\"PILE B. EVEN DAYS.\" There's no pile. There's forty dents in the floor, and every one's got a number.",
	"days": "\"DAYS WITHOUT AN ACCIDENT: ALL OF THEM.\" They've run out of room for the number."}
const AFTER := [
	[[HAZEL, "I've had the shirts out. All those years I thought I was good at washing."]],
	[["Norb", "Did you eat the sandwich?"], [HAZEL, "I gave it to City Hall, dear. I told them it came from the mine that isn't there. They've put it in a frame."]],
	[[HAZEL, "Frank from the butcher's was down there. I asked him, in the line. He went as red as a ham."], ["Norb", "What did he say?"], [HAZEL, "He said, \"Which day is it?\" I said, \"Even.\" And he cried, the old fool."]]]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func saw(k: String) -> bool: return sub().get("saw", {}).has(k)
static func many() -> int: return sub().get("saw", {}).size()


static func can(p: Place) -> bool:
	return p.key == "pudding" and p.things.has("ge_lamp") and p.has_meta("ld_works") and p.nearest_free(Vector3(AT[0], 0, AT[1] + 2.2)).distance_to(Vector3(AT[0], 0, AT[1] + 2.2)) < 1.0


static func note() -> Dictionary:
	if has("told"): return {"hint": "She's gone home to open the kitchen window. The noises are on a sheet, by the mugs, down the mine. I can do ALL of them.", "at": "pudding:sd_mi_head" if G.place != KEY else "sd_mi_sheet", "place": KEY}
	if has("box"): return {"hint": "I've got his lunchbox. She's waiting up top, by the hole.", "at": "@" + HAZEL if G.place != KEY else "sd_mi_out"}
	if not Gear.has("lamp"): return {"hint": "It's dark, and I need both hands for the climb. A miner's lamp straps on over a hat. It's $%d at Grommet & Daughter, on Maple Street, downtown." % Gear.price("lamp"), "at": "ge_lamp"}
	if not has("gate"):
		if has("crank"): return {"hint": "I've got the crank. The lockers are behind the gate."}
		if has("stuck"): return {"hint": "The gate needs a crank. Somebody down here had it last, and it isn't on its hook." + (" He'd have been moving rocks." if saw("tools") or Settings.level == 0 else " There's a board for tools, by the mugs.")}
	return {"hint": "Locker 14, down the mine. It's by the old pudding works, off Skillet Road, on the east side." if not has("gate") else "The gate's open. Locker 14.", "at": "sd_mi_head" if G.place != KEY else ""}


static func got() -> Array:
	var l: Array = ["Hazel Grady's husband had three years down there. He left her a note, in his good shoe. \"HAZEL. LUNCHBOX. LOCKER 14. I SHOULD'VE SAID.\""]
	for k: String in CLUES: if saw(k): l.append(CLUES[k][1])
	if has("crank"): l.append("The crank was under forty rocks. They'd moved them on top of it. They'd have moved them OFF it in the morning.")
	if has("told"): l.append("There was never any coal. The mayor made it up, when the works shut, so that everybody would still have a Friday.")
	return l


# ================================================================ up top

static func people(p: Place) -> void:
	if G.hero != "Norb": return
	if p.key == KEY:
		if has("gate"): p.unlock("sd_mi_gate")
		return
	if p.key != "pudding" or Sides.at(SIDE.id) == Sides.NONE: return
	if not p.things.has("sd_mi_head"):
		if not can(p): return
		p.put("sd_mi_head", AT[0], AT[1], 0, {}, {"id": "sd_mi_head", "name": "Number One Shaft", "reach": 1.9})
		p._mark_paths()
	if not p.folk.has(HAZEL) and not has("told") or Sides.at(SIDE.id) == Sides.DONE and not p.folk.has(HAZEL): _hazel(p)


static func _hazel(p: Place) -> void:
	var a := p.nearest_free(Vector3(AT[0] + 1.9, 0, AT[1] + 1.5))
	p.person(HAZEL, a.x, a.z, 300)


static func verb(id: String) -> String:
	if not id.begins_with("sd_mi_"): return ""
	return {"sd_mi_head": "Climb down", "sd_mi_out": "Climb up", "sd_mi_pile": "Look at the rocks" if has("crank") or not has("stuck") else "Move all forty", "sd_mi_seam": "Look at the coal", "sd_mi_cart": "Look in the cart", "sd_mi_mugs": "Count the mugs", "sd_mi_book": "Read the ledger",
		"sd_mi_sheet": "Make the noises" if has("told") and Sides.on(SIDE.id) else "Read it", "sd_mi_locker": "Open locker 14", "sd_mi_cal": "Read it", "sd_mi_days": "Read it"}.get(id, "")


static func wants(id: String) -> bool:
	if id == "@" + HAZEL: return Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and has("box") and not has("told")
	if not Sides.on(SIDE.id): return false
	match id:
		"sd_mi_head": return Gear.has("lamp") and not has("box") or has("told")
		"sd_mi_out": return has("box") and not has("told")
		"sd_mi_locker": return has("gate") and not has("box")
		"sd_mi_sheet": return has("told")
	return false


# ================================================================ down there

static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 34, 23, Color("0a0807"), 0)
	p.sky = false
	p.tint = Color("6a6880")
	p.glow = 0.75
	p.tune = "night"
	var rock := Color("a08c74")
	var dirt := Color("8c7a64")
	p.house("mi", 1, 1, 32, 21, {"roof": "none", "c": "0c0a08", "p": 0})
	p.room("mi", "The bottom", 1, 8, 6, 6, dirt, 13, rock, 13)
	p.room("mi", "The tunnel", 7, 9, 16, 4, dirt, 13, rock, 13)
	p.room("mi", "The coal", 23, 7, 9, 8, dirt.darkened(0.12), 13, rock, 13)
	p.room("mi", "The mug room", 9, 1, 11, 8, Color("6a5c4c"), 1, Color("7a6c58"), 1)
	p.room("mi", "The lockers", 9, 13, 11, 8, Color("6a6a64"), 5, Color("8a9088"), 0)
	p.gap(7, 10, 1, 2)
	p.gap(23, 10, 1, 2)
	p.gap(13, 9, 0, 2)
	p.door(13, 13, 0, {"id": "sd_mi_gate", "name": "The gate", "lock": "-", "c": "5a5e64"})
	var u := func(id: String, name_: String, more := {}) -> Dictionary: return Places.u("sd_mi_" + id, name_, "", more)
	# the bottom of the shaft
	p.put("sd_mi_rungs", 3.4, 8.3, 0, {}, u.call("out", "The way up", {"reach": 1.7}))
	p.put("notice", 5.6, 8.08, 0, {"t": "DAYS WITHOUT\nAN ACCIDENT:\nALL OF THEM", "w": 1.3, "h": 0.8, "px": 0.13}, u.call("days", "A sign", {"free": true, "reach": 1.7}))
	p.put("boxes", 1.8, 12.8, 0, {"t": "HATS"})
	# rocks
	_pile(p)
	p.put("notice", 10.6, 9.08, 0, {"t": "PILE A.\nODD DAYS.", "w": 1.1, "h": 0.65, "px": 0.15}, {"free": true})
	p.put("notice", 19.4, 9.08, 0, {"t": "PILE B.\nEVEN DAYS.", "w": 1.1, "h": 0.65, "px": 0.15}, {"free": true})
	for x: float in [8.4, 12.6, 16.8, 21.4]: p.put("sd_mi_beam", x, 11.0, 0, {}, {"free": true})
	# what there is to dig
	p.put("sd_mi_seam", 27.5, 7.1, 0, {}, u.call("seam", "The coal", {"free": true, "reach": 2.2}))
	p.put("sd_mi_cart", 29.8, 12.4, 0, {}, u.call("cart", "A cart", {"reach": 1.7}))
	p.put("sd_mi_paint", 31.0, 8.2, 0)
	p.put("sd_mi_beam", 25.0, 11.0, 0, {}, {"free": true})
	# mugs
	p.put("sd_mi_mugs", 11.4, 1.1, 0, {}, u.call("mugs", "Forty mugs", {"free": true, "reach": 1.9}))
	p.put("sd_mi_sheet", 14.6, 1.1, 0, {}, u.call("sheet", "A sheet of paper", {"free": true, "reach": 1.8}))
	p.put("sd_mi_tools", 17.8, 1.1, 0, {"crank": false}, u.call("tools", "A board for tools", {"free": true, "reach": 1.9}))
	p.put("table", 12.2, 5.2, 0, {"w": 3.2, "d": 0.9})
	for x: float in [11.2, 12.4, 13.6]:
		p.put("stool", x, 4.2)
		p.put("stool", x, 6.2)
	p.put("desk", 17.6, 6.0, 0, {}, u.call("book", "The ledger", {"reach": 1.7}))
	p.put("notice", 19.92, 3.4, 270, {"t": "MAY\n17\n1974", "w": 0.6, "h": 0.8, "px": 0.18}, u.call("cal", "A calendar", {"free": true, "reach": 1.6}))
	# and what they went home in
	p.put("lockerrow", 11.0, 13.34, 0, {"n": 8, "c": "5a7a6a"})
	p.put("lockerrow", 17.0, 13.34, 0, {"n": 12, "c": "5a7a6a", "t": "14", "at": 5}, u.call("locker", "Locker 14", {"reach": 1.8}))
	p.put("sd_mi_mirror", 9.1, 16.6, 90, {}, u.call("soot", "A mirror", {"free": true, "reach": 1.7}))
	p.put("bench", 14.4, 17.2, 0)
	p.spots = {"in": Vector3(3.6, 0, 10.0), "mugs": Vector3(14.0, 0, 3.0)}


## All forty are at one end or the other.
static func _pile(p: Place) -> void:
	var u := func(id: String, name_: String, more := {}) -> Dictionary: return Places.u("sd_mi_" + id, name_, "", more)
	for id: String in ["sd_mi_pile", "sd_mi_dents"]: p.remove(id)
	var there := has("crank")
	p.put("sd_mi_pile", 19.4 if there else 10.6, 9.95, 0, {}, u.call("pile", "Forty rocks", {"reach": 1.9}))
	p.put("sd_mi_dents", 10.6 if there else 19.4, 9.95, 0, {}, u.call("dents", "Where a pile goes", {"free": true, "reach": 1.6}))
	p._mark_paths()


## The lamp's on for as long as he's under the ground, whatever he does with his flashlight up here.
static func tick(g: Game, _dt: float) -> void:
	if g.place != null and g.place.key == KEY and g.norb != null and not g.norb.has_node("mi_lamp"): # it's got to go around him, too
		var l := OmniLight3D.new()
		l.name = "mi_lamp"
		l.light_color = Color("ffe2b0")
		l.light_energy = 3.4
		l.omni_range = 7.5
		l.shadow_enabled = true
		l.position = Vector3(0, 2.3, 0.5)
		g.norb.add_child(l)
	if g.place == null or not G.looked.has("sd_mi_torch") or g.place.key == KEY: return
	G.flags["torch_on"] = int(G.looked.sd_mi_torch) > 0
	G.looked.erase("sd_mi_torch")


static func _down(g: Game) -> void:
	if not G.looked.has("sd_mi_torch"): G.looked["sd_mi_torch"] = int(G.did("torch_on"))
	G.flags["torch_on"] = true
	await g.go(KEY, "in", 0.0)
	people(g.place)
	g.ui.fade(0.0, 0.8)
	if Sides.on(SIDE.id) and not has("been"):
		sub()["been"] = true
		await g.talk([["Norb", "(It's very dark. It's very quiet. It doesn't smell of anything.)"], ["Norb", "(I've been in basements that were more like a mine than this.)"]])


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + HAZEL:
		await _talk(s)
		return true
	if id == "sd_mi_gate":
		if not has("gate"): await _gate(g)
		return not has("gate") or g.place.key != KEY
	if not id.begins_with("sd_mi_"): return false
	var k := id.trim_prefix("sd_mi_")
	match k:
		"head":
			if Sides.at(SIDE.id) == Sides.WAITING: g.bark("\"DANGER. HOLE.\" It's boarded up, and somebody's put flowers on it. Who brings flowers to a hole?")
			elif Gear.need(g, "lamp"): await _down(g)
			else: g.bark("I got down four rungs. I couldn't see the fifth. I couldn't see me.")
		"out":
			await g.go("pudding", g.get_place("pudding").nearest_free(Vector3(AT[0], 0, AT[1] + 2.2)))
			g.ui.fade(0.0, 0.5)
		"pile": await _rocks(g)
		"locker": await _locker(g)
		"sheet":
			if has("told") and Sides.on(SIDE.id): await _noises(s)
			else: _look(g, k)
		_: _look(g, k)
	return true


static func _look(g: Game, k: String) -> void:
	if REST.has(k):
		if k == "tools" and Sides.on(SIDE.id): _seen(k)
		g.bark(REST[k] if not (k == "dents" and has("crank")) else "\"PILE A. ODD DAYS.\" Forty dents. I made those. They're coming along.")
		return
	if not CLUES.has(k): return
	g.bark(CLUES[k][0])
	if not Sides.on(SIDE.id) or saw(k): return
	_seen(k)
	Sides.found(g, SIDE.id, CLUES[k][1])
	var n := CLUES.keys().filter(saw).size()
	if n == 3: g.bark("This isn't a mine. It's a set. They were filming something down here. I'll bet it had a flag in it.")


static func _seen(k: String) -> void:
	if not sub().has("saw"): sub()["saw"] = {}
	sub().saw[k] = 1


static func _gate(g: Game) -> void:
	if not has("crank"):
		sub()["stuck"] = true
		g.bark("There's a square peg, where a crank goes. There's no crank. Those are the lockers, right there. I can SEE them." if not saw("tools") else "It wants a crank, and Grady had it last. So where was Grady?")
		return
	g.lock()
	for i in 3:
		Sound.play("creak", -6.0, 0.7 + i * 0.1)
		await g.wait(0.5)
	Sound.play("clunk")
	sub()["gate"] = true
	g.place.unlock("sd_mi_gate")
	g.loose()
	g.bark("It goes around like it was oiled yesterday. ...Somebody always oiled it. It was on somebody's list.")
	G.save()


static func _rocks(g: Game) -> void:
	if has("crank"):
		g.bark("Forty rocks. I know them all now. Nineteen's a pig.")
		return
	if not has("stuck"):
		g.bark("Forty rocks. They're numbered. They're very smooth. You don't get a rock that smooth unless a lot of people have HELD it.")
		return
	g.lock()
	await g.talk([["Norb", "The crank's gone, and Grady had it. And Grady was on rocks."], ["Norb", "It's an odd day, so they brought them over from there. And they'd have put them down on top of anything."], ["Norb", "..."], ["Norb", "There's forty of them."]])
	await g.ui.fade(1.0, 0.6)
	for i in 5:
		Sound.play("thud", -4.0 - i, 0.8 + (i % 3) * 0.12)
		await g.wait(0.45)
	sub()["crank"] = true
	_pile(g.place)
	g.norb.position = g.place.nearest_free(Vector3(12.4, 0, 11.4))
	g.set_hour(fmod(G.hour + 1.0, 24.0), true)
	await g.ui.fade(0.0, 0.6)
	Sound.play("item")
	await g.talk([["Norb", "(Thirty eight. Thirty nine. Forty.)"], ["Norb", "I've GOT it! The crank! It was right at the bottom!"], ["Norb", "And there's a card with it. \"GOOD WORK, FELLAS. TOMORROW, THE OTHER WAY.\""], ["Norb", "..."], ["Norb", "They'd have moved them all back."]])
	g.loose()
	Sides.found(g, SIDE.id, "The gate crank. It was under all forty.")


static func _locker(g: Game) -> void:
	if has("box"):
		g.bark("Locker 14. There's a hook, and a hat, and a very good smell of soap.")
		return
	g.lock()
	Sound.play("creak", -6.0)
	await g.talk([["Norb", "Fourteen. It isn't locked. None of them are. They TRUSTED each other."], ["Norb", "There's a lunchbox. It's got \"W. GRADY\" on it. It rattles."]])
	var i := await g.ask(["Open it", "Leave it shut"])
	g.hush()
	if i == 0:
		Sound.play("clunk", -10.0)
		sub()["open"] = true
		await g.talk([["Norb", "There's a note, taped inside the lid. It says..."], ["Norb", "\"NOT YOU.\""], ["Norb", "..."], ["Norb", "I've shut it."]])
	else: await g.talk([["Norb", "It's not for me. I know what it's like when somebody goes through your lunchbox. It was a FEDERAL matter."]])
	sub()["box"] = true
	g.loose()
	Sides.found(g, SIDE.id, "Wendell Grady's lunchbox. It's for Hazel.")


# ================================================================ Hazel

static func _talk(s: Story) -> void:
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk(AFTER[k % AFTER.size()])
	elif Sides.at(SIDE.id) != Sides.ON:
		await g.talk([[HAZEL, "Mind the hole, dear."], ["Norb", "What hole?"], [HAZEL, "The one that says hole."],
			[HAZEL, "My husband worked down there. Three years. Number One Shaft, Pudding Falls Coal."], ["Norb", "There's no coal in Pudding Falls."], [HAZEL, "Well, that's what I always said."],
			[HAZEL, "I lost Wendell in the spring. Last week I got out his good shoes, to give them a polish. There was a note in the left one."], ["...", "(\"HAZEL. LUNCHBOX. LOCKER 14. I SHOULD'VE SAID.\")"], ["Norb", "Should have said WHAT?"], [HAZEL, "That's what I'd like to know. He had forty four years to say it in. We weren't busy."],
			[HAZEL, "I asked at City Hall. They told me there's no mine."], ["Norb", "We're standing next to it."], [HAZEL, "I told them that. They said it's a garden feature."], ["Norb", "..."], ["Norb", "I'll need to see that locker."],
			[HAZEL, "I'd go myself, but I'm eighty three. I don't do ladders. I have to think about curbs."], ["Norb", "I've got a flashlight."], [HAZEL, "You'll want both your hands, dear. Wendell had a lamp that went on his hat."]])
		Sides.begin(g, SIDE.id)
		if Gear.has("lamp"): await g.talk([["Norb", "I'm WEARING one."], [HAZEL, "So you are. I thought you were pleased to see me."]])
		else:
			await g.talk([["Norb", "You can put MORE on a hat?"]])
			Gear.need(g, "lamp")
	elif has("told"): await g.talk([[HAZEL, "I'm just going, dear. I'm not very quick."]])
	elif has("box"): await _read(s)
	else: await g.talk([[[HAZEL, "Fourteen, dear. He always said it was the good one. It was by the pipe."]], [["Norb", "Did he ever talk about it?"], [HAZEL, "I'd say, \"How was the mine?\" And he'd say, \"Heavy.\""]]][int(G.seconds / 20.0) % 2])


static func _read(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "Locker 14. I didn't open it." if not has("open") else "Locker 14. I opened it a little. It told me off."], [HAZEL, "That's his. That's his dent."]])
	Sound.play("clunk", -8.0)
	await g.talk([["...", "(There's something in wax paper. And there's a letter.)"], [HAZEL, "\"HAZEL. THERE ISN'T ANY COAL.\""], ["Norb", "I KNEW it."],
		[HAZEL, "\"IT'S ROCKS. WE MOVE THEM DOWN ONE END, AND THE NEXT DAY WE MOVE THEM BACK.\""], [HAZEL, "\"WHEN THE WORKS SHUT, THE MAYOR MADE IT UP, SO WE'D ALL STILL HAVE A FRIDAY. HE MADE US PROMISE. NOT EVEN AT HOME.\""], [HAZEL, "\"HE SAID, IF ANYBODY CALLS IT CHARITY, HALF OF YOU WILL QUIT. AND I WOULD HAVE.\""],
		["Norb", "It's a cover-up. It's a REAL one. It went all the way to the mayor."], [HAZEL, "..."], [HAZEL, "I washed that man's shirts for three years. There was never a speck on them."],
		[HAZEL, "I thought he'd lost his job. I thought he went and sat in the park all day with his lunchbox, and he couldn't bring himself to tell me."], ["Norb", "And you never SAID anything?"], [HAZEL, "Well, I didn't want to embarrass him."], [HAZEL, "Forty four years. I was so careful."],
		[HAZEL, "..."], [HAZEL, "And he was at work. He really was at work."], ["Norb", "I moved those rocks, ma'am. I did it once, and I had to sit on one."],
		[HAZEL, "I used to hear it from my kitchen, you know. The picks, and the cart. And every day at ten to twelve, somebody whistled. So I'd know to put the eggs on."], ["Norb", "..."], ["Norb", "That's on the sheet."], [HAZEL, "What sheet?"],
		["Norb", "Ma'am, go home. And open the kitchen window."]])
	sub()["told"] = true
	await g.ui.fade(1.0, 0.4)
	g.place.drop(HAZEL)
	await g.ui.fade(0.0, 0.4)
	g.loose()
	Sides.found(g, SIDE.id, "She lives close enough to hear it. The sheet's by the mugs.")


static func _noises(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "\"NOISES.\" There's a pick, and a cart, and a hammer for the pipe. It's all still here."], ["Norb", "I've been told to keep it down my whole life."]])
	var how := await g.play(Noises.new())
	if how <= 0.0:
		await g.talk([["Norb", "It takes forty men. I've got to get my breath."]])
		g.loose()
		return
	await g.talk([["Norb", "And that's the last line. The one in different writing."], ["Norb", "\"11:50. WHISTLE. SO SHE KNOWS WHEN.\""], ["Norb", "..."], ["Norb", "All the rest of it was for the town. That one was for the kitchen."]])
	await g.ui.fade(1.0, 0.8)
	await g.go("pudding", g.get_place("pudding").nearest_free(Vector3(AT[0], 0, AT[1] + 2.2)), 60.0, true)
	g.set_hour(12.2, true)
	if not g.place.folk.has(HAZEL): _hazel(g.place)
	g.face(g.place.folk[HAZEL], g.norb)
	g.face(g.norb, g.place.folk[HAZEL])
	await g.ui.fade(0.0, 0.8)
	await g.talk([[HAZEL, "..."], [HAZEL, "You were flat."], ["Norb", "I did my best, ma'am. It's a big pipe."], [HAZEL, "So was he, dear. He was always flat. You got it just right."],
		["Norb", "He put that one on the sheet himself. It's in his writing. \"So she knows when.\""], [HAZEL, "..."], [HAZEL, "Sit down. I've done you two eggs. I had them on before I knew what I was doing."],
		["Norb", "What was in the wax paper?"], [HAZEL, "Egg salad. May the seventeenth, 1974."], [HAZEL, "He told me he ATE that."]])
	Sides.finish(g, SIDE.id)
	g.loose()
	Purse.earn(g, 24, "From Hazel Grady, in a very old pay envelope. It says \"ROADS\".")


# ================================================================ the noise of a mine

class Noises extends Mini:
	## Four things to make a noise with, and a sheet that says when. The line comes down, and he does what's on it.
	const WAYS := ["g_left", "g_up", "g_right", "g_down"]
	const WITH := ["Pick", "Cart", "Cough", "Whistle"]
	const SHEET := [ # [the time, what it says, which one]
		["8:00", "PICKS", 0], ["8:20", "MORE PICKS", 0], ["8:30", "CART", 1], ["9:00", "SOMEBODY COUGH", 2], ["9:10", "PICKS", 0], ["9:40", "CART. HIT SOMETHING", 1], ["9:41", "\"SORRY, FRANK\" (COUGH)", 2], ["10:15", "PICKS. SOUND TIRED", 0],
		["10:30", "CART, COMING BACK", 1], ["11:00", "BIG COUGH", 2], ["11:20", "PICKS. NEARLY LUNCH", 0], ["11:50", "whistle", 3]]
	const EACH := 2.1
	const SAID := ["Tink. Tink. Tink.", "Rumble, rumble, rumble.", "Ahem. HEM.", "..."]
	const WRONG := ["That's not on the sheet. She'll think there's been an accident.", "Wrong noise. That was a cough with a cart in it.", "Late. A mine doesn't go quiet. That's when people come and look."]
	var n := 0
	var been := 0.0
	var done := false # this line
	var good := 0
	var says := ""
	var nice := false
	var lit := [0.0, 0.0, 0.0, 0.0]
	var kind := 1.0

	func matters() -> int: return 1
	func teach() -> Array: return ["Each line on the sheet is a noise.", "Make the right one before the line runs out."]
	func helped() -> void: kind = 1.5
	func begin() -> void: if Settings.easy: kind = 1.4

	func long() -> float: return EACH * kind * (1.5 if n == 0 or n == SHEET.size() - 1 else 1.0)

	func step(dt: float) -> void:
		for i in 4: lit[i] = maxf(0.0, lit[i] - dt * 3.0)
		if ended: return
		been += dt
		if been < long(): return
		if not done:
			says = WRONG[2]
			nice = false
			Sound.play("bad", -10.0)
			if n == SHEET.size() - 1: # that one's got to be whistled
				been = 0.0
				return
		_on()

	func _on() -> void:
		been = 0.0
		done = false
		if n == SHEET.size() - 1:
			end(clampf(float(good) / SHEET.size(), 0.3, 1.0), 0.8 if is_inside_tree() else 0.0)
			return
		n += 1

	func hit(i: int) -> void:
		if ended or done: return
		lit[i] = 1.0
		_noise(i)
		if i == SHEET[n][2]:
			done = true
			good += 1
			nice = true
			says = SAID[i]
			been = maxf(been, long() - (2.4 if i == 3 else 0.7)) # and on to the next
		else:
			good = maxi(0, good - 1)
			nice = false
			says = WRONG[n % 2]
			Sound.play("bad", -12.0)

	func _noise(i: int) -> void:
		if i == 0: for k in 3: _later(k * 0.17, "clunk", 1.5 + k * 0.08)
		elif i == 1: Sound.play("wheels", -6.0, 0.7)
		elif i == 2: Sound.play("groan", -8.0, 1.3)
		else: for k in 4: _later([0.0, 0.3, 0.6, 1.0][k], "chime", [1.0, 1.25, 1.5, 1.2][k])

	func _later(secs: float, what: String, pitch: float) -> void:
		if not is_inside_tree(): return
		if secs > 0.0: await get_tree().create_timer(secs, false).timeout
		Sound.play(what, -8.0, pitch)

	func auto() -> void: if been > 0.3: hit(SHEET[n][2])

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(40 + i * 204, 396), Vector2(188, 74))

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in 4: if spot(i).has_point(mouse_at(e)): hit(i)
		else:
			for i in 4:
				if e.is_action_pressed(WAYS[i]):
					hit(i)
					get_viewport().set_input_as_handled()
			return
		get_viewport().set_input_as_handled()

	var room: Scenery
	var him: Person

	func _room() -> void:
		room = Scenery.new(self, Vector2(832, 310), 170, {"dim": 0.62, "tilt": 18.0})
		room.wall(Color("7a6c58"), 1).ground(Color("6a5c4c"), 1)
		room.prop("sd_mi_mugs", 110, 172)
		room.prop("sd_mi_cart", 250, 262, {}, 90.0, 0.9)
		him = room.person("Norb", 372, 268)
		room.prop("stool", 330, 280)

	func _draw() -> void:
		frame("THE NOISE OF A MINE", "%s Get your breath" % Controls.key("back"))
		if room == null: _room()
		var a := area.position + Vector2(24, 62)
		him.rotation_degrees.y = 60.0 if lit[0] > 0.1 else -70.0 if lit[1] > 0.1 else 0.0
		if lit.any(func(q: float) -> bool: return q > 0.0): room.again()
		room.show(self, a)
		var r := Rect2(a + Vector2(456, 12), Vector2(360, 286)) # the sheet
		draw_rect(Rect2(r.position + Vector2(5, 6), r.size), Color(0, 0, 0, 0.4))
		draw_rect(r, Color("f0e8d0"))
		middle(r.position + Vector2(180, 34), "NOISES", 28, Color("3a3028"), Kit.bold)
		for i in range(maxi(0, n - 2), mini(SHEET.size(), n + 4)):
			var y := r.position.y + 80 + (i - n + 2) * 40.0 - (40.0 if n < 2 else 0.0) * (2 - mini(n, 2)) * 0.0
			var q: Array = SHEET[i]
			var c := Color("3a3028") if i >= n else Color("6e614e")
			if i == n:
				draw_rect(Rect2(r.position.x + 8, y - 26, 344, 36), Color("f0d060"))
				draw_rect(Rect2(r.position.x + 8, y + 6, 344 * clampf(1.0 - been / long(), 0.0, 1.0), 4), Color("c03a2a"))
			text(Vector2(r.position.x + 20, y), q[0], 22, c, Kit.bold)
			var words: String = q[1] if q[2] != 3 else "Whistle. So she knows when."
			var f := Kit.ui if q[2] != 3 else Kit.hand
			text(Vector2(r.position.x + 92, y), words, fit(f, words, 21, 256.0), c if q[2] != 3 else Color("2a4a9a"), f)
		if says != "" and says != "...": shout(a + Vector2(228, 292), says if nice else "\"%s\"" % says.get_slice(". ", 0) + "", 21, UI.GREEN if nice else Color("ffb08a"), Kit.hand)
		for i in 4:
			var b := spot(i)
			draw_rect(b, Color("2a2e30").lerp(UI.AMBER, lit[i] * 0.6))
			draw_rect(b, UI.LINE, false, 2.0)
			middle(b.get_center() + Vector2(0, 9), "%s %s" % [Controls.key(["left", "up", "right", "down"][i]), WITH[i]], 25, UI.TEXT)


# ================================================================ what it looks like

const PINE := Color("7a5a3a")
const IRON := Color("4a4e54")

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("sd_mi_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	m.size = Vector3.ZERO
	match kind:
		"sd_mi_head": # a frame, a wheel, and a hole with boards over half of it
			m.size = Vector3(2.4, 3.2, 1.8)
			for x: float in [-1.0, 1.0]: for z: float in [-0.75, 0.75]: m.bar(v.call(x, 0, z), v.call(x * 0.35, 3.0, 0), 0.07, PINE, 1)
			m.box(v.call(0, 1.5, 0), v.call(1.5, 0.09, 0.09), PINE, 1).box(v.call(0, 3.0, 0), v.call(1.0, 0.12, 0.2), PINE.darkened(0.15), 1)
			for k in 12: m.bar(v.call(cos(TAU * k / 12.0) * 0.34, 3.35 + sin(TAU * k / 12.0) * 0.34, 0), v.call(cos(TAU * (k + 1) / 12.0) * 0.34, 3.35 + sin(TAU * (k + 1) / 12.0) * 0.34, 0), 0.035, IRON)
			for k in 3: m.bar(v.call(cos(PI * k / 3.0) * 0.34, 3.35 + sin(PI * k / 3.0) * 0.34, 0), v.call(-cos(PI * k / 3.0) * 0.34, 3.35 - sin(PI * k / 3.0) * 0.34, 0), 0.02, IRON)
			m.bar(v.call(0.34, 3.35, 0), v.call(0.3, 0.1, 0), 0.015, Color("c8b88a"))
			m.box(v.call(0, 0.06, 0), v.call(1.7, 0.12, 1.3), Color("8a8478"), 13).box(v.call(0, 0.125, 0), v.call(1.4, 0.01, 1.0), Color("0a0808"))
			for q: Array in [[-0.5, 6.0], [-0.24, -4.0]]: m.at(v.call(q[0], 0.16, 0), v.call(0, q[1], 0)).box(Vector3.ZERO, Vector3(0.22, 0.05, 1.2), PINE.lightened(0.1), 1).at()
			m.box(v.call(0, 1.05, 0.78), v.call(1.3, 0.5, 0.05), Color("f0d040")).say(v.call(0, 1.14, 0.81), Vector3.ZERO, "DANGER", 0.17, Color("2a2420")).say(v.call(0, 0.93, 0.81), Vector3.ZERO, "HOLE", 0.17, Color("2a2420"))
			for x: float in [-0.5, 0.5]: m.bar(v.call(x, 0, 0.76), v.call(x, 1.3, 0.76), 0.03, PINE)
			for k in 3: m.bar(v.call(0.7 + k * 0.07, 0.1, 0.72), v.call(0.72 + k * 0.09, 0.4 + k * 0.04, 0.7), 0.01, Color("5a8a4a")).ball(v.call(0.72 + k * 0.09, 0.44 + k * 0.04, 0.7), Vector3(0.06, 0.05, 0.06), Color(["e8a0b0", "f0d060", "e8e4dc"][k]))
		"sd_mi_rungs":
			m.size = Vector3(1.1, 2.6, 0.4)
			for x: float in [-0.32, 0.32]: m.bar(v.call(x, 0, 0), v.call(x, 3.0, 0), 0.045, PINE, 1)
			for i in 8: m.bar(v.call(-0.32, 0.3 + i * 0.36, 0), v.call(0.32, 0.3 + i * 0.36, 0), 0.035, PINE.lightened(0.1), 1)
			m.box(v.call(0, 3.02, 0.1), v.call(1.3, 0.05, 0.9), Color("cfe0ea"), 0, 0.9).light(v.call(0, 2.6, 0.5), Color("cfe0ea"), 0.7, 4.0)
		"sd_mi_beam":
			for z: float in [-1.85, 1.85]: m.box(v.call(0, 1.0, z), v.call(0.18, 2.0, 0.18), PINE, 1)
		"sd_mi_pile":
			m.size = Vector3(1.9, 1.1, 1.3)
			var n := 0
			for row: Array in [[5, 4, 0.13], [4, 3, 0.36], [3, 2, 0.59], [2, 1, 0.82]]:
				for i: int in row[0]:
					for j: int in row[1]:
						n += 1
						m.ball(v.call((i - (row[0] - 1) / 2.0) * 0.36, row[2], (j - (row[1] - 1) / 2.0) * 0.3), Vector3(0.2, 0.15, 0.17), Color("8a8478").darkened(0.05 * (n * 7 % 5)), 13, 0, 5, 7)
						if j == row[1] - 1: m.say(v.call((i - (row[0] - 1) / 2.0) * 0.36, row[2], (j - (row[1] - 1) / 2.0) * 0.3 + 0.172), Vector3.ZERO, str(n), 0.11, Color("f4f0e0"))
		"sd_mi_dents":
			for i in 8: for j in 5: m.box(v.call((i - 3.5) * 0.24, 0.006, (j - 2.0) * 0.24), Vector3(0.15, 0.008, 0.13), Color("2a2420"))
		"sd_mi_seam":
			m.box(v.call(0, 1.15, 0), v.call(7.0, 2.0, 0.08), Color("50505e"), 13, 0.05)
			for i in 9: m.ball(v.call(-3.1 + i * 0.77, 0.7 + (i * 5 % 4) * 0.35, 0.04), Vector3(0.36, 0.26, 0.09), Color("70707e"), 13, 0.07, 4, 7)
			for q: Array in [[-1.6, 0.34, 0.4], [0.9, 0.2, 0.3], [2.6, 0.3, 0.5]]: m.box(v.call(q[0], q[1], 0.05), v.call(0.035, q[2], 0.02), Color("1a1a20"))
			m.box(v.call(3.72, 1.15, 0.0), v.call(0.4, 1.9, 0.04), Color("5a5048"), 13)
		"sd_mi_cart":
			m.size = Vector3(1.1, 1.0, 1.5)
			m.box(v.call(0, 0.55, 0), v.call(0.95, 0.6, 1.35), Color("6a4a3a"), 1).box(v.call(0, 0.85, 0), v.call(1.02, 0.06, 1.42), IRON)
			for x: float in [-0.42, 0.42]: for z: float in [-0.45, 0.45]: m.at(v.call(x, 0.17, z), Vector3(0, 0, 90)).cyl(Vector3(0, -0.04, 0), 0.17, 0.17, 0.08, IRON, 0, 0, 12).at()
			for i in 11: m.ball(v.call(-0.3 + (i * 3 % 4) * 0.2, 0.9 + (i % 3) * 0.06, -0.5 + i * 0.1), Vector3(0.14, 0.11, 0.13), Color("1c1c22") if i != 7 else Color("c8c0a8"), 13, 0, 4, 6)
		"sd_mi_paint":
			m.size = Vector3(0.6, 0.4, 0.5)
			for i in 3: m.cyl(v.call(-0.2 + i * 0.22, 0, (i % 2) * 0.16), 0.1, 0.1, 0.24, Color("c8ccd0"), 0, 0, 10).cyl(v.call(-0.2 + i * 0.22, 0.05, (i % 2) * 0.16), 0.104, 0.104, 0.1, Color("1a1a20"), 0, 0, 10)
			m.bar(v.call(-0.2, 0.2, 0), v.call(-0.05, 0.42, 0.02), 0.015, PINE)
		"sd_mi_mugs":
			m.box(v.call(0, 1.4, 0), v.call(2.6, 1.3, 0.05), PINE.darkened(0.1), 1)
			for i in 10: for j in 4: m.cyl(v.call(-1.12 + i * 0.25, 0.86 + j * 0.31, 0.1), 0.055, 0.06, 0.12, Color(["e8e4d8", "c8d4d8", "e0d0a8", "d8b8a8"][(i + j * 3) % 4]), 0, 0, 8)
		"sd_mi_sheet":
			m.box(v.call(0, 1.5, 0), v.call(0.62, 0.9, 0.02), Color("f0e8d0")).say(v.call(0, 1.84, 0.015), Vector3.ZERO, "NOISES", 0.13, Color("3a3028"))
			for i in 7: m.box(v.call(-0.02 - (i % 3) * 0.03, 1.72 - i * 0.09, 0.012), v.call(0.42 - (i % 3) * 0.06, 0.02, 0.005), Color("4a4038") if i < 6 else Color("2a4a9a"))
		"sd_mi_tools":
			m.box(v.call(0, 1.45, 0), v.call(1.8, 1.0, 0.04), Color("c8b088"), 1)
			for q: Array in [[-0.6, 0], [-0.25, 1]]: m.bar(v.call(q[0], 1.1, 0.05), v.call(q[0], 1.75, 0.05), 0.02, PINE.darkened(0.3)).box(v.call(q[0], 1.76, 0.05), v.call(0.3, 0.06, 0.05), IRON)
			m.bar(v.call(0.2, 1.65, 0.03), v.call(0.2, 1.3, 0.03), 0.02, Color("f4f0e0")).bar(v.call(0.2, 1.3, 0.03), v.call(0.5, 1.3, 0.03), 0.02, Color("f4f0e0")).bar(v.call(0.5, 1.3, 0.03), v.call(0.5, 1.14, 0.03), 0.02, Color("f4f0e0"))
			m.say(v.call(0.45, 1.03, 0.03), Vector3.ZERO, "CRANK", 0.1, Color("3a3028"))
		"sd_mi_mirror":
			m.box(v.call(0, 1.5, 0), v.call(0.8, 0.8, 0.05), PINE, 1).box(v.call(0, 1.5, 0.03), v.call(0.68, 0.68, 0.01), Color("b8c8d0"), 0, 0.12)
			m.box(v.call(0, 0.95, 0.1), v.call(0.8, 0.05, 0.24), PINE, 1).cyl(v.call(0.2, 0.97, 0.1), 0.08, 0.08, 0.1, Color("c8ccd0"), 0, 0, 10).cyl(v.call(0.2, 1.07, 0.1), 0.07, 0.07, 0.005, Color("14141a"), 0, 0, 10)
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: nothing down there, " + t)
	var s := g.story
	for k: String in ["sides", "gear"]: G.extra.erase(k)
	var torch := G.did("torch_on")
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("there's no room for it")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	if p.path(g.norb.position, p.nearest_free(Vector3(AT[0], 0, AT[1] + 2.0))).is_empty(): bad.call("he can't get to it")
	Extras.box("purse")["cash"] = 0
	await s.use("sd_mi_head")
	await s.use("@" + HAZEL)
	if not Sides.on(SIDE.id): return bad.call("she isn't asking")
	await s.use("sd_mi_head")
	if g.place.key == KEY: bad.call("he went down in the dark")
	if note().at != "ge_lamp": bad.call("nothing says where the lamp is")
	Gear.give("lamp")
	g.norb.position = p.nearest_free(Vector3(AT[0], 0, AT[1] + 2.0))
	await s.use("sd_mi_head")
	if g.place.key != KEY or not G.did("torch_on"): return bad.call("he's not down there, or it's dark")
	var m := g.place
	for id: String in m.things.keys():
		if id.begins_with("sd_mi_") and id not in ["sd_mi_locker", "sd_mi_soot", "sd_mi_gate"]:
			if m.path(g.norb.position, m.nearest_free(m.things[id].at)).is_empty(): bad.call("he can't get to %s" % id)
	if not m.path(g.norb.position, Vector3(14.5, 0, 18.4)).is_empty() and m.nearest_free(Vector3(14.5, 0, 18.4)).distance_to(Vector3(14.5, 0, 18.4)) < 1.0 and m.path(g.norb.position, Vector3(14.5, 0, 18.4))[-1].distance_to(Vector3(14.5, 0, 18.4)) < 1.0: bad.call("he can walk through the gate")
	await s.use("sd_mi_pile")
	if has("crank"): bad.call("he moved forty rocks for no reason")
	for k: String in CLUES.keys() + REST.keys(): if k != "soot": await s.use("sd_mi_" + k)
	await s.use("sd_mi_gate")
	await s.use("sd_mi_pile")
	if not has("crank"): return bad.call("there's no crank")
	await s.use("sd_mi_gate")
	if not has("gate") or m.path(g.norb.position, m.nearest_free(Vector3(14.5, 0, 18.4))).is_empty(): return bad.call("the gate's stuck")
	await s.use("sd_mi_soot")
	if CLUES.keys().any(func(k: String) -> bool: return not saw(k)): bad.call("he's missed something")
	await s.use("sd_mi_locker")
	if not has("box"): return bad.call("there's no lunchbox")
	await s.use("sd_mi_out")
	if g.place.key != "pudding": return bad.call("he can't get out")
	tick(g, 1.0)
	if G.did("torch_on") != torch: bad.call("he's still got the lamp on")
	people(g.place)
	await s.use("@" + HAZEL)
	if not has("told") or g.place.folk.has(HAZEL): bad.call("she hasn't gone home")
	await s.use("sd_mi_head")
	await s.use("sd_mi_sheet")
	if Sides.at(SIDE.id) != Sides.DONE or g.place.key != "pudding" or g.busy != 0: return bad.call("nobody heard it")
	for i in 3: await s.use("@" + HAZEL)
	for id: String in ["sd_mi_head", "sd_mi_sheet", "sd_mi_locker", "sd_mi_pile", "sd_mi_dents", "sd_mi_out"]: await s.use(id)
	tick(g, 1.0)
	for how in 3: # somebody who reads it, somebody who hits all of them, and somebody who's asleep
		var q := Noises.new()
		q.begin()
		var secs := 0.0
		while not q.ended and secs < 90.0:
			q.t += 0.05
			secs += 0.05
			if how == 0 and q.been > 0.5: q.hit(q.SHEET[q.n][2])
			elif how == 1: q.hit(int(secs * 20.0) % 4)
			q.step(0.05)
		if q.ended == (how == 2) or how == 0 and q.good != q.SHEET.size(): bad.call("player %d: %d right, in %d seconds" % [how, q.good, secs])
		q.free()
	print("ROBOT he told her he ate that")
	for k: String in ["sides", "gear"]: G.extra.erase(k)

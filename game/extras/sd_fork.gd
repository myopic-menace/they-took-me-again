class_name SdFork
extends RefCounted
## Quiet, Please. A woman on Last Street wants something put inside her husband's piano by the morning, and she can't get past him: he tunes
## pianos, and he knows her step. It's where Racket (boards, gravel, socks) and Tucked (the closet) are both needed for the first time.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_fork"): told (she's asked), stage (0 on the way in, 1 the lid's been up, 2 he's gone to bed, 3 it's in there), fails, cross, her, him.

const SIDE := {"id": "sd_fork", "n": 3.55, "title": "Quiet, Please", "sticker": "ear",
	"lead": "There's a man on Last Street who can hear a cake rise. She wants something put in his piano, and she can't get past him. I can.",
	"truth": "He was sneaking around so she wouldn't hear. She was sneaking around so he wouldn't. I was the loudest one there."}
const HER := "Woman With A Basket"
const HIM := "Piano Tuner"
const KEY := "sd_fork"
const LOT := "l6"
const PLACES := {KEY: {"door": "gate", "out": "sd_fk_out", "zoom": 12.0, "notes": [[9, 24, "Gate"], [9, 13, "Kitchen"], [26, 7, "Piano"]]}}
const FROM := 20.5 # he's shut the lid by then
const PIANO := Vector3(26.0, 0, 5.9) # where he stands at it
const BED := Vector3(9.6, 0, 7.4)
const ROUND := [Vector3(9.8, 0, 7.4), Vector3(18.4, 0, 7.2), Vector3(17.6, 0, 12.8), Vector3(10.4, 0, 12.6)]
const BOARDS := [[14.8, 11.6, 90], [16.6, 14.2, 0], [19.2, 12.6, 90], [20.6, 7.8, 0], [22.4, 6.0, 90], [26.6, 9.0, 0], [25.0, 7.7, 0], [27.0, 6.6, 0]]
const CROSSES := [[25.3, 9.2], [26.5, 7.9], [25.6, 6.7], [26.0, 5.9]]
const FACTS := ["A tuning fork was invented by a trumpet player. Think about who he had to sit NEXT to.", "There's people who can tell you what note a refrigerator is. Don't let them near yours. They get ideas."]
const GOT_ME := [
	[[HIM, "That's not my wife. She's a B flat. You're a G."], ["Norb", "I'm the gas man."], [HIM, "At this time of night?"], ["Norb", "It's NIGHT gas."], [HIM, "The meter's by the gate. You'll hear it. It hums."]],
	[[HIM, "It's the gas man. Your left sandal's still flat."], ["Norb", "I'm checking for leaks."], [HIM, "There's one in the kitchen. It's an E."]],
	[[HIM, "You came in on the third board. Nobody comes in on the third board."], ["Norb", "What should I come in on?"], [HIM, "Carpet."]]]

static var _look := 0.0


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func stage() -> int: return int(sub().get("stage", 0))
static func lawn() -> Vector3: return Vector3(Streets.corner(LOT).x + 9.0, 0, Streets.corner(LOT).y + 13.2)
static func late() -> bool: return G.hour >= FROM or G.hour < 4.0


static func can(p: Place) -> bool: return p.key == "pudding" and Streets.out(LOT)


static func note() -> Dictionary:
	if G.place == KEY:
		return {"hint": ["Get to the piano without him hearing. It's in the room at the back, on the right. Boards that have come up will creak, and so will gravel. Grass and carpet don't.", "He's coming! There's a closet right by the piano. Get in it, and don't breathe.", "He's gone to bed. Now it goes in the piano.", "It's in there. Out through the kitchen, and back to the gate."][stage()], "place": KEY, "at": ["sd_fk_piano", "", "sd_fk_piano", "sd_fk_out"][stage()]}
	return {"hint": "She's on her front lawn on Last Street, down in the south, from about five in the afternoon. It's got to be after half past eight, when he's shut the piano."}


static func got() -> Array:
	var l: Array = ["He's a piano tuner. He sold his first tuning fork to buy her ring, and she's found it again. It's got to be in his piano by breakfast.", "He knows her step, and he calls out before she's past the hall. He doesn't know mine."]
	if sub().has("cross"): l.append("Somebody's put little pencil crosses on the floor by the piano, on the boards that don't creak.")
	if stage() > 0: l.append("There's something in the piano already. It says \"FOR HER. NOT TILL MORNING.\"")
	if stage() > 1: l.append("It isn't a tune. It's the sound of her coming in at the door, written down. He's been sneaking around to do it.")
	return l


static func verb(id: String) -> String: return {"sd_fk_out": "Go out by the gate", "sd_fk_piano": "Lift the lid" if stage() < 2 else "Put it in the piano" if stage() == 2 else "Look at it"}.get(id, "Look closer" if id.begins_with("sd_fk_x") else "")


static func wants(id: String) -> bool:
	if id == "@" + HER: return Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id)
	return Sides.on(SIDE.id) and (id == "sd_fk_piano" and stage() < 3 or id == "sd_fk_out" and stage() == 3)


# ================================================================ her lawn, and his house

static func people(p: Place) -> void:
	if G.hero != "Norb": return
	if p.key == KEY: _watch(Game.me)
	elif can(p): _stand(p)


## She's out there in the evening, going up and down her own lawn on tiptoe. In the daytime she's at the market, or she's in.
static func _stand(p: Place) -> void:
	var here: bool = Sides.at(SIDE.id) in [Sides.WAITING, Sides.ON] and (G.hour >= 17.0 or G.hour < 4.0)
	if here and not p.folk.has(HER):
		var a := p.nearest_free(lawn())
		p.person(HER, a.x, a.z, 20).set_meta("sd_fork", true)
		p.folk[HER].set_meta("busy", true)
	elif not here and p.folk.has(HER) and p.folk[HER].has_meta("sd_fork") and not p.seen(p.folk[HER].position): p.drop(HER)


static func _watch(g: Game) -> void:
	if Sides.on(SIDE.id) and stage() < 2:
		g.guard(HIM, HIM, ROUND, {"reach": 4.8, "speed": 1.15})
		g.place.things["@" + HIM].reach = 0.0


static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 36, 30, Color("4a6e38"), 6)
	p.tune = "night"
	var u := func(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u("sd_fk_" + id, name_, look, more)
	# ---- the garden: gravel from side to side, and the grass goes around through it
	p.ground(5, 17, 24, 8, Racket.STONE, Racket.GRAVEL)
	for q: Array in [[8, 22, 3, 6], [8, 21, 8, 2], [13, 18, 3, 5], [8, 16, 8, 3]]: p.ground(q[0], q[1], q[2], q[3], Color("4a6e38"), 6)
	p.put("hs_fence", 6.2, 26.2, 0, {"kind": "hedge", "n": 4.6, "c": "ffffff"})
	p.put("hs_fence", 20.6, 26.2, 0, {"kind": "hedge", "n": 20.0, "c": "ffffff"})
	p.put("sd_fk_gate", 9.5, 26.2, 0, {}, u.call("out", "The garden gate", "", {"free": true, "reach": 1.5}))
	Tucked.put(p, "bush", "hide_fk_bush", 17.6, 18.6)
	Tucked.put(p, "bin", "hide_fk_bin", 6.4, 17.4)
	for q: Array in [[3.0, 8.0], [32.0, 6.0], [32.4, 20.0], [3.0, 21.0]]: p.put("tree", q[0], q[1], 0, {"n": int(q[1]) % 5})
	p.put("sd_fk_line", 24.0, 21.0, 0, {}, u.call("line", "The laundry", "Four pairs of thick gray socks. Hers. ...And four pairs of thick gray socks. HIS."))
	# ---- the house
	p.house("fk", 5, 4, 24, 12, {"c": "b8a088", "rc": "5a4a4a", "chimney": true})
	p.room("fk", "The kitchen", 5, 10, 8, 6, Color("c8c0a8"), 5, Color("a8b8a8"), 9)
	p.room("fk", "The hall", 13, 10, 8, 6, Color("7a5636"), 1, Color("a88a78"), 8)
	p.room("fk", "The sitting room", 21, 10, 8, 6, Color("5a6a86"), 4, Color("a8a090"), 8)
	p.room("fk", "His workshop", 5, 4, 9, 6, Color("8a8480"), 13, Color("9a9a90"), 0)
	p.room("fk", "The music room", 14, 4, 15, 6, Color("7a5636"), 1, Color("6a5a7a"), 17)
	p.door(9, 16, 0, {"id": "sd_fk_back", "name": "The back door", "c": "4a6a5a"})
	p.door(8, 10, 0)
	p.door(14, 6, 1)
	p.gap(13, 12, 1, 2)
	p.gap(17, 10, 0, 2)
	p.gap(21, 12, 1, 2)
	p.gap(25, 10, 0, 2)
	p.window(11, 16, 0)
	p.window(16, 16, 0, 2)
	p.window(24, 16, 0, 2)
	for q: Array in BOARDS: Racket.board(p, q[0], q[1], q[2])
	for i in CROSSES.size(): p.put("sd_fk_x", CROSSES[i][0], CROSSES[i][1], 0, {}, u.call("x%d" % i, "A pencil mark", "", {"free": true, "reach": 0.8}))
	p.put("stove", 6.0, 10.6)
	p.put("fridge", 11.6, 10.6)
	p.put("table", 10.6, 14.2, 0, {"w": 1.2, "d": 0.9, "set": 1}, u.call("table", "The kitchen table", "It's laid for breakfast. There's a card by HIS plate. It's sealed. It's sealed really well."))
	p.put("picture", 20.1, 10.08, 0, {"c": "c8b0a0", "w": 0.8}, u.call("photo", "A wedding photograph", "He's got his ear against her veil.", {"free": true, "reach": 1.8}))
	p.put("coatrack", 20.4, 15.3, 0)
	p.put("couch", 25.0, 14.9, 180, {"c": "8a5a5a"})
	p.put("clock", 23.0, 10.08, 0, {}, u.call("clock", "A clock", "It's been stopped. There's a note on it. \"TOO MUCH.\"", {"free": true, "reach": 1.8}))
	p.put("plant", 28.3, 10.8)
	p.put("workbench", 9.6, 4.8, 0, {}, u.call("bench", "His workbench", "Hammers the size of my thumb. And eleven pencil stubs. That's a LOT of pencil for a man with a hammer."))
	p.put("sd_fk_forks", 5.4, 7.0, 90, {}, u.call("forks", "Tuning forks, on hooks", "There's one for every note, and an empty hook. It's got a little ring drawn around it."))
	p.put("bed", 12.4, 5.4, 0, {"c": "6a5a7a"}, u.call("cot", "A folding bed", "He's put a bed in his workshop. That's either love, or it's bees."))
	p.put("sd_fk_piano", 26.0, 4.75, 0, {}, u.call("piano", "The piano", "", {"reach": 1.5}))
	p.put("stool", 18.6, 4.8)
	p.put("shelf", 16.2, 4.4, 0, {"of": "books", "n": 3})
	Tucked.put(p, "closet", "hide_fk_closet", 22.9, 4.5)
	Tucked.put(p, "closet", "hide_fk_hall", 15.9, 10.5)
	for q: Array in [[9.0, 12.8, "ffe8c0", 0.75], [17.0, 13.0, "ffd8a8", 0.6], [25.0, 13.0, "ffe0b8", 0.75], [9.6, 7.0, "e8f0ff", 0.8], [18.0, 7.0, "e0d0ff", 0.55], [25.6, 7.0, "ffe0c0", 0.95]]: p.put("bulb", q[0], q[1], 0, {"lc": q[2], "e": q[3], "r": 7.0}, {"free": true})
	p.put("lamppost", 12.0, 25.2)
	p.spots = {"gate": Vector3(9.5, 0, 24.9), "piano": PIANO, "hall": Vector3(16.0, 0, 12.6)}


static func tick(g: Game, dt: float) -> void:
	if g.place == null or not Sides.on(SIDE.id) and Sides.at(SIDE.id) != Sides.WAITING: return
	if g.place.key == "pudding": # she comes out while he isn't looking
		_look -= dt
		if _look > 0.0 or g.norb == null or g.tied(): return
		_look = 3.0
		if can(g.place) and (g.place.folk.has(HER) or g.norb.position.distance_to(lawn()) > 30.0): _stand(g.place)
		return
	if g.place.key != KEY or g.tied() or g.norb == null: return
	if stage() != 1 or g.guards.is_empty(): return
	var q: Dictionary = g.guards[0]
	if not is_instance_valid(q.p): return
	if q.points.size() > 1: _call_him(g, q)
	q.wait = minf(q.wait, 4.0)
	if q.has("heard"): return
	var gone: bool = g.locker != "" and not q.get("onto", false) or not g.place.clear(q.p.position, g.norb.position) and g.norb.position.distance_to(PIANO) > 4.0
	if q.p.position.distance_to(PIANO) < 0.8 and q.saw <= 0.0 and gone: await _writes(g)


## He's on his way to the piano, whatever else he was doing.
static func _call_him(_g: Game, q: Dictionary) -> void:
	q.points = [PIANO]
	q.i = 0
	q.path = PackedVector3Array()
	q.wait = Settings.by(6.0, 3.6)


static func caught(s: Story) -> bool:
	var g := s.g
	if g.place == null or g.place.key != KEY: return false
	var n := int(sub().get("fails", 0))
	sub()["fails"] = n + 1
	if stage() == 1: sub()["stage"] = 0 # and he's got to look in there again, or nobody's coming
	if not g.guards.is_empty():
		g.face(g.guards[0].p, g.norb)
		g.face(g.norb, g.guards[0].p)
	await g.talk(GOT_ME[n % GOT_ME.size()])
	await g.go(KEY, "gate", 180.0)
	await g.ui.fade(0.0, 0.4)
	return true


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if not id.begins_with("sd_fk_"): return false
	if id.begins_with("sd_fk_x"):
		g.place.things[id].reach = 0.0 # he's seen that one, and there's one right in front of the piano
		if sub().has("cross"): g.bark(Fresh.of(["Another cross.", "This one doesn't creak, either."]))
		else:
			sub()["cross"] = true
			Sides.found(g, SIDE.id, "Pencil crosses, on the boards that don't creak.")
			g.bark("Somebody's marked the quiet ones. Somebody ELSE is sneaking around in here.")
		return true
	match id:
		"sd_fk_out":
			if stage() == 3: await _end(g)
			else: await _leave(g)
		"sd_fk_piano": await _lid(g)
		_: return false
	return true


static func _leave(g: Game) -> void:
	await g.go("pudding", g.get_place("pudding").nearest_free(lawn() + Vector3(1.2, 0, 0.6)))
	people(g.place)
	g.ui.fade(0.0, 0.5)


static func first(s: Story, id: String) -> bool:
	if Sides.at(SIDE.id) == Sides.DONE:
		if id == "@" + HER and not sub().has("her"):
			sub()["her"] = true
			await s.g.talk([[HER, "We opened it together, like you said. He cried in C."], ["Norb", "What did YOU do?"], [HER, "I came in at the front door. Four times. He wanted to check it."]])
			return true
		if id == "@" + HIM and not sub().has("him"):
			sub()["him"] = true
			await s.g.talk([[HIM, "Somebody left my first fork in my piano. It still says A."], ["Norb", "I never touched a fork."], [HIM, "No. I expect it was the gas man."], ["Norb", "..."], [HIM, "Your left sandal's come up a bit. It suits you."]])
			return true
	return false


## It answers in the end, whichever of them's in.
static func door(s: Story, lot: String) -> bool:
	if lot != LOT or Sides.at(SIDE.id) < Sides.ON: return false
	await s.g.talk([[HIM, "It's open. It's always open. It's in F."]] if Sides.at(SIDE.id) == Sides.DONE else [["Norb", "(If I knock, he'll know my knock.)"]])
	return true


# ================================================================ what happens

static func hello(s: Story, who: String) -> bool:
	if who != HER or not asks(s.g): return false
	await _ask(s.g)
	return true


## It's her on her lawn, and not her at the market (lf_market.gd).
static func asks(g: Game) -> bool: return Sides.at(SIDE.id) in [Sides.WAITING, Sides.ON] and g.place.key == "pudding" and g.place.folk.has(HER) and g.place.folk[HER].has_meta("sd_fork")


static func _ask(g: Game) -> void:
	if not sub().has("told"):
		await g.talk([["Norb", "You're sneaking up on your own house."], [HER, "Shh! He'll hear."], ["Norb", "WHO will?"], [HER, "My husband. He tunes pianos. He can hear a cake rise."], ["Norb", "Blink twice if you're being held."],
			[HER, "It's our anniversary tomorrow. Thirty years. He sold his first tuning fork to buy my ring, and I've found it. It was in a jar at a yard sale, with some spoons."],
			[HER, "He plays at eight. Then he shuts the lid, and he doesn't lift it till breakfast. So it's got to go in the piano tonight."], ["Norb", "Then put it in."],
			[HER, "I've tried it three nights running. I get as far as the hall, and he calls out, \"Can't sleep, dear?\" He knows my step. He knows my breathing."], ["Norb", "...He doesn't know mine."],
			[HER, "He's still up, and I don't know what he's doing in there. You'd have to be quiet. Here. Put these on over the sandals. They're good thick wool."], ["Norb", "Socks. OVER sandals. Why did nobody ever tell me about this?"]])
		sub()["told"] = true
		Racket.box()["socks"] = true
		Sound.play("item", -4.0)
		g.ui.toast("Thick wool socks", "They go on by themselves when you creep (%s). Boards hardly creak. Gravel still does." % Controls.key("sneak"), Color("9ad0c8"))
		Sides.begin(g, SIDE.id)
		G.save()
	else: await g.talk([[HER, Fresh.of(["He's still up. I can hear him not making any noise.", "Did he hear you? He told me the gas man came." if int(sub().get("fails", 0)) > 0 else "He's in there now. He's humming the refrigerator."])]])
	if not late():
		await g.talk([[HER, "Not yet. He's got his evening piece to play. After half past eight."]])
		var w := await g.ask(["Wait till he's shut the lid", "Come back later"])
		g.hush()
		if w == 1: return
		g.lock()
		await g.ui.fade(1.0, 0.6)
		g.set_hour(FROM + 0.4, true)
		await g.wait(0.4)
		await g.ui.fade(0.0, 0.6)
		g.loose()
	await g.talk([[HER, "It's around the back, by the garden. Stay off the gravel, and off any board that's come up. They sing."]])
	var i := await g.ask(["Go in", "Not tonight"])
	g.hush()
	if i == 1: return
	await g.go(KEY, "gate", 180.0)
	g.ui.fade(0.0, 0.6)


static func _lid(g: Game) -> void:
	match stage():
		0:
			sub()["stage"] = 1
			g.lock()
			Sound.play("creak", -14.0, 1.6)
			await g.wait(0.4)
			await g.talk([["Norb", "There's something in here already. It's a page of dots. In pencil."], ["Norb", "\"FOR HER. NOT TILL MORNING.\" A secret document. In a piano."]])
			g.loose()
			Sound.play("door", -6.0)
			g.ui.toast("He's coming this way", "Get in a closet.", UI.AMBER)
			if not g.guards.is_empty():
				g.guards[0].erase("heard")
				_call_him(g, g.guards[0])
				if is_instance_valid(g.guards[0].p) and g.guards[0].p.position.distance_to(PIANO) > 7.0: g.ui.bark(g.guards[0].p, "It isn't finished yet.", Color("c8b0f0"), 2.2)
		1: g.bark("Not NOW! He's coming! The CLOSET!")
		2:
			sub()["stage"] = 3
			Sound.play("ding", -6.0, 1.0)
			await g.talk([["Norb", "One fork. One page. Next to each other."], ["Norb", "They've been creeping around each other all week. In the same socks."]])
			Sides.found(g, SIDE.id, "It's in the piano. Now out, by the gate.")
		_: g.bark("It's shut. Whatever happens in there now, it's between a fork and a page.")


## He comes in on tiptoe, on the crosses, and writes down one more note.
static func _writes(g: Game) -> void:
	if g.busy > 0 or stage() != 1: return
	g.lock()
	var him: Person = g.guards[0].p
	sub()["stage"] = 2
	Racket.hush(g)
	him.position = PIANO
	him.turn(PI, true)
	him.sneaking = true
	g.cam(Vector3(25.4, 0.6, 6.4), 6.5)
	await g.wait(0.7)
	var note_ := func(pitch: float) -> Callable:
		return func() -> void:
			Sound.play("creak", -9.0, pitch)
			await g.wait(0.45)
	await g.talk([[HIM, "The gate. The mat. Then the two boards in the hall."], [note_.call(1.2)], [note_.call(1.45)], [HIM, "And then she stops by the lamp, and takes her shoes off. One. ...Two."],
		["Norb", "(It isn't a tune. He's writing down her COMING IN.)"], [HIM, "Thirty years. She thinks it's only the floor."],
		["Norb", "(That's the nicest surveillance I've ever seen.)"], [HIM, "There. That's the end of it. Bed."]])
	Sound.play("door", -8.0)
	await g.ui.fade(1.0, 0.5)
	for q: Dictionary in g.guards: if is_instance_valid(q.p): g.place.drop(q.p.who)
	g.guards.clear()
	Tucked.get_out(g)
	g.cam_back()
	await g.wait(0.5)
	await g.ui.fade(0.0, 0.5)
	g.loose()
	Sides.found(g, SIDE.id, "He's gone to bed. Now it goes in the piano.")


static func _end(g: Game) -> void:
	g.lock()
	await _leave(g)
	var p := g.place
	if not p.folk.has(HER): _stand(p)
	if p.folk.has(HER):
		g.face(g.norb, p.folk[HER])
		g.face(p.folk[HER], g.norb)
	await g.talk([[HER, "Well? Did he hear you?"], ["Norb", "He heard the gas man." if int(sub().get("fails", 0)) > 0 else "Nobody hears me. I'm vapor."],
		[HER, "And what's he up to? I lie there at night, and I can't hear him. I can ALWAYS hear him."], ["Norb", "..."], ["Norb", "That's classified till breakfast."], [HER, "Is it bad?"],
		["Norb", "Open the lid together. At the same time. And ma'am? When you go in tonight, walk normal."], [HER, "Normal?"], ["Norb", "He'd miss it."],
		[HER, "...You keep those socks, hon. I don't think I'll need them."]])
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 15, "From the woman on Last Street. It was her tiptoeing money.")


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("sd_fk_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_fk_x":
			for s: float in [-1.0, 1.0]: m.at(Vector3(0, 0.012, 0), Vector3(0, s * 45.0, 0)).box(Vector3.ZERO, Vector3(0.34, 0.01, 0.06), Color("f0e8d0"), 0, 0.35).at()
		"sd_fk_gate":
			for s: float in [-1.0, 1.0]: m.box(Vector3(s * 0.85, 0.6, 0), Vector3(0.14, 1.2, 0.14), Color("e8e4d8"))
			for i in 5: m.box(Vector3(-0.62 + i * 0.31, 0.5, 0), Vector3(0.14, 0.9, 0.05), Color("f4f0e4"))
			m.box(Vector3(0, 0.75, 0.04), Vector3(1.5, 0.08, 0.04), Color("e8e4d8")).box(Vector3(0, 0.3, 0.04), Vector3(1.5, 0.08, 0.04), Color("e8e4d8"))
		"sd_fk_line":
			m.size = Vector3(3.4, 1.6, 0.2)
			for s: float in [-1.0, 1.0]: m.bar(Vector3(s * 1.6, 0, 0), Vector3(s * 1.6, 1.7, 0), 0.05, Color("8a6a4a"))
			m.bar(Vector3(-1.6, 1.62, 0), Vector3(1.6, 1.62, 0), 0.012, Color("e8e8e8"))
			for i in 8: # hers, and his
				var x := -1.36 + i * 0.36 + (0.12 if i > 3 else 0.0)
				var wool := Color("a8acb4") if i < 4 else Color("868a94")
				m.box(Vector3(x, 1.32, 0), Vector3(0.15, 0.6, 0.07), wool).box(Vector3(x + 0.07, 1.03, 0), Vector3(0.28, 0.14, 0.08), wool).box(Vector3(x, 1.57, 0), Vector3(0.17, 0.09, 0.08), Color("c84a3a") if i < 4 else Color("4a6ac8"))
		"sd_fk_forks":
			m.box(Vector3(0, 1.5, 0), Vector3(1.8, 0.5, 0.05), Color("7a5636"), 1)
			for i in 8:
				var x := -0.77 + i * 0.22
				if i == 5: # that one's been gone for thirty years
					for k in 8: m.box(Vector3(x + cos(TAU * k / 8.0) * 0.08, 1.5 + sin(TAU * k / 8.0) * 0.14, 0.03), Vector3(0.02, 0.02, 0.01), Color("2a2a2a"))
					continue
				var tall := 0.22 + i * 0.015
				m.bar(Vector3(x, 1.36, 0.05), Vector3(x, 1.46, 0.05), 0.014, Color("c8d0d8")).bar(Vector3(x - 0.03, 1.46, 0.05), Vector3(x - 0.03, 1.46 + tall, 0.05), 0.012, Color("c8d0d8")).bar(Vector3(x + 0.03, 1.46, 0.05), Vector3(x + 0.03, 1.46 + tall, 0.05), 0.012, Color("c8d0d8"))
		"sd_fk_piano":
			m.size = Vector3(1.7, 1.3, 0.7)
			var w := Color("4a2a22")
			m.box(Vector3(0, 0.65, -0.1), Vector3(1.6, 1.25, 0.45), w, 1).box(Vector3(0, 1.3, -0.08), Vector3(1.7, 0.06, 0.55), w.lightened(0.15), 1).box(Vector3(0, 0.72, 0.24), Vector3(1.56, 0.1, 0.36), w.lightened(0.08), 1)
			m.box(Vector3(0, 0.785, 0.28), Vector3(1.42, 0.03, 0.22), Color("f4f0e4"))
			for i in 14: if i % 7 not in [2, 6]: m.box(Vector3(-0.62 + i * 0.1, 0.81, 0.23), Vector3(0.05, 0.03, 0.12), Color("141014"))
			for s: float in [-1.0, 1.0]: m.box(Vector3(s * 0.72, 0.35, 0.36), Vector3(0.1, 0.7, 0.1), w).cyl(Vector3(s * 0.6, 1.33, -0.05), 0.04, 0.05, 0.14, Color("f0e8d0"), 0, 0, 8).ball(Vector3(s * 0.6, 1.52, -0.05), Vector3(0.025, 0.05, 0.025), Color("ffd070"), 0, 2.0)
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: quiet please, " + t)
	var s := g.story
	for k: String in ["sides", "racket"]: G.extra.erase(k)
	await g.go("pudding", "porch")
	if not can(g.place): return bad.call("there's no house")
	Sides.put(SIDE.id, Sides.WAITING)
	g.set_hour(18.0, true)
	people(g.place)
	if not g.place.folk.has(HER): return bad.call("she isn't out there")
	if g.place.path(g.norb.position, g.place.folk[HER].position).is_empty(): bad.call("he can't get to her")
	for i in 14: # he may say not tonight
		if g.place.key != KEY: await s.use("@" + HER)
	if g.place.key != KEY: return bad.call("he never goes in")
	if not Racket.socks() or not late(): bad.call("he's got no socks, or it's too early")
	var p := g.place
	if g.guards.size() != 1: return bad.call("nobody's in")
	for k: String in ["piano", "hall"]: if p.path(p.spots.gate, p.spots[k]).is_empty(): bad.call("there's no way to the %s" % k)
	for q: Array in CROSSES: if Racket.underfoot(p, Vector3(q[0], 0, q[1])) != "": bad.call("a cross is on a board that creaks")
	for q: Array in BOARDS: if Racket.underfoot(p, Vector3(q[0], 0, q[1])) != "board": bad.call("a board doesn't creak")
	for id: String in ["hide_fk_closet", "hide_fk_hall", "hide_fk_bush", "hide_fk_bin"]: if p.nearest_free(p.things[id].at).distance_to(p.things[id].at) > p.things[id].reach: bad.call("he can't reach %s" % id)
	if p.path(ROUND[0], PIANO).is_empty(): bad.call("he can't get to his own piano")
	await s.use("sd_fk_x1")
	await s.caught()
	if G.place != KEY or g.guards.size() != 1 or stage() != 0: bad.call("being caught ends it")
	p = g.place
	g.norb.position = PIANO
	await s.use("sd_fk_piano")
	if stage() != 1 or g.guards[0].points.size() != 1: return bad.call("he doesn't come")
	Tucked.get_in(g, "hide_fk_closet")
	g.guards[0].p.position = PIANO
	await tick(g, 0.1)
	if stage() != 2 or not g.guards.is_empty() or g.locker != "": return bad.call("he never goes to bed")
	await s.use("sd_fk_piano")
	if note().hint == "" or got().size() != 5: bad.call("his page is short")
	await s.use("sd_fk_out")
	if Sides.at(SIDE.id) != Sides.DONE or G.place != "pudding" or g.busy != 0: return bad.call("it doesn't end")
	for q: String in [HER, HIM]: await first(s, "@" + q)
	print("ROBOT and nobody heard a thing")
	for k: String in ["sides", "racket"]: G.extra.erase(k)

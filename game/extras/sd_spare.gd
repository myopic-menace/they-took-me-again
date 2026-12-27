class_name SdSpare
extends RefCounted
## The Other Basement. There's a light on under Unit 2 at Stow & Go, and it's shining on his rug. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_spare"): saw {what: 1}, same (he's laid it over his own), k {what: how often}, home (the last bit, in his own basement).

const SIDE := {"id": "sd_spare", "n": 3.3, "title": "The Other Basement", "sticker": "locked",
	"lead": "There's a basement in Unit 2, at Stow & Go. It's got my chair in it. It's got my rug. I'm not in it, so whose IS it?",
	"truth": "Everything I own, twice, all the way across town. In case. She says there's only one thing she couldn't get a spare of, and I'm to look after her."}
const KEY := "sd_spare"
const PLACES := {KEY: {"door": "in", "out": "sd_sp_out", "zoom": 11.5, "clock": "HOME?", "notes": [[3, 1, "Rig"], [3, 10, "Bed"], [9, 3, "Up?"]]}}
const UNIT := "sv_unit2"
const MOM := "Mom, in the spare"
const WHO := "Somebody With A Duster"
const NAMES := {WHO: "c8b0d0"}
const FACES := {WHO: ["sd_sp_duster", 0.42, 0.95]}
const NEED := 3
const FACTS := ["You're never more than ten feet from a thing you've already got ANOTHER one of.", "A spare tire's the only part of the car that hopes it never gets to GO anywhere.", "The President's got two of the same plane. So nobody knows which one's got the good pillow."]

## What gives it away: [what he says when he sees it, for his notes, and what it is once he knows].
const CLUES := {
	"chair": ["That's my chair. It's got the duct tape. It's got every strip. And the corners are folded under. Who folds a corner?", "The duct tape's on neatly. The corners are folded under.", "She missed a bit. Because I missed a bit."],
	"fridge": ["Eleven cans of Mountain Fizz, and one grape. That's right. That's what I've got. ...It's a FRESH one. Somebody's been changing the grape.", "Eleven cans, and one grape. The grape's fresh.", "Eleven cans and one grape. It's a good grape. It's never known HARDSHIP."],
	"radio": ["That's my rig. It isn't plugged in. There's a label on the back. \"SPARE.\" It's in pencil.", "The radio's got a label on the back. \"SPARE.\" In pencil.", "It isn't plugged in. She doesn't want it to catch anything."],
	"bed": ["It's made. It's got corners. I've never made a bed in my life. ...Mine's always made, though. I've never looked INTO that.", "The bed's made. So's mine. I don't make MINE, either.", "Somebody makes both of them. It was never the Bureau."],
	"poster": ["\"They're out there.\" There's still a sticker on it. \"TWO FOR FIVE DOLLARS.\" ...TWO.", "The poster was two for five dollars. I've got the OTHER one.", "Two for five dollars. She'd have gotten it for one."],
	"cup": ["There's a little blue cup. I don't have a cup like that. ...I USED to.", "There's a blue cup. I had one of those, when I was five.", "It's the blue cup. It's still got the STICKER on it. It's never had to be used."]}
## And what doesn't, but it's nice to know: [before, after].
const REST := {
	"cat": ["That's not Commander Biscuits. He's stuffed. ...He's a lot more polite.", "He's a very good listener. The real one just waits."],
	"stairs": ["Nine steps, and then a ceiling. They built the part I'd notice.", "Nine steps, and then a ceiling. She says you can't get everything."],
	"pizza": ["Pizza boxes. They're empty. They've been wiped.", "She wipes the pizza boxes. In case."],
	"comics": ["\"DO NOT BREATHE.\" That's not my writing. Mine's got more FEAR in it.", "It's full of coupons. She couldn't get the comics. She tried."],
	"cork": ["That's my Board. It's all here. All the string. ...This one's straight. You can follow it. That's how I know it's not mine.", "She did the string from memory. She's got the Moon joined up to the pharmacy. ...HANG on."]}
const ASK := ["The Bureau. It's a set", "It's a museum", "Somebody who knows me"]
const GUESS := [
	[["Norb", "It's for when they've TAKEN me. They put another one in here, and nobody ever knows."], ["Norb", "He'd be better at corners."]],
	[["Norb", "It's a museum. \"NORBERT PLUNKETT LIVED HERE.\" It's got everything but the rope."], ["Norb", "...Where's the gift shop? There's always a gift shop."]],
	[["Norb", "It's somebody who knows me really well."], ["Norb", "So it can't be that. I've been VERY careful."]]]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func saw() -> Dictionary: return sub().get("saw", {})
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func can(p: Place) -> bool: return p.key == "pudding" and p.things.has(UNIT) and p.nearest_free(_front(p)).distance_to(_front(p)) < 1.2
static func _front(p: Place) -> Vector3: return p.things[UNIT].at + Vector3(0, 0, 1.0)


static func note() -> Dictionary:
	var here := Game.me != null and Game.me.place != null and Game.me.place.key == KEY
	var at := {"place": KEY if here else "pudding", "at": "" if here else UNIT}
	if has("same"): return {"hint": "It's as good as mine, and it isn't mine. So who'd BUILD one? I'm going to sit in that chair and think.", "at": "sd_sp_chair" if here else UNIT, "place": at.place}
	if saw().size() >= NEED: return {"hint": "I know where everything in my basement is. I'll stand on the rug, and compare.", "at": "sd_sp_rug" if here else UNIT, "place": at.place}
	return {"hint": "My basement, in Unit 2, at Stow & Go, on Last Street. Something in there's wrong. Look at everything. (%d of %d.)" % [saw().size(), NEED]}.merged(at)


static func got() -> Array:
	var l: Array = ["Unit 2, at Stow & Go. My rug was sticking out from under the door. I followed it in."]
	for k: String in CLUES: if saw().has(k): l.append(CLUES[k][1])
	if has("same"): l.append("I laid it over my own, in my head. Three things out of place. Whoever it is, they're good.")
	return l


# ================================================================ what's there

static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 14, 14, Color("0a0808"), 0)
	p.sky = false
	p.tint = Color("6a6078")
	p.glow = 0.42
	p.tune = "basement"
	p.house("sp", 1, 1, 9, 9, {"roof": "none", "c": "141012", "p": 0})
	var walls := Paint.now("wall") # it's always up to date
	var floor_ := Paint.now("floor")
	p.room("sp", "Unit 2", 1, 1, 9, 9, Color(floor_[3]), floor_[4], Color(walls[3]), walls[4])
	var u := func(id: String, name_: String, more := {}) -> Dictionary: return Places.u("sd_sp_" + id, name_, "", more)
	p.put("desk_pc", 3.2, 1.55, 0, {}, {"free": false})
	p.put("gamechair", 3.3, 2.6, 188, {}, u.call("chair", "My chair", {"free": true}))
	p.put("radio", 5.7, 1.55, 0, {}, u.call("radio", "My radio"))
	p.put("cork", 7.75, 1.09, 0, {}, u.call("cork", "My Board", {"reach": 1.5}))
	p.put("shelf", 9.25, 1.3, 0, {"of": "toys", "c": "4b3426"})
	p.put("minifridge", 1.45, 3.4, 90, {}, u.call("fridge", "My fridge"))
	p.put("poster", 1.08, 4.6, 90, {"art": "ufo", "t": "THEY'RE OUT THERE"}, u.call("poster", "My poster", {"reach": 1.3}))
	p.put("sd_sp_bed", 1.85, 7.1, 0, {}, u.call("bed", "My bed", {"reach": 1.7}))
	p.put("lamp", 1.4, 9.4, 0)
	p.put("poster", 1.08, 8.7, 90, {"c": "3a1c2c", "t": "THE\nTRUTH\nIS LOUD", "px": 0.17, "tc": "e8b84a"}, {"free": true})
	p.put("rug", 5.2, 4.9, 0, {"w": 3.4, "d": 2.6, "c": "4a5a6a"}, u.call("rug", "The middle of the rug", {"free": true, "reach": 0.9}))
	p.put("pizza", 4.7, 7.6, 10, {"n": 9}, u.call("pizza", "Pizza boxes"))
	p.put("sd_sp_cup", 6.95, 1.6, 0, {}, u.call("cup", "A blue cup", {"reach": 1.4}))
	p.put("stairs_up", 9.3, 4.9, 0, {}, u.call("stairs", "Upstairs", {"reach": 1.75}))
	p.put("bulb", 5.0, 5.0, 0, {}, {"free": true})
	p.put("boxes", 9.1, 9.2, 0, {"t": "COMICS\nDO NOT\nBREATHE"}, u.call("comics", "Comics"))
	p.put("cat", 2.1, 7.6, 40, {}, u.call("cat", "Commander Biscuits", {"y": 0.58, "free": true, "reach": 1.6}))
	p.put("filing", 8.38, 1.45, 0)
	p.put("sd_sp_out", 6.6, 9.75, 0, {}, u.call("out", "The way out", {"reach": 1.5}))
	p.spots = {"in": Vector3(6.6, 0, 8.7), "room": Vector3(5.4, 0, 6.6)}


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not p.things.has(UNIT): return
	if p.things.has("sd_sp_light"): return
	var q: Vector3 = p.things[UNIT].at
	p.put("sd_sp_light", q.x, q.z + 0.35, 0, {}, {"id": "sd_sp_light", "name": "A bit of rug", "reach": 1.7, "free": true})


static func verb(id: String) -> String:
	if not id.begins_with("sd_sp_"): return ""
	if id == "sd_sp_light": return "Look under the door" if Sides.at(SIDE.id) == Sides.WAITING else "Go in"
	return {"sd_sp_out": "Go out", "sd_sp_rug": "Lay it over my own" if not has("same") and saw().size() >= NEED else "Stand on it", "sd_sp_stairs": "Go up", "sd_sp_chair": "Sit down and think" if has("same") and not over() else "Look at my chair", "sd_sp_radio": "Look at my radio", "sd_sp_cork": "Look at my Board", "sd_sp_fridge": "Look in my fridge",
		"sd_sp_poster": "Look at my poster", "sd_sp_bed": "Look at my bed", "sd_sp_pizza": "Look in the pizza boxes", "sd_sp_cup": "Look at the blue cup", "sd_sp_comics": "Look at my comics", "sd_sp_cat": "Say hello to the Commander"}.get(id, "")


static func wants(id: String) -> bool:
	if id == "sd_sp_light": return Sides.at(SIDE.id) == Sides.WAITING
	if not Sides.on(SIDE.id): return false
	return id == "sd_sp_chair" and has("same") or id == "sd_sp_rug" and saw().size() >= NEED and not has("same")


## The unit's own door goes in as well, once he knows that it can. And his own fridge has something to say, afterward.
static func first(s: Story, id: String) -> bool:
	if id != UNIT or s.g.place.key != "pudding": return false
	await _in(s.g)
	return true


static func _in(g: Game) -> void:
	await g.go(KEY, "in", 180.0)
	g.ui.fade(0.0, 0.5)


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("sd_sp_"): return false
	var g := s.g
	var k := id.trim_prefix("sd_sp_")
	match k:
		"light":
			if Sides.at(SIDE.id) == Sides.WAITING: await _begin(s)
			else: await _in(g)
		"out":
			await g.go("pudding", _front(g.get_place("pudding")))
			g.ui.fade(0.0, 0.5)
		"rug":
			if Sides.on(SIDE.id) and not has("same") and saw().size() >= NEED: await _same(s)
			else: g.bark("It's my rug. It doesn't know it's the OTHER one." if not over() else "This one's never been stood on by anybody worried.")
		"chair":
			if Sides.on(SIDE.id) and has("same"): await _wait(s)
			else: _look(g, k)
		_: _look(g, k)
	return true


static func _look(g: Game, k: String) -> void:
	if REST.has(k):
		g.bark(REST[k][1 if over() else 0])
		return
	if not CLUES.has(k): return
	if over():
		g.bark(CLUES[k][2])
		return
	g.bark(CLUES[k][0])
	if saw().has(k): return
	if not has("saw"): sub()["saw"] = {}
	saw()[k] = 1
	if saw().size() == NEED: Sides.found(g, SIDE.id, "That's three things. I'm going to stand on the rug.")
	else:
		Sound.play("clue", -8.0)
		G.save()


# ================================================================ the scenes

static func _begin(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "There's a light on in there. And there's a bit of RUG sticking out."], ["Norb", "That's a good rug. I've got a rug like that."], ["Norb", "It's got a burn on the corner, from the soldering. Like MINE has."], ["Norb", "...That's my rug."]])
	Sound.play("creak")
	await g.ui.fade(1.0, 0.4)
	await g.go(KEY, "in", 180.0)
	g.norb.turn(PI, true)
	g.ui.fade(0.0, 0.8)
	await g.wait(0.5)
	await g.talk([["Norb", "That's my chair."], ["Norb", "That's my radio."], ["Norb", "I just came FROM here. I went up the stairs, and I went out, and I walked all the way across town. And I'm home."], ["Norb", "...Hello?"], ["Norb", "(It smells like fabric softener. So it isn't me.)"]])
	Sides.begin(g, SIDE.id)
	g.loose()


static func _same(s: Story) -> void:
	var g := s.g
	g.lock()
	g.norb.turn(PI)
	await g.talk([["Norb", "I know where everything is. I could do it in the dark. I DO do it in the dark. The bulb's eighty cents."]])
	var n := await g.play(Same.new())
	if n > 0.0:
		sub()["same"] = 1
		await g.talk([["Norb", "Three things. In the whole room."], ["Norb", "I couldn't have done it that well, and I LIVE there."]])
		Sides.found(g, SIDE.id, "Somebody's built all of this. I need to sit down in my chair and think. In THEIR chair.")
	g.loose()


static func _wait(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	_sit(g)
	await g.talk([["Norb", "Who'd build a whole other one of these?"]])
	var i := await g.ask(ASK)
	g.hush()
	await g.talk(GUESS[i])
	Sound.play("creak")
	await g.wait(0.6)
	await g.talk([["Norb", "(That's the door. They're coming back. HIDE.)"], ["Norb", "(Where do you hide in your own basement? They'd know every place.)"], ["Norb", "(There's a basement, and there's no Norb in it. So that's what's missing.)"], ["Norb", "(I'm the spare. I'm the spare Norb. I'm not even breathing.)"]])
	p.person("Mom", 6.6, 8.9, 180, "stand", MOM)
	p.things["@" + MOM].name = "Mom"
	var mom: Person = p.folk[MOM]
	g.cam(Vector3(4.2, 0.6, 3.8), 7.0)
	await _to(g, mom, Vector3(5.9, 0, 2.7))
	g.face(mom, p.things.sd_sp_radio.node)
	await g.talk([[WHO, "Doo de doo. Doo de DOO."], ["Norb", "(I can't look. A spare one wouldn't look.)"], ["Norb", "(That's a duster. They've sent a professional.)"]])
	await _to(g, mom, Vector3(2.4, 0, 3.7))
	g.face(mom, p.things.sd_sp_fridge.node)
	Sound.play("creak", -8.0)
	await g.talk([[WHO, "There we go. That's a nice firm one."], ["Norb", "(She's changed the grape.)"]])
	await _to(g, mom, Vector3(2.5, 0, 3.5))
	g.face(mom, g.norb)
	g.cam(Vector3(3.0, 0.7, 3.1), 4.6)
	await g.wait(0.7)
	await g.talk([[WHO, "..."], [WHO, "Well. You're new."], ["Norb", "(...)"], ["Norb", "(She's dusting my hat.)"], ["Norb", "(She's dusting my nose.)"], [WHO, "They've got him slouching. He does do that."],
		["Norb", "(I'm not slouching. I'm CONCENTRATED.)"], [WHO, "Sit up, hon. You'll crease."], ["Norb", "MOTHER?"]])
	Sound.play("clue")
	g.norb.pose = "stand"
	(p.things.sd_sp_chair.node as Node3D).rotation.y = deg_to_rad(188)
	g.norb.position = p.nearest_free(Vector3(4.6, 0, 3.7))
	g.face(g.norb, mom)
	g.face(mom, g.norb)
	g.cam(Vector3(4.2, 0.6, 3.8), 5.6)
	await g.talk([["Mom", "Oh, good. You can hold the bag."], ["Norb", "There's another BASEMENT, Mother!"], ["Mom", "It's the spare."], ["Norb", "The spare?"],
		["Mom", "You had a little blue cup, when you were five. It went down behind the stove."], ["Norb", "...I remember the cup."], ["Mom", "You didn't make a fuss. You just didn't drink anything till Friday."],
		["Mom", "So I drove around three counties, and I found you another one. And I got one to keep."], ["Norb", "One what to keep?"], ["Mom", "Well. One of everything."]])
	await g.wait(0.4)
	await g.talk([["Norb", "The man at the chair store must think there's TWO of me."], ["Mom", "He sends you both a card."], ["Norb", "I put that tape on MYSELF!"], ["Mom", "And then I came down here and did this one. You'd missed a bit. So I missed it too."],
		["Norb", "What's it all for?"], ["Mom", "Fires. Floods. Those men you're always worried about."], ["Norb", "..."], ["Norb", "You think they're real?"], ["Mom", "I think you'd want your chair."]])
	await g.wait(0.8)
	await g.talk([["Norb", "..."], ["Norb", "There isn't a spare cat."], ["Mom", "I brought him down once. He looked at the other one, and he went home on his own."], ["Norb", "There isn't a spare you."], ["Mom", "No, hon. That one you'll have to look after."], ["Norb", "..."], ["Norb", "Give me the bag."]])
	await _home(s)


static func _sit(g: Game) -> void:
	g.norb.position = Vector3(3.3, 0, 2.62)
	g.norb.turn(deg_to_rad(8), true)
	g.norb.pose = "sit"
	(g.place.things.sd_sp_chair.node as Node3D).rotation.y = deg_to_rad(8) # with its back to the desk
	g.cam(Vector3(3.6, 0.5, 3.4), 6.0)


static func _to(g: Game, who: Person, at: Vector3) -> void:
	if g.robot: who.position = at
	else: await g.walk(who, at, 1.7)


## His own. He thinks.
static func _home(s: Story) -> void:
	var g := s.g
	await g.ui.fade(1.0, 0.8)
	g.place.drop(MOM)
	g.cam_back()
	await g.go("basement", Vector3(2.7, 0, 3.6), 270.0)
	g.norb.turn(-PI / 2, true)
	g.cam(Vector3(2.4, 0.5, 3.6), 5.0)
	g.ui.fade(0.0, 1.0)
	await g.wait(1.0)
	Sound.play("creak", -8.0)
	await g.talk([["Norb", "Home. The real one."], ["Norb", "Eleven cans of Mountain Fizz, and one grape."], ["Norb", "...It's a FRESH one."], ["Norb", "..."], ["Norb", "(Which one am I in?)"]])
	await g.talk([["Mom", "Norbert! %s!" % ("Breakfast" if G.hour < 10.5 else "Lunch" if G.hour < 16.0 else "Supper")], ["Norb", "...It's the real one."]])
	g.cam_back()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 10, "Mom. \"For holding the bag.\"")
	g.loose()


# ================================================================ laying one over the other

class Same extends Mini:
	## Two pictures of one shelf: his, out of his head, and theirs. One thing's different each time. There's no hurry.
	const THINGS := ["can", "mug", "frame", "clock", "figure", "lamp", "pizza", "hat"]
	const FOUND := {"can": "Mine's got its label to the wall. So it can't read my screen.", "mug": "The handle's on the left. I'm not a left.", "frame": "Mine's crooked. Two degrees. It's on purpose.",
		"clock": "That clock's right. Mine hasn't been right since March.", "figure": "He's facing forward. I've never seen their faces. ...He looks nice.", "lamp": "Mine leans. It's had a hard life.",
		"pizza": "Three boxes. Mine's four. It's load bearing.", "hat": "There's a FEATHER in it. I took mine out. I'm not a show-off."}
	const NO := ["No. Mine's like that.", "That's right. That's EXACTLY right. I don't like it.", "Same. Down to the dust."]
	const NEEDED := 3
	const CELL := Vector2(124, 142)
	var row: Array = [] # the six on this shelf
	var odd := 0
	var done := 0
	var used: Array = []
	var pick := 0
	var says := ""
	var wrong := 0
	var spent := 0.0
	var show := 0.0

	func begin() -> void: _deal()

	func _deal() -> void:
		var l := THINGS.duplicate()
		l.shuffle()
		var fresh := l.filter(func(k: String) -> bool: return k not in used)
		var it: String = fresh[0]
		l.erase(it)
		row = l.slice(0, 5)
		odd = randi_range(0, 5)
		row.insert(odd, it)
		used.append(it)
		says = ["One thing's different. Which?", "And on the next shelf down?", "And the last one."][done]
		wrong = 0
		spent = 0.0
		show = 0.0
		pick = 0

	func spot(side: int, i: int) -> Vector2: return area.position + Vector2(54 + side * 408 + (i % 3) * CELL.x, 92 + (i / 3) * CELL.y)
	func hinted() -> bool: return wrong >= 2 or spent > (14.0 if Settings.level == 0 else 32.0)

	func choose() -> void:
		if ended or show > 0.0: return
		if pick == odd:
			show = 0.01
			says = FOUND[row[odd]]
			Sound.play("clue")
		else:
			wrong += 1
			says = NO[wrong % NO.size()]
			Sound.play("tick", -4.0)

	func step(dt: float) -> void:
		if ended: return
		spent += dt
		if show > 0.0:
			show += dt
			if show > 2.6:
				done += 1
				if done >= NEEDED: end(1.0)
				else: _deal()
		queue_redraw()

	func auto() -> void:
		pick = odd
		choose()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.7 or (e is InputEventKey and e.echo): return
		if e is InputEventMouseMotion:
			for i in 6: if Rect2(spot(1, i), CELL).has_point(mouse_at(e)) and show <= 0.0: pick = i
			return
		var was := pick
		if e.is_action_pressed("g_left"): pick = pick - 1 if pick % 3 > 0 else pick
		elif e.is_action_pressed("g_right"): pick = pick + 1 if pick % 3 < 2 else pick
		elif e.is_action_pressed("g_up"): pick = pick - 3 if pick > 2 else pick
		elif e.is_action_pressed("g_down"): pick = pick + 3 if pick < 3 else pick
		elif e.is_action_pressed("g_back"): end(0.0)
		elif pressed(e):
			if show > 0.0: show = maxf(show, 2.59 if show > 0.8 else show)
			else: choose()
		else: return
		if show > 0.0: pick = odd if was == odd else pick
		elif pick != was: Sound.play("tick", -12.0)
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		if row.is_empty(): return
		frame("ONE OVER THE OTHER", "%s: look along the shelf. %s: that one. %s: another time" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		for side in 2:
			var a := spot(side, 0)
			var r := Rect2(a - Vector2(12, 8), Vector2(CELL.x * 3 + 24, CELL.y * 2 + 16))
			if cases.size() <= side: cases.append(_case(r.size, side == 1))
			cases[side].show(self, r.position)
			middle(Vector2(r.get_center().x, r.position.y - 10), ["Mine (in my head)", "This one"][side], 21, UI.TEXT, Kit.bold)
			for i in 6:
				var q := spot(side, i)
				if side == 1 and i == pick: draw_rect(Rect2(q + Vector2(3, 3), CELL - Vector2(6, 18)), UI.GREEN if show > 0.0 else UI.AMBER, false, 4.0)
				if side == 0 and show > 0.0 and i == odd: draw_rect(Rect2(q + Vector2(3, 3), CELL - Vector2(6, 18)), UI.GREEN, false, 4.0)
				if side == 1 and hinted() and show <= 0.0 and i / 3 == odd / 3 and i % 3 == 0: draw_rect(Rect2(q + Vector2(-8, 0), Vector2(CELL.x * 3 + 16, CELL.y - 12)), Color(UI.AMBER, 0.13 + 0.05 * sin(t * 4.0)))
				var other: bool = side == 1 and i == odd
				Solid.stand(self, "%s %s" % [row[i], other], q + Vector2(CELL.x / 2, CELL.y - 13), 1.0, _one.bind(row[i], Vector2.ZERO, other), {"size": Vector2(130, 120), "yaw": 0.0})
		middle(area.position + Vector2(440, 428), says, 23, UI.TEXT)
		middle(area.position + Vector2(440, 462), "%d of %d" % [done + int(show > 0.0), NEEDED], 19, UI.DIM)

	var cases: Array[Scenery] = []

	## Two shelves and what's behind them. The one in his head's a bit blue.
	func _case(size_: Vector2, real: bool) -> Scenery:
		var b := Scenery.new(self, size_, size_.y, {"tilt": 6.0, "dim": 0.9})
		var wood := Color("7a5638") if real else Color("56568a")
		b.wall(wood.darkened(0.25), 1)
		for y: float in [CELL.y + 1.0, CELL.y * 2 + 1.0]: b.m.box(b.wall_at(size_.x / 2, y + 2, 0.22), Vector3(size_.x / 75.0, 0.11, 0.44), wood, 1)
		for x: float in [3.0, size_.x - 3.0]: b.m.box(b.wall_at(x, size_.y / 2, 0.22), Vector3(0.1, size_.y / 75.0 + 0.2, 0.46), wood, 1)
		b.m.box(b.wall_at(size_.x / 2, 3, 0.22), Vector3(size_.x / 75.0, 0.1, 0.46), wood, 1)
		return b

	## Standing on b, and the other way if it's the odd one.
	func _one(c_: Solid, k: String, b: Vector2, other: bool) -> void:
		var ink := Color("1a1614")
		match k:
			"can":
				c_.draw_rect(Rect2(b + Vector2(-20, -66), Vector2(40, 66)), Color("3aa86a"))
				c_.draw_rect(Rect2(b + Vector2(-20, -70), Vector2(40, 6)), Color("c8ccd0"))
				if other:
					c_.draw_rect(Rect2(b + Vector2(-20, -48), Vector2(40, 26)), Color("f4f0e0"))
					c_.words(b + Vector2(0, -35), "FIZZ", 12, Color("c23a32"))
				else: c_.draw_rect(Rect2(b + Vector2(-2, -64), Vector2(4, 62)), Color("2a8850"))
			"mug":
				var s := -1.0 if other else 1.0
				c_.draw_arc(b + Vector2(26 * s, -26), 14, 0, TAU, 20, Color("d8583a"), 7.0)
				c_.draw_rect(Rect2(b + Vector2(-25, -50), Vector2(50, 50)), Color("d8583a"))
				c_.draw_rect(Rect2(b + Vector2(-25, -50), Vector2(50, 7)), Color("8a3222"))
			"frame":
				c_.draw_set_transform(b + Vector2(0, -46), 0.0 if other else 0.14)
				c_.draw_rect(Rect2(-34, -38, 68, 76), Color("d8b050")); c_.draw_rect(Rect2(-26, -30, 52, 60), Color("22384a"))
				c_.draw_circle(Vector2(0, -4), 15, Color("c8e8d0")); c_.draw_rect(Rect2(-24, 0, 48, 7), Color("8a98a0"))
				c_.draw_set_transform(Vector2.ZERO)
			"clock":
				var c := b + Vector2(0, -40)
				c_.disc(c, 38, ink); c_.disc(c, 33, Color("f4f0e0"))
				for h in 12: c_.draw_circle(c + Vector2.from_angle(h * TAU / 12.0) * 27, 2.2, ink)
				var at := [0.0, -1.35] if other else [2.2, 0.55]
				c_.draw_line(c, c + Vector2.from_angle(at[0]) * 16, ink, 5.0); c_.draw_line(c, c + Vector2.from_angle(at[1]) * 25, ink, 3.0)
			"figure":
				c_.draw_rect(Rect2(b + Vector2(-32, -88), Vector2(64, 88)), Color("6a4a9a"))
				if other:
					c_.draw_rect(Rect2(b + Vector2(-24, -70), Vector2(48, 62)), Color("c8e0f0"))
					c_.draw_circle(b + Vector2(0, -50), 13, Color("e8b894")); c_.draw_rect(Rect2(b + Vector2(-13, -36), Vector2(26, 26)), Color("c23a32"))
					for x: float in [-5.0, 5.0]: c_.draw_circle(b + Vector2(x, -52), 2.0, ink)
					c_.draw_arc(b + Vector2(0, -49), 6, 0.3, PI - 0.3, 10, ink, 2.0)
				else:
					for y in 4: c_.draw_rect(Rect2(b + Vector2(-22, -70 + y * 14), Vector2([44, 36, 42, 24][y], 5)), Color("b8a0d8"))
					c_.draw_rect(Rect2(b + Vector2(8, -18), Vector2(16, 10)), Color("f4f0e0"))
			"lamp":
				c_.draw_rect(Rect2(b + Vector2(-20, -7), Vector2(40, 7)), ink)
				c_.draw_set_transform(b + Vector2(0, -6), 0.0 if other else 0.22)
				c_.draw_line(Vector2.ZERO, Vector2(0, -44), ink, 6.0)
				c_.draw_colored_polygon(PackedVector2Array([Vector2(-15, -84), Vector2(15, -84), Vector2(32, -42), Vector2(-32, -42)]), Color("f0c860"))
				c_.draw_set_transform(Vector2.ZERO)
			"pizza":
				for j in (3 if other else 4):
					c_.draw_rect(Rect2(b + Vector2(-42 + (j % 2) * 6, -16 - j * 17), Vector2(78, 15)), Color("d8b88a") if j % 2 == 0 else Color("c8a478"))
					c_.draw_rect(Rect2(b + Vector2(-14 + (j % 2) * 6, -11 - j * 17), Vector2(24, 5)), Color("c23a32"))
			"hat":
				if other: c_.draw_line(b + Vector2(16, -22), b + Vector2(34, -66), Color("58b8e0"), 8.0)
				c_.draw_colored_polygon(PackedVector2Array([b + Vector2(-28, -10), b + Vector2(28, -10), b + Vector2(23, -48), b + Vector2(6, -42), b + Vector2(-6, -42), b + Vector2(-23, -48)]), Color("2a2c3a"))
				c_.draw_rect(Rect2(b + Vector2(-28, -21), Vector2(56, 11)), Color("c23a4a"))
				c_.draw_rect(Rect2(b + Vector2(-46, -11), Vector2(92, 9)), Color("2a2c3a"))


# ================================================================ things

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("sd_sp_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_sp_light": # what there is of it, on the outside
			m.box(Vector3(0, 0.03, -0.24), Vector3(1.9, 0.06, 0.05), Color("fff2b0")).box(Vector3(0, 0.012, 0.02), Vector3(1.8, 0.008, 0.5), Color("e8c878"))
			m.box(Vector3(0.25, 0.022, 0.02), Vector3(0.9, 0.02, 0.5), Color("4a5a6a")).box(Vector3(0.25, 0.034, 0.2), Vector3(0.9, 0.006, 0.05), Color("8a98a8")).box(Vector3(0.6, 0.036, 0.18), Vector3(0.12, 0.008, 0.1), Color("22201c"))
		"sd_sp_cup":
			m.size = Vector3(0.4, 0.7, 0.4)
			m.cyl(Vector3.ZERO, 0.16, 0.16, 0.05, Color("6a4a32")).cyl(Vector3(0, 0.05, 0), 0.03, 0.03, 0.6, Color("6a4a32")).cyl(Vector3(0, 0.65, 0), 0.22, 0.22, 0.04, Color("7a5a3e"))
			m.cyl(Vector3(0, 0.69, 0), 0.06, 0.085, 0.17, Color("3a7ae0")).cyl(Vector3(0, 0.85, 0), 0.07, 0.07, 0.012, Color("1e4a94")).box(Vector3(0.02, 0.77, 0.08), Vector3(0.05, 0.05, 0.012), Color("ffffff"))
		"sd_sp_bed":
			m.size = Vector3(1.4, 0.9, 2.3)
			m.box(Vector3(0, 0.2, 0), Vector3(1.35, 0.3, 2.2), Color("4b3426")).box(Vector3(0, 0.55, -1.1), Vector3(1.4, 1.1, 0.08), Color("4b3426"))
			m.box(Vector3(0, 0.44, 0.02), Vector3(1.26, 0.22, 2.1), Color("3a4258")).box(Vector3(0, 0.555, -0.42), Vector3(1.28, 0.02, 0.32), Color("f0ece0"))
			for x: float in [-0.4, 0.0, 0.4]: m.box(Vector3(x, 0.553, 0.42), Vector3(0.06, 0.008, 1.3), Color("6a7aa0"))
			for z: float in [0.1, 0.55, 1.0]: m.box(Vector3(0, 0.554, z), Vector3(1.26, 0.008, 0.06), Color("6a7aa0"))
			m.soft(Vector3(0, 0.62, -0.78), Vector3(0.9, 0.16, 0.42), 0.07, Color("f6f2e8"))
		"sd_sp_duster":
			m.bar(Vector3(0, 0, 0), Vector3(0, 0.34, 0), 0.022, Color("6a4a32")).cyl(Vector3(0, 0.3, 0), 0.035, 0.035, 0.05, Color("d8b050"))
			for i in 26:
				var a := i * 2.4
				var y := 0.38 + (i % 6) * 0.055
				m.ball(Vector3(cos(a) * 0.11, y, sin(a) * 0.11), Vector3(0.075, 0.09, 0.075), [Color("e8a0c0"), Color("d880a8"), Color("f4c0d4")][i % 3])
		"sd_sp_out":
			m.box(Vector3(0, 0.012, -0.35), Vector3(1.9, 0.01, 0.8), Color("c8d8e8")).box(Vector3(0, 0.2, 0.2), Vector3(2.0, 0.06, 0.06), Color("e0803a"))
			for x: float in [-1.0, 1.0]: m.box(Vector3(x, 0.35, 0.2), Vector3(0.08, 0.7, 0.08), Color("8a8a84"))
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the spare, " + t)
	var s := g.story
	G.extra.erase("sides")
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("there's no Unit 2")
		print("ROBOT nothing in storage")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	if p.path(g.norb.position, p.nearest_free(_front(p))).is_empty(): bad.call("he can't get to it")
	g.norb.position = p.nearest_free(_front(p))
	if g._in_reach("sd_sp_light") > 90.0: bad.call("he can't look under the door")
	await s.use("sd_sp_light")
	if not Sides.on(SIDE.id) or g.place.key != KEY: return bad.call("it doesn't begin")
	G.follow = SIDE.id
	p = g.place
	for id: String in p.things:
		if id.begins_with("sd_sp_") and p.path(p.spots["in"], p.nearest_free(p.things[id].at)).is_empty(): bad.call("he can't get to " + id)
	await s.use("sd_sp_rug")
	if has("same"): bad.call("he hasn't looked yet")
	for id: String in p.things.keys():
		if id.begins_with("sd_sp_") and id not in ["sd_sp_out", "sd_sp_rug"]:
			note()
			await s.use(id)
	if saw().size() != CLUES.size(): bad.call("there's one he can't look at")
	await s.use("sd_sp_out")
	if g.place.key != "pudding": bad.call("he can't get out")
	await s.use(UNIT)
	if g.place.key != KEY: return bad.call("he can't get back in")
	await s.use("sd_sp_rug")
	if not has("same") or not note().hint.contains("chair"): return bad.call("they don't lie on top of each other")
	await s.use("sd_sp_chair")
	if not over() or g.place.key != "basement": return bad.call("it isn't over")
	if g.busy != 0 or g.norb.pose != "stand": bad.call("he's stuck")
	await g.go("pudding", "porch")
	await s.use(UNIT)
	for id: String in g.place.things.keys(): if id.begins_with("sd_sp_") and id != "sd_sp_out": await s.use(id)
	if g.place.folk.has(MOM): bad.call("Mom's still in there")
	await s.use("sd_sp_out")
	for how in 40: # somebody who picks any old thing, and somebody who looks
		var m := Same.new()
		m.robot = true
		m.begin()
		var tries := 0
		while not (m.done == Same.NEEDED - 1 and m.show > 0.0) and tries < 60:
			if m.show <= 0.0:
				m.pick = m.odd if how % 2 == 0 else (tries * 5) % 6
				tries += 1
				m.choose()
			else: m.step(0.5)
		if tries >= 60 or how % 2 == 0 and tries != 3: bad.call("%d goes at it" % tries)
		if m.used.size() != 3: bad.call("the same thing twice")
		m.free()
	print("ROBOT two of everything")

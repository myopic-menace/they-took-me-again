class_name SdBoat
extends RefCounted
## The Same Boat. There's a painting of a boat in every waiting room in town, and it's nearer in each of them. The last one's in a private home.
## Whichever he goes to next, that's the one where it's nearer.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_boat"): seen {where: which picture it was} (1 to 3), shoes (they're on the mat, till he's been out), k (looks since).

const SIDE := {"id": "sd_boat", "n": 6, "title": "The Same Boat", "sticker": "eye",
	"lead": "Somebody's thrown out a painting of a boat. There's a light on it, a long way off. It goes on, and OFF. It's PAINT.",
	"truth": "There were seven of them, and now there's just sea. I've never seen anybody leave a painting so TIDY."}
const NAMES := {}
const FACTS := ["Most paintings of the sea are by people who were standing on LAND.", "Hotels buy paintings by the yard. Somebody's got to know what's in the NEXT yard."]
## Where they hang: [x, z, turn, how far off the wall he stands, where it is, for the hint]
const HANGS := [
	[76.4, 34.9, 0, 0.5, ""],
	[148.1, 53.09, 0, 1.0, "the post office"],
	[150.75, 79.09, 0, 3.2, "City Hall"],
	[153.09, 143.0, 90, 1.3, "the dentist's"],
	[10.9, 28.07, 0, 1.6, "somebody's house"],
]
const DOORS := ["", "sh_po_door", "cv_hall_door75", "sv_dn_door", ""]
const MAT := [11.6, 33.15]
const GONE := ["It's just SEA. There's a bit of wake.", "It's the same sea. There's nobody on it. It looks like they left in a HURRY.", "Sea. Sky. A dock. I looked behind the frame, and it's WALL."]
const HOME := ["There's nobody in it. I've counted the TOWELS.", "The boat's farther out today. There's a light on it. It goes on, and off.", "It's a bowl of fruit.", "It's a bowl of fruit. There's an apple MISSING."]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func seen(i: int) -> bool: return sub().get("seen", {}).has(str(i))
static func many() -> int: return sub().get("seen", {}).size()
## Which of the five pictures is hanging there: they come nearer in the order he looks.
static func pic(i: int) -> int:
	if i in [0, 4]: return i
	return int(sub().seen[str(i)]) if seen(i) else mini(many() + 1, 3)


static func can(p: Place) -> bool:
	if p.key != "pudding" or not ["sh_po_in", "cv_hall_in", "sv_dn_in"].all(func(k: String) -> bool: return p.spots.has(k)) or not p.things.has("couch"): return false
	var at := Vector3(HANGS[0][0], 0, HANGS[0][1] + 0.7)
	return p.nearest_free(at).distance_to(at) < 1.2


static func note() -> Dictionary:
	if many() == 3: return {"hint": "\"300 MAPLE STREET.\" That's MY house. And the last one's in a private home. I've got to look over the COUCH.", "at": "sd_bo4"}
	var p: Place = Game.me.place
	var l := [1, 2, 3].filter(func(i: int) -> bool: return not seen(i))
	var inside := p.key == "pudding" and p.inside >= 0
	var i: int = l[0]
	var near: bool = inside and Game.me.norb.position.distance_to(Vector3(HANGS[i][0], 0, HANGS[i][1])) < 14.0
	return {"hint": "There's a set of five. They're for WAITING ROOMS. %s next. (By day. %d of 3.)" % [(HANGS[i][4] as String).left(1).to_upper() + (HANGS[i][4] as String).substr(1), many()], "at": "sd_bo%d" % i if near else door(p, i)}


## The way in to wherever it is.
static func door(p: Place, i: int) -> String:
	if p.key != "pudding": return "sd_bo%d" % i
	if i == 2: return SdStand.front("Roberta") if p.things.has(SdStand.front("Roberta")) else "sd_bo2"
	return DOORS[i] if p.things.has(DOORS[i]) else "sd_bo%d" % i


static func got() -> Array:
	var l: Array = ["\"HARBOR, EVENING. 1 OF 5.\" There's a light on the boat. The other four are at the post office, City Hall, the dentist's, and a PRIVATE HOME."]
	for k: int in [1, 2, 3]:
		for i: int in [1, 2, 3]:
			if seen(i) and pic(i) == k: l.append((HANGS[i][4] as String).left(1).to_upper() + (HANGS[i][4] as String).substr(1) + ["", ": it's nearer. There's seven people on it, looking this way. One of them's waving.", ": nearer. They've all got SUITCASES. One of them's got a map.", ": it's at the dock. They've got their coats on, and they've got my ADDRESS."][k])
	if Sides.at(SIDE.id) == Sides.DONE: l.append("Our house: nobody. Seven sets of wet footprints, going off the edge of the frame.")
	return l


# ================================================================ where they hang

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE: return
	for i in HANGS.size():
		var id := "sd_bo%d" % i
		if p.things.has(id) or i == 0 and Sides.at(SIDE.id) != Sides.WAITING: continue
		var q: Array = HANGS[i]
		p.put("sd_bo_pic", q[0], q[1], q[2], {"n": pic(i) if Sides.at(SIDE.id) != Sides.DONE else 5, "low": int(i == 0)}, {"id": id, "name": "A painting of a boat" if i > 0 else "A painting, thrown out", "reach": 1.5, "free": true})
		p.things[id].at = _by(i) # it's where he stands that counts, or the couch is always nearer
	_shoes(p)


static func _by(i: int) -> Vector3: return Vector3(HANGS[i][0], 0, HANGS[i][1]) + Vector3(0, 0, HANGS[i][3]).rotated(Vector3.UP, deg_to_rad(HANGS[i][2]))


static func _shoes(p: Place) -> void:
	var on := sub().has("shoes")
	if on and not p.things.has("sd_bo_shoes"): p.put("sd_bo_shoes", MAT[0], MAT[1], 0, {}, {"id": "sd_bo_shoes", "name": "Seven pairs of shoes", "reach": 1.2, "free": true})
	elif not on: p.remove("sd_bo_shoes")


static var _t := 0.0

## They're gone the next time he's come home.
static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 1.0 or not sub().has("shoes") or g.norb == null: return
	_t = 0.0
	if g.place.key == "pudding" and g.norb.position.distance_to(Vector3(MAT[0], 0, MAT[1])) < 16.0: return
	sub().erase("shoes")
	if g.place.key == "pudding": _shoes(g.place)


static func verb(id: String) -> String: return "Look at it" if id.begins_with("sd_bo") else ""
static func wants(id: String) -> bool:
	if id == "sd_bo0": return Sides.at(SIDE.id) == Sides.WAITING
	return Sides.on(SIDE.id) and (id in ["sd_bo1", "sd_bo2", "sd_bo3"] and not seen(int(id.right(1))) or id == "sd_bo4" and many() == 3)


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("sd_bo"): return false
	var g := s.g
	if id == "sd_bo_shoes":
		g.bark("They're all different sizes. They're all DAMP. They've been lined up by somebody's mother.")
		return true
	var i := int(id.right(1))
	if Sides.at(SIDE.id) == Sides.DONE:
		if i < 4: g.bark(GONE[i - 1])
		else:
			g.bark(HOME[mini(int(sub().get("k", 0)), HOME.size() - 1)])
			sub()["k"] = int(sub().get("k", 0)) + 1
	elif Sides.at(SIDE.id) == Sides.WAITING and i > 0: g.bark("It's a boat. They've got it in every room I've ever had to WAIT in.")
	elif i == 0: await _first(s)
	elif i == 4 and many() < 3: g.bark("That's our boat. It's always been there. ...It's part of a SET. I'll look at the others first.")
	elif i == 4: await _home(s)
	elif seen(i): g.bark(["", "There's seven of them. He's still WAVING.", "Suitcases. You don't bring a suitcase if you're just LOOKING.", "They're next to get off."][pic(i)])
	else: await _look(s, i)
	return true


# ================================================================ the scenes

static func _first(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "Somebody's thrown out a painting. It's a boat."], ["Norb", "..."], ["Norb", "It BLINKED at me."]])
	var ok := await _glass(g, 0, 0)
	if not ok:
		g.loose()
		return
	await g.talk([["Norb", "It's a lantern. It's going on, and off. It's made of PAINT."], ["Norb", "There's a label on the back. \"HARBOR, EVENING. 1 OF 5. A SET, FOR WAITING ROOMS.\""],
		["Norb", "\"2, POST OFFICE. 3, CITY HALL. 4, DENTIST. 5...\""], ["Norb", "\"5, PRIVATE HOME.\""]])
	g.loose()
	g.place.remove("sd_bo0")
	Sides.begin(g, SIDE.id)


static func _glass(g: Game, i: int, n: int) -> bool: return await g.play(Glass.new({"n": n, "of": i + 1})) > 0.0


static func _look(s: Story, i: int) -> void:
	var g := s.g
	var n := pic(i)
	g.lock()
	await g.talk([[], [["Norb", "It's the same boat. It's the same EVENING."], ["Norb", "It's CLOSER."]], [["Norb", "Same boat. It's closer again. They've put on their COATS."]], [["Norb", "It's not in the harbor any more. It's at the DOCK."]]][n])
	if not await _glass(g, i, n):
		g.loose()
		return
	if not sub().has("seen"): sub()["seen"] = {}
	sub().seen[str(i)] = n
	await g.talk([[], [["Norb", "He's waving. There's no one in front of him. There's only ME."]], [["Norb", "He's not looking at me. He's got a MAP. He's looking for somewhere."]], [["Norb", "\"300 MAPLE STREET.\""], ["Norb", "That's MY house."]]][n])
	match i: # and whoever works there
		1: await g.talk([["Norb", "Who hung this up?"], ["Odessa", "That? Came in the mail. No sender."], ["Norb", "When?"], ["Odessa", "Baby, it was here before the WALL was."]])
		2: await g.talk([["Norb", "Who's in charge of the painting?"], ["Roberta", "It's on the inventory. \"Item 40. Wall, with boat.\""], ["Norb", "How many people does it SAY?"], ["Roberta", "It says \"boat\", hon. If there's people on it, they never filled out a form."]])
		3: await g.talk([["Loretta", "Isn't it pretty? Everybody looks at it while they wait."], ["Norb", "How long's it been a BOAT?"], ["Loretta", "Hm?"], ["Loretta", "You know, that's funny. It used to be a bowl of fruit."]])
	for j: int in [1, 2, 3]: if not seen(j): g.place.remove("sd_bo%d" % j) # and it's nearer in the others now
	people(g.place)
	Sides.found(g, SIDE.id, ["", "Seven people on a boat, and one of them's waving. At ME.", "Suitcases, and a map. They're not looking at the view. They're coming to STAY.", "That's all three. And the last one's in a private home. \"300 MAPLE STREET.\" That's OURS."][n])
	g.loose()


static func _home(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	await g.talk([["Norb", "It's been over our couch my whole LIFE."], ["Norb", "I've never once looked at it."]])
	if not await _glass(g, 4, 4):
		g.loose()
		return
	await g.talk([["Norb", "They're footprints. They're WET. They go off the EDGE."], ["Norb", "...Mother? How long have we had this painting?"], ["Mom", "Which one, hon?"], ["Norb", "The BOAT."], ["Mom", "Oh, I like that one. It's so nice and empty."], ["Norb", "It ISN'T empty! There's SEVEN of them! They've got SUITCASES!"], ["Mom", "Well, I hope they wiped their feet."]])
	await g.wait(0.7)
	sub()["shoes"] = 1
	_shoes(p)
	g.cam(Vector3(MAT[0], 0.2, MAT[1] - 0.3), 5.0)
	g.norb.face_to(Vector3(MAT[0], 0, MAT[1]))
	Sound.play("creak", -4.0)
	await g.wait(2.4)
	await g.talk([["Norb", "..."], ["Norb", "They took them OFF."]])
	await g.wait(0.8)
	await g.talk([["Mom", "Norbert? Did you use all the towels?"]])
	await g.wait(0.6)
	g.cam_back()
	g.loose()
	Sides.finish(g, SIDE.id)
	p.remove("sd_bo4")
	people(p)
	Purse.earn(g, 12, "It was in one of the shoes. It's damp. There's a note: \"FOR THE ROOM.\"")


# ================================================================ a closer look

class Glass extends Mini:
	## It's dusk in there. Move the reading glass over it, and find what's different.
	const WIDE := Vector2(832, 346)
	const LENS := Vector2(206, 150)
	const FIND := ["Find what blinked", "Seven people. One of them's doing something", "One of them isn't looking at you", "Somebody's holding something. Read it", "Where did they go?"]
	const OFF := [["Sea.", "More sea.", "It's very good SEA."], ["He's only looking.", "She's looking right AT me.", "They all have the same HAT."], ["He's looking at me.", "That's a suitcase.", "She hasn't blinked. She's paint."], ["He's got his coat done up.", "That's a rope.", "They're in LINE."], ["There's nobody there.", "The ramp's down.", "The lights are all off."]]
	var n := 0
	var mark := Vector2.ZERO # what he's looking for, wherever it's drawn
	var at := Vector2(200, 200)
	var says := ""
	var tries := 0
	var back: Sea
	var dark: ColorRect
	var clip: Control
	var near: Sea
	var rim: Rim
	var shown := 0.0 # it's been found, and how long ago

	func begin() -> void:
		n = int(o.get("n", 0))
		says = FIND[n]
		mark = Sea.spot(n)
		back = Sea.new()
		dark = ColorRect.new()
		clip = Control.new()
		near = Sea.new()
		rim = Rim.new()
		dark.color = Color(0.02, 0.03, 0.08, 0.5)
		clip.clip_contents = true
		for c: Control in [back, dark, clip, rim]:
			c.mouse_filter = Control.MOUSE_FILTER_IGNORE
			add_child(c)
		clip.add_child(near)
		near.mouse_filter = Control.MOUSE_FILTER_IGNORE
		for z: Sea in [back, near]: z.n = n
		near.zoom = 2.0
		_put()

	func _put() -> void:
		var a := area.position + Vector2(24, 62)
		back.position = a
		back.size = WIDE
		back.clip_contents = true
		dark.position = a
		dark.size = WIDE
		var c := at - LENS / 2
		c = c.clamp(Vector2.ZERO, WIDE - LENS)
		clip.position = a + c
		clip.size = LENS
		near.size = LENS
		near.from = at
		near.where = at - c
		rim.position = clip.position
		rim.size = LENS
		rim.hot = shown > 0.0
		for z: Control in [back, near, rim]: z.queue_redraw()

	func step(dt: float) -> void:
		if ended: return
		var v := Input.get_vector("g_left", "g_right", "g_up", "g_down") if not robot and shown <= 0.0 else Vector2.ZERO
		at = (at + v * dt * 330.0).clamp(Vector2(8, 8), WIDE - Vector2(8, 8))
		back.t = t
		near.t = t
		if shown > 0.0:
			at = at.lerp(mark, minf(1.0, dt * 6.0))
			shown += dt
			if shown > 1.9: end(1.0)
		if is_inside_tree(): _put()

	func look() -> void:
		if ended or shown > 0.0: return
		if at.distance_to(mark) < [44, 40, 40, 50, 60][n]:
			shown = 0.01
			says = ["A lantern.", "He's WAVING.", "It's a map.", "\"300 MAPLE ST.\"", "Footprints. Off the EDGE."][n]
			Sound.play("clue")
			return
		says = OFF[n][tries % 3]
		tries += 1
		Sound.play("tick", -8.0)

	func auto() -> void:
		at = at.move_toward(mark, 24.0)
		if at.distance_to(mark) < 4.0: look()

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif e is InputEventMouseMotion and shown <= 0.0: at = (mouse_at(e) - area.position - Vector2(24, 62)).clamp(Vector2(8, 8), WIDE - Vector2(8, 8))
		elif Mini.pressed(e): look()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("%d OF 5" % int(o.get("of", n + 1)), "Move the glass. %s when you've got it" % Controls.key("use"))
		var a := area.position
		draw_rect(Rect2(a + Vector2(14, 52), WIDE + Vector2(20, 20)), Color("8a6a30")) # what it's framed in
		draw_rect(Rect2(a + Vector2(24, 424), Vector2(832, 54)), Color("1c1f20"))
		middle(a + Vector2(440, 460), says, 26, UI.GREEN if shown > 0.0 else UI.TEXT, Kit.hand)


class Rim extends Control:
	var hot := false
	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), UI.GREEN if hot else Color("d8b060"), false, 6)
		draw_rect(Rect2(Vector2(4, 4), size - Vector2(8, 8)), Color(0, 0, 0, 0.4), false, 2)


class Sea extends Control:
	## The painting itself, drawn as big as it's asked for. n is which of the five.
	const BOAT := [[600, 150, 0.17], [440, 188, 0.62], [440, 214, 0.95], [400, 236, 1.4], [250, 236, 1.4]]
	const TALL := [44, 50, 38, 47, 42, 52, 34]
	var n := 0
	var t := 0.0
	var zoom := 1.0
	var from := Vector2.ZERO
	var where := Vector2.ZERO

	## Somebody's head, in the boat's own measure.
	static func head(n: int, i: int) -> Vector2:
		return Vector2(-86.0 + i * 35.0 if n == 1 else -104.0 + i * 34.0 + (6.0 if i > 1 else 0.0), -30.0 - TALL[i])

	## Where to look in each of them: the lantern, his face and his hand, the map, the address, the footprints.
	static func spot(n: int) -> Vector2:
		if n == 4: return Vector2(742, 275)
		var on: Vector2 = [Vector2(41, -100), head(1, 6) + Vector2(10, -8), head(2, 1) + Vector2(0, 25), head(3, 4) + Vector2(1, 27)][n]
		return Vector2(BOAT[n][0], BOAT[n][1]) + on * BOAT[n][2]

	func _draw() -> void:
		draw_set_transform(where - from * zoom, 0.0, Vector2(zoom, zoom))
		for i in 12: draw_rect(Rect2(-10, i * 12.5, 860, 13.5), Color("39465e").lerp(Color("c88a68"), i / 12.0))
		draw_circle(Vector2(170, 74), 21, Color("f0dcb0"))
		draw_rect(Rect2(-10, 150, 860, 220), Color("2c4450"))
		for i in 46:
			var y := 158.0 + (i * 37 % 185)
			draw_line(Vector2(i * 83 % 830, y), Vector2(i * 83 % 830 + 16 + y * 0.12, y + sin(i * 2.0) * 2.0), Color("6a8a90", 0.55), 1.0 + y * 0.008)
		for i in 5: draw_line(Vector2(160 - i * 2, 160 + i * 14), Vector2(184 + i * 3, 160 + i * 14), Color("f0dcb0", 0.5), 3)
		if n >= 2: _shore()
		var b: Array = BOAT[n]
		_boat(Vector2(b[0], b[1]), b[2])
		if n >= 3: _dock()

	func _shore() -> void:
		draw_colored_polygon(PackedVector2Array([Vector2(-10, 356), Vector2(-10, 300), Vector2(180, 316), Vector2(420, 334), Vector2(640, 322), Vector2(850, 300), Vector2(850, 356)]), Color("3c4638"))
		for i in 22: draw_line(Vector2(i * 39, 326 + sin(i * 1.7) * 8), Vector2(i * 39 + 3, 312 + sin(i * 1.7) * 8), Color("5a6a4a"), 2)

	func _dock() -> void:
		for i in 8: draw_rect(Rect2(300 + i * 70, 278, 9, 60), Color("3a2c22"))
		for i in 19: draw_rect(Rect2(284 + i * 30, 268, 28, 14), Color("7a5e44") if i % 2 == 0 else Color("6e543c"))
		if n < 4: return
		draw_line(Vector2(360, 222), Vector2(436, 270), Color("8a6a4a"), 9) # the ramp, and what came down it
		for i in 14:
			var x := 440.0 + i * 29.0
			var y := 271.0 + (i % 2) * 6.0 + sin(i * 2.6)
			draw_set_transform(where - from * zoom + Vector2(x, y) * zoom, 0.0, Vector2(zoom, zoom))
			draw_circle(Vector2.ZERO, 4.4, Color("a8c8d0"))
			draw_circle(Vector2(-6, 0), 3.0, Color("a8c8d0"))
		draw_set_transform(where - from * zoom, 0.0, Vector2(zoom, zoom))

	func _boat(p: Vector2, s: float) -> void:
		var o := where - from * zoom + p * zoom
		draw_set_transform(o + Vector2(0, sin(t * 0.9) * 1.5 * zoom), 0.0, Vector2(s, s) * zoom)
		draw_line(Vector2(0, -22), Vector2(0, -150), Color("4a3626"), 5) # the mast
		draw_line(Vector2(0, -146), Vector2(118, -30), Color("4a3626"), 1.5)
		draw_line(Vector2(0, -146), Vector2(-112, -30), Color("4a3626"), 1.5)
		draw_rect(Rect2(-52, -62, 40, 36), Color("cfc4a8"))
		draw_rect(Rect2(-56, -68, 48, 7), Color("7a3a30"))
		draw_rect(Rect2(-43, -54, 11, 12), Color("ffd880") if n < 4 else Color("23262c"))
		if n in [1, 2, 3]: _seven()
		draw_colored_polygon(PackedVector2Array([Vector2(-130, -30), Vector2(130, -32), Vector2(98, 18), Vector2(-104, 18)]), Color("6a2e2a"))
		draw_line(Vector2(-128, -28), Vector2(128, -30), Color("d8c8a0"), 4)
		draw_line(Vector2(-112, 4), Vector2(108, 4), Color("4a1e1c"), 3)
		var on := n < 4 and (n > 0 or fmod(t, 2.2) < 1.0)
		if on: for r: float in [18.0, 11.0]: draw_circle(Vector2(41, -100), r * (1.0 if n > 0 else 1.8), Color("ffd880", 0.25))
		draw_circle(Vector2(41, -100), 5 if n > 0 else 11, Color("ffe8a8") if on else Color("5a5040"))
		draw_set_transform(where - from * zoom, 0.0, Vector2(zoom, zoom))

	## All of them in a row, along the rail.
	func _seven() -> void:
		for i in 7:
			var h: float = TALL[i]
			var x := head(n, i).x
			var y := head(n, i).y
			var coat := Color(["2c3038", "3a3440", "2e3a38", "403428", "2c3038", "383a48", "443038"][i])
			draw_rect(Rect2(x - 9, y + 8, 18, h), coat)
			draw_circle(Vector2(x, y), 8, Color("e8dcc8"))
			draw_rect(Rect2(x - 11, y - 7, 22, 3), Color("1c1c20"))
			draw_rect(Rect2(x - 7, y - 14, 14, 8), Color("1c1c20"))
			var aside: bool = n == 2 and i == 1
			for e: float in [-3.0, 3.0]: draw_circle(Vector2(x + e, y + (4.0 if aside else 0.5)), 1.5, Color("101014")) # they're all looking at the same thing
			if n == 1 and i == 6: # him
				draw_line(Vector2(x + 7, y + 16), Vector2(x + 19 + sin(t * 5.0) * 4.0, y - 13), coat, 5)
				draw_circle(Vector2(x + 19 + sin(t * 5.0) * 4.0, y - 16), 4, Color("e8dcc8"))
			if n == 2: draw_rect(Rect2(x + 5, -44, 15, 12), Color(["8a5a3a", "6a4a5a", "5a6a4a", "8a7a4a", "7a4a3a", "4a5a6a", "9a6a4a"][i]))
			if aside:
				draw_rect(Rect2(x - 13, y + 17, 26, 17), Color("f0e6c8"))
				draw_line(Vector2(x - 9, y + 30), Vector2(x + 8, y + 21), Color("a83a34"), 1.5)
			if n == 3 and i == 4:
				draw_rect(Rect2(x - 27, y + 18, 56, 19), Color("f6eed8"))
				draw_string(Kit.bold, Vector2(x - 24, y + 31), "300 MAPLE ST.", HORIZONTAL_ALIGNMENT_LEFT, -1, 7, Color("2a2420"))
				for e: float in [-27.0, 27.0]: draw_circle(Vector2(x + e, y + 28), 3, Color("e8dcc8"))


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind == "sd_bo_shoes":
		m.size = Vector3.ZERO
		m.box(Vector3(0, 0.012, 0), Vector3(1.9, 0.02, 0.5), Color("5a6a5a"), 15)
		for i in 7:
			var c := Color(["2c2826", "5a3a28", "2c2826", "3a3e48", "6a4a34", "2c2826", "4a3040"][i])
			var k: float = [1.0, 1.15, 0.8, 1.05, 0.9, 1.2, 0.7][i]
			for x: float in [-0.05, 0.05]:
				m.soft(Vector3(-0.8 + i * 0.265 + x, 0.055, 0.02), Vector3(0.075, 0.075, 0.24) * k, 0.03, c)
				m.ball(Vector3(-0.8 + i * 0.265 + x, 0.09, -0.05), Vector3(0.028, 0.03, 0.04) * k, Color("14120f"))
			m.ball(Vector3(-0.78 + i * 0.265, 0.022, 0.23), Vector3(0.09, 0.008, 0.06), Color("9ab4bc"), 19)
		return true
	if kind != "sd_bo_pic": return false
	m.size = Vector3.ZERO
	var n := int(o.get("n", 0))
	var y := 0.47 if int(o.get("low", 0)) == 1 else 1.62
	m.at(Vector3(0, y, 0.03), Vector3(-9 if int(o.get("low", 0)) == 1 else 0, 0, 0))
	m.box(Vector3.ZERO, Vector3(1.24, 0.8, 0.05), Color("8a6a30"))
	m.box(Vector3(0, 0.13, 0.028), Vector3(1.08, 0.38, 0.01), Color("a8765e")).box(Vector3(0, -0.19, 0.028), Vector3(1.08, 0.27, 0.01), Color("2c4450"))
	m.box(Vector3(0, 0.27, 0.03), Vector3(1.08, 0.12, 0.01), Color("4a5468")).box(Vector3(-0.34, 0.2, 0.034), Vector3(0.07, 0.07, 0.01), Color("f0dcb0"))
	if n < 5:
		var k: float = [0.22, 0.45, 0.65, 0.95, 0.95][n]
		var x: float = [0.26, 0.0, 0.0, -0.05, -0.15][n]
		m.box(Vector3(x, -0.06 - 0.06 * k, 0.038), Vector3(0.62 * k, 0.12 * k, 0.012), Color("7a342e")).box(Vector3(x, 0.14 * k - 0.04, 0.036), Vector3(0.025 * k + 0.008, 0.34 * k, 0.01), Color("4a3626"))
		if n in [1, 2, 3]: for i in 7: m.box(Vector3(x + (i - 3) * 0.078 * k, 0.045 * k - 0.05, 0.039), Vector3(0.04 * k, 0.11 * k, 0.01), Color("1e2026"))
	m.at()
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the boat, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("one of the walls isn't there")
		print("ROBOT nowhere to hang it")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	if p.path(g.norb.position, p.nearest_free(p.things.sd_bo0.at + Vector3(0, 0, 0.7))).is_empty(): bad.call("he can't get to the first one")
	await s.use("sd_bo4")
	await s.use("sd_bo0")
	if not Sides.on(SIDE.id) or p.things.has("sd_bo0"): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	await s.use("sd_bo4")
	if Sides.at(SIDE.id) == Sides.DONE: bad.call("the last one comes first")
	for i: int in [3, 1, 2]: # not in the order on the label
		var there := p.nearest_free(_by(i))
		note()
		if not p.things.has(door(p, i)): bad.call("there's no way in for %d" % i)
		Sides.nip(g, there)
		if there.distance_to(_by(i)) > 1.2 or p.path(p.spots[["sh_po_in", "cv_hall_in", "sv_dn_in"][i - 1]], there).is_empty(): bad.call("%d hangs out of reach, %.1f" % [i, there.distance_to(_by(i))])
		await s.use("sd_bo%d" % i)
		await s.use("sd_bo%d" % i)
		if not seen(i): return bad.call("he didn't see %d" % i)
		if pic(i) != many(): bad.call("it isn't any nearer")
	if note().at != "sd_bo4": bad.call("he isn't sent home")
	Sides.nip(g, p.nearest_free(p.spots.living))
	await s.use("sd_bo4")
	if Sides.at(SIDE.id) != Sides.DONE or not p.things.has("sd_bo_shoes"): return bad.call("nobody took their shoes off")
	await s.use("sd_bo_shoes")
	for i in HOME.size() + 1: await s.use("sd_bo4")
	for i: int in [1, 2, 3]: await s.use("sd_bo%d" % i)
	g.norb.position = p.nearest_free(Vector3(60, 0, 37))
	tick(g, 2.0)
	if p.things.has("sd_bo_shoes"): bad.call("they never left")
	if g.busy != 0: bad.call("he's stuck")
	for n in 5: # by hand: on it, and well off it
		var m := Glass.new({"n": n})
		m.area = Rect2(0, 0, 880, 500)
		m.begin()
		m.at = m.mark + Vector2(24, 18)
		m.look()
		if m.shown <= 0.0: bad.call("he's on it, and it doesn't count, %d" % n)
		m.shown = 0.0
		m.at = m.mark - Vector2(90, 0)
		m.look()
		if m.shown > 0.0: bad.call("anywhere will do, %d" % n)
		m.free()
	print("ROBOT nobody aboard")
	G.extra.erase("sides")

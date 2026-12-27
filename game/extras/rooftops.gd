class_name Rooftops
extends RefCounted
## A few buildings have a yellow ladder bolted to the side of them, and he can go up. It's the same town from up there, only more of it: the
## picture pulls back, nothing has to drop out of his way, and nobody down below looks up. There's a bucket on each of them. If he stands on
## it he can look around: what's worth seeing twinkles, and once he's had a proper look at it, it's on his map.
##
## Rooftops.on()     whether he's on one. In his way of walking that's Place.aloft, and whatever's up there with him has "aloft" in its thing
## What's painted on them is sd_rungs.gd's.
## Extras.box("roofs"): up (how many times), been {roof: 1}, seen {what he's spotted: 1}, marks {id: [x, z, words]} on his map, got {parcel: 1}.

const WIDE := 26.0 # how far he can pull the picture back up there
const INSET := 0.5
const USUAL := Rect2() # the box and the pipe that every flat roof has on it (place.gd)
## which: [the building, its rect, how high it goes, how far down the east side the ladder is, its name, where on the roof the bucket is and the
## paint, and what else is on it, from its corner]
const ROOFS := {
	"lib": ["library", Rect2i(60, 24, 13, 11), 2.6, 31.5, "the library", Vector2(1.6, 9.7), Vector2(6.5, 7.7), [USUAL]],
	"gr": ["sh_gr", Rect2i(197, 131, 26, 14), 2.6, 141.0, "the grocery store", Vector2(16.6, 12.6), Vector2(10.0, 7.6), [USUAL]],
	"hosp": ["cv_hosp", Rect2i(258, 20, 26, 12), 7.12, 29.0, "the hospital", Vector2(17.6, 10.8), Vector2(12.4, 8.8), [Rect2(9.4, 2.4, 1.2, 1.2), Rect2(13.4, 5.4, 1.2, 1.2), Rect2(19.4, 2.4, 1.2, 1.2), Rect2(2.4, 10.0, 3.2, 0.8)]],
	"lids": ["ld_lids", Rect2i(62, 233, 54, 16), 4.2, 245.0, "Consolidated Lid", Vector2(36.0, 14.7), Vector2(44.0, 11.4), [USUAL, Rect2(44.2, 5.2, 3.6, 1.6), Rect2(29.2, 3.2, 3.6, 1.6), Rect2(9.2, 4.2, 3.6, 1.6)]],
}
## What there is to look at from each of them, besides parcels and paper: [id, x, z, what he says]
const SIGHTS := {
	"lib": [["home", 14.0, 28.0, "That's my house. You can see the whole ROOF of it. That's exposed. I'll have to talk to Mom."], ["square", 96.0, 30.0, "From up here, the Square isn't square. I'm not going to say anything. But it isn't."]],
	"gr": [["market", 258.0, 139.0, "The market lot. All those lines on the ground, and nobody told anybody what they're for."], ["movies", 204.0, 84.0, "That's the movies, from behind. It's a box. They've got the whole world in there, and it's a box."]],
	"hosp": [["fire", 258.0, 83.0, "The fire station. If they leave, I'll see it. I'll know before the FIRE does."], ["jail", 283.0, 55.0, "That's the jail. It looks small from up here. I expect it doesn't from in there."]],
	"lids": [["acres", 20.0, 238.0, "Shady Acres. From up here you can see all the shade. I've counted it. It's none."], ["last", 100.0, 200.0, "Last Street. I can see past the end of it. There's more."]],
}
## Parcels that fell off a truck, or a drone, or a stork. They're behind things. [x, z]
const PARCELS := {"lib": [[53.6, 17.4], [90.5, 19.4]], "gr": [[185.0, 128.0], [226.4, 128.6]], "hosp": [[250.0, 31.0], [287.4, 17.6]], "lids": [[60.6, 248.2], [119.4, 252.4]]}
const SPOTTED := ["There's a parcel down there. BEHIND everything. That's either lost or it's hiding.", "A parcel. Nobody's looking for it. I can tell from up here.", "Somebody's dropped a parcel. You'd never see it from the street. That's what the street wants."]
const PAPER := ["There's paper up on a wall down there. I'll want to read that.", "That's a poster. I can see it. I can't READ it. That's how they get you.", "Somebody's put something up on that wall. It's on my map now."]
const FIRST := {"lib": "I'm TALLER than the library.", "gr": "So this is where they keep the outsides of ceilings.", "hosp": "I can see everybody. Nobody's looking up. NOBODY ever looks up.", "lids": "It's windier up here. There's nobody to stop it."}
const NOT_NOW := ["Not now. I'm in the middle of something.", "I can't be up a ladder for this."]
const OPENED := ["It's addressed to \"OCCUPANT\". I'm occupying.", "It's been out in the rain. The tape gave up before I did.", "\"DO NOT BEND.\" I didn't. I tore."]
const FACTS := ["Nobody looks up. You could keep anything on a roof. They do.", "A pigeon's seen the top of every building in town. And they won't talk.", ["pudding", "There's a yellow ladder on the side of the library. It doesn't say not to."],
	"The higher up you go, the slower you age. No. FASTER. That's why pilots have mustaches."]
const RANGE := 60.0

static var _mine := false # he's on a ladder or a bucket, and that's my doing
static var _of := "" # which roof he's on
static var _things: Array[String] = []
static var _nodes: Array = []


static func box() -> Dictionary: return Extras.box("roofs")
static func _part(k: String) -> Dictionary: return box().get_or_add(k, {})
static func been(k: String) -> bool: return box().get("been", {}).has(k)
static func on() -> bool: return Game.me != null and is_instance_valid(Game.me.place) and is_instance_valid(Game.me.norb) and Game.me.place.up_there(Game.me.norb.position)
static func which() -> String: return _of if on() else ""
static func top(k: String) -> float: return ROOFS[k][2] + 0.16
static func foot(k := "") -> Vector3:
	var r: Array = ROOFS[_of if k == "" else k]
	return Vector3(r[1].end.x + 1.0, 0, r[3])


static func street(p: Place) -> void:
	for k: String in ROOFS:
		var r: Array = ROOFS[k]
		if not is_there(k): continue
		p.put("rf_ladder", r[1].end.x + 0.2, r[3], 90, {"h": r[2] + 1.25}, Places.u("rf_up_" + k, "A ladder", "", {"reach": 1.5}))
		p.spots["rf_" + k] = foot(k)


static func is_there(k: String) -> bool: return k == "lib" or Streets.out({"gr": "grocery", "hosp": "hospital", "lids": "factory"}[k])


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb": return
	for k: String in PARCELS:
		if not is_there(k): continue
		for i in 2:
			var id := "rf_parcel_%s%d" % [k, i]
			if p.things.has(id) or box().get("got", {}).has(id): continue
			p.put("rf_parcel", PARCELS[k][i][0], PARCELS[k][i][1], 25 + i * 50, {}, Places.u(id, "A parcel", "", {"free": true, "reach": 1.3}))


static func verb(id: String) -> String:
	if id.begins_with("rf_up_"): return "Climb the ladder"
	if id.begins_with("rf_parcel"): return "Open the parcel"
	return {"rf_down": "Climb down", "rf_bucket": "Stand on it and look around"}.get(id, "")


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if not id.begins_with("rf_"): return false
	if id.begins_with("rf_up_"): await climb(g, id.trim_prefix("rf_up_"))
	elif id.begins_with("rf_parcel"): _open(g, id)
	elif id == "rf_down": await down(g)
	elif id == "rf_bucket": await look(g)
	else: return false
	return true


# ================================================================ up, and down

static func climb(g: Game, k: String) -> void:
	if g.busy > 0: return
	if g.story.now.has("tick") or not g.guards.is_empty():
		g.bark(Fresh.of(NOT_NOW))
		return
	_mine = true
	g.lock()
	var r: Array = ROOFS[k]
	var x: float = r[1].end.x + 0.55
	g.norb.position = Vector3(x, 0, r[3])
	g.norb.turn(-PI / 2)
	_furnish(g.place, k)
	g.stage.want_zoom = 19.0
	await _rungs(g, 0.0, top(k))
	stand(g, k, Vector3(r[1].end.x - INSET - 0.3, top(k), r[3]))
	g.loose()
	_mine = false
	var first := not been(k)
	_part("been")[k] = 1
	box()["up"] = int(box().get("up", 0)) + 1
	if first: g.bark(FIRST[k])


## From here on he's on that roof.
static func stand(g: Game, k: String, at: Vector3) -> void:
	var r := Rect2(ROOFS[k][1])
	var solid: Array[Rect2] = []
	for q: Rect2 in ROOFS[k][7]:
		if q == USUAL: solid.append_array([Rect2(r.get_center() + r.size * Vector2(0.2, -0.15) - Vector2(0.95, 0.8), Vector2(1.9, 1.6)), Rect2(r.get_center() + r.size * Vector2(-0.25, -0.2) - Vector2(0.4, 0.4), Vector2(0.8, 0.8))])
		else: solid.append(Rect2(r.position + q.position, q.size).grow(0.24))
	g.place.go_up(r.grow(-INSET), top(k), solid)
	_of = k
	g.norb.position = at


## And from here on he isn't.
static func back_down(g: Game) -> void:
	if g.norb and _of != "": g.norb.position = foot()
	g.place.go_up()
	_clear(g)


static func down(g: Game) -> void:
	if not on() or g.busy > 0: return
	_mine = true
	g.lock()
	var k := _of
	g.place.go_up()
	g.norb.position = Vector3(ROOFS[k][1].end.x + 0.55, top(k), ROOFS[k][3])
	g.norb.turn(-PI / 2)
	await _rungs(g, top(k), 0.0)
	_clear(g)
	g.norb.position = foot(k)
	g.cam_back()
	g.loose()
	_mine = false


static func _rungs(g: Game, from: float, to: float) -> void:
	var n := ceili(absf(to - from) / 0.45)
	for i in n:
		Sound.play("stepmetal", -12.0, 0.95 + 0.1 * (i % 2))
		var t := g.norb.create_tween()
		t.tween_property(g.norb, "position:y", lerpf(from, to, (i + 1.0) / n), 0.2)
		await g.wait(0.24)
		t.kill()
	g.norb.position.y = to


## Whatever else happens to him happens on the ground. If something's got hold of him, or he's been put somewhere else, he's down.
static func mind(g: Game) -> void:
	if _mine or g.place == null or not g.place.aloft.has_area(): return
	if g.norb.position.y > 1.0:
		if g.busy == 0 or g.ui.over.get_child_count() > 0 or g.norb.pose == "hold": return
		g.norb.position = foot()
		if g.stage.watch == null: g.cam_back()
	g.place.go_up()
	_clear(g)


static func _furnish(p: Place, k: String) -> void:
	_clear(Game.me)
	var r: Rect2i = ROOFS[k][1]
	_up(p, k, "rf_bucket", "rf_bucket", bucket(k), {"name": "An old paint bucket", "reach": 1.2})
	_up(p, k, "rf_down", "", Vector2(r.end.x - INSET, ROOFS[k][3]), {"name": "The ladder", "reach": 1.1})
	SdRungs.paint(p, k)


static func bucket(k: String) -> Vector2: return Vector2(ROOFS[k][1].position) + ROOFS[k][5]


## Puts something up there with him. It goes when he does.
static func _up(p: Place, k: String, id: String, kind: String, at: Vector2, o := {}) -> Node3D:
	var n: Node3D = Kit.prop(kind, {}) if kind != "" else Node3D.new()
	p.add_child(n)
	n.position = Vector3(at.x, top(k), at.y)
	p.things[id] = Places.u(id, o.name, "", {"free": true, "aloft": true}.merged(o)).merged({"at": n.position, "node": n}, true)
	p.fresh.append(id)
	_things.append(id)
	_nodes.append(n)
	return n


static func _clear(g: Game) -> void:
	for id in _things: if g.place != null and g.place.things.has(id): g.place.things.erase(id)
	for n: Variant in _nodes: if is_instance_valid(n): n.queue_free()
	_things.clear()
	_nodes.clear()
	_of = ""


# ================================================================ what there is to see

## Everything he could spot from there and hasn't: [id, where, what he says, what goes on his map].
static func sights(p: Place, k: String) -> Array:
	var from := Vector3(bucket(k).x, 0, bucket(k).y)
	var l: Array = []
	for q: Array in SIGHTS[k]: l.append([k + "_" + q[0], Vector3(q[1], 1.0, q[2]), q[3], ""])
	for id: String in p.things:
		var paper := id.begins_with("pr_")
		if not paper and not id.begins_with("rf_parcel") or paper and G.looked.has(id): continue
		var at: Vector3 = p.things[id].at
		if at.distance_to(from) > RANGE or p.room_of(at) >= 0: continue
		l.append([id, at + Vector3(0, 1.2 if paper else 0.4, 0), "", "paper (saw it from up high)" if paper else "a PARCEL"])
	return l.filter(func(q: Array) -> bool: return not box().get("seen", {}).has(q[0]))


static func spot(g: Game, q: Array) -> void:
	_part("seen")[q[0]] = 1
	if q[3] != "": _part("marks")[q[0]] = [q[1].x, q[1].z, q[3]]
	Sound.play("clue", -6.0)
	g.bark(q[2] if q[2] != "" else Fresh.of(PAPER if q[0].begins_with("pr_") else SPOTTED))


## For his map (atlas.gd): what he's spotted, till he's been to see it.
static func notes(key: String) -> Array:
	if key != "pudding" or not box().has("marks"): return []
	return box().marks.keys().filter(func(id: String) -> bool: return not G.looked.has(id) and not box().get("got", {}).has(id)).map(func(id: String) -> Array: return box().marks[id])


static func _open(g: Game, id: String) -> void:
	_part("got")[id] = 1
	g.place.remove(id)
	var l := Loot.FINDS.keys().filter(func(k: String) -> bool: return Loot.FINDS[k][2] != "food" and Loot.useful(k))
	var k: String = l[(Astir.seed_() + hash(id)) % l.size()] if not l.is_empty() else "tape"
	G.finds[k] = int(G.finds.get(k, 0)) + 1
	g.bark(Fresh.of(OPENED))
	Purse.earn(g, 3, "%s, and three dollars in the packing." % Loot.FINDS[k][0])


## He stands on the bucket, and the picture goes where he looks.
static func look(g: Game) -> void:
	if not on() or g.busy > 0: return
	_mine = true
	g.lock()
	var k := _of
	var b := bucket(k)
	g.norb.position = Vector3(b.x, top(k) + 0.42, b.y)
	g.norb.turn(PI * 0.25)
	var eye := Node3D.new()
	g.place.add_child(eye)
	eye.position = Vector3(b.x, 0.2, b.y) # it's the ground that he's looking at
	var was := g.stage.want_zoom
	g.cam(eye, 21.0)
	var glass := Glass.new()
	glass.g = g
	glass.eye = eye
	glass.from = Vector3(b.x, 0, b.y)
	glass.left = sights(g.place, k)
	g.ui.over.add_child(glass)
	await glass.done
	glass.queue_free()
	g.cam_back(was)
	eye.queue_free()
	if g.norb: g.norb.position = Vector3(b.x + 0.7, top(k), b.y - 0.5)
	g.loose()
	_mine = false


## What he looks through: his own two hands.
class Glass extends Control:
	signal done
	const HOLD := 0.55 # how long he has to look at something before it counts
	const NEAR := 62.0
	var g: Game
	var eye: Node3D
	var from := Vector3.ZERO
	var left: Array = []
	var t := 0.0
	var _on := 0.0
	var _at := -1
	var _v := Vector3.ZERO
	var _hint: Label

	func _ready() -> void:
		mouse_filter = MOUSE_FILTER_STOP
		_hint = UI.words("", 20, UI.TEXT)
		var p := UI.panel()
		p.add_child(_hint)
		add_child(p)
		_hint.text = "%s  Look around. Hold the ring on anything that glints.\n%s  Get down off the bucket" % [Controls.key("move"), Controls.key("use")]

	func _process(dt: float) -> void:
		t += dt
		size = g.size
		var p: Control = get_child(0)
		p.position = Vector2((size.x - p.size.x) / 2.0, size.y - p.size.y - 22.0).round()
		if g.robot and left.is_empty() or t > 0.3 and (Input.is_action_just_pressed("g_use") or Input.is_action_just_pressed("g_back") or Input.is_action_just_pressed("ui_cancel")):
			set_process(false)
			done.emit()
			return
		var s := Controls.stick()
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): s = ((get_local_mouse_position() - size / 2.0) / (size.y * 0.35)).limit_length(1.0)
		_v = _v.lerp((Vector3(1, 0, -1) * s.x + Vector3(1, 0, 1) * s.y).limit_length(1.42) * 13.0, 1.0 - exp(-dt * 7.0))
		var to := eye.position + _v * dt
		var off := (to - from) * Vector3(1, 0, 1)
		off = off.limit_length(Rooftops.RANGE)
		if g.robot and not left.is_empty(): off = (left[0][1] - from) * Vector3(1, 0, 1)
		eye.position = Vector3(from.x + off.x, eye.position.y, from.z + off.z)
		var best := -1
		var far := NEAR
		for i in left.size():
			var d := g.stage.to_screen(left[i][1]).distance_to(size / 2.0)
			if d < far:
				far = d
				best = i
		if best != _at: _on = 0.0
		_at = best
		if best >= 0:
			_on += dt
			if _on > HOLD or g.robot:
				Rooftops.spot(g, left[best])
				left.remove_at(best)
				_at = -1
				_on = 0.0
		queue_redraw()

	func _draw() -> void:
		if size.x < 100.0: return # it's only just been put up
		var c := size / 2.0
		var ink := Color(1, 1, 1, 0.55)
		draw_arc(c, NEAR, 0, TAU, 64, Color(0, 0, 0, 0.35), 5.0, true)
		draw_arc(c, NEAR, 0, TAU, 64, ink, 2.0, true)
		if _at >= 0: draw_arc(c, NEAR, -PI / 2, -PI / 2 + TAU * clampf(_on / HOLD, 0.0, 1.0), 64, UI.AMBER, 5.0, true)
		for i in left.size():
			var p := g.stage.to_screen(left[i][1])
			if not Rect2(Vector2.ZERO, size).grow(-14).has_point(p): continue
			var k := maxf(0.0, sin(t * 2.6 + i * 1.7)) # it catches the light, now and then
			var r := 5.0 + 13.0 * k
			for a: Vector2 in [Vector2(r, 0), Vector2(0, r)]: draw_line(p - a, p + a, Color(1.0, 0.95, 0.7, 0.35 + 0.65 * k), 2.5, true)


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("rf_"): return false
	match kind:
		"rf_ladder":
			var h: float = o.get("h", 3.8)
			var c := Color("f0b428")
			m.size = Vector3(0.8, h, 0.3)
			for x: float in [-0.32, 0.32]:
				m.box(Vector3(x, h / 2.0, 0), Vector3(0.09, h, 0.09), c, 0, 0.12)
				for y: float in [0.5, 1.5, 2.4]: m.box(Vector3(x, y, -0.12), Vector3(0.06, 0.06, 0.2), Color("4a4a50"))
			for i in int(h / 0.4): m.box(Vector3(0, 0.3 + i * 0.4, 0), Vector3(0.6, 0.07, 0.07), c.lightened(0.15), 0, 0.12)
		"rf_bucket":
			m.size = Vector3(0.5, 0.45, 0.5)
			m.cyl(Vector3(0, 0, 0), 0.28, 0.22, 0.42, Color("a8a8b0"), 10).cyl(Vector3(0, 0.02, 0), 0.285, 0.28, 0.05, Color("7a7a84")).box(Vector3(0.1, 0.2, 0.25), Vector3(0.12, 0.36, 0.02), Color("f4f0e4"))
			m.bar(Vector3(0.4, 0.02, 0.3), Vector3(0.95, 0.05, 0.15), 0.03, Color("8a5a34"), 1).box(Vector3(1.03, 0.05, 0.13), Vector3(0.2, 0.06, 0.14), Color("f4f0e4"), 15)
		"rf_parcel":
			m.size = Vector3(0.7, 0.45, 0.5)
			m.box(Vector3(0, 0.22, 0), Vector3(0.7, 0.44, 0.5), Color("c8965a"), 13).box(Vector3(0, 0.225, 0), Vector3(0.1, 0.46, 0.515), Color("e86a2a")).box(Vector3(0, 0.225, 0), Vector3(0.715, 0.46, 0.08), Color("e86a2a")).box(Vector3(0.2, 0.445, 0.14), Vector3(0.2, 0.01, 0.13), Color("f4f0e4"))
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: rooftops, " + t)
	var s := g.story
	G.extra.erase("roofs")
	await g.go("pudding", "porch")
	await g.ui.fade(0.0, 0.01)
	while g.tied(): await g.get_tree().process_frame
	var p := g.place
	for k: String in ROOFS:
		if not is_there(k): continue
		var r: Array = ROOFS[k]
		if not p.houses.has(r[0]) or p.houses[r[0]].rect != r[1] or k != "hosp" and p.houses[r[0]].o.get("tall", 2.6) != r[2] or p._roofed(r[0], r[1]).size() != 1: bad.call("%s isn't the shape I thought" % r[4])
		if p.path(p.spots.porch, foot(k)).is_empty() or p.nearest_free(foot(k)).distance_to(foot(k)) > 0.6: bad.call("he can't get to the ladder at " + r[4])
		for i in 2:
			var at: Vector3 = p.things["rf_parcel_%s%d" % [k, i]].at
			var by := p.nearest_free(at)
			if p.room_of(at) >= 0 or by.distance_to(at) > 1.2 or p.path(foot(k), by).is_empty(): bad.call("he can't get to parcel %d by %s: %s" % [i, r[4], by])
			if at.distance_to(foot(k)) > RANGE: bad.call("parcel %d is too far from %s" % [i, r[4]])
		g.norb.position = p.nearest_free(foot(k))
		await s.use("rf_up_" + k)
		if not on() or which() != k: return bad.call("he isn't on %s" % r[4])
		if g._in_reach("rf_down") > 90.0: bad.call("he can't get down again")
		if p.room_of(g.norb.position) >= 0: bad.call("he's in the building")
		for i in 90: g.norb.position = p.slide(g.norb.position, Vector3(-0.3, 0, 0.3))
		if not Rect2(r[1]).has_point(Vector2(g.norb.position.x, g.norb.position.z)): bad.call("he's walked off the edge")
		if absf(g.standing()[2] - foot().x) > 0.01: bad.call("a save would put him indoors")
		for q: Array in sights(p, k):
			for h: String in p.houses:
				if p._parts.has(h) and Rect2(p.houses[h].rect).grow(12.0).has_point(Vector2(q[1].x, q[1].z)) and Place.covers(Rect2(p.houses[h].rect), Vector3(q[1].x - q[1].y * 1.13, 0, q[1].z - q[1].y * 1.13), p._hides(h), 0.0): bad.call("%s is behind %s, and he can't see it: %s" % [q[0], h, q[1]])
		var n := sights(p, k).size()
		if n < 4: bad.call("there's only %d to see" % n)
		await s.use("rf_bucket")
		if not sights(p, k).is_empty() or notes("pudding").size() < 2: bad.call("he hasn't seen it all")
		await s.use("rf_down")
		if on() or p.aloft.has_area() or g.norb.position.y > 0.1 or p.things.has("rf_bucket"): return bad.call("he isn't down")
		await s.use("rf_parcel_%s0" % k)
		if p.things.has("rf_parcel_%s0" % k): bad.call("the parcel's still there")
	await s.use("rf_up_lib") # and whatever gets hold of him, he's on the ground for it
	g.lock()
	mind(g)
	g.loose()
	if on() or g.norb.position.distance_to(foot("lib")) > 0.1: bad.call("he's in a scene, and he's on a roof")
	G.extra.erase("roofs")
	print("ROBOT and nobody looked up")

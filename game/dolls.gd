class_name Dolls
extends RefCounted
## The people of the town, in a small game. They're the ones who walk about in it, made of the same parts and lit the same way, so
## Dot's got the same hair wherever he meets her. Anything that draws can have them, in the order it draws, and they follow
## whatever draw_set_transform was last told:
##     Dolls.draw(self, "Dot", foot, 1.0, {"face": -1.0, "pose": "point"})
## The size goes by how somebody drawn by hand used to: at 1.0, a grown man's about 130 high without his hat.
## Somebody who isn't anybody is made from colors: Dolls.draw(self, Dolls.stranger(top, skin, hair), ...)

const HIGH := 2.7 # how much of the world is in the picture, up and down. There's room for a hat, and for arms
const WIDE := 2.1
const LOW := 0.12 # and how much of that is under his feet
const UNIT := 75.0 # how many dots a meter is, at 1.0
const NEAR := Vector2(1.5, 1.2) # and close up: how much of him is in the picture
const FACE := 0.165 # a face, from the middle to the side

static var _views := {} # which game -> {what they look like and do: [view, person, picture, where they last stood, when, where the face is, how big, how tall, and how big it was last drawn]}


## Somebody in a crowd. The same colors are always the same person.
static func stranger(top: Color, skin: Color, hair: Color, hat := "", legs := Color("33343e")) -> Dictionary:
	var n := absi(hash(top.to_html(false) + hair.to_html(false)))
	var l := {"skin": skin.to_html(false), "hair": hair.to_html(false), "hair_style": ["short", "neck", "bun", "messy", "long", "curl", "waves"][n % 7], "top": top.to_html(false),
		"legs": legs.to_html(false), "belly": [0.0, 0.3, 0.7, 0.0, 0.5][n / 7 % 5], "tall": [1.0, 0.95, 1.03, 0.98][n / 35 % 4]}
	if hat != "": l["hat"] = hat
	return l


## What Norb's got on at the moment, hat and all.
static func him() -> Dictionary: return UI.wearing() if Game.me and G.hero == "Norb" else Cast.NORB


## Somebody else, in whatever they've got on where he is now: a small game doesn't take anybody's gloves off them.
static func dressed(who: String) -> Dictionary:
	var here: Place = Game.me.place if Game.me and is_instance_valid(Game.me.place) else null
	if here == null: return Cast.look(who)
	var p: Variant = here.folk.get(who)
	if p == null: # or he's down as "Somebody, by the tree"
		for k: String in here.folk:
			if k.begins_with(who + ","): p = here.folk[k]
	return p.look if is_instance_valid(p) and p is Person and not p.look.is_empty() else Cast.look(who)


## And him in something else, for a small game that dresses him up: Dolls.him_in({"hat": ""}).
static func him_in(what: Dictionary) -> Dictionary: return him().merged(what, true)


## And him with something off: Dolls.him_without(["hat", "glasses"]).
static func him_without(what: Array) -> Dictionary:
	var l := him().duplicate()
	for k: String in what: l.erase(k)
	return l


## Him, gone some of the way to another color. It's in a few steps, so that he isn't made again for every one there is.
static func him_flushed(to: Color, how: float) -> Dictionary:
	var l := him()
	how = snappedf(clampf(how, 0.0, 1.0), 0.2)
	return l if how <= 0.0 else l.merged({"skin": Color(l.get("skin", "ecc4aa")).lerp(to, how).to_html(false)}, true)


## `who` is a name, or a look. In `o`, all optional: "face" (1.0 is to the right, -1.0 to the left, 0.0 is straight at us), "pose", "act" (person.gd's acting),
## "lids" and "lift" and "nod" (person.gd), "talk" (his mouth's going), "tip" (radians), "turn" (degrees, instead of face), "walk" (meters a second, or he works it
## out from where he was), "slot" (when two of the same person do different things), "left" and "right" (where that hand is, in the drawing: left is the one
## on the left of the picture), "knee", "crouch", "bend", "gaze" and "gape" (person.gd), "tint" (all of
## him, a color), "clip" (a Rect2 he doesn't stick out of).
static func draw(c: CanvasItem, who: Variant, foot: Vector2, k := 1.0, o := {}) -> void: _put(c, who, foot, UNIT * k, o, false)


## The same, from the chest up. `mid` is the middle of the face, and `r` is how far it is from there to an ear.
static func bust(c: CanvasItem, who: Variant, mid: Vector2, r: float, o := {}) -> void: _put(c, who, mid, r / FACE, o, true)


## `u` is how many dots a meter is.
static func _put(c: CanvasItem, who: Variant, foot: Vector2, u: float, o: Dictionary, near: bool) -> void:
	var size := NEAR if near else Vector2(WIDE, HIGH)
	var look: Dictionary = who if who is Dictionary else him() if who == "Norb" else dressed(who)
	var face: float = o.get("face", 0.0)
	var turn: float = o.get("turn", 38.0 * absf(face))
	var pose: String = o.get("pose", "stand")
	var mine: Dictionary = _of(c)
	var key := "%s %s %s %s" % [str(look).hash(), pose, o.get("slot", ""), near]
	var d: Array = mine.get(key, [])
	var fresh := d.is_empty()
	if fresh:
		d = _make(c, look, pose, near)
		mine[key] = d
	if near: u /= d[7]
	var v: SubViewport = d[0]
	var p: Person = d[1]
	# two of the screen's dots to one of his, as it is outdoors
	var tall := int(clampf(snappedf(size.y * u / 2.0 * c.get_global_transform_with_canvas().get_scale().y, 24.0), 48.0, 480.0))
	var now := Engine.get_process_frames()
	if now > d[4]: # it's the size of the biggest there was of him last time, if there are a few
		if d[6] == 0: d[6] = tall
		if v.size.y != d[6]: v.size = Vector2i(roundi(d[6] * size.x / size.y), d[6])
		d[6] = tall
	else: d[6] = maxi(d[6], tall)
	p.rotation_degrees.y = turn
	p.lids = o.get("lids", -1.0)
	p.lift = o.get("lift", -1.0)
	p.nod = o.get("nod", 0.0)
	p.act = o.get("act", "")
	p.crouch = o.get("crouch", 0.0)
	p.knee = o.get("knee", 0.0)
	p.gape = o.get("gape", -1.0)
	var way := -1.0 if face < 0.0 else 1.0
	var lean: Vector3 = o.get("bend", Vector3.ZERO)
	p.bend = lean
	var gaze: Vector2 = o.get("gaze", Vector2.ZERO)
	p.gaze = Vector2(gaze.x * way, gaze.y)
	p.reach = [null, null]
	var back := absf(turn) > 90.0 # his left's on our left, then
	for side in 2:
		var h: String = ["left", "right"][side]
		if not o.has(h): continue
		var q: Vector2 = ((o[h] as Vector2) - foot).rotated(-float(o.get("tip", 0.0))) / u
		var y: float = d[5] - q.y if near else 1000.0 - q.y
		p.reach[side if way > 0.0 != back else 1 - side] = Vector3(q.x * way, y, -0.2 if back else 0.2)
	if o.get("talk", false): p.talking = 0.1
	if o.has("walk"): p.speed = o.walk
	elif now > d[4] and not fresh:
		var dt: float = maxf(0.001, c.get_process_delta_time() * (now - int(d[4])))
		var went := absf(foot.x - float(d[3])) / u / dt
		p.speed = lerpf(p.speed, 0.0 if went < 0.15 or went > 9.0 else clampf(went, 0.8, 3.2), 0.25)
	d[3] = foot.x
	d[4] = now
	# in a crowd, the small ones take turns to be drawn again. Nobody can tell, at that size
	var waits := mine.size() > 3 and size.y * u < 230.0 and v.size.y == int(d[8]) and (now + v.get_index(true)) % (7 if mine.size() > 8 else 4) != 0
	if not waits: d[8] = v.size.y
	v.render_target_update_mode = SubViewport.UPDATE_ONCE if not waits and DisplayServer.get_name() != "headless" else SubViewport.UPDATE_DISABLED
	var top := size.y * 0.42 if near else HIGH - LOW
	var was := Rect2(-size.x / 2 * u, -top * u, size.x * u, size.y * u)
	var tip: float = o.get("tip", 0.0)
	if face < 0.0: was = Rect2(was.position, Vector2(-was.size.x, was.size.y)) # the other way round
	var tint: Color = o.get("tint", Color.WHITE)
	if o.has("clip") and tip == 0.0:
		var all := Rect2(foot + Vector2(-size.x / 2 * u, -top * u), size * u)
		var seen := all.intersection(o.clip)
		if not seen.has_area(): return
		var a := (seen.position - all.position) / all.size
		var b := (seen.end - all.position) / all.size
		if face < 0.0: a.x = 1.0 - a.x; b.x = 1.0 - b.x
		c.draw_polygon(PackedVector2Array([seen.position, Vector2(seen.end.x, seen.position.y), seen.end, Vector2(seen.position.x, seen.end.y)]), PackedColorArray([tint]), PackedVector2Array([a, Vector2(b.x, a.y), b, Vector2(a.x, b.y)]), d[2])
	elif tip == 0.0:
		was.position += foot
		c.draw_texture_rect(d[2], was, false, tint)
	else:
		var at := PackedVector2Array()
		for q: Vector2 in [Vector2(-1, 0), Vector2(1, 0), Vector2(1, 1), Vector2(-1, 1)]:
			at.append(foot + Vector2(q.x * size.x / 2 * u, (q.y * size.y - top) * u).rotated(tip))
		var flip := face < 0.0
		var uvs := PackedVector2Array([Vector2(int(flip), 0), Vector2(int(not flip), 0), Vector2(int(not flip), 1), Vector2(int(flip), 1)])
		if o.has("clip"):
			var r: Rect2 = o.clip
			var cut := Geometry2D.intersect_polygons(at, PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)]))
			if cut.is_empty(): return
			at = cut[0]
			uvs.clear()
			for q: Vector2 in at:
				var w := (q - foot).rotated(-tip) / u / size + Vector2(0.5, top / size.y)
				uvs.append(Vector2(1.0 - w.x if flip else w.x, w.y))
		c.draw_polygon(at, PackedColorArray([tint]), uvs, d[2])


## A whole scene that's been set up with SpyGames.world and stand, in dots like the rest of the game.
static func show(c: CanvasItem, v: SubViewport, r: Rect2) -> void:
	if not v.has_meta("pic"): v.set_meta("pic", _dots(v))
	c.draw_texture_rect(v.get_meta("pic"), r, false)


static func _dots(v: SubViewport) -> CanvasTexture: # it stays in dots, and the words round it don't
	var pic := CanvasTexture.new()
	pic.diffuse_texture = v.get_texture()
	pic.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	return pic


static func _of(c: CanvasItem) -> Dictionary:
	var id := c.get_instance_id()
	if not _views.has(id):
		_views[id] = {}
		c.tree_exiting.connect(_gone.bind(id), CONNECT_ONE_SHOT)
	return _views[id]


## The pictures go before what's in them does, or the engine grumbles.
static func _gone(id: int) -> void:
	var l: Dictionary = _views.get(id, {})
	_views.erase(id)
	for d: Array in l.values():
		if is_instance_valid(d[0]): d[0].queue_free()


static func _make(c: CanvasItem, look: Dictionary, pose: String, near := false) -> Array:
	var v := SubViewport.new()
	v.size = Vector2i(10, 10)
	v.own_world_3d = true
	v.transparent_bg = true
	var cam := Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	v.add_child(cam)
	var we := WorldEnvironment.new()
	we.environment = Environment.new()
	we.environment.background_mode = Environment.BG_CLEAR_COLOR
	we.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	we.environment.ambient_light_color = Color("a8b0b0")
	we.environment.ambient_light_energy = 0.62
	v.add_child(we)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-50, 35, 0)
	sun.light_color = Color("fff0d0")
	sun.light_energy = 1.1
	v.add_child(sun)
	var p := Person.make("doll", look)
	p.position.y = 1000.0
	p.pose = pose
	v.add_child(p)
	c.add_child(v, false, Node.INTERNAL_MODE_BACK) # so that a game that goes through its own children doesn't find it
	var face := p._head.global_position.y + FACE * p.scale.y
	var mid := Vector3(0, face - NEAR.y * 0.08 if near else 1000.0 + HIGH / 2 - LOW, 0)
	cam.size = NEAR.y if near else HIGH
	cam.look_at_from_position(mid + Vector3(0, 0.6, 6), mid)
	return [v, p, _dots(v), 0.0, Engine.get_process_frames() - 1, face, 0, p.scale.y, 0]

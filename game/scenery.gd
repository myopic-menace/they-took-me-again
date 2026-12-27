class_name Scenery
extends RefCounted
## What's behind the people in a small game: a room or a yard, made of the same furniture as the town, and drawn in the same dots.
## It's put together once, in the small game's own _draw, and it goes by where things are in the picture (0, 0 is its corner):
##     if room == null:
##         room = Scenery.new(self, Vector2(840, 366), 210) # the wall ends and the floor begins 210 down
##         room.wall(Color("b0a8b8"), 8).ground(Color("8a7a6a"), 1)
##         room.prop("fridge", 84, 216)
##     room.show(a)
## Something that moves (a door) is put() in as its own thing. After moving it, ask for another picture with again().

const TILT := 20.0 # how far down we're looking, which is what there is of the floor
const OPEN := 0.02 # how much water glows that hasn't frozen
const HIGH := 1000.0 # above the world, like all the portraits

var view: SubViewport
var size: Vector2
var edge: float # where the wall meets the floor
var per: float # how many dots a meter is. 75 goes with a person at 1.0
var m := Kit.Mesher.new() # for whatever isn't furniture. It's shown the first time there's a picture
var tilt := TILT # and for a game played on the floor, from higher up
var _drawn := false
var _due := 0
var _when := -1
var _dry := false # no weather gets at it
var _on: CanvasItem # the small game it's in. Whether that's out of doors goes for everything in it: "outside", or "inside"
var _had := 0 # how much was in the picture when it was last asked
var _roofed := false
var _out := false
var _aloft := false


## `o`: "per", "tilt" (60 looks down on the floor, 0 straight at a wall),
## "sky" (a color), "night" (true), and "dim" (1.0 is as bright as a room), and "clear" (true for
## something that goes in front of somebody, with nothing behind it), and "aloft" (true from so high up that there are no leaves to see).
func _init(c: CanvasItem, size_: Vector2, edge_: float, o := {}) -> void:
	size = size_
	edge = edge_
	_on = c
	_aloft = o.get("aloft", false)
	per = o.get("per", 75.0)
	tilt = o.get("tilt", TILT)
	var night: bool = o.get("night", false)
	view = SubViewport.new()
	view.size = Vector2i(size / 2.0)
	view.own_world_3d = true
	view.transparent_bg = o.get("clear", false)
	var cam := Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.size = size.y / per
	cam.far = 80.0
	view.add_child(cam)
	cam.rotation_degrees.x = -tilt
	cam.position = Vector3(0, HIGH, 0) + cam.basis.y * ((edge - size.y / 2.0) / per) + cam.basis.z * 30.0
	var we := WorldEnvironment.new()
	we.environment = Environment.new()
	we.environment.background_mode = Environment.BG_CLEAR_COLOR if view.transparent_bg else Environment.BG_COLOR
	we.environment.background_color = o.get("sky", Color("101418"))
	we.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	we.environment.ambient_light_color = Color("7a80b0") if night else Color("a8b0b0")
	we.environment.ambient_light_energy = (0.7 if night else 0.62) * float(o.get("dim", 1.0))
	view.add_child(we)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-50, 35, 0)
	sun.light_color = Color("a8b8ff") if night else Color("fff0d0")
	sun.light_energy = (0.7 if night else 1.1) * float(o.get("dim", 1.0))
	sun.shadow_enabled = true
	view.add_child(sun)
	c.add_child(view, false, Node.INTERNAL_MODE_BACK)
	again()


## Where on the floor that dot of the picture is. Further down is nearer.
func floor_at(x: float, y: float) -> Vector3:
	return Vector3((x - size.x / 2.0) / per, 0.0, (y - edge) / per / sin(deg_to_rad(tilt)) if tilt > 0.0 else 0.0)


## And where on the wall.
func wall_at(x: float, y: float, out := 0.0) -> Vector3:
	return Vector3((x - size.x / 2.0) / per, ((edge - y) / per + out * sin(deg_to_rad(tilt))) / cos(deg_to_rad(tilt)), out)


## The other way about: which dot of the picture that is.
func dot(at: Vector3) -> Vector2:
	var a := deg_to_rad(tilt)
	return Vector2(size.x / 2.0 + at.x * per, edge + (at.z * sin(a) - at.y * cos(a)) * per)


func wall(col: Color, pat := 0, skirt := Color.TRANSPARENT) -> Scenery:
	var tall := edge / per / cos(deg_to_rad(tilt)) + 0.2
	m.box(Vector3(0, tall / 2.0, -0.05), Vector3(size.x / per + 0.4, tall, 0.1), col, pat)
	_on.set_meta("inside", true)
	if skirt.a > 0.0: m.box(Vector3(0, 0.07, 0.015), Vector3(size.x / per + 0.4, 0.14, 0.03), skirt)
	return self


## Indoors it goes as far as the wall. Outdoors, with "far", as far back as that, and there's sky behind it.
func ground(col: Color, pat := 0, far := 0.0) -> Scenery:
	var deep := (size.y - edge) / per / sin(deg_to_rad(tilt)) + 0.4
	_on.set_meta("outside" if pat in [6, 7] else "inside", true)
	if pat == 6 and Looker.white(): pat = 0 # no grass comes through it
	m.box(Vector3(0, -0.05, (deep - far) / 2.0), Vector3(size.x / per + 0.4, 0.1, deep + far), col, pat, OPEN if pat == 19 else 0.0)
	return self


## In winter, ice along a shore, from one dot of the picture to another. The water's only open if it glows by OPEN: snow stays off
## whatever glows, and the rest of it freezes over as it does in the town (world_paint.gdshaderinc).
func ice(from: Vector2, to: Vector2, big := 0.6) -> Scenery:
	if not Looker.white(): return self
	var n := ceili(from.distance_to(to) / per / big * 1.6) + 1
	for i in n:
		var q := Looker.speck(i + int(from.x + from.y))
		var at := from.lerp(to, (i + q.x * 0.6) / n)
		m.at(floor_at(at.x, at.y) + Vector3(0, 0.012 + 0.004 * (i % 3), (q.y - 0.5) * big), Vector3(0, q.x * 180.0, 0), Vector3(1, 1, 0.6 + 0.4 * q.y)).cyl(Vector3.ZERO, big * (0.5 + 0.5 * q.y), big * (0.45 + 0.5 * q.y), 0.03, Color("d4e2ea"), 0, 0, 7).at()
	return self


## Out of doors, whatever it's got for a floor: a square, a pond, a yard with the snow on it already.
func open() -> Scenery:
	_on.set_meta("outside", true)
	return self


## No weather in this one, whatever the rest of the small game's got: a photo of some other day.
func sheltered() -> Scenery:
	_dry = true
	return self


## Anything on the wall, flat: a window, a sign, a door.
func panel(r: Rect2, col: Color, pat := 0, out := 0.03, glow := 0.0) -> Scenery:
	var c := cos(deg_to_rad(tilt))
	m.box(wall_at(r.get_center().x, r.get_center().y, out / 2.0), Vector3(r.size.x / per, r.size.y / per / c, out), col, pat, glow)
	return self


## A thing from the town, with its feet on that dot of the floor.
func prop(kind: String, x: float, y: float, o := {}, turn := 0.0, k := 1.0) -> Node3D:
	if Earshot.KINDS.has(kind): _on.set_meta("hums", _on.get_meta("hums", []) + [kind]) # it's heard as well
	return put(Kit.prop(kind, o), floor_at(x, y), turn, k)


## Somebody from the town, for when they're seen from above: Dolls is better for everything else. `turn` 0 looks at us. He walks if he's got
## a speed, and it takes an again() every time to see it.
func person(who: Variant, x: float, y: float, turn := 0.0, k := 1.0) -> Person:
	var p := Person.make("doll", who if who is Dictionary else Dolls.him() if who == "Norb" else Dolls.dressed(who))
	put(p, floor_at(x, y), turn, p.scale.x * k)
	return p


func put(n: Node3D, at: Vector3, turn := 0.0, k := 1.0) -> Node3D:
	n.position = at + Vector3(0, HIGH, 0)
	n.rotation_degrees.y = turn
	n.scale = Vector3.ONE * k
	view.add_child(n)
	again()
	return n


## From closer up, with that dot of the picture in the middle of it.
func near(mid: Vector2, zoom: float) -> void:
	var cam: Camera3D = view.get_child(0)
	cam.size = size.y / per / zoom
	cam.position = Vector3(0, HIGH, 0) + cam.basis.x * ((mid.x - size.x / 2.0) / per) + cam.basis.y * ((edge - mid.y) / per) + cam.basis.z * 30.0
	again()


## Something in it isn't where it was.
func again() -> void: _due = 2


## Snow and rain stay off whatever's in a room, whatever they're doing to the town. In a street they don't, and what grows there turns
## with the season.
func _weather() -> void:
	var roofed := _dry or _on.has_meta("inside") and not _on.has_meta("outside")
	var out := not roofed and _on.has_meta("outside")
	if roofed == _roofed and out == _out and (not roofed and not out or _had == view.get_child_count()): return
	_roofed = roofed
	_out = out
	_had = view.get_child_count()
	for n: Node in view.find_children("*", "GeometryInstance3D", true, false):
		var it := n as GeometryInstance3D
		it.set_instance_shader_parameter("in_season", 0.0 if not out else 0.75 if _aloft else 1.0)
		if roofed or it.get_instance_shader_parameter("dry") == 1.0: it.set_instance_shader_parameter("dry", 1.0 if roofed else 0.0)


## Once a frame, however many times it's shown.
func _refresh() -> void:
	var now := Engine.get_process_frames()
	if now == _when: return
	_when = now
	if _due > 0: _weather()
	view.render_target_update_mode = SubViewport.UPDATE_ONCE if _due > 0 and DisplayServer.get_name() != "headless" else SubViewport.UPDATE_DISABLED
	_due = maxi(0, _due - 1)


## `at` is the corner of it.
func show(c: CanvasItem, at: Vector2) -> void:
	if not _drawn:
		_drawn = true
		var it := Kit.show(m.done())
		it.position.y = HIGH
		view.add_child(it)
	var want := Vector2i((size / 2.0 * c.get_global_transform_with_canvas().get_scale().y).clamp(Vector2(64, 32), Vector2(960, 540)))
	if view.size != want:
		view.size = want
		again()
	_refresh()
	Dolls.show(c, view, Rect2(at, size))


## One thing by itself, for a small game to put wherever it's got to: stand() is where its feet go. It's only drawn the once, however far
## it goes. No smaller than 130 by 70.
static func alone(c: CanvasItem, n: Node3D, size_ := Vector2(160, 160), o := {}) -> Scenery:
	var all := Scenery.new(c, size_, size_.y - 10.0, {"clear": true, "tilt": 10.0}.merged(o, true))
	all.put(n, all.floor_at(size_.x / 2.0, size_.y - 10.0))
	return all


## And nothing of it sticks out of "clip".
func stand(c: CanvasItem, foot: Vector2, clip := Rect2(), tint := Color.WHITE) -> void:
	var all := Rect2(foot - Vector2(size.x / 2.0, size.y - 10.0), size)
	if (not clip.has_area() or clip.encloses(all)) and tint == Color.WHITE or not _drawn: return show(c, all.position)
	var seen := all.intersection(clip) if clip.has_area() else all
	if not seen.has_area(): return
	var k := Vector2(view.size) / size
	_refresh()
	c.draw_texture_rect_region(view.get_meta("pic"), seen, Rect2((seen.position - all.position) * k, seen.size * k), tint)


## The same, turned around "at", which is where its feet would be if "foot" were nothing. "inside" isn't turned: it's the picture it's in.
func turned(c: CanvasItem, at: Vector2, how: float, foot: Vector2, inside: Rect2, k := 1.0) -> void:
	if not _drawn: show(c, Vector2(-9000, 0))
	_refresh()
	var all := Rect2(foot - Vector2(size.x / 2.0, size.y - 10.0), size)
	var back := Transform2D(how, Vector2.ONE * k, 0.0, at).affine_inverse()
	var box := func(r: Rect2) -> PackedVector2Array: return PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)])
	c.draw_set_transform(at, how, Vector2.ONE * k)
	for p: PackedVector2Array in Geometry2D.intersect_polygons(box.call(all), back * (box.call(inside) as PackedVector2Array)):
		var on := PackedVector2Array()
		for q in p: on.append((q - all.position) / all.size)
		c.draw_colored_polygon(p, Color.WHITE, on, view.get_meta("pic"))
	c.draw_set_transform(Vector2.ZERO)


## Standing on something, or up in the air: it's above that dot of the floor, by this many dots of the picture.
func over(x: float, y: float, foot: float) -> Vector3:
	return floor_at(x, foot) + Vector3(0, (foot - y) / per / cos(deg_to_rad(tilt)), 0)


## Outdoors, right at the back of it: the sun, or a barn.
func far_at(x: float, y: float, far: float) -> Vector3: return wall_at(x, y, -far)


## Downtown, along the back of it: shops, and the sidewalk in front of them. Below "road", if there is one, there's the road.
func street(road := 0.0, tall := 2.9, lit := false) -> Scenery:
	_on.set_meta("outside", true)
	ground(Looker.ground(Color("a8a294")), 13)
	if road > 0.0:
		var a := floor_at(0, road).z
		m.box(Vector3(0, 0.01, a + 10.0), Vector3(size.x / per + 0.4, 0.04, 20.0), Looker.ground(Color("5a5a62"), 0.7), 7)
		m.box(Vector3(0, 0.03, a), Vector3(size.x / per + 0.4, 0.08, 0.14), Color("c4beb0"))
	var x := -size.x / per / 2.0 - 0.6
	var i := 0
	while x < size.x / per / 2.0:
		var w: float = [2.7, 2.3, 3.0, 2.5][i % 4]
		put(shop(w - 0.08, tall * [1.0, 0.78, 0.92, 0.72, 1.06][i % 5], [Color("a4563e"), Color("7a8a94"), Color("b89a6a"), Color("8a6a7a"), Color("6e8468")][i % 5], [Color("3a7a5a"), Color("b8423a"), Color("3a5a8a"), Color("c8923a")][i % 4], lit), Vector3(x + w / 2.0, 0, 0))
		x += w
		i += 1
	return self


## A row of houses, a street's width away, and grass in front of them.
func homes(first := 0, lit := false) -> Scenery:
	ground(Looker.ground(Color("6f9350")), 6, 1.5)
	var x := -size.x / per / 2.0 + 0.9
	var i := first
	while x < size.x / per / 2.0 + 0.6:
		put(house(2.3, [1.5, 1.8, 1.6][i % 3], [Color("d8c09a"), Color("a8b8a8"), Color("c8a8a0"), Color("9ab0c4"), Color("e0d4b8")][i % 5], [Color("8a4a3a"), Color("5a5a68"), Color("6a5040")][i % 3], lit), Vector3(x, 0, -0.4))
		put(Kit.prop("bush"), Vector3(x + 1.5, 0, -0.5), i * 50.0, 0.8)
		x += 3.0
		i += 1
	return self


## A cow, with her head on a node of its own ("head"), so that it can go where it likes. She looks out at us.
static func cow(hide: Color, spots: Color, half := false) -> Node3D:
	var b := Kit.Mesher.new()
	b.soft(Vector3(0, 0.92, -0.1 if half else 0.0), Vector3(0.7, 0.74, 0.9 if half else 1.45), 0.26, hide, 15 if half else 0)
	for q: Array in [[0.2, 1.05, 0.5, 0.16], [-0.24, 0.8, 0.55, 0.14], [0.31, 0.95, 0.1, 0.17], [0.31, 1.1, -0.45, 0.13], [-0.31, 0.95, 0.05, 0.18], [-0.31, 0.85, -0.5, 0.13]]:
		if half and q[2] < 0.3: continue
		var flat := absf(q[0]) < 0.3
		b.ball(Vector3(q[0], q[1], (0.3 if half else 0.68) if flat else q[2]), Vector3(q[3], q[3], 0.06) if flat else Vector3(0.06, q[3], q[3] * 1.2), spots)
	if half: # somebody's legs
		for x: float in [-0.17, 0.17]:
			b.cyl(Vector3(x, 0.0, 0.1), 0.07, 0.08, 0.6, Color("ecc4aa")).box(Vector3(x, 0.16, 0.1), Vector3(0.17, 0.2, 0.17), Color("f0ece4"))
			b.soft(Vector3(x, 0.05, 0.16), Vector3(0.17, 0.09, 0.32), 0.03, Color("6a4a30"))
	else:
		for x: float in [-0.23, 0.23]:
			for z: float in [-0.5, 0.5]: b.box(Vector3(x, 0.3, z), Vector3(0.16, 0.62, 0.16), hide.darkened(0.12)).box(Vector3(x, 0.05, z), Vector3(0.17, 0.1, 0.18), Color("2a2624"))
		b.bar(Vector3(0, 1.15, -0.72), Vector3(0.05, 0.55, -0.82), 0.025, hide.darkened(0.2))
	var all := Kit.show(b.done())
	var h := Kit.Mesher.new()
	h.soft(Vector3(0, 0.12, 0.12), Vector3(0.42, 0.48, 0.42), 0.15, hide)
	h.ball(Vector3(0.12, 0.2, 0.31), Vector3(0.12, 0.13, 0.05), spots)
	h.soft(Vector3(0, -0.02, 0.36), Vector3(0.35, 0.25, 0.22), 0.09, Color("e0a8a0"))
	for x: float in [-1.0, 1.0]:
		h.ball(Vector3(x * 0.12, 0.2, 0.33), Vector3(0.075, 0.08, 0.05), Color("fbfaf4")).ball(Vector3(x * 0.12, 0.19, 0.375), Vector3(0.038, 0.042, 0.02), Color("1c1818"))
		h.ball(Vector3(x * 0.31, 0.22, 0.05), Vector3(0.15, 0.06, 0.08), hide.darkened(0.2))
		h.bar(Vector3(x * 0.14, 0.32, 0.08), Vector3(x * 0.21, 0.5, 0.1), 0.035, Color("d8d0b0"), 0, 0, 6, 0.015)
		h.ball(Vector3(x * 0.07, 0.0, 0.47), Vector3(0.024, 0.03, 0.015), Color("7a4a44"))
	h.bar(Vector3(-0.07, -0.09, 0.455), Vector3(0.07, -0.09, 0.455), 0.012, Color("7a4a44"))
	if half: # his own glasses, and his own beard
		for x: float in [-0.12, 0.12]:
			for i in 12: h.bar(Vector3(x + cos(i * TAU / 12) * 0.1, 0.2 + sin(i * TAU / 12) * 0.1, 0.4), Vector3(x + cos((i + 1) * TAU / 12) * 0.1, 0.2 + sin((i + 1) * TAU / 12) * 0.1, 0.4), 0.016, Color("20202a"), 0, 0, 4)
		h.soft(Vector3(0, -0.2, 0.26), Vector3(0.3, 0.2, 0.2), 0.08, Color("6a4a2c"))
	var head := Kit.show(h.done())
	head.name = "head"
	head.position = Vector3(0, 1.22, 0.3 if half else 0.72)
	all.add_child(head)
	return all


## A duck, sitting on the water.
static func duck(body: Color, head: Color) -> Node3D:
	var b := Kit.Mesher.new()
	b.ball(Vector3(0, 0.1, 0), Vector3(0.17, 0.14, 0.3), body).ball(Vector3(0, 0.2, -0.28), Vector3(0.06, 0.06, 0.1), body.darkened(0.15))
	b.cyl(Vector3(0, 0.15, 0.2), 0.06, 0.055, 0.2, head).ball(Vector3(0, 0.42, 0.23), Vector3(0.1, 0.1, 0.12), head).soft(Vector3(0, 0.39, 0.38), Vector3(0.1, 0.04, 0.14), 0.015, Color("f0b03a"))
	for x: float in [-0.08, 0.08]: b.ball(Vector3(x, 0.45, 0.29), Vector3(0.02, 0.025, 0.025), Color("101010"))
	return Kit.show(b.done())


## A goose, from the side, going right. Its head's on "up" or on "low", which is how it goes when it means it, or it's looking
## at the ground, "down": show the one you want. Its feet are "a" and "b".
static func goose(sash: Color, words := "", cross := false) -> Node3D:
	var white := Color("f4f1e6")
	var beak := Color("e8902a")
	var b := Kit.Mesher.new()
	b.ball(Vector3(0, 0.36, 0), Vector3(0.36, 0.23, 0.22), white).bar(Vector3(-0.24, 0.42, 0), Vector3(-0.46, 0.56, 0), 0.13, white, 0, 0, 8, 0.03)
	for z: float in [-1.0, 1.0]: b.ball(Vector3(-0.06, 0.4, z * 0.17), Vector3(0.27, 0.15, 0.08), white.darkened(0.1))
	b.box(Vector3(0.02, 0.42, 0), Vector3(0.24, 0.3, 0.53), sash)
	var all := Kit.show(b.done())
	if words != "": all.add_child(Kit.label(Transform3D(Basis.IDENTITY, Vector3(0.02, 0.42, 0.275)), words, 0.24, Color.WHITE))
	for q: Array in [["up", Vector3(0.44, 0.88, 0)], ["low", Vector3(0.7, 0.54, 0)], ["down", Vector3(0.48, 0.12, 0)]]:
		var h := Kit.Mesher.new()
		var at: Vector3 = q[1]
		var mid := Vector3(0.36, 0.62, 0) if q[0] == "up" else Vector3(0.44, 0.52, 0)
		h.bar(Vector3(0.22, 0.42, 0), mid, 0.1, white, 0, 0, 8, 0.07).ball(mid, Vector3.ONE * 0.075, white).bar(mid, at, 0.07, white, 0, 0, 8, 0.06)
		h.ball(at, Vector3(0.13, 0.11, 0.1), white)
		var way := Vector3(0.24, -0.03, 0) if q[0] != "down" else Vector3(0.14, -0.14, 0)
		h.bar(at + way * 0.35 + Vector3(0, 0.02, 0), at + way + Vector3(0, 0.05 if cross else 0.0, 0), 0.05, beak, 0, 0, 6, 0.022)
		if cross: h.bar(at + way * 0.35 - Vector3(0, 0.03, 0), at + way - Vector3(0.02, 0.11, 0), 0.04, beak.darkened(0.15), 0, 0, 6, 0.018)
		h.ball(at + Vector3(0.05, 0.035, 0.085), Vector3(0.026, 0.03, 0.02), Color("1b1a1e") if not cross else Color("d82a1a"))
		if cross: h.bar(at + Vector3(-0.04, 0.12, 0.09), at + Vector3(0.11, 0.06, 0.09), 0.018, Color("1b1a1e"), 0, 0, 4)
		var head := Kit.show(h.done())
		head.name = q[0]
		head.visible = q[0] == "up"
		all.add_child(head)
	for x: float in [-1.0, 1.0]:
		var foot := Kit.show(Kit.Mesher.new().bar(Vector3.ZERO, Vector3(0, -0.2, 0), 0.025, beak, 0, 0, 5).box(Vector3(0.05, -0.2, 0), Vector3(0.15, 0.03, 0.11), beak).done())
		foot.name = "a" if x < 0 else "b"
		foot.position = Vector3(0.02, 0.215, x * 0.08)
		all.add_child(foot)
	return all


## A house for the far side of the road. It's this big, its door faces us, and its feet are at 0.
static func house(wide: float, tall: float, col: Color, roof: Color, lit := false) -> Node3D:
	var b := Kit.Mesher.new().box(Vector3(0, tall / 2.0, -0.5), Vector3(wide, tall, 1.0), col, 9)
	b.gable(Vector3(0, tall, -0.5), Vector3(wide + 0.24, tall * 0.62, 1.3), Looker.ground(roof, 0.9), 0 if Looker.white() else 3, col)
	b.box(Vector3(0, tall * 0.33, 0.01), Vector3(wide * 0.17, tall * 0.66, 0.04), roof.lerp(Color("a84a3a"), 0.4))
	for x: float in [-0.31, 0.31]:
		b.box(Vector3(x * wide, tall * 0.55, 0.01), Vector3(wide * 0.23, tall * 0.4, 0.03), Color("f0ece0"))
		b.box(Vector3(x * wide, tall * 0.55, 0.025), Vector3(wide * 0.18, tall * 0.32, 0.03), Color("ffd880") if lit else Color("4a6070"), 0, 0.7 if lit else 0.0)
	return Kit.show(b.done())


## And a shop, for downtown: brick, a window, and something over it to stand under.
static func shop(wide: float, tall: float, col: Color, awning: Color, lit := false) -> Node3D:
	var b := Kit.Mesher.new().box(Vector3(0, tall / 2.0, -0.5), Vector3(wide, tall, 1.0), col, 2)
	b.box(Vector3(0, tall, -0.48), Vector3(wide + 0.1, 0.14, 1.1), Looker.ground(col.darkened(0.3), 0.9))
	b.box(Vector3(-wide * 0.14, 0.72, 0.01), Vector3(wide * 0.58, 0.96, 0.05), Color("e8e0cc")).box(Vector3(-wide * 0.14, 0.72, 0.03), Vector3(wide * 0.58 - 0.1, 0.86, 0.05), Color("ffd880") if lit else Color("6a8a98"), 0, 0.6 if lit else 0.0)
	b.box(Vector3(wide * 0.33, 0.62, 0.01), Vector3(0.52, 1.24, 0.05), awning.darkened(0.3)).box(Vector3(wide * 0.33, 0.8, 0.03), Vector3(0.36, 0.6, 0.05), Color("6a8a98"))
	for i in 8:
		var x := (i - 3.5) * wide * 0.12
		var c := awning if i % 2 else Color("f0ece0")
		b.quad(Vector3(x - wide * 0.06, 1.28, 0.42), Vector3(x + wide * 0.06, 1.28, 0.42), Vector3(x + wide * 0.06, 1.56, 0.02), Vector3(x - wide * 0.06, 1.56, 0.02), c)
		b.box(Vector3(x, 1.22, 0.42), Vector3(wide * 0.12, 0.13, 0.02), c)
	if tall > 2.3:
		for x: float in [-0.28, 0.0, 0.28]:
			if tall > 2.1: b.box(Vector3(x * wide, (tall + 1.65) / 2.0, 0.01), Vector3(wide * 0.16, minf(0.62, tall - 1.95), 0.04), Color("e8e0cc")).box(Vector3(x * wide, (tall + 1.65) / 2.0, 0.03), Vector3(wide * 0.16 - 0.08, minf(0.62, tall - 1.95) - 0.08, 0.04), Color("4a6070"))
	return Kit.show(b.done())

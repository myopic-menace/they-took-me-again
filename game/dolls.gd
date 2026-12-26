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

static var _views := {} # which game -> {what they look like and do: [view, person, picture, where they last stood, when]}


## Somebody in a crowd. The same colors are always the same person.
static func stranger(top: Color, skin: Color, hair: Color, hat := "", legs := Color("33343e")) -> Dictionary:
	var n := absi(hash(top.to_html(false) + hair.to_html(false)))
	var l := {"skin": skin.to_html(false), "hair": hair.to_html(false), "hair_style": ["short", "neck", "bun", "messy", "long", "curl", "waves"][n % 7], "top": top.to_html(false),
		"legs": legs.to_html(false), "belly": [0.0, 0.3, 0.7, 0.0, 0.5][n / 7 % 5], "tall": [1.0, 0.95, 1.03, 0.98][n / 35 % 4]}
	if hat != "": l["hat"] = hat
	return l


## What Norb's got on at the moment, hat and all.
static func him() -> Dictionary: return UI.wearing() if Game.me and G.hero == "Norb" else Cast.NORB


## `who` is a name, or a look. In `o`, all optional: "face" (1.0 is to the right, -1.0 to the left, 0.0 is straight at us), "pose", "act" (person.gd's acting),
## "lids" and "lift" and "nod" (person.gd), "talk" (his mouth's going), "tip" (radians), "turn" (degrees, instead of face), "walk" (meters a second, or he works it
## out from where he was), "slot" (when two of the same person do different things).
static func draw(c: CanvasItem, who: Variant, foot: Vector2, k := 1.0, o := {}) -> void:
	var look: Dictionary = who if who is Dictionary else him() if who == "Norb" else Cast.look(who)
	var face: float = o.get("face", 0.0)
	var turn: float = o.get("turn", 38.0 * absf(face))
	var pose: String = o.get("pose", "stand")
	var mine: Dictionary = _of(c)
	var key := "%s %s %s" % [str(look).hash(), pose, o.get("slot", "")]
	var d: Array = mine.get(key, [])
	if d.is_empty():
		d = _make(c, look, pose)
		mine[key] = d
	var v: SubViewport = d[0]
	var p: Person = d[1]
	# two of the screen's dots to one of his, as it is outdoors
	var tall := int(clampf(snappedf(HIGH * UNIT * k / 2.0 * c.get_global_transform_with_canvas().get_scale().y, 24.0), 48.0, 480.0))
	if v.size.y != tall: v.size = Vector2i(roundi(tall * WIDE / HIGH), tall)
	p.rotation_degrees.y = turn
	p.lids = o.get("lids", -1.0)
	p.lift = o.get("lift", -1.0)
	p.nod = o.get("nod", 0.0)
	p.act = o.get("act", "")
	if o.get("talk", false): p.talking = 0.1
	var now := Engine.get_process_frames()
	if o.has("walk"): p.speed = o.walk
	elif now > d[4]:
		var dt: float = maxf(0.001, c.get_process_delta_time() * (now - int(d[4])))
		var went := absf(foot.x - float(d[3])) / (UNIT * k) / dt
		p.speed = lerpf(p.speed, 0.0 if went < 0.15 or went > 9.0 else clampf(went, 0.8, 3.2), 0.25)
	d[3] = foot.x
	d[4] = now
	v.render_target_update_mode = SubViewport.UPDATE_ONCE if DisplayServer.get_name() != "headless" else SubViewport.UPDATE_DISABLED
	var u := UNIT * k
	var was := Rect2(-WIDE / 2 * u, -(HIGH - LOW) * u, WIDE * u, HIGH * u)
	var tip: float = o.get("tip", 0.0)
	if face < 0.0: was = Rect2(was.position, Vector2(-was.size.x, was.size.y)) # the other way round
	if tip == 0.0:
		was.position += foot
		c.draw_texture_rect(d[2], was, false)
	else:
		var at := PackedVector2Array()
		for q: Vector2 in [Vector2(-1, 0), Vector2(1, 0), Vector2(1, 1), Vector2(-1, 1)]:
			at.append(foot + Vector2(q.x * WIDE / 2 * u, -(HIGH - LOW) * u + q.y * HIGH * u).rotated(tip))
		var flip := face < 0.0
		c.draw_polygon(at, PackedColorArray([Color.WHITE]), PackedVector2Array([Vector2(int(flip), 0), Vector2(int(not flip), 0), Vector2(int(not flip), 1), Vector2(int(flip), 1)]), d[2])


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
		for i: int in _views.keys(): if not is_instance_id_valid(i): _views.erase(i)
		_views[id] = {}
	return _views[id]


static func _make(c: CanvasItem, look: Dictionary, pose: String) -> Array:
	var v := SubViewport.new()
	v.size = Vector2i(10, 10)
	v.own_world_3d = true
	v.transparent_bg = true
	var cam := Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.size = HIGH
	v.add_child(cam)
	var mid := Vector3(0, 1000.0 + HIGH / 2 - LOW, 0)
	cam.look_at_from_position(mid + Vector3(0, 0.6, 6), mid)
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
	return [v, p, _dots(v), 0.0, Engine.get_process_frames()]

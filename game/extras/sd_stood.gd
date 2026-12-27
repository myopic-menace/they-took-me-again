class_name SdStood
extends RefCounted
## Where She Stood. Five photographs of Pudding Falls that Clement's wife took, and he wants to know what of. Each one's taken from the real
## town, as it stands, so it can be lined up: Norb goes and stands where she stood. And there's the same small man in every one of them.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_stood"): done (how many he's stood in), k. The one he's carrying is up in the corner while he's out.

const SIDE := {"id": "sd_stood", "n": 6.8, "title": "Where She Stood", "sticker": "eye",
	"lead": "Five photographs. She took them, and she never said what they were of. Her husband wants to know. So I've got to stand where she stood.",
	"truth": "I thought she was taking pictures of the town. The town just kept getting in the way."}
const HIM := "Clement Abernathy"
const NAMES := {HIM: "e8d0a0"}
const LOOKS := {HIM: {"skin": "c08a66", "hair": "c4beb4", "hair_style": "messy", "beard": "tache", "top": "7a6a8a", "coat": "a88a60", "legs": "5a5448", "tall": 0.97}}
const FACTS := ["In every photograph ever taken, there's somebody missing. It's whoever's HOLDING it.", "Old cameras took so long that people had to hold still for a minute. That's why nobody's smiling. They're CONCENTRATING."]
## Where the camera was, what it's pointed at, where he's standing, what's on the back, and what Norb makes of it.
const SHOTS := [
	{"from": [96.5, 45.6], "to": [96.5, 29.5], "him": [92.2, 31.0], "back": "\"The square. Sunday.\"", "says": [["Norb", "It lines up. The statue, and the lamp, and the curb. She was standing right here."], ["Norb", "There's a man in it, by the statue. He's got an umbrella. Somebody's painted it yellow."], ["Norb", "He's not reading. He's not eating. He's just STANDING there. I know a lookout when I see one. I AM one."]]},
	{"from": [148.0, 99.6], "to": [148.0, 84.0], "him": [143.6, 90.6], "back": "\"City Hall. He's gone on ahead.\"", "says": [["Norb", "City Hall. Dead center. And there's a man with a yellow umbrella."], ["Norb", "It isn't even raining. So what's it for?"], ["Norb", "And look at his shoes. They're drier than the last one's. This isn't the same man. There's TWO of them."]]},
	{"from": [274.5, 128.0], "to": [274.5, 114.0], "him": [277.6, 119.6], "back": "\"Waiting for the 9.\"", "says": [["Norb", "The bus station. There's ANOTHER one. That's three. Three men, one hat size, and they bought the umbrellas in BULK."], ["Norb", "One on the square, one on City Hall, one on the buses. That's every way out of town."], ["Norb", "It's a network. And one woman with a camera was the only person who knew. ...I've got to be careful how I tell her husband."]]},
	{"from": [-102.0, 129.0], "to": [-102.0, 112.0], "him": [-98.9, 121.4], "back": "\"First day. His, not theirs.\"", "says": [["Norb", "The elementary school. \"First day. His, not theirs.\" That's number four. And he's new."], ["Norb", "He's got a lunch box. His tie's crooked. He's looking at the gate like it's going to go off."], ["Norb", "They're training them here. They've got a whole intake. Somebody packed him a sandwich."], ["Norb", "...Who packs a sandwich for a spy?"]]},
	{"from": [8.6, 45.8], "to": [8.6, 32.0], "him": [11.9, 36.6], "back": "\"Nice house. He says one day.\"", "says": [["Norb", "That's..."], ["Norb", "That's MY house."], ["Norb", "Number five's got my address. He's right by the mailbox. \"He says one day.\" One day WHAT?"], ["Norb", "He's smiling at it. Nobody casing a house looks at the CURTAINS like that."], ["Norb", "\"HE says one day.\" Not \"they\". And the tie's crooked in this one, too. It's crooked the same way."], ["Norb", "...Oh, no."], ["Norb", "There's only ONE of him. And he isn't following anybody. She's the one with the camera."]]},
]
const NEAR := 2.2
const AFTER := [
	[[HIM, "I've put them up in the hall. In order. I go for a walk every morning, and I don't get wet."]],
	[["Norb", "Did you ever get the house?"], [HIM, "We got a smaller one. She said the other had too much roof."], ["Norb", "It does. It leaks."], [HIM, "She'd have liked to know that."]],
	[[HIM, "Would you take one of me, young man? With the umbrella?"], ["Norb", "Right in the middle?"], [HIM, "A little to the side. She'd say I was in the way of the tree."], ["...", "(Click.)"], ["Norb", "It's mostly thumb."], [HIM, "Hers were, too, till about 1960."]],
]

static var _prints := {} # {which: its picture}, made from the town when it's first wanted
static var _at_work := false
static var _corner: Control


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func done() -> int: return int(sub().get("done", 0))
static func v(q: Array) -> Vector3: return Vector3(q[0], 0, q[1])
static func out() -> bool: return Sides.on(SIDE.id) and done() < SHOTS.size()


static func can(p: Place) -> bool:
	if p.key != "pudding" or not p.has_meta("parks") or not p.has_meta("civic") or not p.things.has("statue") or not p.things.has("pk_sit_small"): return false
	if not ["hall", "bus", "elem"].all(func(k: String) -> bool: return p.get_meta("civic").has(k)): return false
	return SHOTS.all(func(q: Dictionary) -> bool: return p.nearest_free(v(q.from)).distance_to(v(q.from)) < 1.5)


static func note() -> Dictionary:
	if done() == SHOTS.size(): return {"hint": "That's all five. Clement's on the bench, in Pocket Park. I've got to tell him who it is.", "at": "@" + HIM}
	return {"hint": "It's up in the corner. On the back, it says %s Find where she was standing, face the way she did, and hold it up." % SHOTS[done()].back}


static func got() -> Array:
	var l: Array = []
	for i in done(): l.append("%s %s" % [SHOTS[i].back, ["One man, one yellow umbrella. A lookout.", "Man number two. Same umbrella. Drier shoes.", "Man number three. He's got the buses covered.", "Man number four. It's his first day. Somebody packed him a sandwich.", "It's my house. And it's all ONE man."][i]])
	if out(): l.append("%s I haven't found where that one was." % SHOTS[done()].back)
	return l


# ================================================================ out and about

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not p.things.has("pk_sit_small"): return
	if not p.folk.has(HIM):
		var b: Vector3 = p.things.pk_sit_small.at
		p.person(HIM, b.x + 0.45, b.z, 180, "sit")
		p.things["@" + HIM].reach = 1.8


static func tick(g: Game, _dt: float) -> void:
	var p := g.place
	var here := out() and p != null and p.key == "pudding" and G.hero == "Norb" and g.norb != null
	if not here:
		if _corner != null and is_instance_valid(_corner): _corner.visible = false
		return
	var i := done()
	if not _prints.has(i) and not _at_work and g.busy == 0: _take(g, i)
	var at := v(SHOTS[i].from)
	var by := (g.norb.position - at).length() < NEAR
	if by and not p.things.has("sd_here"):
		var n := Node3D.new()
		n.position = at
		p.add_child(n)
		p.add_thing("sd_here", n, "Right about here", "", 2.4)
		p.things.sd_here["free"] = true
	elif not by and p.things.has("sd_here"): p.remove("sd_here")
	if _corner == null or not is_instance_valid(_corner):
		_corner = Snap.new()
		g.ui.add_child(_corner)
		g.ui.move_child(_corner, 0)
	_corner.visible = g.busy == 0 and p.inside_house == "" and _prints.has(i) and (G.follow == SIDE.id or (g.norb.position - at).length() < 40.0)
	(_corner as Snap).show_(i)


static func verb(id: String) -> String: return "Hold up the photo" if id == "sd_here" else ""
static func wants(id: String) -> bool: return id == "@" + HIM and Sides.at(SIDE.id) == Sides.WAITING


static func use(s: Story, id: String) -> bool:
	if id == "sd_here": await _stand(s)
	elif id == "@" + HIM: await _clement(s)
	else: return false
	return true


static func _stand(s: Story) -> void:
	var g := s.g
	if not out(): return
	var i := done()
	g.lock()
	g.norb.position = g.place.nearest_free(v(SHOTS[i].from))
	g.norb.rotation.y = PI
	await g.play(Held.new({"i": i}))
	Sound.play("camera")
	await g.talk(SHOTS[i].says)
	sub()["done"] = i + 1
	g.place.remove("sd_here")
	g.loose()
	Sides.found(g, SIDE.id, "That's where she stood. %d of %d." % [done(), SHOTS.size()])


static func _clement(s: Story) -> void:
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk(AFTER[k % AFTER.size()])
	elif Sides.at(SIDE.id) != Sides.ON:
		await g.talk([[HIM, "Young man. Would you step a little to the left?"], ["Norb", "Why?"], [HIM, "You're in my light. I'm trying to look at a photograph."], ["Norb", "Of WHAT?"], [HIM, "That's just it. My wife took it. Estelle. She took hundreds. I've got five in my pocket, and I can't tell what a single one of them is of."],
			["Norb", "Didn't you ask her?"], [HIM, "I asked her why there weren't any of me. She'd say, \"I've got plenty of you.\" Then she'd laugh."], ["Norb", "There's something on the backs."], [HIM, "Oh, she wrote on everything. But there's a street, and there's a bit of sky, and my eyes aren't up to the rest."], ["Norb", "Then somebody's got to go and STAND there."], [HIM, "Would you? It's a lot of walking."], ["Norb", "Sir, this is what I'm for."]])
		Sides.begin(g, SIDE.id)
	elif out(): await g.talk([[HIM, "Any luck?"], ["Norb", ["I've only just started.", "There's a man in one. With an umbrella. It's probably nothing.", "There's TWO of them. In matching umbrellas. Did Estelle have any enemies?", "It's a network. Three men, that I know of. Sir, put the umbrella down slowly.", "There's a fourth. They've got a LUNCH program. Don't answer the door."][mini(done(), 4)]], [HIM, ["She'd have liked you. She liked a person who stood still.", "In this town? You'd be surprised how many there were.", "She wasn't fond of her hairdresser.", "I'm on a bench, son.", "I never do. It's generally for her."][mini(done(), 4)]]])
	else:
		g.lock()
		await g.talk([["Norb", "I had it down as five men, one umbrella supplier, and a TRAINING program."], [HIM, "My goodness. And is it?"], ["Norb", "It's one man. He's in all of them. He's never in the middle. He's got a crooked tie, and she's painted his umbrella yellow."], [HIM, "..."], [HIM, "It was black. The umbrella."], ["Norb", "She did it by hand. With a tiny brush."],
			[HIM, "I used to walk on ahead. I never could walk slowly. She'd call out, \"Wait there!\" and I'd stop, and I'd stand around. I thought she was fixing her shoe."],
			[HIM, "I asked her for forty years, why there weren't any of me."], ["Norb", "They're ALL of you. She just put some town behind it."], [HIM, "..."], [HIM, "\"I've got plenty of you.\""], ["Norb", "There's hundreds, you said."], [HIM, "There's hundreds."], [HIM, "Well. I'd better get my glasses."]])
		g.loose()
		Sides.finish(g, SIDE.id)
		Purse.earn(g, 15, "It's in an envelope. On the back, it says \"FOR FILM\".")


# ================================================================ taking them

## One photograph, from where she stood, with him put into it. The man isn't in the town for anybody else.
static func _take(g: Game, i: int) -> void:
	if DisplayServer.get_name() == "headless":
		_prints[i] = null
		return
	_at_work = true
	var q: Dictionary = SHOTS[i]
	var p := g.place
	var view := SubViewport.new()
	view.size = Vector2i(600, 400)
	view.world_3d = g.stage.view.find_world_3d()
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	var c := Camera3D.new()
	c.fov = 42.0
	c.near = 5.5 # whoever is walking past the camera is not in it
	c.far = 90.0
	c.environment = Environment.new()
	c.environment.background_mode = Environment.BG_COLOR
	c.environment.background_color = Color(0.86, 0.86, 0.86)
	c.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	c.environment.ambient_light_color = Color.WHITE
	c.environment.ambient_light_energy = 0.7
	view.add_child(c)
	g.add_child(view)
	c.look_at_from_position(v(q.from) + Vector3(0, 1.9, 0), v(q.to) + Vector3(0, 1.75, 0))
	c.current = true
	var man := Person.make("Clement", LOOKS[HIM].merged({"hair": "4a3a30"}, true))
	man.position = v(q.him)
	man.rotation.y = 0.3
	p.add_child(man)
	var um := Kit.prop("sd_umbrella", {})
	um.position = v(q.him) + Vector3(0.28, 0, 0.12)
	p.add_child(um)
	for n: Node in man.find_children("*", "VisualInstance3D", true, false) + um.find_children("*", "VisualInstance3D", true, false) + [um]:
		if n is VisualInstance3D: (n as VisualInstance3D).layers = 1 << 17
	g.stage.cam.set_cull_mask_value(18, false)
	var was := g.norb.visible
	for k in 3: await RenderingServer.frame_post_draw
	var im := view.get_texture().get_image()
	_prints[i] = ImageTexture.create_from_image(im) if im != null else null
	g.norb.visible = was
	view.queue_free()
	if is_instance_valid(man): man.queue_free()
	if is_instance_valid(um): um.queue_free()
	_at_work = false


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "sd_umbrella": return false
	m.size = Vector3.ZERO
	var c := Color("ff00ff") # painted in afterward: see TINT
	m.bar(Vector3(0, 0.95, 0), Vector3(0, 2.05, 0), 0.02, Color("3a3028"), 0, 0, 5)
	m.cyl(Vector3(0, 1.88, 0), 0.62, 0.05, 0.3, c, 0, 1.0, 10)
	return true


const TINT := "shader_type canvas_item;
void fragment() {
	vec3 c = texture(TEXTURE, UV).rgb;
	float hers = smoothstep(0.12, 0.3, min(c.r, c.b) - c.g);
	float l = pow(clamp(dot(c, vec3(0.3, 0.55, 0.15)) * 1.02, 0.0, 1.0), 1.15);
	float edge = smoothstep(0.86, 0.45, length((UV - 0.5) * vec2(1.0, 0.95)));
	vec3 old = mix(vec3(0.16, 0.10, 0.06), vec3(0.96, 0.88, 0.72), l) * mix(0.72, 1.0, edge);
	COLOR = vec4(mix(old, vec3(0.98, 0.80, 0.12), hers), 1.0);
}"

static var _sepia: ShaderMaterial

static func paper(i: int) -> TextureRect:
	if _sepia == null:
		_sepia = ShaderMaterial.new()
		_sepia.shader = Shader.new()
		_sepia.shader.code = TINT
	var t := TextureRect.new()
	t.texture = _prints.get(i)
	t.material = _sepia
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return t


## The one he's carrying, small, under the clock.
class Snap extends Control:
	const BIG := Vector2(270, 180)
	var i := -1
	var pic: TextureRect

	func _ready() -> void:
		set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func show_(n: int) -> void:
		if n == i and pic != null and pic.texture == SdStood._prints.get(n): return
		i = n
		if pic != null: pic.queue_free()
		pic = SdStood.paper(n)
		pic.position = Vector2(-BIG.x - 22, 56)
		pic.size = BIG
		add_child(pic)
		queue_redraw()

	func _draw() -> void:
		draw_rect(Rect2(Vector2(-BIG.x - 30, 48), BIG + Vector2(16, 34)), Color("f0e8d4"))
		draw_string(Kit.hand, Vector2(-BIG.x - 18, 56 + BIG.y + 19), (SdStood.SHOTS[maxi(i, 0)].back as String).replace("\"", ""), HORIZONTAL_ALIGNMENT_LEFT, BIG.x, 19, Color("4a3a2a"))


## And held up, as big as it goes.
class Held extends Mini:
	var i := 0

	func _init(o := {}) -> void:
		super(o)
		i = o.get("i", 0)

	func begin() -> void:
		var pic := SdStood.paper(i)
		pic.size = Vector2(570, 380)
		pic.position = Vector2(area.get_center().x - 285, area.position.y + 62)
		add_child(pic)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.4: return
		if pressed(e) or e.is_action_pressed("g_back"): end(1.0)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("WHERE SHE STOOD", "%s: put it down" % Controls.key("use"))
		draw_rect(Rect2(area.get_center().x - 295, area.position.y + 52, 590, 400), Color("f0e8d4"))
		middle(Vector2(area.get_center().x, area.position.y + 484), "On the back: " + SdStood.SHOTS[i].back, 27, UI.TEXT, Kit.hand)


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: where she stood, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3:
			for q: Dictionary in SHOTS: print("  from ", q.from, " free at ", p.nearest_free(v(q.from)))
			bad.call("somewhere she stood isn't on the map")
		print("ROBOT the photographs have to wait for the town")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	if p.path(g.norb.position, p.nearest_free(p.folk[HIM].position)).is_empty(): bad.call("he can't get to Clement")
	await s.use("@" + HIM)
	if not Sides.on(SIDE.id): bad.call("it doesn't begin")
	for i in SHOTS.size():
		await s.use("@" + HIM)
		tick(g, 0.1)
		if p.things.has("sd_here"): bad.call("he's there before he's gone anywhere")
		if p.path(g.norb.position, p.nearest_free(v(SHOTS[i].from))).is_empty(): bad.call("he can't walk to where she stood for %d" % i)
		if note().hint == "": bad.call("no hint")
		g.norb.position = p.nearest_free(v(SHOTS[i].from))
		tick(g, 0.1)
		if not p.things.has("sd_here"): return bad.call("he's standing there, and nothing happens")
		await s.use("sd_here")
		if done() != i + 1: bad.call("he's lost count")
		g.norb.position = p.nearest_free(p.folk[HIM].position)
	await s.use("@" + HIM)
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
	tick(g, 0.1)
	for i in AFTER.size() + 1: await s.use("@" + HIM)
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT five photographs of the same man")
	G.extra.erase("sides")
	_prints = {}

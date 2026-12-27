class_name Lens
extends RefCounted
## A zoom lens for the camera, from Circuit Barn. With it he can take a picture from much farther off, and of things that are too high up to
## get to. It's part of the camera, so it takes up no place of its own, and nobody holds on to it for him.
##
## A stop of a case that can't do without it has "snap": true and "zoom": where on it the thing is, [x, y, z] in meters. The sign's over it like any other,
## and if he hasn't got one he's told what's missing, where it is and what it costs. "small" is what he says when all he can see is a dot.

const ID := "lens" # in Gear.MORE, with its price
const AT := [113.5, 32.7] # by the window
const FAR := 2.4


static func has() -> bool: return Gear.has(ID)
## How many times farther off he can stand.
static func zoom() -> float: return FAR if has() else 1.0


## Whether this one's too far for the camera as it is. He's told, if so.
static func missing(g: Game, stop: Dictionary) -> bool:
	if not stop.has("zoom") or has(): return false
	if g.robot: # it's been to the store
		Gear.give(ID)
		return false
	if stop.has("small"): g.bark(stop.small)
	return not Gear.need(g, ID)


# ================================================================ at Circuit Barn

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or G.special != "" or G.chapter < 3 or p.things.has("ln_lens"): return
	p.put("ln_lens", AT[0], AT[1], 15, {"n": Gear.price(ID)}, {"id": "ln_lens", "name": "A zoom lens", "reach": 1.5})


static func verb(id: String) -> String:
	return "" if id != "ln_lens" else "Look at the other one" if has() else "A zoom lens: $%d" % Gear.price(ID)


static func use(s: Story, id: String) -> bool:
	if id != "ln_lens": return false
	var g := s.g
	if has():
		g.bark(Fresh.of(["Mine's better. Mine's pointing at things.", "I looked through this one at my one. It was looking back."]))
		return true
	var cost := Gear.price(ID)
	if await Shops.pick(g, ["Norb", "A zoom lens. It takes pictures of things that are a long way off, or a long way up."], ["Buy it: $%d%s" % [cost, Purse.short(cost)]], "(Leave it there)") < 0: return true
	if Purse.cash() < cost:
		Purse.want("A zoom lens", cost)
		Sound.play("bonk", -8.0)
		await g.talk([["Kiran", "It's $%d, man. You're, like, $%d away." % [cost, cost - Purse.cash()]], ["Norb", "I can SEE that. I don't even need the lens."]])
		return true
	Purse.spend(cost, "A zoom lens")
	Gear.give(ID)
	Sound.play("win")
	await g.talk([["Kiran", "Okay, so now you can stand way back."], ["Norb", "How far?"], ["Kiran", "Like, where people normally stand."], ["Norb", "..."], ["Norb", "I can see your pores, Kiran. They look worried."]])
	g.ui.toast("A zoom lens", Controls.words("{photo} works from much farther off now, and on things that are high up."), Color("e8c040"))
	G.save()
	return true


# ================================================================ a picture through it

## Straight in on something small and far away: the camera goes there for as long as the flash is white, and back again.
static func look(st: Stage, at: Vector3) -> Image:
	if DisplayServer.get_name() == "headless": return null
	var was := [st.cam.size, st.cam.position]
	st.set_process(false)
	st.cam.size = 1.9
	st.cam.position = at + st.cam.global_basis.z * 50.0
	for i in 3: await st.get_tree().process_frame
	var im := st.view.get_texture().get_image()
	st.cam.size = was[0]
	st.cam.position = was[1]
	st.set_process(true)
	if im == null or im.is_empty(): return null
	var s := Vector2i(mini(im.get_width(), roundi(im.get_height() * 1.25)), im.get_height())
	im = im.get_region(Rect2i((im.get_size() - s) / 2, s))
	if im.is_compressed(): im.decompress()
	im.convert(Image.FORMAT_RGB8)
	im.resize(520, 416, Image.INTERPOLATE_LANCZOS)
	return im


## The print, held up where he can see it, till whoever asked for it takes it away.
class Print extends Control:
	var id := ""
	var t := 0.0
	func _init(which: String) -> void:
		id = which
		mouse_filter = MOUSE_FILTER_IGNORE
		set_anchors_preset(PRESET_FULL_RECT)
	func _process(dt: float) -> void:
		t += dt
		queue_redraw()
	func _draw() -> void: Photos.card(self, Vector2(size.x / 2, size.y * 0.36), minf(420.0, size.x * 0.5) * smoothstep(0.0, 0.3, t), id, -0.03)


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "ln_lens": return false
	var cloth := Color("2a3a5a")
	m.size = Vector3(0.7, 1.0, 0.6)
	m.box(Vector3(0, 0.36, 0), Vector3(0.5, 0.72, 0.4), Color("6a4a30"), 1).box(Vector3(0, 0.74, 0), Vector3(0.66, 0.05, 0.54), cloth).box(Vector3(0, 0.62, 0.271), Vector3(0.66, 0.24, 0.012), cloth.darkened(0.12))
	m.box(Vector3(0, 0.62, 0.285), Vector3(0.34, 0.15, 0.01), Color("f4ecd4")).say(Vector3(0, 0.62, 0.295), Vector3.ZERO, "$%d" % int(o.get("n", 30)), 0.13, Color("2a2420"))
	var a := Vector3(-0.2, 0.86, 0.02)
	var way := Vector3(0.94, 0.22, 0.26).normalized()
	var dark := Color("2a2a2e")
	m.bar(a, a + way * 0.16, 0.085, dark, 0, 0.0, 16, 0.085).bar(a + way * 0.16, a + way * 0.2, 0.1, Color("8a929a"), 0, 0.0, 16, 0.1).bar(a + way * 0.2, a + way * 0.36, 0.095, dark, 0, 0.0, 16, 0.12)
	m.bar(a + way * 0.36, a + way * 0.42, 0.125, Color("c8a040"), 0, 0.0, 16, 0.13).bar(a + way * 0.42, a + way * 0.425, 0.11, Color("8ab8e8"), 0, 0.25, 16, 0.11)
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var s := g.story
	var need_ := func(ok: bool, what: String) -> void: if not ok: push_error("ROBOT FAILED: lens, " + what)
	G.extra.erase("gear")
	Extras.box("purse").clear()
	await g.go("pudding", "circuit")
	Extras.people(g.place)
	need_.call(g.place.things.has("ln_lens") and not has() and zoom() == 1.0, "it isn't there to buy")
	var to: Vector3 = g.place.things.ln_lens.at
	var way := g.place.path(g.norb.position, to)
	need_.call(not way.is_empty() and way[-1].distance_to(to) < 1.7, "he can't get to it")
	Extras.box("purse")["cash"] = Gear.price(ID) - 1
	s.right = 0
	await s.use("ln_lens")
	need_.call(not has() and Purse.saving() == ["A zoom lens", Gear.price(ID)], "sold for less than it costs")
	Extras.box("purse")["cash"] = Gear.price(ID)
	await s.use("ln_lens")
	need_.call(has() and Purse.cash() == 0 and zoom() == FAR, "it didn't get sold")
	await s.use("ln_lens")
	s.right = -1
	need_.call(Purse.cash() == 0 and g.busy == 0, "sold twice")
	print("LENS ok")

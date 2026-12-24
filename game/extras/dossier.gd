class_name Dossier
extends RefCounted
## The dossier. A page for everybody in town he's spoken to: their face, what they do, where they are, and what he's found out.
## It only ever shows what he knows by now, so it can't give anything away.
##
## Who there is, and what they do, is in folk.gd. What he has learned comes from every file with an about(who), see docs/extras.md.

const FOLK := "res://extras/folk.gd"
const NEWS := {"dossier": {"when": ["camera", 2], "say": ["I've started a DOSSIER", "Everybody I've met, and what I've got on them. Open The Files ({board}) and turn the page."], "c": "7ddc78"}}

## When the story introduces somebody. A save from before there was a dossier only has this to go by, and the cases.
const STORY := {"Mom": "wake", "Wanda": "pie", "Sheriff Buckley": "pie", "Mrs. Hendershot": "pants", "Kiran": "camera", "Regular Steve": "cf_show",
	"Gus": "cows_look", "The Mattress King": "beds", "The Mattress Queen": "beds", "Ms. Quill": "bp_ask", "Kevin": "moonpark", "Brad": "signs"}

static var _who := {}
static var faces := {} # the ones nobody has painted, once they've had their picture taken


static func box() -> Dictionary: return Extras.box("dossier")


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


## Everybody there could be a page on: {name: {job, at: [place, words], first}}
static func folk() -> Dictionary:
	if _who.is_empty() and ResourceLoader.exists(FOLK):
		_who = (load(FOLK) as GDScript).get_script_constant_map().get("WHO", {})
	return _who


static func on() -> bool: return G.hero == "Norb" and G.special == "" and not met().is_empty()


## Somebody has said something to him. "Mom, bowling" is still Mom.
static func heard(who: String) -> void:
	var n := who.get_slice(",", 0)
	if not folk().has(n) or G.hero != "Norb" or G.special != "" or Dreams.on != "" or G.place in ["quest", "dream", "noir", "sim"]: return
	if not sub("met").has(n): sub("met")[n] = 1


## Everybody he's met, in folk.gd's order.
static func met() -> Array:
	var have := {}
	for k: String in sub("met"): have[k] = 1
	for k: String in G.looked: # he's stopped and talked to them
		if k.begins_with("chat_"): have[k.substr(5, k.rfind("_") - 5)] = 1
		elif k.begins_with("w_"): have[k.substr(2)] = 1
	var s: Story = Game.me.story
	for k: String in STORY:
		if not Sandbox.on() and s.at_least(STORY[k]) and G.step_id != STORY[k]: have[k] = 1 # there's no story in the sandbox
	for c: Dictionary in Cases.LIST + Chores.LIST: # and they were in a case, as far as he's got with it
		var n := int(G.cases.get(c.id, 0))
		if n == 0: continue
		for i in (c.stops.size() if n < 0 else mini(n, c.stops.size())):
			var at := String(c.stops[i].get("at", ""))
			if at.begins_with("@"): have[at.substr(1).get_slice(",", 0)] = 1
			for l: Variant in c.stops[i].get("talk", []):
				if l is Array and l.size() > 1 and l[0] is String: have[(l[0] as String).get_slice(",", 0)] = 1
	return folk().keys().filter(func(k: String) -> bool: return have.has(k))


## What he's got on somebody by now, oldest first.
static func lines(who: String) -> Array:
	var l: Array = []
	for f: GDScript in Extras.having("about"):
		for t: Variant in f.about(who):
			if str(t) != "" and str(t) not in l: l.append(str(t))
	return l


## How many of those he hasn't read yet.
static func fresh(who: String, n: int) -> bool: return n > int(sub("read").get(who, 0))


static func left() -> Array:
	return [["People in town", met().size(), maxi(1, folk().size()), "Say hello to somebody I haven't got a page on.", "Talk to people. They KNOW things."]]


## He puts the folder down and goes to see them. They have to be about, or be somewhere he's been.
static func trip(who: String) -> Array:
	var g := Game.me
	if not g.shortcuts(): return []
	if g.place.folk.has(who): return [G.place, "@" + who]
	if G.place in Story.SPACE + ["ship"]: return []
	return g.story.trip_to(folk()[who].at[0], "@" + who) if folk()[who].has("at") else []


static func visit(way: Array) -> void:
	var g := Game.me
	if way[0] == G.place:
		await g.hurry(way[1])
		return
	await g.far(way[0], way[1])
	if not g.place.folk.has(way[1].substr(1)): g.bark(["Not here. That's SUSPICIOUS.", "They've gone OUT. They never said they were going out."].pick_random())


# ================================================================ the page

class Page extends Mini:
	const ACROSS := 4
	const ROWS := 3
	const CELL := Vector2(106, 142)
	var back := Callable()
	var who: Array = []
	var got := {} # name: what he's got on them
	var at_ := 0
	var top := 0 # the first row on the page
	var way: Array = [] # where he's off to, when it's shut
	var can := {} # name: how to get to them
	var sheet: Control
	var scroll := 0.0
	var tall := 0.0
	var shown_ := -1
	var booth: SubViewport
	var sitter := ""
	var wait := 0

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func begin() -> void:
		back = o.get("back", Callable())
		who = Dossier.met()
		var first: bool = Dossier.sub("read").is_empty() # he's known all this for ages
		for k: String in who:
			got[k] = Dossier.lines(k)
			if first: Dossier.sub("read")[k] = got[k].size()
		if o.get("who", "") in who: at_ = who.find(o.who)
		else: at_ = maxi(0, who.find(Dossier.box().get("last", "")))
		sheet = Control.new()
		sheet.clip_contents = true
		sheet.mouse_filter = Control.MOUSE_FILTER_IGNORE
		sheet.draw.connect(_page)
		sheet.draw.connect(func() -> void: trails_off(sheet, tall, scroll))
		add_child(sheet)

	func auto() -> void: end()

	func cell(i: int) -> Rect2:
		return Rect2(area.position + Vector2(18 + (i % ACROSS) * CELL.x, 62 + (i / ACROSS - top) * CELL.y), CELL - Vector2(8, 8))

	func on_page(i: int) -> bool: return i / ACROSS >= top and i / ACROSS < top + ROWS

	func step(dt: float) -> void:
		if who.is_empty(): return
		top = clampi(top, maxi(0, at_ / ACROSS - ROWS + 1), at_ / ACROSS)
		if shown_ != at_:
			shown_ = at_
			scroll = 0.0
			Dossier.box()["last"] = who[at_]
			if not can.has(who[at_]): can[who[at_]] = [] if back.is_valid() else Dossier.trip(who[at_])
		if t > 0.8: Dossier.sub("read")[who[at_]] = got[who[at_]].size()
		_slide((Input.get_action_strength("g_farther") - Input.get_action_strength("g_near")) * dt * 420.0)
		sheet.queue_redraw()
		_pictures()

	func _slide(d: float) -> void: scroll = clampf(scroll + d, 0.0, maxf(0.0, tall - sheet.size.y))

	func shut() -> void:
		Sound.play("pick", -10.0)
		if back.is_valid():
			ended = true
			back.call()
		else: end()

	func _input(e: InputEvent) -> void:
		if ended or get_index() != get_parent().get_child_count() - 1: return
		var n := who.size()
		if e.is_action_pressed("g_back") or e.is_action_pressed("g_board") or e.is_action_pressed("g_pause"): shut()
		elif not back.is_valid() and e.is_action_pressed("g_next"):
			flip = true
			end()
		elif n == 0: return
		elif e.is_action_pressed("g_right"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_left"): at_ = (at_ + n - 1) % n
		elif e.is_action_pressed("g_down"): at_ = at_ + ACROSS if at_ + ACROSS < n else n - 1 if at_ / ACROSS < (n - 1) / ACROSS else at_
		elif e.is_action_pressed("g_up"): at_ = at_ - ACROSS if at_ >= ACROSS else at_
		elif e.is_action_pressed("g_use"): go()
		elif e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_DOWN, MOUSE_BUTTON_WHEEL_UP]:
			var d := 1 if e.button_index == MOUSE_BUTTON_WHEEL_DOWN else -1
			if mouse_at(e).x > area.position.x + 446: _slide(44.0 * d)
			else: at_ = clampi(at_ + ACROSS * d, 0, n - 1)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in n:
				if on_page(i) and cell(i).has_point(mouse_at(e)): at_ = i
			if button().has_point(mouse_at(e)): go()
		else: return
		Game.me.get_viewport().set_input_as_handled()

	func button() -> Rect2: return Rect2(area.position + Vector2(468, 452), Vector2(380, 34))

	func go() -> void:
		way = can.get(who[at_], [])
		if way.is_empty(): return
		Sound.play("whoosh", -6.0)
		end()

	# ---------------------------------------------------------------- the pictures

	## The paintings are for the people who have one. The others sit for a photograph, one at a time, the ones on the page first.
	func _pictures() -> void:
		if DisplayServer.get_name() == "headless": return
		if sitter != "":
			wait -= 1
			if wait > 0: return
			var im := booth.get_texture().get_image()
			if im: Dossier.faces[sitter] = ImageTexture.create_from_image(im)
			booth.get_node("Seat").get_child(0).queue_free()
			sitter = ""
			return
		for i in who.size():
			if on_page(i) and face(who[i]) == null:
				_sit(who[i])
				return

	func face(k: String) -> Texture2D:
		if Dossier.faces.has(k): return Dossier.faces[k]
		var p := Art.face(k, Cast.look(k))
		if p: Dossier.faces[k] = p
		return p

	func _sit(k: String) -> void:
		if booth == null:
			booth = SubViewport.new()
			booth.size = Vector2i(128, 128)
			booth.own_world_3d = true
			add_child(booth)
			UI.light_face(booth)
			var seat := Node3D.new()
			seat.name = "Seat"
			seat.position.y = 1000.0
			booth.add_child(seat)
			var c := Camera3D.new()
			c.name = "Cam"
			c.projection = Camera3D.PROJECTION_ORTHOGONAL
			booth.add_child(c)
		var p := Person.make(k, Cast.look(k))
		var seat: Node3D = booth.get_node("Seat")
		seat.add_child(p)
		var y: float = (1.62 if not p.alien else 1.34) * p.tall
		var cam: Camera3D = booth.get_node("Cam")
		cam.size = 0.66 if not p.alien else 0.9
		cam.look_at_from_position(seat.position + Vector3(0.75, y + 0.16, 2.0), seat.position + Vector3(0, y - 0.02, 0))
		booth.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		sitter = k
		wait = 3

	func _photo(c: CanvasItem, k: String, r: Rect2) -> void:
		c.draw_rect(Rect2(r.position + Vector2(3, 4), r.size), Color(0, 0, 0, 0.35))
		c.draw_rect(r, Color("f1ead8"))
		var i := r.grow(-r.size.x * 0.05)
		c.draw_rect(i, Color("1d2628"))
		var f := face(k)
		if f: c.draw_texture_rect(f, i, false)

	# ---------------------------------------------------------------- what's on it

	func _draw() -> void:
		var turns := "" if back.is_valid() else "%s turns the page.   " % (Controls.key("next") if Controls.pad else "[%s]" % Controls.key("next"))
		var more := "" if tall <= sheet.size.y + 4.0 or who.is_empty() else "%s: %s.   " % [Controls.key("read"), "there's more" if scroll < tall - sheet.size.y - 2.0 else "back up"]
		frame("THE DOSSIER", "%s: look at somebody.   %s%s%s closes." % [Controls.key("move"), more, turns, Controls.key("back")])
		var words := "%d %s on file" % [who.size(), "person" if who.size() == 1 else "people"]
		text(Vector2(area.end.x - 24 - Kit.bold.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x, area.position.y + 38), words, 22, UI.AMBER, Kit.bold)
		if who.is_empty():
			middle(area.get_center(), "Nobody yet. I should go UPSTAIRS.", 26, UI.TEXT, Kit.hand)
			sheet.hide()
			return
		for i in who.size():
			if not on_page(i): continue
			var r := cell(i)
			var k: String = who[i]
			if i == at_:
				draw_rect(r.grow(3), Color("24352d"))
				draw_rect(r.grow(3), UI.GREEN, false, 3)
			_photo(self, k, Rect2(r.position + Vector2(4, 2), Vector2(90, 90)))
			var px := 19
			var l := _two(k, px, r.size.x)
			for j in l.size():
				var w := Kit.bold.get_string_size(l[j], HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
				text(Vector2(r.get_center().x - w / 2, r.position.y + 111 + j * 18), l[j], px, UI.TEXT if i == at_ else UI.TEXT.lerp(UI.DIM, 0.4), Kit.bold)
			if Dossier.fresh(k, got[k].size()): # something he hasn't read
				draw_circle(r.position + Vector2(90, 8), 9, Color("121416"))
				draw_circle(r.position + Vector2(90, 8), 7, UI.AMBER)
		var rows := ceili(who.size() / float(ACROSS))
		if rows > ROWS:
			var full := ROWS * CELL.y - 8
			draw_rect(Rect2(area.position + Vector2(442, 62), Vector2(4, full)), Color("24282c"))
			draw_rect(Rect2(area.position + Vector2(442, 62 + full * top / rows), Vector2(4, full * ROWS / rows)), UI.GREEN)
		var page := Rect2(area.position + Vector2(456, 60), Vector2(404, 432))
		draw_rect(Rect2(page.position + Vector2(5, 6), page.size), Color(0, 0, 0, 0.4))
		draw_rect(page, Color("efe8d2"))
		draw_rect(Rect2(page.position, Vector2(page.size.x, 6)), Color("d8bf8a"))
		var k: String = who[at_]
		var f: Dictionary = Dossier.folk()[k]
		var ink := Color("2a2420")
		_photo(self, k, Rect2(page.position + Vector2(16, 18), Vector2(112, 112)))
		draw_set_transform(page.position + Vector2(72, 16), -0.06)
		draw_rect(Rect2(-28, -8, 56, 16), Color("e8e0b0", 0.85)) # tape
		draw_set_transform(Vector2.ZERO)
		var x := page.position + Vector2(142, 0)
		var big := 30
		while big > 20 and Kit.title.get_string_size(k, HORIZONTAL_ALIGNMENT_LEFT, -1, big).x > 250: big -= 1
		text(x + Vector2(0, 44), k, big, ink, Kit.title)
		var job: String = f.get("job", "")
		var px_ := 21
		while px_ > 16 and Kit.bold.get_multiline_string_size(job, HORIZONTAL_ALIGNMENT_LEFT, 252, px_).y > Kit.bold.get_height(px_) * 2.5: px_ -= 1
		draw_multiline_string(Kit.bold, x + Vector2(0, 70), job, HORIZONTAL_ALIGNMENT_LEFT, 252, px_, 2, Color("a83028"))
		var under := 72 + Kit.bold.get_multiline_string_size(job, HORIZONTAL_ALIGNMENT_LEFT, 252, px_, 2).y
		if f.has("at"): draw_multiline_string(Kit.ui, x + Vector2(0, under), f.at[1], HORIZONTAL_ALIGNMENT_LEFT, 252, 20, 1, Color("4a443c"))
		var going: bool = not (can.get(k, []) as Array).is_empty()
		sheet.position = page.position + Vector2(0, 140)
		sheet.size = Vector2(page.size.x, 246 if going else 284)
		if going:
			draw_rect(button(), Color("3a6a3a"))
			middle(button().get_center() + Vector2(0, 8), "%s: go and see them" % Controls.key("use"), 21, Color("f4efdc"), Kit.bold)
		if tall > sheet.size.y + 4.0:
			draw_rect(Rect2(page.end.x - 6, sheet.position.y + scroll / tall * sheet.size.y, 4, sheet.size.y * sheet.size.y / tall), Color("a83028", 0.6))

	## A name, on one line if it fits and on two if it doesn't.
	func _two(k: String, px: int, wide: float) -> Array:
		if Kit.bold.get_string_size(k, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x <= wide or " " not in k: return [k]
		return [k.left(k.rfind(" ")), k.substr(k.rfind(" ") + 1)]

	func _page() -> void:
		var k: String = who[at_]
		var y := 4.0 - scroll
		var first: String = Dossier.folk()[k].get("first", "")
		if first != "": y = _para(y, first, Color("23407a"), 16, 372) + 10
		for s: String in got[k]:
			sheet.draw_circle(Vector2(24, y + 15), 4, Color("a83028"))
			y = _para(y, s, Color("2a2420"), 38, 350) + 7
		if got[k].is_empty(): y = _para(y, "That's all I've got. For NOW.", Color("8a8070"), 16, 372)
		tall = y + scroll + 6

	func _para(y: float, s: String, c: Color, x: float, wide: float) -> float:
		sheet.draw_multiline_string(Kit.hand, Vector2(x, y + Kit.hand.get_ascent(22)), s, HORIZONTAL_ALIGNMENT_LEFT, wide, 22, -1, c)
		return y + Kit.hand.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, wide, 22).y


# ================================================================ the robot

static func robot(g: Game) -> void:
	var was := G.looked.duplicate()
	var cases := G.cases.duplicate()
	for k: String in folk():
		var f: Dictionary = folk()[k]
		if str(f.get("job", "")) == "" or str(f.get("first", "")) == "": push_error("ROBOT FAILED: nothing on %s" % k)
		if not (Cast.LOOKS.has(k) or Extras.table("LOOKS").has(k)): push_error("ROBOT FAILED: no face for %s" % k)
	# a save from before the page: only what he'd done
	box().clear()
	G.looked.clear()
	G.cases.clear()
	g.story.jump("wake")
	if not met().is_empty(): push_error("ROBOT FAILED: he knows %s before he's got up" % [met()])
	heard("Wanda, 1989")
	heard("Somebody Nobody Knows")
	if met() != ["Wanda"]: push_error("ROBOT FAILED: he met Wanda, and has %s" % [met()])
	g.story.jump("after")
	G.looked["chat_Dot_2"] = 1
	for k: String in ["Mom", "Wanda", "Sheriff Buckley", "Mrs. Hendershot", "Kiran", "Dot"]:
		if k not in met(): push_error("ROBOT FAILED: he's forgotten %s" % k)
	G.looked = was
	G.cases = cases
	for k: String in folk(): sub("met")[k] = 1
	if met().size() != folk().size(): push_error("ROBOT FAILED: somebody's missing")
	for k: String in folk(): lines(k)
	await g.play(Page.new())
	# and he can go and see them, from here and from somewhere else
	await g.go("basement", "stairs")
	G.flags["been_pudding"] = true
	var way := trip("Wanda")
	if way != ["pudding", "@Wanda"]: push_error("ROBOT FAILED: no way to Wanda from the basement: %s" % [way])
	else:
		await visit(way)
		if G.place != "pudding" or g.place.folk.has("Wanda") and g.norb.position.distance_to(g.place.things["@Wanda"].at) > 6.0: push_error("ROBOT FAILED: he never got to Wanda")
	if g.busy != 0: push_error("ROBOT FAILED: something's still going on")

class_name UI
extends Control
## Panels, words and buttons over the world. Dark, square and a little grubby, like a survival game
## that takes itself more seriously than its hero deserves.

signal advanced
signal picked(i: int)

const BACK := Color(0.045, 0.045, 0.055, 0.9)
const LINE := Color(0.42, 0.42, 0.40, 0.75)
const TEXT := Color("e4e0d2")
const DIM := Color("9a978c")
const GREEN := Color("8affc8")
const AMBER := Color("ffc864")
const STREET := Color("ffb040") # the yellow arrow over something in the street, and the box that says what it is
## People who are things: [the prop, how high its face is, how much of it to show]
const FACES := {"Commander Biscuits": ["cat", 0.2, 0.62], "The Chair": ["rs_chair", 1.05, 1.15], "The Dragon (Norb)": ["rs_dragon", 2.4, 2.9], "The Tutorial": ["sm_tutor", 1.8, 1.9], "Maurice": ["t_maurice", 2.2, 2.9], "Deborah": ["t_spider", 1.35, 1.7], "Goose": ["goosemayor", 1.45, 0.62], "The Tender King": ["tenderking", 2.6, 2.3], "The Crumb": ["crumb", 0.5, 1.2], "The First Gnome": ["biggnome", 1.25, 1.5], "The Judge": ["hatjudge", 2.45, 2.8], "My Pants": ["pantspodium", 1.9, 1.5], "My Chair": ["gamechair", 0.9, 1.4]}
const NAMES := {"Commander Biscuits": "ffb060", "Judge Pike": "d8b878", "The Chair": "ffb070", "The Dragon (Norb)": "ff6a5a", "Skullcrusher": "ff9a6a", "Not The Sheriff": "a8a8c0", "The Tutorial": "ffd04a", "Blorb": "8affc8", "Norb, narrating": "c8c8c0", "Mom, singing": "ff5a5a", "Goose": "9ac0ff", "The Tender King": "ffc060", "The Judge": "ff9a8a", "The First Gnome": "ff9a7a", "Mom": "ff9ab8", "Mom, bowling": "ff9ab8", "Barb": "ff9ab8", "Little Norb": "8affc8", "Little Zib": "8ad8e8", "Dale, 1989": "e8c878", "Norb": "8affc8", "Sheriff Buckley": "e8c878", "Zib": "8ad8e8", "Blad": "ffb060", "Professor Gloob": "c8d0ff", "A human": "8affc8", "Glorna": "ffb0d0", "Plorb": "c8a8ff", "The Auditor": "ff8a7a", "Regular Steve": "d8c08a", "Cow 47": "e8e4d8", "Guard": "a0e0a8"}

var talk: PanelContainer
var talk_name: Label
var talk_text: Label
var talk_more: Label
var face: TextureRect
var choices: VBoxContainer
var sum := "" # what he has to spend, over the choices at a counter. Once, and then it's forgotten
var notes: PanelContainer # what he's got written down, while he's working out whose name to say
var goal_box: PanelContainer
var goal_label: Label
var goal_sub: Label
var prompt: PanelContainer
var prompt_label: Label
var about := Rect2() # what the prompt is about, on the screen, from the prompt down to the ground
var toasts: VBoxContainer
var _news_at := 0
var black: ColorRect
var card: VBoxContainer
var card_big: Label
var card_small: Label
var view: TextureRect # something to look at on the way
var view_dim: TextureRect
var _hat_view: SubViewport # whatever hat he's found, to go over the one in the painting
var _hat_on: TextureRect
var painted: TextureRect # his face, or hers, in paint
var _bob := 0.0
var _loud := 0.0 # how worked up this line is, from nothing to one
var _pop := 0.0
var moods: VBoxContainer
var hints: Label
var hint_box: PanelContainer # one button and a word, under his feet
var warning: Label
var clock: Label
var way_out: Label # what to press to leave a small game, for as long as there's one on
var over: Control # minigames and full screens live here
var barks: Array = []
var heads: Control ## the layer they're on. It goes away while there's a page to read
var caught: ProgressBar
var breath: ProgressBar # how much of a run he has left
var breath_label: Label
var caught_label: Label # what the red bar is, the first few times
var _face_view: SubViewport
var _face_root: Node3D
var _face_who := ""
var _face_person: Person
var _shown := 0.0
var _full := true
var _choice := 0
var _asking := false
var _arrow: Control
var speed := 46.0
var _breath := 0.0 # a stop at the end of a sentence
var _asked_at := 0
var _options: Array = []
var target_case: Variant = null # where the case he's tracking is
var case_tag: HBoxContainer
var case_label: Label
var case_sub: Label
var goal_tag: HBoxContainer
var second := false # the story is what he isn't tracking
var case_box: PanelContainer
var street_box: PanelContainer # see street()
var street_label: Label
var street_sub: Label
var walked := 0.0 # for how long he's been walking, which is when those two get out of the way
var _told := "" # what they said last
var target: Variant = null # where the goal is, on screen
var stage: Stage


static func box(c := BACK, line := LINE, pad := 12, edge := 1) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = c
	s.border_color = line
	s.set_border_width_all(edge)
	s.set_content_margin_all(pad)
	s.shadow_color = Color(0, 0, 0, 0.4)
	s.shadow_size = 6
	return s


static func words(t: String, px := 22, c := TEXT, f: Font = null) -> Label:
	var l := Label.new()
	l.text = t
	l.add_theme_font_override("font", f if f else Kit.ui)
	size_of(l, px)
	l.add_theme_color_override("font_color", c)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


## For what some missions keep in a corner: with large text all of it is drawn bigger, out from this point. The words in it
## are written with Kit.plain(), or they'd grow twice.
const CLOSER := 1.36

static func closer(c: CanvasItem, from: Vector2, k := CLOSER) -> void:
	if Settings.large: c.draw_set_transform(from * (1.0 - k), 0.0, Vector2.ONE * k)

## And how far down it comes then, if it starts at 48.
static func lower(y: float) -> float: return 48.0 + (y - 48.0) * CLOSER if Settings.large else y


## With large text, what's over the world grows a little more than the letters do: no page is there to fill the screen.
static func size_of(l: Control, px: int) -> void:
	l.set_meta("px", px)
	l.add_theme_font_size_override("font_size", roundi(px * 1.1) if Settings.large else px)


## Everything that's here all the time, for the size the text is now.
func _refit() -> void:
	var k := 1.25 if Settings.large else 1.0
	for l: Control in find_children("*", "Control", true, false):
		if l.has_meta("px"): size_of(l, l.get_meta("px"))
	for b: Control in [goal_box, case_box, street_box]: b.offset_right = 20 + 380 * k
	for l: Control in [goal_tag, goal_label]: l.custom_minimum_size.x = 380 * k - 24
	for l: Control in [case_tag, case_label, case_sub, street_label, street_sub]: l.custom_minimum_size.x = 380 * k - 18
	for b: Control in [goal_box, case_box, street_box]: b.set_deferred("size", Vector2.ZERO)
	clock.offset_left = -300 * k
	toasts.offset_right = 20 + 420 * k
	way_out.offset_left = -520 * k
	talk.offset_left = -520 if k == 1.0 else -620
	talk.offset_right = -talk.offset_left
	talk_text.custom_minimum_size.x = talk.offset_right * 2 - 260


static func panel(c := BACK, line := LINE, pad := 12) -> PanelContainer:
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", box(c, line, pad))
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE # a click on the words is a click like any other
	return p


func _init() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _place(c: Control, a: Array, o: Array) -> void:
	add_child(c)
	c.anchor_left = a[0]; c.anchor_top = a[1]; c.anchor_right = a[2]; c.anchor_bottom = a[3]
	c.offset_left = o[0]; c.offset_top = o[1]; c.offset_right = o[2]; c.offset_bottom = o[3]


func _ready() -> void:
	_arrow = Control.new()
	_arrow.set_anchors_preset(Control.PRESET_FULL_RECT)
	_arrow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_arrow.draw.connect(_draw_arrow)
	add_child(_arrow)
	# goal, top left
	goal_box = panel(Color(0.045, 0.045, 0.055, 0.78))
	_place(goal_box, [0, 0, 0, 0], [20, 18, 400, 0])
	var gv := VBoxContainer.new()
	gv.add_theme_constant_override("separation", 0)
	goal_box.add_child(gv)
	goal_label = words("", 22, TEXT, Kit.bold)
	goal_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	goal_label.custom_minimum_size.x = 356
	goal_sub = words("", 19, Color("b8b6aa"))
	goal_sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	goal_tag = _tag(356)
	gv.add_child(goal_tag)
	gv.add_child(goal_label)
	gv.add_child(goal_sub)
	goal_box.visible = false
	case_box = panel(Color(0.045, 0.045, 0.055, 0.78), Color(GREEN, 0.5), 9)
	_place(case_box, [0, 0, 0, 0], [20, 120, 400, 0])
	var cv := VBoxContainer.new()
	cv.add_theme_constant_override("separation", 0)
	case_box.add_child(cv)
	case_tag = _tag(362)
	case_label = words("", 22, TEXT, Kit.bold)
	case_sub = words("", 19, Color("b8b6aa"))
	for l: Label in [case_label, case_sub]:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.custom_minimum_size.x = 362
	for l: Control in [case_tag, case_label, case_sub]: cv.add_child(l)
	case_box.visible = false
	street_box = panel(Color(0.045, 0.045, 0.055, 0.86), Color(STREET, 0.8), 9)
	_place(street_box, [0, 0, 0, 0], [20, 18, 400, 0])
	var sv := VBoxContainer.new()
	sv.add_theme_constant_override("separation", 0)
	street_box.add_child(sv)
	street_label = words("", 22, STREET, Kit.bold)
	street_sub = words("", 19, TEXT)
	for l: Label in [street_label, street_sub]:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.custom_minimum_size.x = 362
		sv.add_child(l)
	street_box.visible = false
	# clock and moods, top right
	clock = words("", 26, AMBER, Kit.pc)
	clock.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9)) # amber on snow isn't a time, it's a rumor
	clock.add_theme_constant_override("outline_size", 7)
	clock.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_place(clock, [1, 0, 1, 0], [-300, 14, -22, 46])
	moods = VBoxContainer.new()
	moods.alignment = BoxContainer.ALIGNMENT_BEGIN
	moods.add_theme_constant_override("separation", 6)
	moods.grow_horizontal = Control.GROW_DIRECTION_BEGIN # the small print pushes it into the picture, not off the edge
	_place(moods, [1, 0, 1, 0], [-386, 54, -20, 400])
	warning = words("", 30, DIM)
	warning.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	warning.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9))
	warning.add_theme_constant_override("shadow_outline_size", 8)
	_place(warning, [0, 0, 1, 0], [0, 92, 0, 132])
	hint_box = panel(Color(0.045, 0.045, 0.055, 0.86), Color(GREEN, 0.5), 3)
	var round_: StyleBoxFlat = hint_box.get_theme_stylebox("panel")
	round_.set_corner_radius_all(24)
	round_.content_margin_left = 10
	round_.content_margin_right = 12
	hint_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hints = words("", 17, TEXT)
	hint_box.add_child(hints)
	add_child(hint_box)
	hint_box.modulate.a = 0.0
	prompt = panel(Color(0.03, 0.03, 0.04, 0.86), Color(0.54, 1.0, 0.78, 0.6), 4)
	prompt_label = words("", 17)
	prompt.add_child(prompt_label)
	add_child(prompt)
	prompt.visible = false
	toasts = VBoxContainer.new()
	toasts.alignment = BoxContainer.ALIGNMENT_END
	toasts.add_theme_constant_override("separation", 6)
	toasts.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_place(toasts, [0, 1, 0, 1], [20, -420, 440, -60])
	toasts.grow_vertical = Control.GROW_DIRECTION_BEGIN
	caught = ProgressBar.new()
	caught.show_percentage = false
	caught.max_value = 1.0
	caught.add_theme_stylebox_override("background", box(Color(0, 0, 0, 0.7), LINE, 0))
	caught.add_theme_stylebox_override("fill", box(Color("ff5a4a"), Color("ff5a4a"), 0, 0))
	_place(caught, [0.5, 0, 0.5, 0], [-110, 26, 110, 40])
	caught.visible = false
	breath = ProgressBar.new() # in the same place: when somebody's seen him, he isn't tired
	breath.show_percentage = false
	breath.max_value = 1.0
	breath.step = 0.0
	breath.add_theme_stylebox_override("background", box(Color(0, 0, 0, 0.7), LINE, 0))
	breath.add_theme_stylebox_override("fill", box(Color("9ad0ff"), Color("9ad0ff"), 0, 0))
	_place(breath, [0.5, 0, 0.5, 0], [-80, 28, 80, 38])
	breath.modulate.a = 0.0
	breath_label = words("Getting his breath back", 19, TEXT)
	breath_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	breath_label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
	breath_label.add_theme_constant_override("outline_size", 6)
	_place(breath_label, [0.5, 0, 0.5, 0], [-200, 40, 200, 66])
	breath_label.modulate.a = 0.0
	caught_label = words("Somebody's noticing him. Get out of sight", 19, TEXT)
	caught_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	caught_label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
	caught_label.add_theme_constant_override("outline_size", 6)
	_place(caught_label, [0.5, 0, 0.5, 0], [-240, 42, 240, 68])
	caught_label.visible = false
	heads = Control.new()
	heads.set_anchors_preset(Control.PRESET_FULL_RECT)
	heads.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(heads)
	move_child(heads, 1)
	over = Control.new()
	over.set_anchors_preset(Control.PRESET_FULL_RECT)
	over.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(over)
	way_out = words("", 20, TEXT.lerp(DIM, 0.4), Kit.bold)
	way_out.mouse_filter = Control.MOUSE_FILTER_IGNORE
	way_out.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	way_out.add_theme_constant_override("outline_size", 6)
	way_out.add_theme_color_override("font_outline_color", Color(0.04, 0.04, 0.05))
	_place(way_out, [1, 1, 1, 1], [-520, -34, -22, -6])
	way_out.visible = false
	black = ColorRect.new()
	black.color = Color(0, 0, 0, 0)
	black.set_anchors_preset(Control.PRESET_FULL_RECT)
	black.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(black)
	view = TextureRect.new()
	view.set_anchors_preset(Control.PRESET_FULL_RECT)
	view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	view.modulate.a = 0.0
	add_child(view)
	view_dim = TextureRect.new() # so the words can be read
	var g := Gradient.new()
	g.offsets = PackedFloat32Array([0.0, 0.42, 0.72, 1.0])
	g.colors = PackedColorArray([Color(0, 0, 0, 0), Color(0, 0, 0, 0), Color(0, 0, 0, 0.72), Color(0, 0, 0, 0.88)])
	var gt := GradientTexture2D.new()
	gt.gradient = g
	gt.width = 4
	gt.height = 256
	gt.fill_to = Vector2(0, 1)
	view_dim.texture = gt
	view_dim.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	view_dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	view_dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	view.add_child(view_dim)
	_make_talk()
	notes = panel(Color("efe8d2"), Color("8a7a58"), 14)
	notes.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(notes)
	notes.visible = false
	card = VBoxContainer.new()
	card.alignment = BoxContainer.ALIGNMENT_CENTER
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.set_anchors_preset(Control.PRESET_FULL_RECT)
	card_small = words("", 26, AMBER, Kit.pc)
	card_small.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	card_big = words("", 58, TEXT, Kit.title)
	card_big.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	card_big.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	card.add_child(card_small)
	card.add_child(card_big)
	card.modulate.a = 0
	add_child(card)
	_refit()
	Settings.changed.connect(_refit)


func _make_talk() -> void:
	talk = panel(Color(0.045, 0.045, 0.055, 0.94), LINE, 0)
	_place(talk, [0.5, 1, 0.5, 1], [-520, -236, 520, -44])
	talk.grow_vertical = Control.GROW_DIRECTION_BEGIN
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 0)
	talk.add_child(h)
	var fr := PanelContainer.new()
	fr.add_theme_stylebox_override("panel", box(Color("15181a"), LINE, 0))
	fr.custom_minimum_size = Vector2(190, 190)
	fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN # level with the name, however many answers there are
	h.add_child(fr)
	_face_view = SubViewport.new()
	_face_view.size = Vector2i(96, 96)
	_face_view.own_world_3d = true
	_face_view.render_target_update_mode = SubViewport.UPDATE_DISABLED
	add_child(_face_view)
	var c := Camera3D.new()
	c.projection = Camera3D.PROJECTION_ORTHOGONAL
	c.size = 0.66
	c.name = "Cam"
	_face_root = Node3D.new()
	_face_root.position.y = 1000.0
	_face_view.add_child(_face_root)
	_face_view.add_child(c)
	light_face(_face_view)
	face = TextureRect.new()
	face.texture = _face_view.get_texture()
	face.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	face.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	face.stretch_mode = TextureRect.STRETCH_SCALE
	fr.add_child(face)
	fr.clip_contents = true
	painted = TextureRect.new()
	painted.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	painted.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	painted.stretch_mode = TextureRect.STRETCH_SCALE
	fr.add_child(painted)
	_hat_shot()
	var m := MarginContainer.new()
	for k: String in ["margin_left", "margin_right"]:
		m.add_theme_constant_override(k, 22)
	m.add_theme_constant_override("margin_top", 12)
	m.add_theme_constant_override("margin_bottom", 12)
	m.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(m)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	m.add_child(v)
	talk_name = words("", 24, GREEN, Kit.bold)
	v.add_child(talk_name)
	talk_text = words("", 27)
	talk_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	talk_text.custom_minimum_size.x = 780
	talk_text.size_flags_vertical = Control.SIZE_EXPAND_FILL
	v.add_child(talk_text)
	choices = VBoxContainer.new()
	choices.add_theme_constant_override("separation", 3)
	v.add_child(choices)
	talk_more = words("", 19, DIM)
	talk_more.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	v.add_child(talk_more)
	talk.visible = false


## The light in the booth where faces have their picture taken.
static func light_face(v: SubViewport) -> void:
	var e := Environment.new()
	e.background_mode = Environment.BG_COLOR
	e.background_color = Color("1d2628")
	e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	e.ambient_light_color = Color("9ab0c0")
	e.ambient_light_energy = 0.7
	var we := WorldEnvironment.new()
	we.environment = e
	v.add_child(we)
	var s := DirectionalLight3D.new()
	s.rotation_degrees = Vector3(-32, 60, 0)
	s.light_color = Color("ffe4c0")
	s.light_energy = 1.5
	v.add_child(s)


# ---------------------------------------------------------------- talking

func _set_face(who: String) -> void:
	var here: Person = Game.me.place.folk.get(who) if Game.me.place else null # as they're dressed today
	var sig := who + str(wearing() if who == "Norb" else str(G.did("z_suited"))) + G.hero + ("quest" if G.place == "quest" else "") + (str(here.look.hash()) if here else "")
	if sig == _face_who:
		return
	_face_who = sig
	painted.texture = _painting(who, here)
	painted.visible = painted.texture != null
	_over_hat(who)
	for c in _face_root.get_children():
		c.queue_free()
	_face_person = null
	var cam: Camera3D = _face_view.get_node("Cam")
	var up := _face_root.position
	if FACES.has(who) or Extras.table("FACES").has(who):
		var f: Array = FACES.get(who, Extras.table("FACES").get(who))
		_face_root.add_child(Kit.prop(f[0], {}))
		cam.size = f[2]
		cam.look_at_from_position(up + Vector3(0.9, f[1] + 0.2, 4.5), up + Vector3(0, f[1], 0))
	elif who in ["Cow 47", "Cow 46"]:
		var n := Kit.prop("cow", {})
		_face_root.add_child(n)
		cam.size = 1.1
		cam.look_at_from_position(up + Vector3(1.1, 1.75, 3.2), up + Vector3(0, 1.22, 0.7))
	elif Cast.LOOKS.has(who) or Extras.table("LOOKS").has(who) or who == "Norb" or who.begins_with("Agent"):
		var l: Dictionary = wearing() if who == G.hero else here.look if here else Cast.look(who)
		_face_person = Person.make(who, l)
		_face_root.add_child(_face_person)
		var y: float = (1.62 if not _face_person.alien else 1.34) * _face_person.tall
		cam.size = (0.62 if not _face_person.alien else 0.86) * maxf(1.0, _face_person.tall) # the tall ones have got eyes up there too
		if int(l.get("eyes", 0)) > 2: y += 0.05 * _face_person.tall
		if l.has("cube"):
			cam.size = 1.7 * _face_person.tall
			y = 0.85 * _face_person.tall
		if l.has("sock"): cam.size = 1.0 * _face_person.tall
		cam.look_at_from_position(up + Vector3(0.75, y + 0.16, 2.0), up + Vector3(0, y - 0.02, 0))
	else: # a voice with no face: a speaker
		var m := Kit.Mesher.new()
		m.soft(Vector3(0, 0, 0), Vector3(0.44, 0.44, 0.2), 0.05, Color("4a5148"))
		for i in 5:
			m.box(Vector3(0, 0.12 - i * 0.06, 0.1), Vector3(0.28, 0.025, 0.02), Color("15181a"))
		m.ball(Vector3(0.15, -0.17, 0.1), Vector3(0.02, 0.02, 0.02), Color("ff5a4a"), 0, 2.0)
		_face_root.add_child(Kit.show(m.done()))
		cam.size = 0.6
		cam.look_at_from_position(up + Vector3(0.5, 0.3, 2.0), up + Vector3.ZERO)


## Capitals are shouting, and so is an exclamation mark. Trailing off is the other thing.
func _heat(text: String) -> float:
	if text == text.to_upper(): # that's just how he talks
		return 0.0
	var hot := 0.0
	for w in text.split(" "):
		if w.length() > 3 and w == w.to_upper() and w != w.to_lower(): hot += 0.4
	return clampf(hot + text.count("!") * 0.3 - (0.5 if text.begins_with("...") else 0.0), 0.0, 1.0)


## Hats that would slide down over his face, if nobody held them up.
const LIFT := {"petder": 0.04, "raccoonhat": 0.05, "colander": 0.045, "sp_nose": 0.05}


func _hat_shot() -> void:
	_hat_view = SubViewport.new()
	_hat_view.size = Vector2i(190, 190)
	_hat_view.own_world_3d = true
	_hat_view.transparent_bg = true
	_hat_view.render_target_update_mode = SubViewport.UPDATE_DISABLED
	add_child(_hat_view)
	var c := Camera3D.new()
	c.projection = Camera3D.PROJECTION_ORTHOGONAL
	c.size = 0.54
	c.look_at_from_position(Vector3(-0.75, 999.72, 2.0), Vector3(0, 1000.0, 0))
	c.h_offset = -0.008
	c.v_offset = -0.13
	_hat_view.add_child(c)
	var e := Environment.new()
	e.background_mode = Environment.BG_CLEAR_COLOR
	e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	e.ambient_light_color = Color("9ab0c0")
	e.ambient_light_energy = 0.9
	var we := WorldEnvironment.new()
	we.environment = e
	_hat_view.add_child(we)
	var s := DirectionalLight3D.new()
	s.rotation_degrees = Vector3(-32, 60, 0)
	s.light_color = Color("ffe4c0")
	s.light_energy = 1.5
	_hat_view.add_child(s)
	var n := Node3D.new()
	n.name = "Hat"
	n.position.y = 1000.0
	n.rotation_degrees = Vector3(0, 0, 8)
	n.scale = Vector3(1.04, 1.04, 1.04)
	_hat_view.add_child(n)
	_hat_on = TextureRect.new()
	_hat_on.texture = _hat_view.get_texture()
	_hat_on.set_anchors_preset(Control.PRESET_FULL_RECT)
	_hat_on.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_hat_on.stretch_mode = TextureRect.STRETCH_SCALE
	_hat_on.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	var cut := ShaderMaterial.new()
	cut.shader = load("res://shaders/hat.gdshader")
	_hat_on.material = cut
	painted.add_child(_hat_on)
	var head := MeshInstance3D.new() # so the back of the brim goes behind him
	var q := CylinderMesh.new()
	q.top_radius = 0.18
	q.bottom_radius = 0.18
	q.height = 0.6
	head.mesh = q
	var pink := StandardMaterial3D.new()
	pink.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	pink.albedo_color = Color(1, 0, 1)
	head.material_override = pink
	head.position = Vector3(0, 999.665, 0)
	_hat_view.add_child(head)


func _over_hat(who: String) -> void:
	var hat: String = wearing().get("hat", "") if who == "Norb" else ""
	_hat_on.visible = painted.visible and hat != "" and Art.norb(wearing()).ends_with("-bare")
	if not _hat_on.visible:
		return
	var n := _hat_view.get_node("Hat")
	for c in n.get_children(): c.queue_free()
	var p := Person.new()
	p.look = wearing()
	var m := Kit.Mesher.new()
	p._hat(m, hat, LIFT.get(hat, 0.0))
	p.free()
	n.add_child(Kit.show(m.done()))
	_hat_view.render_target_update_mode = SubViewport.UPDATE_ONCE


## What he's got on this minute, which isn't always what's his: there's the shower, and there's the suit he made.
static func wearing() -> Dictionary:
	var g := Game.me
	return g.norb.look if g and is_instance_valid(g.norb) and g.norb.who == G.hero and g.place and g.place.key == G.place else Game.norb_look()


## Everybody has one, whatever they've got on.
func _painting(who: String, here: Person) -> Texture2D:
	if who == "Norb":
		if G.place == "quest": return Art.face("The Stranger", {})
		return Art.face(who, wearing() if G.hero == "Norb" else Cast.NORB)
	if who == "Zib" and not G.did("z_suited") and G.hero == "Zib": return Art.face("Zib, as he comes", {})
	return Art.face(who, here.look if here else {})


const PACE := [30.0, 46.0, 80.0, 100000.0] # letters a second, by Settings.reading


func say(who: String, text: String, alias := "") -> void:
	speed = PACE[Settings.reading]
	_breath = 0.0
	talk.visible = true
	var told := who == "..." and text.begins_with("(") # that isn't anybody: it's what he sees
	painted.get_parent().visible = not told
	talk_name.visible = not told
	_set_face(who)
	_face_view.render_target_update_mode = SubViewport.UPDATE_DISABLED if painted.visible else SubViewport.UPDATE_ALWAYS
	talk_name.text = alias if alias != "" else "The mayor" if who == "Goose" else who.get_slice(",", 0)
	talk_name.add_theme_color_override("font_color", Color(NAMES.get(who, Extras.table("NAMES").get(who, "c8d0c8"))))
	talk_text.text = text
	Said.note("" if told else talk_name.text, text, Color(NAMES.get(who, "c8d0c8")))
	talk_text.visible_characters = 0
	_shown = 0.0
	_full = false
	_loud = _heat(text)
	_pop = 1.0
	for c in choices.get_children():
		c.queue_free()
	talk_more.text = ""
	if _face_person:
		_face_person.talking = 9.0


func finish_line() -> void:
	_full = true
	talk_text.visible_characters = -1
	if _face_person:
		_face_person.talking = 0.0
	if not _asking:
		talk_more.text = "%s  next" % Controls.key("use")


func line_done() -> bool:
	return _full


## `first` is the one that's picked out to begin with.
func ask(options: Array, first := 0) -> void:
	if not talk.visible and Engine.get_process_frames() - _hushed > 3: # it's not an answer to anybody, so nobody's last words are over it
		_set_face(G.hero)
		painted.get_parent().visible = true
		talk_name.text = ""
		talk_text.text = ""
	_asking = true
	_asked_at = Time.get_ticks_msec()
	_options = options
	talk.visible = true
	finish_line()
	talk_more.text = ""
	_choice = first
	for c in choices.get_children():
		c.queue_free()
	if sum != "":
		var l := Label.new()
		l.text = sum
		l.add_theme_font_override("font", Kit.ui)
		l.add_theme_color_override("font_color", DIM)
		size_of(l, 20)
		choices.add_child(l)
		sum = ""
	for i in options.size():
		var b := Button.new()
		b.text = str(options[i])
		if b.text.begins_with(Ways.RULE_OUT):
			b.set_meta("way", true)
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.focus_mode = Control.FOCUS_NONE
		b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		b.add_theme_font_override("font", Kit.ui)
		size_of(b, 24)
		# A new answer can appear under a parked pointer. Only deliberate motion takes the highlight.
		b.gui_input.connect(func(e: InputEvent) -> void:
			if e is InputEventMouseMotion and e.relative != Vector2.ZERO and _choice != i and not b.is_queued_for_deletion():
				_choice = i
				_mark())
		b.pressed.connect(func() -> void: if not _too_soon(): _pick(i))
		choices.add_child(b)
	_mark.call_deferred()


func _mark() -> void:
	var i := 0
	for b in choices.get_children():
		if b.is_queued_for_deletion() or not b is Button:
			continue
		var on := i == _choice
		var s := box(Color(0.54, 1.0, 0.78, 0.16) if on else Color(1, 1, 1, 0.04), GREEN if on else Color(1, 1, 1, 0.08), 6)
		s.content_margin_left = 14
		s.shadow_size = 0
		if b.has_meta("way"): # a gap over it, inside the button
			s.content_margin_top = s.get_margin(SIDE_BOTTOM) + 12
			s.expand_margin_top = -12
		for k: String in ["normal", "hover", "pressed", "focus"]:
			b.add_theme_stylebox_override(k, s)
		var way: bool = b.has_meta("way")
		b.add_theme_color_override("font_color", (Color("9ad0ff") if on else Color("7aa4c8")) if way else TEXT if on else DIM)
		b.add_theme_color_override("font_hover_color", Color("9ad0ff") if way else TEXT)
		i += 1


## He was still clicking through what they said. That's not an answer.
func _too_soon() -> bool:
	return Time.get_ticks_msec() - _asked_at < 350


func _pick(i: int) -> void:
	if not _asking:
		return
	notes.visible = false
	if i < _options.size(): Said.note("", "> " + str(_options[i]), DIM)
	_asking = false
	Sound.play("pick", -8.0)
	for c in choices.get_children():
		c.queue_free()
	picked.emit(i)


## What he's found out, off to the side for as long as he's being asked. `ringed` is one he ought to look at again.
func note(lines: Array, ringed := -1) -> void:
	for c in notes.get_children(): c.free()
	notes.visible = not lines.is_empty()
	if lines.is_empty(): return
	var v := VBoxContainer.new()
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_theme_constant_override("separation", 5)
	notes.add_child(v)
	v.add_child(words("WHAT I'VE GOT", 19, Color("a83028"), Kit.bold))
	for i in lines.size():
		var l := words(lines[i], 21, Color("23407a"), Kit.hand)
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.custom_minimum_size.x = 316
		l.add_theme_constant_override("line_spacing", -2)
		var p := PanelContainer.new()
		p.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var on := i == ringed
		var s := box(Color(0.66, 0.19, 0.16, 0.08) if on else Color.TRANSPARENT, Color("a83028") if on else Color.TRANSPARENT, 5, 2)
		s.shadow_size = 0
		if on: p.set_meta("ringed", true)
		p.add_theme_stylebox_override("panel", s)
		p.add_child(l)
		v.add_child(p)
	notes.reset_size()


var _hushed := -9 # the frame the box was last put away in


func hush() -> void:
	if talk.visible: _hushed = Engine.get_process_frames()
	talk.visible = false
	notes.visible = false
	_asking = false
	_face_view.render_target_update_mode = SubViewport.UPDATE_DISABLED


func handle(e: InputEvent) -> bool:
	if not talk.visible:
		return false
	if _asking:
		var n := _options.size()
		if n == 0:
			return true
		if e.is_action_pressed("g_down"):
			_choice = (_choice + 1) % n
			Sound.play("tick", -14.0)
		elif e.is_action_pressed("g_up"):
			_choice = (_choice + n - 1) % n
			Sound.play("tick", -14.0)
		elif e.is_action_pressed("g_use"):
			if not _too_soon(): _pick(_choice)
			return true
		elif e is InputEventKey and e.pressed and not e.echo and e.keycode >= KEY_1 and e.keycode < KEY_1 + mini(n, 9):
			if not _too_soon(): _pick(e.keycode - KEY_1)
			return true
		else:
			return true
		_mark()
		return true
	if e.is_action_pressed("g_use") or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT):
		if not _full:
			finish_line()
		else:
			advanced.emit()
	return true


# ---------------------------------------------------------------- the small things

func goal(text: String, sub := "") -> void:
	goal_box.visible = text != ""
	goal_label.text = text
	_goal_words = sub
	goal_sub.text = Controls.words(sub)
	goal_sub.visible = sub != "" and not second
	goal_box.size = Vector2.ZERO
	goal_box.set_deferred("size", Vector2.ZERO)


var _goal_words := "" # with the buttons still to be filled in
var _was_pad := false


## He's put the keyboard down, or picked it up.
func _buttons() -> void:
	if _was_pad == Controls.pad: return
	_was_pad = Controls.pad
	goal_sub.text = Controls.words(_goal_words)
	if talk_more.text != "": talk_more.text = "%s  next" % Controls.key("use")


## What sort of thing it is, and how to pick another, over the thing itself.
func _tag(wide: int) -> HBoxContainer:
	var h := HBoxContainer.new()
	h.custom_minimum_size.x = wide
	var a := words("", 18, GREEN, Kit.bold)
	a.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(a)
	h.add_child(words("", 18, TEXT))
	h.visible = false
	return h


func _say_tag(h: HBoxContainer, what: String, how: String) -> void:
	h.visible = what != ""
	h.get_child(0).text = what
	h.get_child(1).text = how


var alone := false # a scene that wants the screen to itself: nothing in the corner for as long as it's on


## What he's tracking goes on top, with the arrow. When that's a case, the story is one line under it.
func tracking(what: String, how: String, case: bool, story: bool) -> void:
	second = case
	if case: case_box.position.y = 18.0
	goal_box.visible = goal_label.text != "" and story
	_say_tag(case_tag, "TRACKING: " + what if case else "LATER" if what != "" else "", how if case or not goal_box.visible else "")
	_say_tag(goal_tag, "MAIN STORY" if case else "TRACKING: " + what if what != "" else "", "" if case else how)
	(goal_tag.get_child(0) as Label).add_theme_color_override("font_color", DIM if case else GREEN)
	size_of(goal_label, 19 if case else 22)
	goal_label.add_theme_color_override("font_color", Color("b8b6aa") if case else TEXT)
	goal_sub.visible = goal_sub.text != "" and not case
	goal_box.position.y = case_box.position.y + case_box.size.y + 8 if case else 18.0
	if not case: case_box.position.y = goal_box.position.y + goal_box.size.y + 8 if goal_box.visible else 18.0
	if alone:
		goal_box.visible = false
		case_box.visible = false


func case_line(text: String, sub: String) -> void:
	case_box.visible = text != ""
	if text == "":
		return
	case_label.text = text
	case_sub.text = sub
	case_sub.visible = sub != ""
	if case_box.size.y > case_box.get_combined_minimum_size().y:
		case_box.size.y = 0


## Something that's going on in the street, and what it wants of him, for as long as it's there. The yellow arrow's over it.
func street(text: String, sub: String) -> void:
	if text != "" and text != street_label.text: street_box.modulate.a = 0.0
	street_box.visible = text != ""
	if text == "": return
	street_label.text = text
	if street_sub.text != sub: street_sub.text = sub


## It goes under whatever else is in that corner, and up into the corner itself while that's out of the way.
func _street(dt: float) -> void:
	if not street_box.visible: return
	var y := 18.0
	for b: Control in [goal_box, case_box]:
		if b.visible and (b.modulate.a > 0.05 or walked <= 0.4): y = maxf(y, b.position.y + b.size.y + 8.0)
	if street_box.modulate.a <= 0.0: street_box.position.y = y
	street_box.position.y = move_toward(street_box.position.y, y, dt * 500.0)
	var hidden := over.get_child_count() > 0 or talk.visible
	street_box.modulate.a = 0.0 if hidden else maxf(0.02, move_toward(street_box.modulate.a, 1.0, dt * 4.0))
	if street_box.size.y > street_box.get_combined_minimum_size().y: street_box.size.y = 0


var _later: Array = [] # news there's no room for yet


## News, bottom left. A few at a time: the rest wait for theirs.
func toast(text: String, small := "", c := GREEN) -> void:
	_later.append([text, small, c])
	_next_news()


func _next_news() -> void:
	while not _later.is_empty() and toasts.get_child_count() < (2 if talk.visible else 3):
		if toasts.get_child_count() > 0 and Time.get_ticks_msec() < _news_at: return # one at a time, so each can be read
		_news_at = Time.get_ticks_msec() + 1500
		_show_news.callv(_later.pop_front())


func _show_news(text: String, small: String, c: Color) -> void:
	Said.note("Notice", text + (": " if small != "" and text[-1] not in ".!?" else " ") + small, c)
	var p := panel(Color(0.045, 0.045, 0.055, 0.88), c, 9)
	p.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 0)
	p.add_child(v)
	v.add_child(words(text, 22, c, Kit.bold))
	if small != "":
		var s := words(small, 19, TEXT)
		s.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		s.custom_minimum_size.x = 475 if Settings.large else 380
		v.add_child(s)
	toasts.add_child(p)
	p.modulate.a = 0
	var t := p.create_tween()
	t.tween_property(p, "modulate:a", 1.0, 0.2)
	t.tween_interval((2.6 + small.length() * 0.045) * linger())
	t.tween_property(p, "modulate:a", 0.0, 0.5)
	t.tween_callback(p.queue_free)


## Words over somebody's head, the way it is done when nobody else is listening.
func bark(who: Node3D, text: String, c := TEXT, lift := 2.05) -> void:
	for b: Array in barks:
		if b[0] == who:
			b[1].queue_free()
	barks = barks.filter(func(b: Array) -> bool: return b[0] != who)
	var l := words(text, 23, c)
	l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.92))
	l.add_theme_constant_override("outline_size", 7)
	l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.45)) # so it can be read over a white shop sign
	l.add_theme_constant_override("shadow_outline_size", 20)
	l.add_theme_constant_override("shadow_offset_x", 0)
	l.add_theme_constant_override("shadow_offset_y", 0)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	heads.add_child(l)
	var long := l.get_theme_font("font").get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, l.get_theme_font_size("font_size")).x + 12.0
	var most := 540.0 if Settings.large else 420.0
	l.custom_minimum_size.x = long if long <= most else minf(most, long / ceilf(long / (most - 20.0)) * 1.1 + 20.0) # lines about as long as each other, not one word left over
	barks.append([who, l, (1.6 + text.length() * 0.062) * linger(), lift])


## Nobody says two things at once: what was over their head goes when they start on a line of their own.
func unbark(who: Node3D) -> void:
	for b: Array in barks:
		if b[0] == who: b[2] = minf(b[2], 0.25)


## How long what isn't waited for stays up. Unhurried is for everything, not only for talks.
func linger() -> float: return 1.6 if Settings.reading == 0 else 1.0


func quiet() -> void:
	for b: Array in barks:
		b[1].queue_free()
	barks.clear()


var fading := 0.0 # where it's going
var _dimming: Tween
var _fades := 0 # how many there have been: only the last one says how dark it is

func fade(to: float, secs := 0.5, c := Color.BLACK) -> void:
	fading = to
	_fades += 1
	var mine := _fades
	black.color = Color(c, black.color.a)
	var t := create_tween()
	t.tween_method(func(a: float) -> void: if mine == _fades: black.color.a = a, black.color.a, to, secs)
	_dimming = t
	await t.finished


## Whether it's getting dark, or is: something's over, or he's on his way out.
func going_dark() -> bool:
	return fading > 0.9 and (_dimming != null and _dimming.is_running() or black.color.a > 0.9)


var carding := false # there's a card up, so it's dark on purpose

## A few words on black, or under a painting.
func title(small: String, big: String, secs := 2.6, over_ : Texture2D = null) -> void:
	secs *= linger()
	card_small.text = small
	card_big.text = big
	card.alignment = BoxContainer.ALIGNMENT_END if over_ else BoxContainer.ALIGNMENT_CENTER
	card.offset_bottom = -70.0 if over_ else 0.0
	if over_:
		look_at_view(over_, secs + 1.0)
	var t := create_tween()
	t.tween_property(card, "modulate:a", 1.0, 0.5)
	t.tween_interval(secs)
	t.tween_property(card, "modulate:a", 0.0, 0.5)
	carding = true
	await t.finished
	carding = false


## Shows a painting for a moment, drifting a little, on top of the black.
func look_at_view(pic: Texture2D, secs: float) -> void:
	view.texture = pic
	view.pivot_offset = size / 2
	view.scale = Vector2.ONE * 1.06
	var t := create_tween()
	t.tween_property(view, "modulate:a", 1.0, 0.35)
	t.parallel().tween_property(view, "scale", Vector2.ONE, maxf(0.35, secs - 0.4)) # it's all gone when secs are up
	t.tween_property(view, "modulate:a", 0.0, 0.4)
	await t.finished
	view.texture = null


## Only while he's used a fair bit of it. A few steps' run isn't worth a bar.
func show_breath(k: float, spent: bool, on: bool) -> void:
	var dt := get_process_delta_time()
	breath.value = k
	breath.self_modulate = Color("ffb0a0") if spent else Color.WHITE
	var up := on and (spent or k < 0.7 or breath.modulate.a > 0.0 and k < 0.99)
	breath.modulate.a = move_toward(breath.modulate.a, 1.0 if up else 0.0, dt * 4.0)
	var new := up and not spent and not Hints.knows("breath") # what the blue bar is, the first few times
	if on and spent: breath_label.text = "Getting his breath back"
	elif new: breath_label.text = "How far he can still run"
	breath_label.modulate.a = move_toward(breath_label.modulate.a, 1.0 if on and (spent or new) else 0.0, dt * 5.0)
	if up: _puffed = true
	elif _puffed:
		_puffed = false
		if on: Hints.used("breath")


var _puffed := false


## How close somebody is to catching him, from 0 to 1.
func show_caught(k: float) -> void:
	if caught.visible and k <= 0.02: Hints.used("caught")
	caught.visible = k > 0.02
	caught.value = k
	caught_label.visible = caught.visible and not Hints.knows("caught")


func show_moods(list: Array) -> void:
	# list of [name, words, colour, glyph, small print or ""]
	while moods.get_child_count() > list.size():
		var c := moods.get_child(moods.get_child_count() - 1)
		moods.remove_child(c)
		c.queue_free()
	for i in list.size():
		if i >= moods.get_child_count():
			var h := HBoxContainer.new()
			h.alignment = BoxContainer.ALIGNMENT_END
			h.add_theme_constant_override("separation", 8)
			var l := words("", 19, Color("d2d8cf"))
			l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
			l.add_theme_constant_override("outline_size", 7)
			l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
			var both := VBoxContainer.new()
			both.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			both.add_theme_constant_override("separation", 0)
			both.add_child(l)
			var small := words("", 17, Color("d2d8cf"))
			small.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
			small.add_theme_constant_override("outline_size", 7)
			small.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
			small.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			small.custom_minimum_size.x = 320
			both.add_child(small)
			h.add_child(both)
			var p := PanelContainer.new()
			p.custom_minimum_size = Vector2(38, 38)
			p.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
			var g := words("", 24, TEXT, Kit.bold)
			g.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			g.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			p.add_child(g)
			h.add_child(p)
			moods.add_child(h)
		var row := moods.get_child(i)
		var m: Array = list[i]
		var small: Label = row.get_child(0).get_child(1)
		small.text = m[4]
		small.visible = m[4] != ""
		if row.get_child(0).get_child(0).text != m[1]:
			row.get_child(0).get_child(0).text = m[1]
			row.get_child(1).get_child(0).text = m[3]
			var s := box(Color(m[2]).darkened(0.45), Color(m[2]), 0, 2)
			s.shadow_size = 0
			row.get_child(1).add_theme_stylebox_override("panel", s)


var _held := 0.0 # how long he's been holding the button down while they talk


## Holding it down hurries them along, up to the next thing he has to answer.
func _hurry(dt: float) -> void:
	if not talk.visible or _asking or not Input.is_action_pressed("g_use") or over.get_child_count() > 0:
		_held = 0.0
		return
	_held += dt
	if _held < 0.7: return
	_held -= 0.09
	if _full: advanced.emit()
	else: finish_line()


func _process(dt: float) -> void:
	_buttons()
	_hurry(dt)
	if painted.visible and talk.visible: # it nods along while it talks, leans in when it's loud, and sinks when it trails off
		_bob = _bob + dt * (11.0 + _loud * 7.0) if not _full else 0.0
		_pop = maxf(0.0, _pop - dt * 5.0)
		painted.pivot_offset = Vector2(painted.size.x / 2, painted.size.y)
		var up := absf(sin(_bob)) if not _full else 0.0
		var near := 1.05 + _loud * 0.1 + _pop * _loud * 0.08
		painted.scale = painted.scale.lerp(Vector2(near - up * 0.008, near + up * (0.022 + _loud * 0.02)), minf(1.0, dt * 16.0))
		painted.rotation = lerpf(painted.rotation, sin(_bob * 0.5) * (0.012 + _loud * 0.02) if not _full else 0.0, minf(1.0, dt * 10.0))
	if talk.visible and not _full:
		_breath -= dt
		if _breath <= 0.0:
			var was := int(_shown)
			_shown += dt * speed
			var s := talk_text.text
			for i in range(was, mini(int(_shown), s.length() - 1)): # people breathe
				if s[i] in ".!?,:" and s[i + 1] == " " and Settings.reading < 3:
					_shown = i + 1.0
					_breath = (0.09 if s[i] in ",:" else 0.2) * 46.0 / speed
					break
			talk_text.visible_characters = int(_shown)
		if _shown >= talk_text.text.length():
			finish_line()
	heads.visible = not over.get_children().any(func(m: Node) -> bool: return m is Mini and Game.is_page(m))
	for b: Array in barks.duplicate():
		if heads.visible: b[2] -= dt # they wait, too
		var l: Label = b[1]
		if b[2] <= 0.0 or not is_instance_valid(b[0]):
			l.queue_free()
			barks.erase(b)
			continue
		l.visible = (b[0] as Node3D).is_visible_in_tree()
		l.modulate.a = clampf(b[2] * 3.0, 0.0, 1.0)
		var p := stage.to_screen((b[0] as Node3D).global_position + Vector3(0, b[3], 0))
		l.reset_size()
		l.position = Vector2(clampf(p.x - l.size.x / 2, 8, size.x - l.size.x - 8), clampf(p.y - l.size.y, 8, size.y - l.size.y - 8)).round()
		if prompt.visible and (Rect2(l.position, l.size).intersects(prompt.get_rect().grow(6)) or Rect2(l.position, l.size).intersects(about)): # nor over what he could be using
			l.position.y = maxf(8.0, prompt.position.y - l.size.y - 2.0)
		for c: Array in barks: # two people talking at once, one over the other and not on top of each other
			if c == b: break
			if Rect2(l.position, l.size).intersects(c[1].get_rect()): l.position.y = maxf(8.0, c[1].position.y - l.size.y)
		for box_: Control in [goal_box, case_box, street_box]:
			if not box_.visible or not Rect2(l.position, l.size).intersects(box_.get_rect()): continue
			var under_ := Rect2(Vector2(l.position.x, box_.position.y + box_.size.y + 4.0), l.size)
			if barks.slice(0, barks.find(b)).any(func(c: Array) -> bool: return under_.intersects(c[1].get_rect())): l.position.x = box_.position.x + box_.size.x + 8.0 # somebody's words are there already
			else: l.position.y = under_.position.y
		if talk.visible and l.get_rect().intersects(talk.get_global_rect()): l.position.y = maxf(8.0, talk.global_position.y - l.size.y - 4.0) # not half behind what's being said
		if Settings.large or _over_news(l): l.position = _clear_of(l, barks.slice(0, barks.find(b)))
	var low := 60.0 if Settings.large else 54.0 # some missions keep something of their own in that corner
	for h: Control in get_tree().get_nodes_in_group("corner"): low = maxf(low, h.low())
	moods.offset_top = low
	var beside := Settings.large and goal_box.visible # there's no room in the middle: between the box and what's in the other corner
	warning.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART if beside else TextServer.AUTOWRAP_OFF
	warning.offset_left = goal_box.offset_right + 12.0 if beside else 0.0
	warning.offset_right = 0.0 if not beside else minf(-450.0 if low > 60.0 else -12.0, _mood_rect().position.x - size.x - 12.0 if moods.get_child_count() > 0 else 0.0)
	if notes.visible: # just over the names, out of everybody's way
		notes.size = notes.get_combined_minimum_size()
		for c: Control in notes.get_child(0).get_children().slice(1): # a very long list loses its oldest first, and never the one with the ring
			if notes.size.y <= talk.global_position.y - 24.0: break
			if c.visible and not c.has_meta("ringed"):
				c.visible = false
				notes.size = notes.get_combined_minimum_size()
		notes.position = Vector2(size.x - notes.size.x - 20.0, maxf(12.0, talk.global_position.y - notes.size.y - 12.0)).round()
	for b: Control in [clock, moods]:
		b.modulate.a = 0.0 if notes.visible and notes.get_rect().intersects(b.get_rect()) else 1.0
	var under := over.get_child_count() > 0
	var full := under or talk.visible and Settings.large and toasts.get_combined_minimum_size().y > talk.global_position.y - 20.0 # the news waits till there's room for it
	toasts.visible = not full
	warning.visible = not under # not through the page he's reading
	var told := goal_label.text + case_label.text
	if told != _told: # long enough to read it, if he's walking
		_told = told
		walked = -4.0
	for b: Control in [goal_box, case_box]: # a tall question pushes the news up over these
		var covered := talk.visible and toasts.get_children().any(func(t: Control) -> bool: return t.get_global_rect().intersects(b.get_global_rect()))
		b.modulate.a = 0.0 if under else move_toward(b.modulate.a, 0.0 if covered or walked > 0.4 else 1.0, dt * (6.0 if covered or walked <= 0.4 else 2.0))
	_street(dt)
	toasts.process_mode = Node.PROCESS_MODE_DISABLED if full else Node.PROCESS_MODE_INHERIT
	if not _later.is_empty() and not full: _next_news()
	if goal_box.visible and goal_box.size.y > goal_box.get_combined_minimum_size().y:
		goal_box.size.y = 0
	toasts.offset_bottom = move_toward(toasts.offset_bottom, minf(-60.0, talk.global_position.y - size.y - 14.0) if talk.visible else -60.0, dt * 2600.0)
	toasts.offset_top = toasts.offset_bottom - 360.0
	_arrow.queue_redraw()


## The nearest place to where a line is that's clear of all there is on the screen, and of the lines before it. With large text
## there's less room, and more in the way.
func _clear_of(l: Label, before: Array) -> Vector2:
	var full: Array = before.map(func(c: Array) -> Rect2: return c[1].get_rect())
	for box_: Control in [goal_box, case_box, street_box, prompt]:
		if box_.visible: full.append(box_.get_rect())
	if prompt.visible: full.append(about)
	if moods.get_child_count() > 0: full.append(_mood_rect())
	if warning.text != "": full.append(_warning_rect())
	if toasts.visible: for c: Control in toasts.get_children(): full.append(c.get_global_rect())
	if hint_box.visible and hints.text != "" and hint_box.modulate.a > 0.1: full.append(hint_box.get_rect())
	if talk.visible: full.append(talk.get_global_rect())
	var best := l.position
	var least := INF
	for y in range(-8, 9):
		for x in range(-6, 7):
			var far := Vector2(x * 50, y * 30).length()
			if far >= least: continue
			var at := (l.position + Vector2(x * 50, y * 30)).clamp(Vector2(8, 8), size - l.size - Vector2(8, 8))
			if full.any(func(r: Rect2) -> bool: return r.intersects(Rect2(at, l.size))): continue
			best = at
			least = far
	return best


## Whether a line has come out over the warning, or a notice.
func _over_news(l: Label) -> bool:
	if warning.text != "" and l.get_rect().intersects(_warning_rect()): return true
	return toasts.visible and toasts.get_children().any(func(c: Control) -> bool: return c.get_global_rect().intersects(l.get_rect()))


## The warning's box goes right across the screen, but the words are only in the middle of it.
func _warning_rect() -> Rect2:
	var r := warning.get_rect()
	var w := minf(r.size.x, warning.get_minimum_size().x)
	return Rect2(r.get_center().x - w / 2.0, r.position.y, w, r.size.y) if warning.autowrap_mode == TextServer.AUTOWRAP_OFF else r


## Where the moods really are: their box is wider than they need, unless the small print's there.
func _mood_rect() -> Rect2:
	var s := moods.get_combined_minimum_size()
	return Rect2(Vector2(moods.get_rect().end.x - s.x, moods.position.y), s)


## Whether there's an arrow. With it off, there still is one where he couldn't open a map to go by instead.
static func arrowed() -> bool:
	if Settings.arrow: return true
	var g := Game.me
	return G.special != "" or G.hero != "Norb" or Dreams.on != "" or g.place != null and minf(g.place.w, g.place.d) > 60.0 and not Atlas.mapped(g.place.key)


func _draw_arrow() -> void:
	if talk.visible or over.get_child_count() > 0: return
	_draw_shots()
	if not arrowed(): return
	if second: # one arrow, and it's for what he picked
		if target_case != null: _point(target_case, GREEN)
	elif target != null and goal_box.visible: _point(target, GREEN)


## A camera over whatever a mission wants a photograph of. Once he's close enough, the button's there instead.
func _draw_shots() -> void:
	var g := Game.me
	if g == null or g.place == null or g.norb == null or g.tied(): return
	for q: Array in Aim.wanted(g.story):
		if q[0] == g.aim: continue
		var at := stage.to_screen(g.place.things[q[0]].at + Vector3(0, 1.8, 0)) - Vector2(0, 50)
		if [goal_box, case_box, street_box].any(func(b: Control) -> bool: return b.visible and b.get_rect().grow(18.0).has_point(at)): continue
		if Rect2(Vector2.ZERO, size).grow(-24.0).has_point(at): Aim.sign_(_arrow, at, GREEN)


func _point(at: Vector3, col: Color) -> void:
	var l := points(at)
	var q: Vector2 = l[0]
	var d: Vector2 = l[1]
	var bob := sin(Time.get_ticks_msec() / 1000.0 * 4.0)
	var tri: PackedVector2Array
	if d == Vector2.ZERO:
		q.y += bob * 5.0
		tri = [q + Vector2(-11, -14), q + Vector2(11, -14), q]
	else:
		q += d * bob * 4.0
		var s := d.orthogonal() * 10.5
		tri = [q - d * 10 + s, q - d * 10 - s, q + d * 17] # long enough to see which end's the front
	_arrow.draw_colored_polygon(tri, col)
	_arrow.draw_polyline(PackedVector2Array([tri[0], tri[1], tri[2], tri[0]]), Color(0, 0, 0, 0.8), 2.0)


## Where the arrow is, and which way it points: straight at the thing, whatever's in between. Going round the wall is up to him.
## Once the thing's on the screen it's right over it, and points nowhere but down.
func points(at: Vector3) -> Array:
	var p := stage.to_screen(at)
	var r := Rect2(Vector2(70, 90), (size - Vector2(140, 170)).max(Vector2.ONE))
	var boxes: Array = [goal_box, case_box, street_box].filter(func(b: Control) -> bool: return b.visible).map(func(b: Control) -> Rect2: return b.get_rect().abs().grow(20))
	var under := func(v: Vector2) -> bool: return boxes.any(func(b: Rect2) -> bool: return b.has_point(v))
	if r.has_point(p) and not under.call(p - Vector2(0, 14)): return [p - Vector2(0, 14), Vector2.ZERO]
	var c := size / 2
	var d := (p - c).normalized()
	var k := minf((r.size.x / 2) / maxf(absf(d.x), 0.001), (r.size.y / 2) / maxf(absf(d.y), 0.001))
	if r.has_point(p): k = minf(k, p.distance_to(c))
	while k > 60.0 and under.call(c + d * k): k -= 6.0 # not behind what it says in the corner
	return [c + d * k, d]


## One line across the top, for while something is watching.
func banner(text: String, c: Color) -> void:
	if warning.text != text:
		warning.text = text
		var px := 25 if Settings.large else 30
		while px > 22 and goal_box.visible and not Settings.large and Kit.ui.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > size.x - 2 * goal_box.offset_right - 20.0: px -= 1 # beside the box, and not over it
		size_of(warning, px)
		warning.add_theme_color_override("font_color", c)

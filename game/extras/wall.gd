class_name Wall
extends RefCounted
## The evidence wall. Once he's used The Board in the story and closed a few cases, it grows: photos go up on it by themselves, and
## three that share something can be tied together, which opens a case that isn't in The Files until then (wall_cases.gd).
## A wrong string costs nothing. A photo of another file's goes up with Wall.pin("id"), and that file has
## `const PINS := {"id": ["Name", "What he notices"]}`. Its picture is art/wall/id.webp, or one kept with Photos.keep(im, "id").
##
## Extras.box("wall"): up (photo -> which one it was to go up), seen (photo -> 1 once he's looked at it), tied (the photos on each string), told, miss.

const ENOUGH := 6 # closed cases, before it opens
const ODD := 6 # how many of his own odd photos are up at once, the newest first

const NEWS := {"wall": {"in": "basement", "thing": "cork", "after": ["wall", "on"], "say": ["The Board's gotten bigger", "I've put my photos up. Some of them have something in common."], "c": "ff9a8a"}}
const MEDALS := {"wall": ["It's All Connected", "I had the string. I had the photos. I was RIGHT about the string.", "Tie together every three on the evidence wall that belong together."]}
const FACTS := ["Red string's no stronger than any other string. It's just more SURE of itself.", "Detectives use a corkboard because cork forgives you. Put that on a wall somewhere. With a pin.",
	["@Kiran", "You can enlarge a photo as much as you like, Kiran. At some point it's just a very brave square."], ["night", "Everything's connected. It's just easier to see the string in the dark."]]

## Three photos, and the case they open. n: how many closed cases it takes for each of them to go up. ask: what he's written on the
## note beside them. more: what he adds after a few misses.
const THREADS := [
	{"case": "ew_glass", "n": [0, 0, 0], "of": ["ew_g1", "ew_g2", "ew_g3"], "ask": "WHO keeps\nlooking back\nat me??", "more": "Three windows. Look at what's IN the glass.",
		"got": "Same hat. Same camera. Three different days. I'm being watched."},
	{"case": "ew_frame", "n": [10, 12, 14], "of": ["ew_f1", "ew_f2", "ew_f3"], "ask": "I've seen\nthat face.\nWHERE??", "more": "The silver frame. Who else has got one of those?",
		"got": "It's the same man. In the same frame. In three different rooms. Who is he?"},
	{"case": "ew_piece", "n": [20, 23, 26], "of": ["ew_p1", "ew_p2", "ew_p3"], "ask": "what's\nMISSING?", "more": "Three tables. Every one of them has a hole in it.",
		"got": "One short. One short. And one short. That isn't an accident."},
	{"case": "ew_lights", "n": [34, 38, 42], "of": ["ew_l1", "ew_l2", "ew_l3"], "ask": "it's DARK\nin front.\nso why...", "more": "Three streets at night. Look at the porches.",
		"got": "They're off when I get there. They're on when I've gone. It's all of them."}]

## What's written under each photo, and what he notices.
const PINS := {
	"ew_g1": ["The library", "From across the street. There's a man in the window. He's got a camera."],
	"ew_g2": ["Circuit Barn", "I only wanted the TVs. There's a fella in the glass, holding something up to his face."],
	"ew_g3": ["The Comet, lunchtime", "Pie, coffee, and a man in the window with a hat on. He saw me first."],
	"ew_f1": ["Wanda's register", "Menus. A calendar. And a man in a silver frame, looking pleased about the pie."],
	"ew_f2": ["Mrs. H.'s front room", "It's all gnomes up there. And one man, in silver. He's not a gnome."],
	"ew_f3": ["Dot's counter", "Jerky, lighters, and somebody in a silver frame. He's smiling at the jerky."],
	"ew_p1": ["The library table", "It's a barn, and a lot of sky. It's all there but one piece."],
	"ew_p2": ["The senior center", "A thousand pieces. I counted 999. Nobody would look at me."],
	"ew_p3": ["Lowell's front window", "It's a puzzle of the sea. There's a hole in it, and a dog who says he didn't."],
	"ew_l1": ["Maple Street, 1 AM", "I turned around to see who was there. Nobody. Just a porch light, and it'd been off."],
	"ew_l2": ["Biscuit Street, late", "It's black up ahead. Everything I've walked past is lit up."],
	"ew_l3": ["Custard Street, later", "A light's come on. The door's shut. Nobody's come out."],
	"ew_d_pie": ["Forks", "Two forks on a pie tin. I was only told about one."],
	"ew_d_klaus": ["Klaus", "Nineteen pieces, and he's back at work. I've had worse Mondays."],
	"ew_d_ranch": ["Four in the morning", "A long coat, buttoned down the back. She's a very good driver."],
	"ew_d_crow": ["The best dressed man in Ohio", "He's got another new hat. I've stopped being jealous. I'm still counting."],
	"ew_d_loaf": ["Meatloaf", "Beef, onion, egg, ketchup. The rest isn't written down."],
	"ew_d_gasman": ["One finger", "He types with one finger. It's a very determined finger."],
	"ew_d_snooze": ["The alarm clock", "Nine minutes. I know where the other one goes now."]}
## The ones that come from a case, and prove nothing but that he was there.
const FROM := {"ew_d_pie": "pie", "ew_d_klaus": "klaus", "ew_d_ranch": "ranch", "ew_d_crow": "crow", "ew_d_loaf": "loaf", "ew_d_gasman": "gasman", "ew_d_snooze": "snooze"}

const NO := ["No. They've never met.", "I held them side by side. They don't even like each other.", "That's just two photos.", "The string says no. I trust the string.", "It was a good try. It was a terrible match.", "No. But I'm keeping the pin in, in case."]
const PAPER := "One's a photo and one's a clue. That's a different kind of string."

static var strict := false # the test for this file plays by the rules. Any other robot has every string tied, or it'd never see those cases


static func box() -> Dictionary: return Extras.box("wall")
static func up() -> Dictionary: return box().get_or_add("up", {})
static func seen() -> Dictionary: return box().get_or_add("seen", {})


## Whether The Board's a wall by now. Once it is, it stays one.
static func on() -> bool:
	if box().get("on", false): return true
	if G.special != "" or G.hero != "Norb" or "bp" not in G.thoughts or Cases.closed() < ENOUGH: return false
	box()["on"] = true
	return true


static func thread(id: String) -> Dictionary:
	for q: Dictionary in THREADS: if q.case == id: return q
	return {}


## Which string a photo belongs on, or {}.
static func of(pin_: String) -> Dictionary:
	for q: Dictionary in THREADS: if pin_ in q.of: return q
	return {}


## The photos already on a string.
static func strung(id: String) -> Array: return (box().get("tied", {}) as Dictionary).get(id, [])


static func tied(id: String) -> bool:
	if not strict and Game.me != null and Game.me.robot: return true
	return strung(id).size() >= 3 or int(G.cases.get(id, 0)) != 0


## How many cases nobody's supposed to know about yet.
static func hidden() -> int: return THREADS.filter(func(q: Dictionary) -> bool: return not tied(q.case)).size()


## Puts a photo up. True if it wasn't there.
static func pin(id: String) -> bool:
	if up().has(id): return false
	up()[id] = up().size() + 1
	return true


static func words(id: String) -> Array:
	if PINS.has(id): return PINS[id]
	if Story.ODDITIES.has(id): return ["Oddity %d" % (G.photos.find(id) + 1), Story.ODDITIES[id]]
	return Extras.table("PINS").get(id, [id, ""])


static var _tex := {}
static func pic(id: String) -> Texture2D:
	if not _tex.has(id):
		var f := "res://art/wall/%s.webp" % id
		if not ResourceLoader.exists(f): return Photos.tex(id) # one he took. That's kept over there
		_tex[id] = load(f)
	return _tex[id]


## Whatever should be up by now goes up. The next three only start once he's shut the case from the last ones.
static func look_round() -> void:
	if not on(): return
	var n := Cases.closed()
	var l: Array = []
	for q: Dictionary in THREADS:
		if not Cases.reached(Cases.find(q.case)): break # or he'd tie three together, and nothing would open
		for i in 3: if n >= int(q.n[i]): l.append(q.of[i])
		if int(G.cases.get(q.case, 0)) >= 0: break
	for id: String in FROM: if int(G.cases.get(FROM[id], 0)) < 0: l.append(id)
	l += G.photos.slice(-ODD)
	l = l.filter(func(id: String) -> bool: return not up().has(id))
	l.sort_custom(func(a: String, b: String) -> bool: return hash(a + "?") < hash(b + "?")) # or the three that belong together hang side by side
	for id: String in l: pin(id)


## What's hanging there loose, in the order it went up. The ones on a string that's done are in a bundle of their own.
static func loose() -> Array:
	var odd: Array = G.photos.slice(-ODD)
	var l := up().keys().filter(func(id: String) -> bool:
		if Story.ODDITIES.has(id) and id not in odd: return false
		var q := of(id)
		return q.is_empty() or strung(q.case).size() < 3)
	l.sort_custom(func(a: String, b: String) -> bool: return int(up()[a]) < int(up()[b])) # a save has them by name
	return l


static func bundles() -> Array: return THREADS.filter(func(q: Dictionary) -> bool: return strung(q.case).size() >= 3)


## The three that are all up, and haven't been tied: the one he's got a note about. Or {}.
static func ready() -> Dictionary:
	for q: Dictionary in THREADS:
		if strung(q.case).size() < 3 and q.of.all(func(id: String) -> bool: return up().has(id)): return q
	return {}


## Ties two of them. How many are on the string now, or 0 if they don't belong together.
static func tie(a: String, b: String) -> int:
	var q := of(a)
	if q.is_empty() or b not in q.of: return 0
	var l: Array = strung(q.case).duplicate()
	for id: String in [a, b]: if id not in l: l.append(id)
	(box().get_or_add("tied", {}) as Dictionary)[q.case] = l
	if l.size() == 3: Pace.sub("off")[q.case] = 1 # it's in The Files from now on, and he hears about it from begin()
	box()["miss"] = 0
	return l.size()


## The case three photos have opened.
static func begin(g: Game, id: String) -> void:
	var c := Cases.find(id)
	if Cases.could(id):
		if not Track.on_story(): Track.pick(id)
		Sound.play("clue")
		g.ui.toast("New case: " + c.title, c.lead, UI.AMBER)
	G.save()


static func tick(g: Game, _dt: float) -> void:
	if Engine.get_process_frames() % 90 != 0 or not on(): return
	look_round()
	var q := ready()
	if q.is_empty() or q.case == "ew_glass" or (box().get("told", []) as Array).has(q.case): return
	(box().get_or_add("told", []) as Array).append(q.case)
	Pace.later("Something on The Board", "Three of my photos have something in common. The Board, in the basement.", Color("ff9a8a"))


static func wants(id: String) -> bool: return id == "cork" and G.place == "basement" and on() and not ready().is_empty() and Track.on_story() == false and G.follow == ""


static func medal(id: String) -> bool: return id == "wall" and bundles().size() == THREADS.size()
static func left() -> Array: return [["Strings that hold", bundles().size(), THREADS.size(), "Look at the photos on The Board. Three of them have something in common.", "The Board gets bigger."]] if on() else []


# ================================================================ the page
## Cork from one end to the other, wider than the screen. The clues from the story are at the left, with their own string, and the photos
## go on to the right. Everything's in one row of numbers: the clues first, then the loose photos, then the bundles.
class Page extends Mini.Board:
	const RED := Color("d8322a")
	const WIDE := 208.0 # a photo
	const STEP := 256.0
	const FOOT := 96.0 # the strip along the bottom
	const NOTE := Vector2(176, 100)
	var shots: Array = []
	var done: Array = []
	var ask := {}
	var opened := "" # the case he's just found
	var hung := 0.0 # till the page shuts, once there are three
	var x := 0.0 # how far along he's looking
	var _dots: Texture2D = null
	var _lamp: Texture2D = null

	func _init(opts := {}) -> void:
		super(opts)
		texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED # the cork goes on for as long as the wall does
		_dots = _cork()
		_lamp = _light()

	func begin() -> void:
		Wall.look_round()
		_gather()
		said = "Pick a photo. Then pick one that goes with it."
		at_ = G.clues.size() if stuck() == false and not shots.is_empty() else 0
		for i in shots.size(): # he starts at the first of the three he's wondering about
			if not ask.is_empty() and shots[i] in ask.of:
				at_ = G.clues.size() + i
				break
		_at = at_
		x = _to()

	func _gather() -> void:
		shots = Wall.loose()
		done = Wall.bundles()
		ask = Wall.ready()

	func many() -> int: return G.clues.size() + shots.size() + done.size()
	func shot(i: int) -> String: return shots[i - G.clues.size()] if i >= G.clues.size() and i < G.clues.size() + shots.size() else ""
	func tall() -> float: return size.y - FOOT

	## Where the photos begin.
	func _photos() -> float: return 70.0 + ceilf(G.clues.size() / 4.0) * 200.0 + 40.0

	## The middle of each thing, along the whole wall. The lower row's half a photo over, so string from down there comes up between two.
	func mid(i: int) -> Vector2:
		var jig := Vector2(sin(i * 7.7) * 7, cos(i * 5.3) * 7)
		if i < G.clues.size(): return Vector2(70 + NOTE.x / 2 + (i / 4) * 200, 110 + NOTE.y / 2 + (i % 4) * (tall() - 170) / 4.0) + jig
		var n := i - G.clues.size()
		var from := _photos() + (0.0 if ask.is_empty() else 196.0)
		if n < shots.size(): return Vector2(from + WIDE / 2 + (n / 2) * STEP + (n % 2) * STEP / 2, 196 if n % 2 == 0 else tall() - 176) + jig
		n -= shots.size()
		return Vector2(from + ceilf(shots.size() / 2.0) * STEP + STEP / 2 + 130 + (n / 2) * 270, 196 if n % 2 == 0 else tall() - 176)

	func turn_(i: int) -> float: return sin(i * 3.1 + 0.4) * 0.045
	func end_() -> float: return mid(many() - 1).x + 190 if many() > 0 else size.x
	func _to() -> float: return clampf((mid(at_).x if many() > 0 else 0.0) - size.x / 2, 0.0, maxf(0.0, end_() - size.x))

	func spot(i: int) -> Rect2:
		var s := NOTE if i < G.clues.size() else Vector2(WIDE + 24, WIDE * 0.74 + 60)
		return Rect2(mid(i) - s / 2 - Vector2(x, 0), s)

	## The nearest thing that way.
	func _go(way: Vector2) -> void:
		var best := -1
		var low := INF
		for i in many():
			var d := mid(i) - mid(at_)
			var on_ := d.dot(way)
			if i == at_ or on_ < 40.0: continue
			var off := absf(d.dot(way.orthogonal()))
			if way.y != 0.0 and off > on_ * 1.2: continue
			var n := on_ + off * (0.6 if way.x != 0.0 else 1.4)
			if n < low:
				low = n
				best = i
		if best >= 0: at_ = best

	func rolls() -> Array: return ["g_left", "g_right"]

	func _input(e: InputEvent) -> void:
		if ended or hung > 0.0: return
		for q: Array in [["g_right", Vector2.RIGHT], ["g_left", Vector2.LEFT], ["g_down", Vector2.DOWN], ["g_up", Vector2.UP]]:
			if e.is_action_pressed(q[0]) and many() > 0:
				_go(q[1])
				return
		if e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			if many() > 0: choose(at_)
		elif e is InputEventMouseMotion:
			for i in many(): if spot(i).has_point(mouse_at(e)): at_ = i
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in many():
				if spot(i).has_point(mouse_at(e)):
					at_ = i
					choose(i)
					break
		elif e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_DOWN, MOUSE_BUTTON_WHEEL_UP] and many() > 0:
			_go(Vector2.RIGHT if e.button_index == MOUSE_BUTTON_WHEEL_DOWN else Vector2.LEFT)
		elif e.is_action_pressed("g_next") or e.is_action_pressed("g_prev") or e.is_action_pressed("g_back") or e.is_action_pressed("g_board"): super(e)

	func choose(i: int) -> void:
		_at = at_ # what he says now is about this
		if i >= G.clues.size() + shots.size():
			said = Cases.find(done[i - G.clues.size() - shots.size()].case).title + ". It's all tied up. I use a bow for those."
			return
		if first >= 0 and first != i and (shot(first) == "") != (shot(i) == ""):
			first = -1
			said = PAPER
			Sound.play("bonk", -8.0)
			return
		if shot(i) == "" or first < 0 or first == i:
			if shot(i) == "": super(i)
			elif first == i:
				first = -1
				said = ""
			else:
				first = i
				said = "\"%s\" and..." % Wall.words(shot(i))[0]
				Sound.play("tick")
			return
		var a := shot(first)
		var b := shot(i)
		first = -1
		var q := Wall.of(a)
		if not q.is_empty() and a in Wall.strung(q.case) and b in Wall.strung(q.case):
			said = "Those two are on the same string already."
			return
		match Wall.tie(a, b):
			0:
				var n := int(Wall.box().get("miss", 0)) + 1
				Wall.box()["miss"] = n
				said = ask.more if n >= 3 and not ask.is_empty() else Fresh.of(Wall.NO)
				Sound.play("bonk", -8.0)
			2:
				said = "Those go together. There's a third one here somewhere."
				glow_ = 1.0
				Sound.play("clue")
			3:
				said = q.got
				glow_ = 1.0
				opened = q.case
				hung = 2.6
				Sound.play("clue")

	func step(dt: float) -> void:
		glow_ = maxf(0.0, glow_ - dt * 0.6)
		if many() == 0: return
		if at_ != _at:
			_at = at_
			said = ""
		if shot(at_) != "": Wall.seen()[shot(at_)] = 1
		x = lerpf(x, _to(), 1.0 - exp(-dt * 9.0))
		if hung > 0.0:
			hung -= dt
			if hung <= 0.0: end()

	# ---------------------------------------------------------------- how it looks
	## A square of cork, that goes on in both directions.
	static func _cork() -> Texture2D:
		var im := Image.create(256, 256, false, Image.FORMAT_RGB8)
		im.fill(Color("bd915c"))
		var r := RandomNumberGenerator.new()
		r.seed = 5
		for i in 1500:
			var c := Color(0.62, 0.45, 0.26) if r.randf() < 0.6 else Color(0.8, 0.64, 0.42)
			if i % 40 == 0: c = Color(0.36, 0.23, 0.12)
			var at := Vector2i(r.randi() % 256, r.randi() % 256)
			var s := r.randi_range(1, 4)
			for a in s: for b in r.randi_range(1, 4): im.set_pixel((at.x + a) % 256, (at.y + b) % 256, im.get_pixel((at.x + a) % 256, (at.y + b) % 256).lerp(c, 0.6))
		return ImageTexture.create_from_image(im)

	static func _light() -> Texture2D:
		var gr := Gradient.new()
		gr.colors = PackedColorArray([Color(1, 0.85, 0.55, 0.16), Color(0.1, 0.05, 0.02, 0.0), Color(0.05, 0.02, 0.02, 0.5)])
		gr.offsets = PackedFloat32Array([0.0, 0.5, 1.0])
		var l := GradientTexture2D.new()
		l.gradient = gr
		l.fill = GradientTexture2D.FILL_RADIAL
		l.fill_from = Vector2(0.5, 0.5)
		l.fill_to = Vector2(1.0, 0.5)
		return l

	func _write(s: String, at: Vector2, px: int, c: Color, f: Font) -> void: draw_string(f, at, s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, c)

	func _card(i: int) -> void:
		var id := shot(i)
		var c := mid(i) - Vector2(x, 0)
		var h := WIDE * 0.74
		var o_ := Rect2(-WIDE / 2 - 12, -h / 2 - 12, WIDE + 24, h + 58)
		draw_set_transform(c, turn_(i))
		Filing.soft(self, o_, Vector2(4, 7), 0.11, 5)
		draw_rect(o_, Color("fbf8ee"))
		var r := Rect2(-WIDE / 2, -h / 2, WIDE, h)
		draw_rect(r, Color("3a4648"))
		var p := Wall.pic(id)
		if p != null:
			var s := p.get_size()
			var part := Rect2(0, (s.y - s.x * 0.74) / 2, s.x, s.x * 0.74) if s.y >= s.x * 0.74 else Rect2((s.x - s.y / 0.74) / 2, 0, s.y / 0.74, s.y)
			draw_texture_rect_region(p, r, part)
		else: Filing.mid(self, Vector2.ZERO, "It's mostly thumb.", 22, Color("cfd8d8"), Kit.hand)
		draw_rect(r, Color(0, 0, 0, 0.35), false, 1.5)
		var s_: String = Wall.words(id)[0]
		Filing.mid(self, Vector2(0, h / 2 + 24), s_, Filing.fits(Kit.hand, s_, 26, WIDE + 6), Filing.INK, Kit.hand)
		if not Wall.seen().has(id): Filing.stamp(self, c + Vector2(WIDE / 2 - 30, h / 2 - 16).rotated(turn_(i)), "NEW", 22)
		draw_set_transform(c, turn_(i))
		_ring(i, o_)
		draw_set_transform(Vector2.ZERO)

	func _ring(i: int, r: Rect2) -> void:
		if i == first: draw_rect(r.grow(5), RED, false, 5)
		if i == at_: draw_rect(r.grow(5 if i != first else 11), UI.GREEN, false, 5)

	func _slip(i: int) -> void:
		var c := mid(i) - Vector2(x, 0)
		var r := Rect2(-NOTE / 2, NOTE)
		draw_set_transform(c, turn_(i))
		Filing.soft(self, r, Vector2(3, 5), 0.1, 4)
		draw_rect(r, Color("efe8d2") if i % 3 else Color("dbe6ea"))
		draw_multiline_string(Kit.bold, r.position + Vector2(8, 40), G.CLUES[G.clues[i]][0], HORIZONTAL_ALIGNMENT_CENTER, NOTE.x - 16, 20, 3, Filing.INK)
		_ring(i, r)
		draw_set_transform(Vector2.ZERO)

	func _bundle(i: int) -> void:
		var q: Dictionary = done[i - G.clues.size() - shots.size()]
		var c := mid(i) - Vector2(x, 0)
		var h := WIDE * 0.74
		for k in 3:
			draw_set_transform(c + Vector2(k * 5 - 5, k * 4 - 4), [0.09, -0.07, 0.015][k])
			var r := Rect2(-WIDE / 2 - 10, -h / 2 - 10, WIDE + 20, h + 56)
			Filing.soft(self, r, Vector2(3, 5), 0.1, 3)
			draw_rect(r, Color("fbf8ee"))
			var p := Wall.pic(q.of[k])
			if p != null: draw_texture_rect_region(p, Rect2(-WIDE / 2, -h / 2, WIDE, h), Rect2(0, (p.get_height() - p.get_width() * 0.74) / 2, p.get_width(), p.get_width() * 0.74))
		var name_: String = Cases.find(q.case).title
		Filing.mid(self, Vector2(0, h / 2 + 24), name_, Filing.fits(Kit.hand, name_, 25, WIDE + 6), Filing.INK, Kit.hand)
		_ring(i, Rect2(-WIDE / 2 - 14, -h / 2 - 14, WIDE + 28, h + 64))
		draw_line(Vector2(-WIDE / 2 - 12, 8), Vector2(WIDE / 2 + 12, 8), RED, 5, true) # round the middle, with a bow
		draw_line(Vector2(0, -h / 2 - 12), Vector2(0, h / 2 + 2), RED, 5, true)
		for s: float in [-1.0, 1.0]:
			draw_set_transform(c + Vector2(s * 17, 6), s * -0.35, Vector2(1, 0.55))
			draw_arc(Vector2.ZERO, 16, 0, TAU, 24, RED, 5, true)
		draw_set_transform(Vector2.ZERO)

	func _yarn(a: Vector2, b: Vector2, w := 6.0) -> void:
		var l := PackedVector2Array()
		for i in 25: l.append(a.lerp(b, i / 24.0) + Vector2(0, sin(i / 24.0 * PI) * absf(a.x - b.x) * 0.07))
		var s := l.duplicate()
		for i in s.size(): s[i] += Vector2(3, 7)
		draw_polyline(s, Color(0, 0, 0, 0.3), w, true)
		draw_polyline(l, RED.darkened(0.25), w + 1.5, true)
		draw_polyline(l, RED, w - 1.0, true)
		for i in 24:
			var q := l[i].lerp(l[i + 1], 0.5)
			var d := (l[i + 1] - l[i]).normalized()
			draw_line(q - d * 3 - d.orthogonal() * w * 0.35, q + d * 3 + d.orthogonal() * w * 0.35, RED.lightened(0.35), 1.2, true)

	func _tack(a: Vector2, c := Color("c83028")) -> void:
		draw_circle(a + Vector2(3, 5), 9, Color(0, 0, 0, 0.35))
		draw_circle(a, 9, c)
		draw_circle(a - Vector2(3, 3), 3, Color(1, 1, 1, 0.6))

	## Where its pin is.
	func top(i: int) -> Vector2: return mid(i) - Vector2(x, 0) + Vector2(0, 8 - NOTE.y / 2 if i < G.clues.size() else -WIDE * 0.37 - 1).rotated(turn_(i))

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Color("4a3020"))
		var c := Rect2(20, 20, size.x - 40, tall() - 26)
		draw_texture_rect_region(_dots, c, Rect2(x, 0, c.size.x, c.size.y))
		if glow_ > 0.0: draw_rect(c, Color(1, 0.9, 0.6, glow_ * 0.25))
		for i in many():
			if absf(mid(i).x - x - size.x / 2) > size.x / 2 + 200: continue
			if i < G.clues.size(): _slip(i)
			elif shot(i) != "": _card(i)
			else: _bundle(i)
		if not ask.is_empty():
			var r := Rect2(_photos() - x, 120, 158, 170)
			Filing.sheet(self, r, Filing.NOTE, -0.05)
			draw_set_transform(r.get_center(), -0.05)
			var px := 30
			while px > 18 and Kit.hand.get_multiline_string_size(ask.ask, HORIZONTAL_ALIGNMENT_CENTER, 140, px).y > 140.0: px -= 1
			draw_multiline_string(Kit.hand, Vector2(-70, Kit.hand.get_ascent(px) - Kit.hand.get_multiline_string_size(ask.ask, HORIZONTAL_ALIGNMENT_CENTER, 140, px).y / 2), ask.ask, HORIZONTAL_ALIGNMENT_CENTER, 140, px, 4, Filing.INK)
			draw_set_transform(Vector2.ZERO)
		for th: Array in G.THOUGHTS: if th[2] in G.thoughts and th[0] in G.clues and th[1] in G.clues: _yarn(top(G.clues.find(th[0])), top(G.clues.find(th[1])), 4.0)
		for q: Dictionary in Wall.THREADS:
			var l: Array = Wall.strung(q.case).map(func(id: String) -> int: return shots.find(id)).filter(func(n: int) -> bool: return n >= 0)
			l.sort()
			for i in l.size() - 1: _yarn(top(G.clues.size() + l[i]), top(G.clues.size() + l[i + 1]))
		if first >= 0 and first != at_: _yarn(top(first), top(at_) + Vector2(0, sin(t * 3.0) * 4.0), 4.0)
		for i in G.clues.size() + shots.size(): _tack(top(i), Color("c83028") if i == first or i < G.clues.size() else Color("e8b030") if i % 2 else Color("3a7ac0"))
		draw_rect(Rect2(6, 6, size.x - 12, tall() + 2), Color("7a5432"), false, 26)
		draw_rect(Rect2(0, 0, size.x, tall() + 14), Color("5a3a20"), false, 5)
		draw_texture_rect(_lamp, Rect2(Vector2(size.x / 2 - 1050, tall() / 2 - 756), Vector2(2100, 1512)), false)
		_head()
		_foot()

	func _head() -> void:
		var s := "THE BOARD"
		var w := Kit.bold.get_string_size(s, 0, -1, 30).x
		draw_rect(Rect2(28, 22, w + 36, 48), Color(0.045, 0.045, 0.055, 0.9))
		_write(s, Vector2(46, 57), 30, UI.GREEN, Kit.bold)
		var px := 26 if Settings.large else 22
		var side := PackedStringArray()
		for i in 2: if sides[i] != "": side.append("%s %s" % [Controls.key(["prev", "next"][i]), sides[i]])
		if not side.is_empty():
			var l := Controls.tidy("     ".join(side))
			var ww := Kit.ui.get_string_size(l, 0, -1, px).x
			draw_rect(Rect2(size.x - ww - 60, 22, ww + 32, 48), Color(0.045, 0.045, 0.055, 0.9))
			_write(l, Vector2(size.x - ww - 44, 54), px, Color("e4e0d2"), Kit.ui)
		for q: Array in [[x > 30.0, 30.0, -1.0], [x < end_() - size.x - 30.0, size.x - 30.0, 1.0]]: # there's more that way
			if not q[0]: continue
			var a := Vector2(q[1], tall() / 2)
			draw_circle(a, 21, Color(0.045, 0.045, 0.055, 0.85))
			draw_colored_polygon(PackedVector2Array([a + Vector2(q[2] * 11, 0), a + Vector2(q[2] * -6, -11), a + Vector2(q[2] * -6, 11)]), UI.GREEN)

	func _foot() -> void:
		var r := Rect2(0, size.y - 92, size.x, 92)
		draw_rect(r, Color(0.045, 0.045, 0.055, 0.95))
		draw_line(r.position, Vector2(size.x, r.position.y), Color(0.42, 0.42, 0.4, 0.75), 2)
		var px := 28 if Settings.large else 25
		var x_ := size.x - 40
		var i := at_
		var row: Array = [["back", "Close" if first < 0 else "Never mind"]]
		if many() > 0 and i < G.clues.size() + shots.size() and hung <= 0.0: row.append(["use", "Pick this" if first < 0 else "Put it back" if first == i else "Tie it here"])
		for q: Array in row:
			var s := Controls.tidy("%s %s" % [Controls.key(q[0]), q[1]])
			x_ -= Kit.ui.get_string_size(s, 0, -1, px).x
			_write(s, Vector2(x_, r.position.y + 55), px, Color("e4e0d2"), Kit.ui)
			x_ -= 34
		var s := said
		if s == "" and i < G.clues.size(): s = G.CLUES[G.clues[i]][1]
		elif s == "" and shot(i) != "": s = Wall.words(shot(i))[1]
		elif s == "" and many() > 0: s = Cases.find(done[i - G.clues.size() - shots.size()].case).title
		var wide := x_ - 50
		var big := 34 if Settings.large else 30
		while big > 20 and Kit.hand.get_multiline_string_size(s, 0, wide, big).y > 80: big -= 1
		var high := Kit.hand.get_multiline_string_size(s, 0, wide, big).y
		draw_multiline_string(Kit.hand, Vector2(40, r.position.y + 47 - high / 2 + Kit.hand.get_ascent(big)), s, HORIZONTAL_ALIGNMENT_LEFT, wide, big, 2, Color("e4e0d2"))


# ================================================================ the test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the wall, " + t)
	strict = true
	var was: Dictionary = G.cases
	G.extra.erase("wall")
	G.cases = {}
	G.thoughts.erase("bp")
	if on(): bad.call("it's there before he's used The Board")
	G.thoughts.append("bp")
	if on(): bad.call("it's there before he's closed anything")
	var town: Array = Cases.TOWN.map(func(c: Dictionary) -> String: return c.id)
	var s := g.story # somebody who closes every case he can before the story's over: nothing goes up that couldn't open yet
	var mid_story: bool = not G.flags.has("resume")
	if mid_story: G.flags["resume"] = "bill"
	for id: String in town: G.cases[id] = -1
	for q: Dictionary in THREADS:
		if not s.at_least("after") and not Cases.reached(Cases.find(q.case)):
			look_round()
			if q.of.any(func(id: String) -> bool: return up().has(id)): bad.call("%s goes up before the story's got that far" % q.case)
		G.cases[q.case] = -1
	if mid_story: G.flags.erase("resume")
	if s.steps[s.index("board")].ch < int(Cases.find(THREADS[0].case).from): bad.call("the first string can be tied before its case can open")
	G.extra.erase("wall")
	G.cases = {}
	var n := 0
	for q: Dictionary in THREADS:
		if q.of.any(func(id: String) -> bool: return up().has(id)): bad.call("%s starts before the last one's shut" % q.case)
		while (n < ENOUGH or Cases.closed() < int(q.n[2])) and n < town.size():
			G.cases[town[n]] = -1
			n += 1
		if not on(): return bad.call("it never opens")
		if Cases.could(q.case) or tied(q.case): bad.call("%s is open before it's tied" % q.case)
		look_round()
		if ready() != q: return bad.call("the three for %s aren't all up" % q.case)
		var p := Page.new()
		p.size = Vector2(1422, 800)
		p.begin()
		var at := func(id: String) -> int: return G.clues.size() + p.shots.find(id)
		if p.shot(p.at_) not in q.of: bad.call("he doesn't start at one of them")
		for i in p.many():
			var r := Rect2(p.mid(i) - p.spot(i).size / 2, p.spot(i).size)
			if r.position.y < 70 or r.end.y > p.tall() + 6: bad.call("%d is off the edge: %s" % [i, r])
			for j in i: if r.grow(-6).intersects(Rect2(p.mid(j) - p.spot(j).size / 2, p.spot(j).size).grow(-6)): bad.call("%d is on top of %d" % [i, j])
		var seen := {p.at_: true} # every one of them can be got to with the stick
		var next: Array = [p.at_]
		while not next.is_empty():
			var a: int = next.pop_back()
			for way: Vector2 in [Vector2.LEFT, Vector2.RIGHT, Vector2.UP, Vector2.DOWN]:
				p.at_ = a
				p._go(way)
				if not seen.has(p.at_):
					seen[p.at_] = true
					next.append(p.at_)
		if seen.size() != p.many(): bad.call("%d of %d things can be got to" % [seen.size(), p.many()])
		var other: Array = p.shots.filter(func(id: String) -> bool: return id not in q.of)
		if not other.is_empty():
			for i in 3:
				p.choose(at.call(q.of[0]))
				p.choose(at.call(other[0]))
			if p.said != q.more: bad.call("there's no help after three misses")
			if not strung(q.case).is_empty(): bad.call("a wrong string holds")
		p.choose(at.call(q.of[2]))
		p.choose(at.call(q.of[0]))
		if strung(q.case).size() != 2: bad.call("two that belong together don't stay tied")
		G.extra["wall"] = JSON.parse_string(JSON.stringify(box())) # after a save it's as he left it
		p.choose(at.call(q.of[1]))
		p.choose(at.call(q.of[2]))
		if p.opened != q.case or not tied(q.case): bad.call("three of them don't open " + q.case)
		p.free()
		begin(g, q.case)
		if Cases.next(q.case).is_empty(): bad.call(q.case + " isn't in The Files")
		G.cases[q.case] = -1
	for id: String in PINS: if pic(id) == null: bad.call("there's no picture for " + id)
	if hidden() != 0 or not medal("wall"): bad.call("they're all tied, and it doesn't count")
	print("WALL: %d photos, %d strings, %d cases for the last one" % [up().size(), bundles().size(), Cases.closed()])
	G.extra.erase("wall")
	G.cases = was
	strict = false

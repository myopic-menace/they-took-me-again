class_name MomBook
extends RefCounted
## SPOILERS. Mom's photo album, on the table in the front room. The big moments take their own picture, and she writes under them.
## Somebody else always took it: Ida from her window, a camera over a register, a pigeon. That's `by`.
##
## A moment is taken while a line's being said, `on`, word for word, so nothing in the story has to know about it. If he was past it
## before there was an album, or nothing was being drawn, there's a sticker where the picture would be. `past` is the flag that says so.
## Any file in extras can have more of them: const ALBUM := {"xx_id": {...}}, the same as in MOMENTS.
##
##   on      the line, exactly as it's written             past    the flag that's there once it's over
##   by      who took it, after "from"                     cap     what Mom's written under it, under 90 letters
##   note    what he's stuck on it, under 40, or none      sticker one of Art.STICKERS, if there's no picture
##   tall    how many meters of it there are, from top to bottom (3.3)      thumb   somebody's thumb's in it
##   bowl    it's at the back, and that's sewn shut until he knows why she'd have it
##
## Extras.box("album"): l (ids, in the order they came), p {id: 1} (there's a picture), seen {id: 1}, met, said {which talk: 1}
## The pictures are beside his own, one small file each, so none of it's in the save: see Photos.dir().

const ID := "al_book"
const AT := [11.0, 30.3]
const TALL := 3.3
const MOST := 340 # dots from top to bottom
const OPENS := "truth"

const MOMENTS := {
	"al_out": {"on": "This is a coat, Mother.", "past": "upstairs", "by": "Ida, through the window", "sticker": "key",
		"cap": "Norbert, going out. Ida's got a very good angle on our couch.", "note": "I had a CASE."},
	"al_pie": {"on": "Wanda. That's a conspiracy.", "past": "case_pie", "by": "the camera over Wanda's register", "sticker": "dish",
		"cap": "He talked to Wanda for eleven minutes. She timed it for me.", "note": "It was an interview."},
	"al_exam": {"on": "IT'S HAPPENING. IT'S REALLY HAPPENING. WOOOOO!", "past": "eyes", "by": "Plorb", "sticker": "saucer", "bowl": true,
		"cap": "His first visit. He'd been packed since he was nine.", "note": "They wouldn't let me bring the BAG."},
	"al_pants": {"on": "They're my p... these aren't my pants. These are pressed.", "past": "ida1", "by": "the paperboy", "sticker": "gnome",
		"cap": "Ida's begonias. I don't know whose pants those are. They've got a lovely crease.", "note": "I was DROPPED."},
	"al_paid": {"on": "My first paycheck since 2006. I should frame it. I should spend it immediately.", "past": "paid", "by": "Kiran", "sticker": "donut",
		"cap": "Eleven dollars, all his own. Look quick. He only had them nine seconds.", "note": "It was an investment."},
	"al_fall": {"on": "What do you get out of this? What's it for?", "past": "fell", "by": "the ceiling", "sticker": "visitor", "bowl": true,
		"cap": "He fell over backward, and somebody was there. I've watched it four times.", "note": "There was a pillow."},
	"al_cow": {"on": "It fits. It fits too well. Did somebody take my measurements?", "past": "suited", "by": "Gus", "sticker": "cow",
		"cap": "The front half of a cow. Gus sent two. One's for the cow.", "note": "It's CAMOUFLAGE."},
	"al_snack": {"on": "I'm keeping my half of the chip. As evidence.", "past": "snacked", "by": "Glorna", "sticker": "pickle", "bowl": true,
		"cap": "Two boys and one sandwich. Glorna cried. I had something in my eye.", "note": "I've still got the chip."},
	"al_bike": {"on": "You knew? For twenty five years?", "past": "case_bi_job", "by": "Ida, from upstairs", "sticker": "key",
		"cap": "He found his bicycle. It was right where he left it.", "note": "It was HIDDEN."},
	"al_bird": {"on": "That poor man. Doesn't he have any friends?", "past": "case_birds", "by": "a pigeon", "sticker": "camera",
		"cap": "This one came from a bird. I didn't like to ask.", "note": "Gerald. He must've been off duty."},
	"al_hat": {"on": "It's a trilby. It's... that's mine. That's MY HAT.", "past": "case_hatgnome", "by": "the Harvest Fair", "sticker": "hat",
		"cap": "He won a prize! It's the hat he went in with.", "note": "First winner since 1988."},
	"al_butter": {"on": "It's cold in here. My glasses are doing something.", "past": "case_butter", "by": "the Butter Committee", "sticker": "cow",
		"cap": "My son, in butter. They got the finger just right.", "note": "It's only butter."},
	"al_geese": {"on": "He's standing over there. He's LOOKING at me. ...What did I say?", "past": "case_geese", "by": "the finish line", "sticker": "footprint",
		"cap": "It's a photo finish. He lost to a goose.", "note": "The goose needed it more."},
	"al_dale": {"on": "It's still not swamp gas, Dale.", "past": "case_gasman", "by": "the booking camera", "sticker": "print",
		"cap": "Dale says it isn't a mug shot. That's just how the machine is.", "note": "Both of my good sides."},
	"al_crow": {"on": "...One. I've got one. Don't move, Norbert. Don't ANYBODY move.", "past": "case_crow", "by": "Gus", "sticker": "hat",
		"cap": "Thirty four years, and it's the first one where he's holding still.", "note": "Nobody TELL her it was a crow."},
	"al_santa": {"on": "...Batteries. Double A.", "past": "case_santa", "by": "the mall, for nine dollars", "sticker": "toaster",
		"cap": "Santa! We gave up on the line in 1991. He didn't even cry.", "note": "I was close."},
	"al_trilby": {"on": "It's not loose now.", "past": "case_trilby", "by": "the hat shop", "sticker": "hat",
		"cap": "That's his father's hat. That's his father's chin under it, too.", "note": "The beard's MINE."},
	"al_dad": {"on": "Well, then. I suppose I can come home.", "past": "case_solder", "by": "the man behind him in line", "sticker": "charge",
		"cap": "Look who was at the store. The man who took this has moved up one.", "note": ""},
	"al_falls": {"on": "You pay for the falls?", "past": "case_falls", "by": "some folks from Dayton", "sticker": "eye",
		"cap": "Norbert at the falls. He says there's nothing funny about them at all.", "note": "NOTHING to report."},
	"al_moms": {"on": "Oh, honey. You wouldn't come to bowling.", "past": "truth", "by": "Glorna's sink", "sticker": "saucer", "bowl": true, "tall": 5.0,
		"cap": "The day the boys met. We'd only been trying since 1989.", "note": "You could have CALLED."},
	"al_tree": {"on": "Huh. It's a good tree.", "past": "sunup", "by": "Kiran", "sticker": "idea", "tall": 5.4,
		"cap": "Twelve past seven in the morning. He's looking at a tree.", "note": "It's a good tree."},
	"al_goose": {"on": "No further questions, Your Honor. ...Actually, one. Is it true about the pension?", "past": "case_vote", "by": "The Post", "sticker": "footprint",
		"cap": "Norbert and the mayor. They both had their mouths open, so it's a good one.", "note": "He was very frank."},
	"al_kevin": {"on": "They thought you were saying goodbye.", "past": "case_smallstep", "by": "the gift shop", "sticker": "saucer", "bowl": true,
		"cap": "Ida's boy. I gave her the other copy. She's put it by the window.", "note": ""},
	"al_party": {"on": "And you were right, Norbert. 8:04 PM. Norbert is right.", "past": "party", "by": "Walt", "sticker": "pin", "tall": 7.0, "thumb": true,
		"cap": "Everybody came.", "note": "Thirty four. I counted twice."},
}

## What the two of them have to say about it, each once: [the pictures it needs, or a word, and what they say]
const TALK := [
	["al_pie", [["Norb", "Who ASKED Ida to take that?"], ["Mom", "Nobody asks Ida, hon. She does me two copies. One's for the log."]]],
	["sewn", [["Norb", "That page at the back is sewn shut."], ["Mom", "It's bowling, hon."], ["Norb", "Is it interesting?"], ["Mom", "There's one with a spare in it."], ["Norb", "...Leave it sewn."]]],
	["al_bird", [["Norb", "Why have you got one from Gerald?"], ["Mom", "Who's Gerald?"], ["Norb", "The pigeon, Mother."], ["Mom", "Oh! He's got a very good eye."]]],
	["al_geese", [["Mom", "I love the one with the goose. You look so happy."], ["Norb", "I was being CHASED."], ["Mom", "You always did like tag."]]],
	["al_santa", [["Mom", "You could've smiled for Santa."], ["Norb", "I did."], ["Mom", "...Did you? Point to it, hon."], ["Norb", "It's UNDER the beard."]]],
	["al_dad", [["Mom", "I've put your father in the book."], ["Norb", "How many is he in?"], ["Mom", "One."], ["Mom", "I've left him some room."]]],
	["open", [["Mom", "I took the stitches out, hon. At the back."], ["Norb", "You SEWED it. I'm a trained investigator."], ["Mom", "I know. You'd have had a paper clip off in no time."]]],
	["al_party", [["Norb", "There's a thumb in this one."], ["Mom", "That's your father's."], ["Norb", "...It's in all of mine."], ["Mom", "I know, sweetie. I used to have to look on the back."]]],
	["last", [["Norb", "It's nearly full."], ["Mom", "That one is."], ["Norb", "There's another one?"], ["Mom", "I bought six, hon. They were on sale."]]]]
const FACTS := ["Everybody blinks twenty times a minute. A camera knows WHEN.", "People used to say \"prunes\" for a photograph, not \"cheese\". Somebody got to them. I suspect the dairy."]

static var _lines := {} # {what's said: which one}
static var _held := {} # {file: its picture}
static var _t := 0.0


static func box() -> Dictionary: return Extras.box("album")
static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]
static func list() -> Array:
	if not box().get("l") is Array: box()["l"] = []
	return box().l


static func every() -> Dictionary:
	var d := MOMENTS.duplicate()
	d.merge(Extras.table("ALBUM"))
	return d


static func one(id: String) -> Dictionary: return MOMENTS[id] if MOMENTS.has(id) else Extras.table("ALBUM").get(id, {})
static func open() -> bool: return G.did(OPENS)
static func hers() -> bool: return G.hero == "Norb" and G.special == "" and Dreams.on == ""


## The ones he can turn to, in order: hers, and then what's at the back.
static func pages() -> Array:
	var l := list().filter(func(id: String) -> bool: return not one(id).is_empty())
	return l.filter(func(id: String) -> bool: return not one(id).has("bowl")) + (l.filter(func(id: String) -> bool: return one(id).has("bowl")) if open() else [])
static func sewn() -> bool: return not open() and list().any(func(id: String) -> bool: return one(id).has("bowl"))
static func fresh() -> int: return pages().filter(func(id: String) -> bool: return not sub("seen").has(id)).size()


# ================================================================ taking them

## Somebody's just started to say something (game.gd). Nearly always it's nothing.
static func heard(g: Game, who: String, words: String) -> void:
	if _lines.is_empty(): for id: String in every(): _lines[every()[id].on] = id
	if not _lines.has(words) or not hers(): return
	var id: String = _lines[words]
	if id in list(): return
	list().append(id)
	if DisplayServer.get_name() == "headless": return
	await g.get_tree().create_timer(0.7).timeout # the camera's got there, and so have their faces
	if is_instance_valid(g.norb) and g.place != null and id in list(): snap(g, id, g.place.folk.get(who))


## Whoever's in it is in the middle of it.
static func snap(g: Game, id: String, them: Node3D = null) -> void:
	var at := g.norb.position
	if is_instance_valid(them) and them != g.norb and them.position.distance_to(at) < 5.0: at = (at + them.position) / 2.0
	elif not is_instance_valid(them) or them == g.norb:
		var far := 3.0
		for q: Person in g.place.folk.values():
			if q != g.norb and q.visible and q.position.distance_to(g.norb.position) < far:
				far = q.position.distance_to(g.norb.position)
				at = (g.norb.position + q.position) / 2.0
	var im := look(g.stage, at, float(one(id).get("tall", TALL)))
	if im == null: return
	if one(id).has("thumb"): Photos.thumb(im, 3)
	_held[path(id)] = ImageTexture.create_from_image(im)
	sub("p")[id] = 1
	DirAccess.make_dir_recursive_absolute(Photos.dir())
	var f := path(id)
	WorkerThreadPool.add_task(func() -> void: im.save_webp(f, true, 0.88)) # not in the way of the next line


## Just what's on the screen, dot for dot, so it costs next to nothing and looks like the game.
static func look(st: Stage, at: Vector3, tall: float) -> Image:
	var im := st.view.get_texture().get_image()
	if im == null or im.is_empty(): return null
	var h := mini(roundi(st.view.size.y / st.zoom * tall), im.get_height())
	var s := Vector2i(mini(roundi(h * 1.25), im.get_width()), h)
	var mid := Vector2i(st.cam.unproject_position(at + Vector3(0, 0.85, 0)))
	im = im.get_region(Rect2i((mid - s / 2).clamp(Vector2i.ZERO, im.get_size() - s), s))
	if im.is_compressed(): im.decompress()
	im.convert(Image.FORMAT_RGB8)
	if im.get_height() > MOST: im.resize(roundi(MOST * 1.25), MOST, Image.INTERPOLATE_LANCZOS)
	return im


static func path(id: String) -> String: return "%s/%s.webp" % [Photos.dir(), id]


static func tex(id: String) -> Texture2D:
	if not sub("p").has(id): return null
	var f := path(id)
	if not _held.has(f):
		var im: Image = Image.load_from_file(f) if FileAccess.file_exists(f) else null
		_held[f] = ImageTexture.create_from_image(im) if im and not im.is_empty() else null
	return _held[f]


## Whatever he's been through without one gets a sticker.
static func catch_up() -> void:
	for id: String in every():
		if id not in list() and G.did(every()[id].past): list().append(id)


# ================================================================ the book

static func there() -> bool: return G.did("case_pie") and not list().is_empty()


static func people(p: Place) -> void:
	if p.key != "pudding" or not there() or p.things.has(ID): return
	p.put("al_book", AT[0], AT[1], 0, {}, {"id": ID, "name": "Mom's photo album", "reach": 1.7, "free": true})


## It's there when he comes home, never all of a sudden.
static func tick(g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0 or not hers(): return
	_t = 2.0
	catch_up()
	if g.place.key == "pudding" and there() and not g.place.things.has(ID) and g.norb.position.distance_to(Vector3(AT[0], 0, AT[1])) > 14.0: people(g.place)


static func verb(id: String) -> String:
	if id != ID: return ""
	return "Look at the album" + (" (%d new)" % fresh() if box().has("met") and fresh() > 0 else "")


static func wants(id: String) -> bool: return id == ID and not box().has("met") and G.hero == "Norb"


static func mom(g: Game) -> Person:
	var m: Person = g.place.folk.get("Mom")
	return m if is_instance_valid(m) and m.visible and m.pose not in ["lie", "asleep"] and m.position.distance_to(g.norb.position) < 9.0 else null


static func use(s: Story, id: String) -> bool:
	if id != ID: return false
	var g := s.g
	if G.hero != "Norb":
		g.bark("It's all one man. He's in every single one.")
		return true
	if not box().has("met"):
		box()["met"] = 1
		if mom(g): await s._case_talk([["Norb", "What's this?"], [null, "go:Mom:Norb"], ["Mom", "I've started a new album, hon."], ["Norb", "What was wrong with the old one?"], ["Mom", "It's all couch, sweetie."]])
		else: await s._case_talk([["Norb", "It's a photo album. There's a note on it."], ["Norb", "\"I've started a new one, hon. The old one's all couch.\""]])
	await g.play(Book.new({"l": pages(), "sewn": sewn()}))
	G.save()
	return true


static func _due(q: Array) -> bool:
	if sub("said").has(q[0]): return false
	match q[0]:
		"sewn": return sewn()
		"open": return open() and list().any(func(id: String) -> bool: return one(id).has("bowl"))
		"last": return sub("said").has("al_party") and list().size() > 16
	return sub("seen").has(q[0])


static func chat(s: Story, who: String) -> Array:
	if who != "Mom" or not hers() or not box().has("met"): return []
	for q: Array in TALK:
		if _due(q): return [["About the album", func() -> void:
			sub("said")[q[0]] = 1
			await s._case_talk(q[1])]]
	return []


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "al_book": return false
	m.size = Vector3(1.1, 0.5, 0.6)
	m.box(Vector3(0.1, 0.435, 0.07), Vector3(0.34, 0.03, 0.28), Color("6a2430")).box(Vector3(0.105, 0.46, 0.07), Vector3(0.32, 0.03, 0.26), Color("f0e6cc")).box(Vector3(0.1, 0.485, 0.07), Vector3(0.34, 0.025, 0.28), Color("8a3040"))
	m.box(Vector3(0.1, 0.5, 0.04), Vector3(0.16, 0.006, 0.07), Color("f6f0de"))
	return true


class Book extends Mini:
	## Three to two pages: a big one on the left, and two on the right.
	const EACH := 3
	const LOOKS := ["black", "scrap", "sleeve"]
	static var look := "black"
	var at_ := 0
	var turned := 1.0

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true
		corner = false
		for i in o.l.size(): # it falls open at the first one he hasn't seen
			if not MomBook.sub("seen").has(o.l[i]):
				at_ = i / EACH
				break
		_seen()

	func leaves() -> int: return ceili(o.l.size() / float(EACH)) + int(o.get("sewn", false))
	func shut() -> bool: return o.get("sewn", false) and at_ == leaves() - 1
	func here() -> Array: return [] if shut() else o.l.slice(at_ * EACH, at_ * EACH + EACH)
	func _seen() -> void: for id: String in here(): MomBook.sub("seen")[id] = 1
	func auto() -> void: end(1.0)

	func turn(by: int) -> void:
		var to := clampi(at_ + by, 0, leaves() - 1)
		if to == at_: return
		at_ = to
		turned = 0.0
		_seen()
		Sound.play("paper", -6.0)

	func step(dt: float) -> void: turned = minf(1.0, turned + dt * 5.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25 or (e is InputEventKey and e.echo): return
		if e.is_action_pressed("g_left"): turn(-1)
		elif e.is_action_pressed("g_right"): turn(1)
		elif e.is_action_pressed("g_back"): end(1.0)
		elif pressed(e):
			if at_ == leaves() - 1: end(1.0)
			else: turn(1)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		grow(600.0)
		draw_rect(Rect2(-size, size * 3.0), Color(0, 0, 0, 0.7))
		var b := Rect2(area.position + Vector2(8, 4), Vector2(864, 502))
		_cover(b)
		var l := Rect2(b.position, Vector2(b.size.x / 2.0, b.size.y))
		var r := Rect2(l.position + Vector2(l.size.x, 0), l.size)
		if shut(): _sewn(l, r)
		else:
			var q := here()
			if q.size() > 0: _big(l, q[0])
			if q.size() > 1: _small(Rect2(r.position + Vector2(0, 14), Vector2(r.size.x, 236)), q[1], false)
			if q.size() > 2: _small(Rect2(r.position + Vector2(0, 252), Vector2(r.size.x, 236)), q[2], true)
		if turned < 1.0: draw_rect(b, Color(0, 0, 0, 0.35 * (1.0 - turned)))
		var hint := "" if leaves() < 2 else "%s: turn the page     %d of %d     " % [Controls.key("move"), at_ + 1, leaves()]
		middle(Vector2(area.get_center().x, area.end.y - 8), hint + "%s: close" % Controls.key("back"), 21, UI.TEXT)

	func _cover(b: Rect2) -> void:
		Filing.soft(self, b.grow(12), Vector2(5, 8), 0.14)
		draw_rect(b.grow(11), {"black": Color("5e2029"), "scrap": Color("c86a6a"), "sleeve": Color("b8702a")}[look])
		draw_rect(b.grow(11), Color(0, 0, 0, 0.5), false, 2.0)
		draw_rect(b.grow(7), Color(1, 1, 1, 0.12), false, 1.5)
		for i in 3: draw_rect(Rect2(b.position + Vector2(-3 + i, 3 - i), b.size + Vector2(6 - i * 2, 0)), Color("d8ccb0").darkened(0.35 - i * 0.1))
		draw_rect(b, {"black": Color("26221f"), "scrap": Color("f4ead0"), "sleeve": Color("e9d9a8")}[look])
		if look == "sleeve": for i in 41: draw_line(b.position + Vector2(0, 10 + i * 12.0), b.position + Vector2(b.size.x, 10 + i * 12.0), Color("c9b070", 0.35), 1.0)
		draw_texture_rect(Filing.grain(), b, true, Color(1, 1, 1, 0.6 if look == "black" else 1.0))
		var mid := b.get_center().x
		for i in 14: draw_rect(Rect2(mid - i * 2.0, b.position.y, i * 4.0, b.size.y), Color(0, 0, 0, 0.025)) # it goes down in the middle

	func ink() -> Color: return {"black": Color("f2eee2"), "scrap": Color("2c4a94"), "sleeve": Color("fffaf0")}[look]

	func _big(r: Rect2, id: String) -> void:
		_pic(r.position + Vector2(r.size.x / 2.0, 166), 330.0, id, -0.018)
		_words(Rect2(r.position + Vector2(38, 334), Vector2(r.size.x - 76, 146)), id, 29)

	func _small(r: Rect2, id: String, right: bool) -> void:
		var w := 202.0
		_pic(r.position + Vector2(r.size.x - 128 if right else 130, 104), w, id, 0.02 if right else -0.024)
		_words(Rect2(r.position + Vector2(20 if right else 250, 16), Vector2(r.size.x - 270, 204)), id, 24)

	## The picture, how it's held on, and what he's stuck on it.
	func _pic(at: Vector2, w: float, id: String, turn_: float) -> void:
		var q := MomBook.one(id)
		var s := Vector2(w, w * 0.8)
		var rim := w * (0.035 if look != "scrap" else 0.03)
		var o_ := Rect2(-s / 2.0, s)
		draw_set_transform(at, turn_)
		if look == "scrap": draw_rect(o_.grow(rim + 7), [Color("e59a9a"), Color("8fb8a0"), Color("9ab0d8"), Color("e8c070")][absi(id.hash()) % 4])
		Filing.soft(self, o_.grow(rim))
		draw_rect(o_.grow(rim), Color("fbf8ee"))
		var p := MomBook.tex(id)
		if p: draw_texture_rect(p, o_, false)
		else: # she's drawn round where it'd go
			draw_rect(o_, Color("d8ccb0"))
			draw_texture_rect(Filing.grain(), o_, true)
			var sheet := Art.pic("stickers")
			var i := maxi(0, Art.STICKERS.find(q.get("sticker", "question")))
			var k := s.y * 0.72
			draw_texture_rect_region(sheet, Rect2(-k / 2.0, -k / 2.0, k, k), Rect2(i % 6 * 192, i / 6 * 192, 192, 192))
		draw_rect(o_, Color(0, 0, 0, 0.35), false, 1.0)
		var c := o_.grow(rim)
		match look:
			"black": # corners
				for x: float in [-1.0, 1.0]: for y: float in [-1.0, 1.0]:
					var e := Vector2(c.size.x / 2.0 * x, c.size.y / 2.0 * y) + Vector2(x, y) * 3.0
					var k := w * 0.045 + 13.0
					draw_colored_polygon(PackedVector2Array([e, e - Vector2(k * x, 0), e - Vector2(0, k * y)]), Color("c8b898"))
					draw_line(e - Vector2(k * x, 0), e - Vector2(0, k * y), Color("7a6c50"), 1.5, true)
			"sleeve": # the film over it, and the light on that
				draw_colored_polygon(PackedVector2Array([Vector2(c.position.x + w * 0.1, c.position.y), Vector2(c.position.x + w * 0.34, c.position.y), Vector2(c.position.x + w * 0.04, c.end.y), Vector2(c.position.x, c.end.y), Vector2(c.position.x, c.position.y + w * 0.4)]), Color(1, 1, 1, 0.13))
		draw_set_transform(Vector2.ZERO)
		if look == "scrap":
			for x: float in [-1.0, 1.0]: _washi(at + Vector2(c.size.x / 2.0 * x, -c.size.y / 2.0).rotated(turn_), 0.7 * x, id)
		if q.get("note", "") != "": _note(at + Vector2(s.x * 0.5 - (54.0 if w > 300 else 50.0), s.y * 0.5 - (18.0 if w > 300 else 6.0)), q.note, 0.05, w > 300)

	func _washi(at: Vector2, a: float, id: String) -> void:
		draw_set_transform(at, a)
		var c := [Color("d86a7a"), Color("5a9a7a"), Color("5a7ac0"), Color("d89a3a")][(absi(id.hash()) + 1) % 4] as Color
		draw_rect(Rect2(-32, -9, 64, 18), Color(c, 0.85))
		for i in 7: draw_line(Vector2(-28 + i * 9, -9), Vector2(-32 + i * 9, 9), Color(1, 1, 1, 0.5), 2.5)
		draw_set_transform(Vector2.ZERO)

	## His own go on top, on something yellow.
	func _note(at: Vector2, s: String, a: float, big: bool) -> void:
		var wide := 138.0 if big else 112.0
		var px := 21 if big else 19
		var tall := _tall(Kit.hand, s, px, wide - 14.0)
		var r := Rect2(-wide / 2.0, -tall / 2.0 - 7.0, wide, tall + 16.0)
		draw_set_transform(at, a)
		Filing.soft(self, r, Vector2(2, 3))
		draw_rect(r, Filing.NOTE)
		draw_multiline_string(Kit.hand, r.position + Vector2(7, 7 + px * Kit.grown(Kit.hand) * 0.86), s, HORIZONTAL_ALIGNMENT_CENTER, wide - 14.0, px, -1, Filing.INK)
		draw_set_transform(Vector2.ZERO)

	func _tall(f: Font, s: String, px: int, wide: float) -> float: return f.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, wide, px).y

	## What Mom's written, as big as goes in, and who it's from.
	func _words(r: Rect2, id: String, px: int) -> void:
		var q := MomBook.one(id)
		var from := "from " + str(q.by)
		if look == "sleeve": return _label(r, q.cap, from, px)
		var small := px - 7
		var f: Font = Kit.hand
		while px > 15 and _tall(f, q.cap, px, r.size.x) + _tall(f, from, small, r.size.x) + 8.0 > r.size.y:
			px -= 1
			small = maxi(14, px - 6)
		var y := r.position.y + px * Kit.grown(f) * 0.9
		draw_multiline_string(f, Vector2(r.position.x, y), q.cap, HORIZONTAL_ALIGNMENT_CENTER, r.size.x, px, -1, ink())
		y += _tall(f, q.cap, px, r.size.x) + 8.0 - px * 0.9 + small * 0.9
		draw_multiline_string(f, Vector2(r.position.x, y), from, HORIZONTAL_ALIGNMENT_CENTER, r.size.x, small, -1, Color(ink(), 0.7))

	## Off a label maker, a strip to a line.
	func _label(r: Rect2, cap: String, from: String, px: int) -> void:
		px = int(px * 0.62)
		var y := r.position.y
		for w: Array in [[cap.to_upper(), px, Color("1f3f78")], [from, px, Color("a8322c")]]:
			var line := ""
			for q: String in (w[0] + " \n").split(" "):
				if q == "\n" or Kit.bold.get_string_size(line + q, HORIZONTAL_ALIGNMENT_LEFT, -1, w[1]).x > r.size.x - 14.0:
					var wide := Kit.bold.get_string_size(line.strip_edges(), HORIZONTAL_ALIGNMENT_LEFT, -1, w[1]).x + 14.0
					var o_ := Rect2(r.position.x + (r.size.x - wide) / 2.0, y, wide, w[1] + 8.0)
					Filing.soft(self, o_, Vector2(1, 2), 0.08, 2)
					draw_rect(o_, w[2])
					draw_line(o_.position + Vector2(0, 1.5), o_.position + Vector2(wide, 1.5), Color(1, 1, 1, 0.25), 1.5)
					draw_string(Kit.bold, o_.position + Vector2(7, w[1] * 0.92 + 3.0), line.strip_edges(), HORIZONTAL_ALIGNMENT_LEFT, -1, w[1], Color("f4f4f0"))
					y += w[1] + 11.0
					line = ""
				line += q + " "
			y += 6.0

	func _sewn(l: Rect2, r: Rect2) -> void:
		var c := Color("d8483a")
		for x: float in [l.position.x + 40.0, r.end.x - 40.0]:
			for i in 15: draw_line(Vector2(x - 7, l.position.y + 34 + i * 31), Vector2(x + 7, l.position.y + 50 + i * 31), c, 3.5, true)
		var tag := Rect2(l.end.x - 170, l.position.y + 120, 340, 96)
		Filing.sheet(self, tag, Color("f6f0de"), -0.02)
		middle(tag.get_center() + Vector2(0, 13), "BOWLING", 44, Color("2c4a94"), Kit.hand)
		_note(Vector2(l.end.x, l.position.y + 300), "Sewn shut. For once, we agree.", 0.03, true)


# ================================================================ the robot

static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED: the album: " + w)
	var all := ""
	for d: String in ["res://", Extras.DIR]:
		for f: String in DirAccess.get_files_at(d):
			if f.ends_with(".gd") and f != "album.gd" and FileAccess.file_exists(d + f): all += FileAccess.get_file_as_string(d + f).c_unescape()
	for id: String in every():
		var q := one(id)
		if not all.contains("\"%s\"" % q.on): bad.call("nobody says \"%s\" anymore, so %s would never be taken" % [q.on, id])
		if q.cap.length() > 90: bad.call("too long under %s" % id)
		if str(q.get("note", "")).length() > 40: bad.call("too long on %s" % id)
		if q.sticker not in Art.STICKERS: bad.call("no sticker called %s" % q.sticker)
	box().clear()
	await g.go("pudding", "square")
	if g.place.things.has(ID): bad.call("it's there before there's anything in it")
	heard(g, "Norb", MOMENTS.al_pie.on)
	heard(g, "Norb", MOMENTS.al_pie.on)
	if list() != ["al_pie"]: bad.call("it took %s" % [list()])
	G.flags["case_pie"] = true
	G.flags["eyes"] = true
	G.flags.erase(OPENS)
	_t = 0.0
	tick(g, 1.0)
	if not g.place.things.has(ID): return bad.call("it isn't there")
	if "al_exam" not in list() or "al_exam" in pages() or not sewn(): bad.call("what's at the back isn't sewn shut")
	g.norb.position = g.place.nearest_free(Vector3(AT[0], 0, AT[1] + 1.2))
	if g._in_reach(ID) > 90.0: bad.call("he can't reach it")
	if not wants(ID): bad.call("no marker")
	await g.story.use(ID)
	if fresh() != 0 or wants(ID): bad.call("he's looked at it, and it doesn't know")
	G.flags[OPENS] = true
	for id: String in every(): G.flags[every()[id].past] = true
	catch_up()
	if pages().size() != every().size() or sewn(): bad.call("some are missing")
	var b := Book.new({"l": pages(), "sewn": false})
	for i in b.leaves(): b.turn(1)
	b.free()
	if fresh() > 3: bad.call("%d can't be turned to" % fresh())
	for id: String in every(): sub("seen")[id] = 1
	var n := 0
	while not chat(g.story, "Mom").is_empty() and n < 30:
		await (chat(g.story, "Mom")[0][1] as Callable).call()
		n += 1
	if n != TALK.size() - 1: bad.call("Mom had %d things to say" % n)
	print("ROBOT: %d pictures in the album" % pages().size())

class_name Aim
## What a mission wants a photograph of, just now. When there's something, it can't be missed: a little camera hangs over the thing itself,
## the button's on it when he's close enough, and using it takes the picture as well. The list says it needs the camera, too.
## Two ways to ask for one:
## - A stop of a case with "snap": true. Taking the picture is what gets him past it, instead of looking at the thing.
## - A file in extras/ with `static func snaps(s: Story) -> Array`, [[its id, where it can be taken from, how close], ...], and
##   `static func snapped(s: Story, id: String) -> void` for afterwards, which can await. The picture's kept under the id.

const NEAR := 5.5 # how close he has to get, in meters


## [[its id, where it can be taken from, how close], ...], here. A fourth is what to zoom in on, from there, if that takes the zoom lens (extras/lens.gd).
static func wanted(s: Story) -> Array:
	if G.hero != "Norb" or not G.has("camera") or s.g.place == null: return []
	var l: Array = []
	if s.now.get("id", "") == "photos":
		for id: String in Story.ERRANDS:
			if id not in G.photos and s.g.place.things.has(id): l.append([id, s.sights(id), NEAR])
	var stop := _stop(s)
	if stop != "": l.append([stop, [s.g.place.things[stop].at], NEAR] + ([Cases.next(G.follow).zoom] if Cases.next(G.follow).has("zoom") else []))
	for f: GDScript in Extras.having("snaps"): l += f.call("snaps", s)
	return l.filter(func(q: Array) -> bool: return s.g.place.things.has(q[0]))


## What the case he's following wants a picture of, if it's here.
static func _stop(s: Story) -> String:
	if G.follow == "" or not Cases.next(G.follow).has("snap"): return ""
	var id := s.case_id()
	return id if s.g.place.things.has(id) and s.case_at(id) == G.follow else ""


## He's got it. True if it was for one of these, and they've said what they had to say.
static func got(s: Story, id: String) -> bool:
	if id == _stop(s):
		var q := Cases.next(G.follow)
		if await Waits.stop(s, q): return true
		var print_: Control = Lens.Print.new(id) if q.has("zoom") and Photos.tex(id) != null else null
		if print_:
			s.g.ui.add_child(print_)
			await s.g.wait(0.6)
		await s._case(G.follow)
		if print_: print_.queue_free()
		return true
	for f: GDScript in Extras.having("snaps"):
		if (f.call("snaps", s) as Array).any(func(q: Array) -> bool: return q[0] == id):
			await f.call("snapped", s, id)
			return true
	return false


## The one he could take from where he's standing, or nothing.
static func near(g: Game) -> String: return _nearest(g)[0]


## Where that is: the middle of the picture.
static func spot(g: Game, id: String) -> Vector3:
	var q := _nearest(g)
	return q[1] if q[0] == id else g.place.things[id].at


static func _nearest(g: Game) -> Array:
	var got := ["", Vector3.ZERO]
	var far := INF
	for q: Array in wanted(g.story):
		for at: Vector3 in q[1]:
			var d := at.distance_to(g.norb.position)
			if d < minf(far, float(q[2]) * (Lens.FAR if q.size() > 3 else Lens.zoom())) and sees(g, at):
				far = d
				got = [q[0], at]
	return got


static func sees(g: Game, at: Vector3) -> bool:
	return g.place.clear(g.norb.position, at + (g.norb.position - at).limit_length(0.8))


static func words() -> String: return "%s  Take a photo" % Controls.key("photo")


## The sign over it: the same green as the arrow, which hangs under it when it's pointing there.
static func sign_(c: CanvasItem, q: Vector2, col: Color) -> void:
	var dark := Color(0, 0, 0, 0.8)
	var body := Rect2(q - Vector2(15, 10), Vector2(30, 21))
	c.draw_rect(Rect2(q - Vector2(6, 15), Vector2(12, 7)).grow(2.0), dark)
	c.draw_rect(body.grow(2.0), dark)
	c.draw_rect(Rect2(q - Vector2(6, 15), Vector2(12, 7)), col)
	c.draw_rect(body, col)
	c.draw_circle(q + Vector2(0, 1), 7.5, dark)
	c.draw_circle(q + Vector2(0, 1), 4.0, col)
	c.draw_rect(Rect2(q + Vector2(8, -7), Vector2(4, 3)), dark)


## What to zoom in on, measured from the thing itself, or nothing if the camera can do it as it is.
static func high(g: Game, id: String) -> Vector3:
	for q: Array in wanted(g.story): if q[0] == id and q.size() > 3: return Vector3(q[3][0], q[3][1], q[3][2])
	return Vector3.ZERO


## The end of the line in the corner, for a stop that wants a picture.
static func note(stop: Dictionary) -> String:
	if not stop.has("snap"): return ""
	if not stop.has("zoom"): return Controls.words(" Needs the camera: {photo}, close up.")
	return Controls.words(" Needs the camera: {photo}.") if Lens.has() else " Needs the camera, with a zoom lens: $%d at Circuit Barn, on Maple Street." % Gear.price(Lens.ID)

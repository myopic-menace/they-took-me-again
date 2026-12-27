class_name StreetSigns
extends RefCounted
## A sign on every corner, with a name for each way, and a number on every mailbox. Only one word to a sign: two of them turn to mush.

const PLATE := {"row": "2f5f4a", "lane": "34506e"} # streets are green and lanes are blue, so he can tell which is which from further off
const WHITE := "f4f0e0"
const PLATES := 24


static func street(p: Place) -> void:
	var n := Roads.net(p)
	for q: Dictionary in n.cross:
		var at := _corner(p, q)
		if at == Vector3.INF: continue
		var id := "lf_c_%s_%s" % [q.row.key, q.lane.key]
		p.put("lf_corner", at.x, at.z, 0, {"a": _word(q.row.name), "b": _word(q.lane.name)}, {"id": id, "name": "%s and %s" % [q.row.name, q.lane.name], "reach": 1.3})
		p.things[id].lf = [q.row.key, q.lane.key]
	var l: Array = []
	for m: Node in p._still.get_children():
		if m.get_meta("kind", "") != "mailbox" or p.room_of(m.position) >= 0 or Roads.street_of(p, m.position).is_empty(): continue
		l.append([m.position, str(Roads.number(m.position.x))])
	var plates: Array = [] # there are only a few, and they go on whichever mailboxes he's near
	for i in mini(PLATES, l.size()):
		var k := p.put("lf_number", l[i][0].x, l[i][0].z, 0, {"t": l[i][1]}, {"free": true})
		plates.append([k, k.find_children("*", "Label3D", true, false)[0]])
	p.set_meta("lf_numbers", l)
	p.set_meta("lf_plates", plates)


static func hang(p: Place, at: Vector3) -> void:
	var near: Array = p.get_meta("lf_numbers").filter(func(q: Array) -> bool: return absf(q[0].x - at.x) < 48.0 and absf(q[0].z - at.z) < 48.0)
	if near.size() > PLATES: near.sort_custom(func(a: Array, b: Array) -> bool: return a[0].distance_squared_to(at) < b[0].distance_squared_to(at))
	var free: Array = []
	var spots := {}
	for q: Array in near.slice(0, PLATES): spots[q[0]] = q[1]
	for k: Array in p.get_meta("lf_plates"):
		if not is_instance_valid(k[0]): continue
		k[0].visible = spots.erase(k[0].position)
		if not k[0].visible: free.append(k)
	for at_: Vector3 in spots:
		if free.is_empty(): return
		var k: Array = free.pop_back()
		k[0].position = at_
		k[0].visible = true
		(k[1] as Label3D).text = spots[at_]


## Whichever corner's got room for a post.
static func _corner(p: Place, q: Dictionary) -> Vector3:
	for d: Vector2 in [Vector2(-1.3, -1.3), Vector2(-1.3, 5.3), Vector2(5.3, -1.3)]:
		var at := Vector3(q.x + d.x, 0, q.z + d.y)
		var free := p.underfoot(at) == 13 and p.room_of(at) < 0
		for i in range(-1, 2):
			for j in range(-1, 2):
				for k: Array in p.blocks.get(Vector2i(floori(at.x) + i, floori(at.z) + j), []):
					if (k[0] as Rect2).grow(0.45).has_point(Vector2(at.x, at.z)): free = false
		if free: return at
	return Vector3.INF


static func _word(name_: String) -> String: return name_.get_slice(" ", 0).to_upper()


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"lf_corner":
			m.size = Vector3(0.2, 3.0, 0.2)
			m.bar(Vector3.ZERO, Vector3(0, 3.16, 0), 0.045, Color("7c8488")).ball(Vector3(0, 3.2, 0), Vector3(0.07, 0.07, 0.07), Color("8f979a"))
			_blade(m, 2.9, 0.0, o.a, PLATE.row)
			_blade(m, 2.2, 90.0, o.b, PLATE.lane)
		"lf_number":
			m.size = Vector3.ZERO
			m.box(Vector3(0, 1.5, 0.1), Vector3(0.96, 0.5, 0.05), Color(WHITE)).box(Vector3(0, 1.5, 0.115), Vector3(0.88, 0.42, 0.05), Color("26303a"))
			m.say(Vector3(0, 1.5, 0.15), Vector3.ZERO, o.t, 0.44, Color(WHITE))
		_: return false
	return true


static func _blade(m: Kit.Mesher, y: float, turn: float, t: String, c: String) -> void:
	var w := 0.3 + Kit.bold.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 48).x / 48.0 * 0.44
	m.at(Vector3(0, y, 0), Vector3(0, turn, 0)) # in front of the post, so the post isn't in the middle of the word
	m.box(Vector3(0, 0, 0.07), Vector3(w, 0.5, 0.05), Color(WHITE), 0, 0.05).box(Vector3(0, 0, 0.07), Vector3(w - 0.07, 0.43, 0.07), Color(c), 0, 0.12)
	m.say(Vector3(0, 0, 0.115), Vector3.ZERO, t, 0.44, Color(WHITE))
	m.at()


static func verb(id: String) -> String: return "Read the signs" if id.begins_with("lf_c_") else ""


## Whatever he's got to say about either of them, by turns.
static func use(s: Story, id: String) -> bool:
	if not id.begins_with("lf_c_"): return false
	var l: Array = []
	for k: String in s.g.place.things[id].lf: l += Streets.SIGNS.get(k, [])
	var n := int(G.looked.get(id, 0))
	G.looked[id] = n + 1
	s.g.bark(l[n % l.size()] if not l.is_empty() else "%s. I'm RIGHT where I thought I was." % s.g.place.things[id].name)
	return true


# ---------------------------------------------------------------- the name of the street, as he turns onto it

static var _name: Label
static var _was := ""
static var _on := 0.0
static var _show := 0.0
static var _wait := 0.0

static func tick(g: Game, dt: float) -> void:
	if g.place.key != "pudding" or Streets.STAGE < 1:
		if _name and is_instance_valid(_name): _name.modulate.a = 0.0
		return
	if _name == null or not is_instance_valid(_name):
		_name = UI.words("", 24, Color("f2ead2"), Kit.bold)
		_name.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
		_name.add_theme_constant_override("outline_size", 8)
		_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_name.modulate.a = 0.0
		g.ui.add_child(_name)
		g.ui.move_child(_name, g.ui.over.get_index()) # behind any page he opens
	_wait -= dt
	if _wait <= 0.0:
		_wait = 0.5
		hang(g.place, g.norb.position)
		g.place._clear_dark() # one may have come to a mailbox behind a building
	var r := Roads.under(g.place, g.norb.position, _was)
	if r.is_empty() or r.name == _was or g.place.inside >= 0: _on = 0.0
	else:
		_on += dt
		if _on > 0.7: # not for somebody who's only crossing
			_was = r.name
			_show = 3.0
			_name.text = _was
	_show = maxf(0.0, _show - dt)
	_name.modulate.a = move_toward(_name.modulate.a, 1.0 if _show > 0.0 else 0.0, dt * 2.5)
	if _name.modulate.a > 0.0:
		_name.reset_size()
		_name.position = Vector2((g.size.x - _name.size.x) / 2.0, g.size.y - 96.0)


static func robot(g: Game) -> void:
	if Streets.STAGE < 1: return
	await g.go("pudding", "porch")
	var p := g.place
	var n := Roads.net(p)
	if Roads.address(p, Vector3(10.4, 0, 35.6)) != "300 Maple Street": push_error("ROBOT FAILED: Norb lives at \"%s\"" % Roads.address(p, Vector3(10.4, 0, 35.6)))
	for q: Dictionary in n.cross:
		var id := "lf_c_%s_%s" % [q.row.key, q.lane.key]
		if not p.things.has(id):
			push_error("ROBOT FAILED: no sign where %s meets %s" % [q.row.name, q.lane.name])
			continue
		if p.path(g.norb.position, p.things[id].at).is_empty(): push_error("ROBOT FAILED: nobody can get to %s" % id)
		await g.story.use(id)
	var had := {}
	for m: Node in p._still.get_children():
		if m.get_meta("kind", "") != "mailbox": continue
		var a := Roads.address(p, m.position)
		if had.has(a): push_error("ROBOT FAILED: two houses at %s" % a)
		had[a] = true
	print("SIGNS: %d corners, %d houses with a number" % [n.cross.size(), had.size()])
	var plain: Array = [] # and it's what he's told, when he's asked the way to one
	var told := 0
	for h: String in p.houses:
		var r := Rect2(p.houses[h].rect)
		var said := Atlas._numbered(p, Vector3(r.get_center().x, 0, r.end.y - 1.0))
		if said.is_empty() or said[0].is_valid_int(): told += int(not said.is_empty())
		elif Atlas.address(p, Vector3(r.get_center().x, 0, r.end.y - 1.0)).begins_with("A house"): plain.append("%s %s" % [h, said])
	print("SIGNS: told the number of %d houses, not of %s" % [told, plain])
	if told < 20: push_error("ROBOT FAILED: an address without its number")
	if p.things.has("es_float") and not Atlas.address(p, p.things.es_float.at).begins_with("The pier"): push_error("ROBOT FAILED: the pier's at \"%s\"" % Atlas.address(p, p.things.es_float.at))
	await g.go("basement", "stairs")
	if not Atlas.road("@Wanda", "pudding").contains("Boulevard. Up the stairs"): push_error("ROBOT FAILED: from the basement she's at \"%s\"" % Atlas.road("@Wanda", "pudding"))
	print("SIGNS: from the basement: ", Atlas.road("@Wanda", "pudding"))
	g.errand = ["pudding", "@Wanda", "Wanda"] # and that's what the corner of the screen says
	for i in 90: await g.get_tree().process_frame
	if not g.ui.case_box.visible or not g.ui.case_sub.text.contains("Boulevard. Up the stairs"): push_error("ROBOT FAILED: the corner says \"%s\"" % g.ui.case_sub.text)
	g.errand = []

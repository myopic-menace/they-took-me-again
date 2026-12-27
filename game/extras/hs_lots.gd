class_name HsLots
extends RefCounted
## People's houses. One call puts one down, front yard and all: HsLots.lot(p, x, z, "south", "b3").
## A lot is SIZE metres each way, (x, z) is its north west corner, and its south edge is the sidewalk.
##
## Every mesh is kept by Kit.prop(), by style and paint, so a street costs next to nothing the second time.
##
## What can be said about one, all of it optional:
##   style   a name from HsParts.STYLES       paint   a number, for the colors
##   yard    a name from HsYards.LIST, or "" for nothing       fence   a name from HsParts.FENCES
##   home    a name from HsHomes.HOMES: he can go in
## Whatever isn't said is picked by the id, and differs from the lots next to it, so a house always looks the same.
##
## Which doors open: a door mat and a lamp by the door mean that he can go in, now or later. No mat, and the button says
## "Knock": it's somebody's house, and it stays shut. Norb never talks about a key there, because there isn't one.

const SIZE := 14
const LAWNS := [Color("5f7340"), Color("66793f"), Color("587243"), Color("6e7a48"), Color("637c3c")]
const GRAVEL := Color("7c7a74")
const VOICE := "Behind The Door"
const NAMES := {VOICE: "e8d0a0"}


static func _roll(id: String, what: String, n: int) -> int:
	return absi(hash(id + "/" + what)) % n


## One from the list that nobody in this place has yet. If they've all gone, it starts again.
static func _deal(p: Place, id: String, what: String, from: Array) -> Variant:
	var had: Dictionary = p.get_meta("hs_" + what, {})
	var i := _roll(id, what, from.size())
	var least: int = from.map(func(q: Variant) -> int: return had.get(q, 0)).min()
	while had.get(from[i], 0) > least: i = (i + 1) % from.size()
	had[from[i]] = had.get(from[i], 0) + 1
	p.set_meta("hs_" + what, had)
	return from[i]


static func lot(p: Place, x: int, z: int, _facing: String, id: String, o := {}) -> void:
	if HsHomes.known(o.get("home", "")): # until one of that name is built, it stays shut
		HsHomes.build(p, x, z, id, o)
		return
	var style: String = o.get("style", "")
	if style == "":
		var near: Array = p.get_meta("hs_last", [])
		var l := HsParts.STYLES.keys().filter(func(k: String) -> bool: return k not in near)
		style = _deal(p, id, "style", l)
	remember(p, style)
	var paint: int = o.paint if o.has("paint") else _deal(p, id, "paint", range(HsParts.PAINTS.size())) # all of them, before any comes round again
	var q := HsParts.plan(style, paint)
	var w: int = q.w
	var d: int = q.d
	var x0 := x + (SIZE - w) / 2
	var z0 := z + 9 - d
	var mid := Vector3(x0 + w / 2.0, 0, z0 + d / 2.0)
	var n := p.put("hs_house", mid.x, mid.z, 0, HsParts.ready(style, paint), {"free": true})
	n.set_meta("lot", id)
	p.set_meta("hs_fronts", p.get_meta("hs_fronts", []) + [n])
	solid(p, x0, z0, w, d, n)
	p.houses[id] = {"rect": Rect2i(x0, z0, w, d), "o": {"roof": "none"}, "lines": [], "roof": null, "shell": n} # for his map
	lamps(p, id, mid, {"style": style})
	var door := Vector3(mid.x + q.door, 0, z0 + d)
	var u := {"id": "hs_k_" + id, "name": "A front door", "reach": 1.5}
	p.put("hs_spot", door.x, door.z + 0.2, 0, {}, u.merged({"free": true}))
	p.things["hs_k_" + id].who = _deal(p, id, "who", HsDoors.DOORS.keys())
	yard(p, x, z, id, q, door, o)


## Its windows, lit. Somebody gets home, and later on they go to bed, and a few of them sit up with the television.
static func lamps(p: Place, id: String, mid: Vector3, look: Dictionary) -> void:
	var l: Array = []
	for k: String in ["", "tv"]:
		var n := Kit.prop("hs_lit", look.merged({"kind": k})) # not put(), which turns whatever's in a room back on
		n.position = mid
		p.add_child(n)
		n.visible = false
		(n as MeshInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		l.append(n)
	if p.houses.has(id): p.houses[id].lamps = l
	var on := 17.6 + _roll(id, "home", 30) / 12.0
	var off := 21.4 + _roll(id, "bed", 30) / 12.0
	p.set_meta("hs_lamps", p.get_meta("hs_lamps", []) + [[id, l[0], l[1], on, off, off + (0.0 if _roll(id, "owl", 3) else 1.0 + _roll(id, "late", 30) / 10.0), 5.6 + _roll(id, "up", 20) / 12.0]])


## Whether anybody's up, and what they've got on: "", "lamp" or "tv".
static func awake(q: Array, h: float) -> String:
	if h < 5.5: h += 24.0
	if BigDay.kind() == "dark": return "lamp" if h >= q[3] and h < maxf(q[5], 23.0) else "" # candles, and nobody goes to bed on a night like that
	if h >= q[3] and h < q[4] or h >= q[6] and h < 7.4: return "lamp"
	return "tv" if h >= q[4] and h < q[5] else ""


static func lights(p: Place, h: float) -> void:
	for q: Array in p.get_meta("hs_lamps", []):
		var shell: Variant = p.houses[q[0]].get("shell") if p.houses.has(q[0]) else null
		var up: bool = not is_instance_valid(shell) or (shell as Node3D).visible # or it's out of the way of the one next door
		var on := awake(q, h) if q[0] != p.inside_house and up else "" # with him in there, the wall they're on isn't up
		var his := SdOwls.at_home(p, q[0]) if on != "" or SdOwls.out_with_bags() else ""
		if his != "" and q[0] != p.inside_house and up: on = "" if his == "off" else "lamp"
		q[1].visible = on == "lamp"
		q[2].visible = on == "tv"


static var _wait := 0.0
static var _in := ""

static func tick(g: Game, dt: float) -> void:
	if g.place.has_meta("hs_fronts"): _murmur(g, dt)
	_wait = _wait - dt if g.place.inside_house == _in else 0.0
	_in = g.place.inside_house
	if _wait > 0.0 or not g.place.has_meta("hs_lamps"): return
	_wait = 1.5
	lights(g.place, g.hour)


static func people(p: Place) -> void:
	lights(p, G.hour)


static func remember(p: Place, style: String) -> void:
	var l: Array = p.get_meta("hs_last", [])
	p.set_meta("hs_last", (l + [style]).slice(-3))


## Nobody walks through it, and nobody sees through it.
static func solid(p: Place, x: int, z: int, w: int, d: int, n: Node) -> void:
	p.block(Vector3(x + w / 2.0, 0, z + d / 2.0), Vector3(w, 1, d), 0.0, n)
	for i in w:
		for k: int in [z, z + d]: p.edges[Vector3i(x + i, k, 0)] = {"kind": "wall", "house": ""}
	for j in d:
		for k: int in [x, x + w]: p.edges[Vector3i(k, z + j, 1)] = {"kind": "wall", "house": ""}


## The path, the drive, the mailbox, the fence, and whatever they've got out the front.
static func yard(p: Place, x: int, z: int, id: String, q: Dictionary, door: Vector3, o := {}) -> void:
	p.ground(x, z, SIZE, SIZE, LAWNS[_roll(id, "lawn", LAWNS.size())], 6)
	var dx := floori(door.x)
	var out := floori(door.z)
	p.ground(dx, out, 1, z + SIZE - out, Places.WALK, 13)
	var right := x + SIZE # how far the lawn goes, on that side
	if q.has("garage"):
		var g := roundi(door.x - q.door + q.garage - 1.5)
		p.ground(g, out, 3, z + SIZE - out, GRAVEL, 13)
		right = g
		if _roll(id, "car", 3) > 0: p.put("car", g + 1.5, z + 11.4, 0, {"c": ["6a7a8a", "8a5a4a", "5a6a50", "a89a78", "4a4a58"][_roll(id, "paintjob", 5)]})
	var side := -1 if dx - x > right - dx - 1 else 1 # where there's the most room
	var a := x + 0.4 if side < 0 else dx + 1.4
	var b := dx - 0.4 if side < 0 else right - 0.4
	p.put("mailbox", minf(dx + 1.6, right + 0.2) if side < 0 else dx - 0.6, z + SIZE - 0.5, 0, {"c": ["50687c", "7a4a4a", "5a6a50", "3e3e48", "a88a4a"][_roll(id, "mail", 5)]})
	var fence: String = o.get("fence", HsParts.FENCES[_roll(id, "fence", HsParts.FENCES.size())])
	if fence != "":
		var c: String = ["d8d2c2", "d8d2c2", "b8a888", "8fa0a0"][_roll(id, "white", 4)]
		_run(p, fence, x + 0.2, dx - 0.2, z + SIZE - 0.35, c)
		_run(p, fence, dx + 1.2 if side > 0 else dx + 2.0, right - 0.2, z + SIZE - 0.35, c)
	var what: String = o.get("yard", "?")
	if what == "?": what = _deal(p, id, "yard", HsYards.LIST.keys())
	var far: float = {"trampoline": 11.95, "pool": 11.95}.get(what, 12.3)
	if what != "":
		var at := clampf((a + b) / 2.0, a + 1.3, b - 1.3) if b - a > 2.6 else (a + b) / 2.0
		p.put("hs_y_" + what, at, z + far, 0, {}, {"id": "hs_y_" + id, "name": HsYards.LIST[what][0], "reach": 1.9})
		p.things["hs_y_" + id].yard = what
	if what == "mower": # as far as he got
		p.ground(floori(a), z + 11, maxi(1, floori((b - a) / 2.0)), 2, Color("7d9350"), 6)
	# up against the front of the house
	var wall := out + (2.3 if q.get("porch", "") in ["full", "deep", "deck"] else 0.55)
	match _roll(id, "beds", 4) if wall < z + 10.5 or what == "" else 3: # there's no room in front of a porch as well
		0, 1:
			if b - a > 2.4: p.put("flowerbed", (a + b) / 2.0, wall, 0, {"w": 2.4})
		2:
			for i in int((b - a) / 1.5): p.put("bush", a + 0.8 + i * 1.5, wall, i * 70.0, {"flowers": ["d87a9a", "e8d05a", "e8e4d8"][_roll(id, "bloom", 3)]} if _roll(id, "blooms", 2) else {})
	if _roll(id, "tree", 3) == 0 and o.get("home", "") == "": p.put("tree", x + 0.9, z + 4.5, 0, {"n": _roll(id, "leaf", 6), "s": 0.8})
	elif _roll(id, "tree", 3) == 1: p.put("bush", x + 0.9, z + 6.2)
	if _roll(id, "cans", 2): p.put("bin", floori(door.x - q.door - q.w / 2.0) - 0.55, z + 7.4, 0, {"c": ["6a7074", "4a6a8a", "5a6a50"][_roll(id, "can", 3)]})


static func _run(p: Place, kind: String, a: float, b: float, z: float, c: String) -> void:
	var n := snappedf(b - a, 0.5)
	if n >= 1.0: p.put("hs_fence", (a + b) / 2.0, z, 0, {"kind": kind, "n": n, "c": c if kind == "picket" else "ffffff"}) # nobody paints a hedge


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("hs_"): return false
	match kind:
		"hs_lit":
			HsParts.lit(m, HsParts.plan(o.style, 0, o.get("more", {})), o.get("kind", ""))
			m.size = Vector3.ZERO
		"hs_trim":
			HsParts.trim(m, o.plan)
			m.size = Vector3.ZERO
		"hs_fence": HsParts.fence(m, o.kind, o.n, Color(o.c))
		"hs_spot": m.size = Vector3.ZERO # somewhere to stand, and nothing to see
		"hs_mat":
			m.size = Vector3.ZERO
			m.box(Vector3(0, 0.03, 0), Vector3(0.95, 0.05, 0.6), Color(o.get("c", "7a5236")), 15).box(Vector3(0, 0.035, 0), Vector3(0.8, 0.052, 0.46), Color(o.get("c", "7a5236")).lightened(0.12), 15)
			if o.has("t"): m.say(Vector3(0, 0.066, 0.04), Vector3(-90, 0, 0), o.t, 0.17, Color("2a2420"))
		"hs_lamp": # by a door that opens
			m.size = Vector3.ZERO
			m.box(Vector3(0, 1.72, 0.03), Vector3(0.12, 0.22, 0.05), Color("3a3a40")).box(Vector3(0, 1.84, 0.12), Vector3(0.05, 0.04, 0.18), Color("3a3a40"))
			m.cyl(Vector3(0, 1.58, 0.17), 0.06, 0.09, 0.22, Color("ffdc90"), 0, 1.5, 8).cyl(Vector3(0, 1.8, 0.17), 0.12, 0.02, 0.1, Color("3a3a40"), 0, 0, 8)
			m.light(Vector3(0, 1.6, 0.6), Color("ffc878"), 1.1, 4.0)
		_: return HsYards.build(kind, m)
	return true


static func verb(id: String) -> String:
	if id.begins_with("hs_k_"): return "Knock"
	if id.begins_with("hs_y_") and Game.me.place.things.has(id) and int(Game.me.place.things[id].get("seen", 0)) > 0:
		return {"hoop": "Take a shot", "well": "Make a wish ($1)", "trampoline": "Have a bounce" if int(Game.me.place.things[id].seen) > 1 else ""}.get(Game.me.place.things[id].get("yard", ""), "")
	return ""


static func use(s: Story, id: String) -> bool:
	if id.begins_with("hs_y_"):
		var t: Dictionary = s.g.place.things.get(id, {})
		if not t.has("yard"): return false
		if WayHome.closer(s.g, id): return true
		var n := int(t.get("seen", 0))
		t.seen = n + 1
		if n > 0 and t.yard == "hoop": await TryIt.shoot(s.g, t.node) # he's said what he thinks of it, so he can use it
		elif n > 0 and t.yard == "well": TryIt.wish(s.g)
		elif n > 1 and t.yard == "trampoline": await TryIt.bounce(s.g, t.node)
		else: s.g.bark(HsAgain.yard(id.trim_prefix("hs_y_"), t.yard, n))
		return true
	if id.begins_with("hs_k_"):
		await knock(s, id.trim_prefix("hs_k_"))
		return true
	return false


## He knocks. Whoever writes a street can say what's heard there: const HEARD := {"b3": ["a line", "another"]}, in any file here.
## Otherwise it's whoever hs_doors.gd says it is.
static func knock(s: Story, at: String) -> void:
	if await Sides.door(s, at): return
	var g := s.g
	var own: Array = Extras.table("HEARD").get(at, [])
	g.lock()
	Sound.play("thud", -8.0, 1.5)
	await g.wait(0.18)
	Sound.play("thud", -8.0, 1.5)
	await g.wait(0.7)
	if not own.is_empty():
		var box := Extras.box("biscuit" if Biscuit.HEARD.has(at) else "nb") # the same count as for what gets out by itself, or he knocks and hears it twice
		var n := int(box.get("d_" + at, 0))
		box["d_" + at] = n + 1
		if own.size() == 1 and n % 2: await HsDoors.hear(s, Fresh.of(HsAgain.KNOCKS)) # there's only the one thing to hear, and he's heard it
		else: await g.say(VOICE, own[n % own.size()])
	else: await HsDoors.hear(s, HsDoors.knocks(at, g.place.things["hs_k_" + at].who, up(g.place, at, g.hour)))
	g.hush()
	g.loose()


## Whether anybody's still up in there. In the daytime they always are.
static func up(p: Place, at: String, h: float) -> bool:
	if h > 7.0 and h < 21.0: return true
	return p.get_meta("hs_lamps", []).any(func(q: Array) -> bool: return q[0] == at and awake(q, h) != "")


static var _hush := 6.0

## Now and then, going past, something can be heard in there.
static func _murmur(g: Game, dt: float) -> void:
	_hush -= dt
	if _hush > 0.0: return
	_hush = 2.0
	if g.place.inside_house != "" or not g.guards.is_empty() or SdOwls.out_with_bags(): return
	for n: Node3D in g.place.get_meta("hs_fronts", []):
		var k := "hs_k_" + str(n.get_meta("lot"))
		if not g.place.things.has(k) or n.position.distance_to(g.norb.position) > 8.0: continue
		var what: String = HsDoors.DOORS[g.place.things[k].who]["in"]
		if what == "" or not up(g.place, n.get_meta("lot"), g.hour): continue
		HsDoors.noise(what, -19.0)
		_hush = 14.0
		return


static func robot(g: Game) -> void:
	while g.story.now.get("id", "") != "after" or g.busy > 0: await g.get_tree().process_frame
	for who: String in HsDoors.DOORS:
		var q: Dictionary = HsDoors.DOORS[who]
		for l: Array in q.knocks + [["~" + q["in"]]]:
			await HsDoors.hear(g.story, l)
			for t: String in l:
				if t.begins_with("~") and t != "~" and not ResourceLoader.exists("res://sounds/%s.ogg" % HsDoors.SOUNDS.get(t.substr(1), t.substr(1))): push_error("ROBOT FAILED, no such sound: %s, behind %s" % [t, who])
	for kind: String in HsYards.LIST:
		if HsAgain.YARDS.get(kind, []).size() < 3: push_error("ROBOT FAILED, he doesn't notice another yard with " + kind)
	g.hush()
	for key: String in ["pudding", "zz_shut"]: # and a street that's only there while somebody's building one
		if key != "pudding" and not Extras.table("PLACES").has(key) or not g.get_place(key).has_meta("hs_fronts"): continue
		await g.go(key, g.get_place(key).spots.keys()[0])
		g.ui.fade(0.0, 0.0)
		for n: Node3D in g.place.get_meta("hs_fronts"):
			for h: float in [12.0, 12.0, 12.0, 12.0, 3.0, 3.0]:
				g.hour = h
				await g.story.use("hs_k_" + str(n.get_meta("lot")))
				await g.get_tree().process_frame # or it's one long knock, all over town
				if g.busy != 0: push_error("ROBOT FAILED, stuck at the door of " + str(n.get_meta("lot")))

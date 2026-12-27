class_name Keys
extends RefCounted
## Doors that are shut at sensible times, and where the key to each of them is. A lock never gets in the way of anything:
## shut for the night, he can wait at it till it opens (afterhours.gd), and any other lock's open for whatever the story, a case or
## a chore wants in there. It never shuts while he's inside, or on his nose.
## Once he has a key, he keeps it. Kept in Extras.box("keys"): the doors he has opened, till the next time they're shut.

## door: where it is, what's behind it, the key (in G.ITEMS), where that is [thing, prop, x, z, turn, name], what he says at the
## door, when he finds the key and when it opens, and the hours it's shut. No hours: always, till he's opened it once.
## after: what he says where the key was, if there's anything left there. empty: before there are nights to get to, it's only shut when there's nobody in.
## No key: it's only ever a matter of waiting.
const LOCKS := {
	"celldoor": {"place": "pudding", "in": Rect2(83, 26, 4, 5.1), "key": "cellkey", "at": ["ky_cell", "ky_hook", 77.09, 31.5, 90, "Nail on the wall"],
		"shut": "Locked. The key's on a nail, by the window. It's got its own little board, so nobody LOSES it.",
		"got": "The key to the cell. It says \"KEY TO THE CELL\". He's a very TRUSTING man.", "open": "It's open. I've broken INTO jail. Nobody's ever done it in that direction."},
	"libdoor": {"place": "pudding", "in": Rect2(60, 24, 13, 11), "key": "libkey", "at": ["ky_lib", "ky_rock", 69.4, 36.0, 0, "A rock"], "hours": [20.0, 8.0],
		"shut": "\"CLOSED. OPEN AT EIGHT.\" It's after hours. ...There's a rock by the bush. Since when has a library got a rock?",
		"got": "It's hollow. It's got a KEY in it. It's got a due date on it, too.", "open": "After hours. The books are all still here. They don't get to go home.",
		"after": "Just the rock, now. It's still a very suspicious rock."},
	"boothdoor": {"place": "east", "in": Rect2(45, 55, 5, 4), "key": "boothkey", "at": ["ky_booth", "ky_hook", 5.7, 55.09, 0, "Nail on the wall"], "hours": [6.0, 18.0],
		"shut": "Locked till it's dark. There's a note. \"KEY'S AT THE GOLF HUT, WITH ALL THE OTHER THINGS I'VE LOST.\"",
		"got": "\"BOOTH\". It was on a nail, under a visor. That's where I'd keep a secret.", "open": "Nobody's in. It's just me and the Large Man."},
	"transdoor": {"place": "hill", "in": Rect2(36, 13, 9, 8), "key": "transkey", "at": ["ky_trans", "ky_hook", 24.09, 11.6, 90, "Nail on the wall"],
		"shut": "\"1,000 WATTS. KEEP OUT. KEY'S IN WITH THE RECORDS, LOU, WHERE YOU ALWAYS LEAVE IT.\" He writes to himself. He's very POLITE to himself.",
		"got": "It's warm. Everything in here's a bit warm.", "open": "A thousand watts, and one lock. I'd have gone the other way around."},
	"barndoor": {"place": "pudding", "in": Rect2(103, 25, 12, 10), "key": "barnkey", "at": ["ky_barn", "ky_peg", 115.6, 22.0, 0, "A key on a peg"], "hours": [21.0, 9.0], "empty": true,
		"shut": "\"SHUT. SPARE KEY'S OUT BACK, BY THE DISH. IT GETS A BETTER SIGNAL THERE.\" That's just good science.",
		"got": "It's on a peg. By the dish. So THAT'S what it's been listening to.", "open": "All the TVs are off. They look bigger, when they're not busy."},
	"up_d_barber": {"place": "up_town", "in": Rect2(20, 7, 9, 9), "key": "lylekey", "at": ["ky_lyle", "ky_pot", 28.4, 16.7, 0, "A flower pot"], "hours": [19.0, 8.0], "empty": true,
		"shut": "\"GONE HOME. LYLE.\" There's a flower in a pot, out here. It's plastic. Somebody's been watering it.",
		"got": "It was under the pot. The flower knew. It never said a word.", "open": "Nobody's in. There's just the chairs. They're all facing the mirror. They've been talking.",
		"after": "It's a plastic flower. It's doing REALLY well."},
	"up_d_wash": {"place": "up_town", "in": Rect2(67, 6, 11, 10), "key": "washkey", "at": ["ky_wash", "ky_sock", 77.2, 16.9, 0, "One sock"], "hours": [22.0, 7.0], "empty": true,
		"shut": "\"CLOSED. LOST A SOCK? IT'S OUTSIDE.\" There's one, over there. It's got a very pointy toe.",
		"got": "There's a key in the toe. That's why it was lost. Somebody lost it on purpose.", "open": "All of the machines are empty. One of them's still warm.",
		"after": "One sock. The other one's at large."},
	"nd_door": {"place": "up_town", "in": Rect2(4, 8, 12, 8), "key": "comickey", "at": ["ky_comic", "ky_box", 14.0, 17.0, 0, "A box marked FREE"], "hours": [22.0, 9.0], "empty": true,
		"shut": "\"BACK AT NINE. IF YOU'RE BARNABY, IT'S IN THE FREE BOX.\" I'm not Barnaby. But I CAN read.",
		"got": "It was under issue one of \"KEYS OF THE WORLD\". Nobody's ever wanted issue one.", "open": "Every comic there is, and nobody to say \"are you going to BUY that\".",
		"after": "The rest of it's all issue two. Of DIFFERENT things."},
	"up_d_bank": {"place": "up_town", "in": Rect2(33, 6, 12, 10), "hours": [18.0, 8.0], "empty": true,
		"shut": "It's a bank. It opens at eight. There's no key under anything. I looked under everything."},
}
const MEDALS := {"ky_all": ["Key Witness", "Every lock. Every key. I put them all back. ...I put ONE back.", "Open every locked door in town that's got a key."]}
const FACTS := ["Most locks only keep out people who'd have knocked.", "There are only so many shapes a key can be. Somewhere, there's a stranger who could open my house. I think about him.",
	"The first locks were made of wood. So were the first burglars' excuses.", ["night", "Everything's locked at night. That's when the good stuff's in there, thinking."]]

static var _next := 0.0


static func box() -> Dictionary: return Extras.box("keys")


static func opened(id: String) -> bool: return box().get(id, false)


static func _keyed() -> Array: return LOCKS.keys().filter(func(k: String) -> bool: return LOCKS[k].has("key"))


static func medal(id: String) -> bool: return id == "ky_all" and _keyed().all(func(k: String) -> bool: return box().get("ever_" + k, false))


static func left() -> Array:
	return [["Locked doors", _keyed().filter(func(k: String) -> bool: return box().get("ever_" + k, false)).size(), _keyed().size(), "Try the handle. What's written on the door says where to look.", "Some doors are locked at some hours. Most of them have a key, somewhere."]]


## Whether it's a time when that one's shut.
static func _hours(q: Dictionary) -> bool:
	if not q.has("hours"): return true
	var a: float = q.hours[0]
	var b: float = q.hours[1]
	return G.hour >= a and G.hour < b if a < b else G.hour >= a or G.hour < b


## For anybody who'd rather not stand behind a locked door: whether this one is shut at this hour, wherever he is himself.
## It can still be open just now, if a case needs it or he has unlocked it: that's lock on the door itself.
static func closed(id: String) -> bool: return LOCKS.has(id) and _hours(LOCKS[id]) and not opened(id)


## Whether that's something he's on. One he's never heard of can wait till he's found the key.
static func _begun(c: String) -> bool:
	return c != "" and (c == G.follow or int(G.cases.get(c, 0)) > 0 or not Cases.LIST.any(func(q: Dictionary) -> bool: return q.id == c))


## Something in there that he's been sent to, by the story or by anything he's in the middle of.
## Shut for the night is shut: then he can wait at the door till it opens (afterhours.gd).
static func _needed(s: Story, q: Dictionary) -> bool:
	if _strict(q): return AfterHours.early(LOCKS.find_key(q)) or AfterHours.at_night(s.g.place, q["in"])
	return _minded(s, q) or _in_there(s, q).any(func(id: String) -> bool: return _sent_to(s, id))


static func _strict(q: Dictionary) -> bool: return AfterHours.on() and q.has("hours") and q.get("key", "") != "boothkey"


## Somebody's in, where it only shuts if there's nobody.
static func _minded(s: Story, q: Dictionary) -> bool:
	if q.has("empty") and s.g.place.folk.values().any(func(f: Node3D) -> bool: return not f.has_meta("away") and f.position.y > -10.0 and (q["in"] as Rect2).has_point(Vector2(f.position.x, f.position.z))): return true
	return false


## All that's in there.
static func _in_there(s: Story, q: Dictionary) -> Array[String]:
	var room: Rect2 = q["in"]
	var l: Array[String] = []
	for id: String in s.g.place.things:
		var at: Vector3 = s.g.place.things[id].at
		if room.has_point(Vector2(at.x, at.z)) and not id.begins_with("ky_") and not LOCKS.has(id): l.append(id)
	return l


static func _sent_to(s: Story, id: String) -> bool:
	return id in [s.goal_id(), s.case_id()] or s.now.get("on", {}).has(id) or Extras.wants(id) or _begun(s.case_at(id))


static func _look(s: Story, p: Place) -> void:
	if p == null or not is_same(p, s.g.place) or s.g.norb == null: return
	for id: String in LOCKS: _see_to(s, p, id)


static var _round: Array = [] # the ones still to be looked at, this time round
static var _asked := "" # the one it's at,
static var _ask: Array[String] = [] # and what's in there that nobody's been asked about yet

static func _see_to(s: Story, p: Place, id: String) -> void:
	var due := _due(s, p, id)
	if due >= 0: _turn(s, p, id, due > 0 and not _needed(s, LOCKS[id]))


## 1 if it's a time for that door to be shut, 0 if it isn't, and -1 if it's no business of this file's just now.
static func _due(s: Story, p: Place, id: String) -> int:
	if p == null or s.g.norb == null: return -1
	var q: Dictionary = LOCKS[id]
	if q.place != p.key: return -1
	if id == "celldoor": return -1 # that's one of the bars, not a door in a wall
	var dd: Array = p.doors.filter(func(d: Dictionary) -> bool: return d.id == id)
	if dd.is_empty() or dd[0].lock not in ["", q.shut]: return -1 # somebody else has it nailed up
	var due := G.special == "" and G.hero == "Norb" and s.cases_open() and _hours(q)
	if not due and q.has("hours"): box().erase(id)
	return int(due and not opened(id))


static func _turn(s: Story, p: Place, id: String, shut: bool) -> void:
	if _due(s, p, id) < 0: return # he's gone somewhere else in the meantime
	var q: Dictionary = LOCKS[id]
	var dd: Array = p.doors.filter(func(d: Dictionary) -> bool: return d.id == id)
	var me := Vector2(s.g.norb.position.x, s.g.norb.position.z)
	shut = shut and not opened(id) and not (q["in"] as Rect2).has_point(me) # a story can put him down in there
	if shut == (dd[0].lock != ""): return
	if not shut: p.unlock(id)
	elif not (q["in"] as Rect2).grow(0.6).has_point(me) and me.distance_to(Vector2(dd[0].at.x, dd[0].at.z)) > 3.0: p.lock(id, q.shut)
	padlock(dd[0].leaf, dd[0].lock != "" and q.has("key"))


## A brass padlock, on a door that there's a key to somewhere. A door that never opens doesn't have one. leaf is the door itself, x how
## far along it.
static func padlock(leaf: Node3D, on: bool, x := 0.8) -> void:
	var was := leaf.get_node_or_null("padlock")
	if was == null and on:
		var m := Kit.Mesher.new()
		for z: float in [-0.09, 0.09]: # it can be seen from both sides
			m.box(Vector3(x, 0.9, z), Vector3(0.24, 0.2, 0.07), Color("e8b83a"), 0, 0.35)
			m.box(Vector3(x, 0.9, z * 1.45), Vector3(0.04, 0.09, 0.02), Color("3a2a1a"))
			for side: float in [-0.08, 0.08]: m.box(Vector3(x + side, 1.05, z), Vector3(0.035, 0.12, 0.04), Color("c8ccd4"))
			m.box(Vector3(x, 1.12, z), Vector3(0.195, 0.035, 0.04), Color("c8ccd4"))
		was = Kit.show(m.done())
		was.name = "padlock"
		leaf.add_child(was)
	if was: was.visible = on


## The cell's door, open, for good.
static func _swing(p: Place) -> void:
	if not p.things.has("celldoor") or p.things.celldoor.get("open", false): return
	var n: Node3D = p.things.celldoor.node
	p.things.celldoor.open = true
	padlock(n, false)
	for q in p.pens: q.shut = false
	n.position = Vector3(84.0, 0, 30.5)
	n.rotation.y = PI / 2
	p.unblock(n)
	p.block(n.position, n.get_meta("size"), 90.0, n)
	p._mark_paths()


static func people(p: Place) -> void:
	if G.special != "" or G.hero != "Norb": return
	for id: String in LOCKS:
		var q: Dictionary = LOCKS[id]
		if q.place != p.key or not q.has("key"): continue
		var a: Array = q.at
		if not p.things.has(a[0]) and (q.has("after") or q.key not in G.items):
			p.put(a[1], a[2], a[3], a[4], {}, Places.u(a[0], a[5], "", {"free": true, "reach": 1.5}))
	if p.key == "pudding" and not p.things.has("ky_bunk"):
		p.put("ky_mint", 86.2, 27.3, 0, {}, Places.u("ky_bunk", "The bunk", "", {"free": true, "reach": 1.7}))
		if opened("celldoor"): _swing(p) # before he's put anywhere: he may have saved in there
		elif p.things.has("celldoor"): padlock(p.things.celldoor.node, true, 0.3)
	if Game.me: _look(Game.me.story, p)


static func tick(g: Game, dt: float) -> void:
	if not _ask.is_empty(): # and a few of the things behind it at a time
		for i in mini(3, _ask.size()):
			if not _sent_to(g.story, _ask.pop_back()): continue
			_ask.clear()
			_turn(g.story, g.place, _asked, false)
			return
		if _ask.is_empty(): _turn(g.story, g.place, _asked, true)
		return
	if not _round.is_empty(): # one door a frame: a hundred files get asked about everything that's in there
		_asked = _round.pop_back()
		var due := _due(g.story, g.place, _asked)
		if due < 0: return
		if due > 0 and _strict(LOCKS[_asked]):
			_turn(g.story, g.place, _asked, not _needed(g.story, LOCKS[_asked]))
			return
		if due > 0 and not _minded(g.story, LOCKS[_asked]): _ask = _in_there(g.story, LOCKS[_asked])
		if _ask.is_empty(): _turn(g.story, g.place, _asked, due > 0 and not _minded(g.story, LOCKS[_asked]))
		return
	_next -= dt
	if _next > 0.0: return
	_next = 0.5
	_round = LOCKS.keys()


static func verb(id: String) -> String:
	for k: String in LOCKS:
		if LOCKS[k].has("key") and id == LOCKS[k].at[0]: return {"ky_rock": "Look under the rock", "ky_pot": "Look under the pot", "ky_sock": "Look in the sock", "ky_box": "Look in the box"}.get(LOCKS[k].at[1], "Take the key")
		if id == k: return "Look at the lock" if opened(k) else "Unlock it" if LOCKS[k].get("key", "") in G.items else "Try the door"
	return "Look at the bunk" if id == "ky_bunk" else ""


static func use(s: Story, id: String) -> bool:
	if id == "ky_bunk":
		s.g.bark("There's a MINT on the pillow. He leaves one for the criminals. ...There's never been a criminal. That's the same mint.")
		return true
	for k: String in LOCKS:
		var q: Dictionary = LOCKS[k]
		if q.has("key") and id == q.at[0]:
			if q.key in G.items:
				s.g.bark(q.after)
				return true
			if not q.has("after"): s.g.place.remove(id)
			s.g.give(q.key)
			s.g.bark(q.got)
			G.save()
			return true
		if id != k: continue
		if k == "celldoor" and opened(k):
			s.g.bark("It's open. He'll never notice. He's never noticed anything.")
			return true
		if k != "celldoor" and not s.g.place.doors.any(func(d: Dictionary) -> bool: return d.id == k and d.lock == q.shut): return false
		if q.get("key", "") not in G.items:
			Sound.play("locked")
			s.g.bark(q.shut)
			return true
		box()[k] = true
		box()["ever_" + k] = true
		if k == "celldoor": _swing(s.g.place)
		else: s.g.place.unlock(k)
		Sound.play("key")
		s.g.bark(q.open)
		G.save()
		return true
	return false


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("ky_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var brass := Color("e0b84a")
	match kind:
		"ky_hook": # a nail, a ring, and what's on it
			m.size = v.call(0.4, 0.0, 0.1)
			m.box(v.call(0, 1.5, 0.02), v.call(0.42, 0.5, 0.03), Color("6a4a34"), 1)
			m.box(v.call(0, 1.66, 0.06), v.call(0.05, 0.05, 0.1), Color("8a8a90"))
			for i in 8:
				var a := i * TAU / 8.0; var b := (i + 1) * TAU / 8.0
				m.bar(v.call(cos(a) * 0.07, 1.58 + sin(a) * 0.07, 0.08), v.call(cos(b) * 0.07, 1.58 + sin(b) * 0.07, 0.08), 0.014, brass)
			m.box(v.call(0, 1.42, 0.08), v.call(0.04, 0.2, 0.03), brass, 0, 0.4).box(v.call(0.05, 1.35, 0.08), v.call(0.07, 0.04, 0.03), brass, 0, 0.4)
		"ky_rock":
			m.size = v.call(0.5, 0.3, 0.4)
			m.ball(v.call(0, 0.12, 0), v.call(0.26, 0.2, 0.2), Color("8d8d92"), 13)
			m.box(v.call(0.05, 0.03, 0.19), v.call(0.12, 0.03, 0.03), Color("4a4a50"))
		"ky_peg": # a stake in the grass
			m.size = v.call(0.3, 1.0, 0.3)
			m.box(v.call(0, 0.5, 0), v.call(0.1, 1.0, 0.1), Color("8a6a4a"), 1)
			m.box(v.call(0, 0.82, 0.09), v.call(0.05, 0.04, 0.1), Color("8a8a90"))
			m.box(v.call(0, 0.76, 0.13), v.call(0.14, 0.12, 0.03), brass, 0, 0.4).box(v.call(0, 0.6, 0.13), v.call(0.04, 0.22, 0.03), brass, 0, 0.4).box(v.call(0.05, 0.52, 0.13), v.call(0.08, 0.04, 0.03), brass, 0, 0.4)
		"ky_pot":
			m.size = v.call(0.4, 0.8, 0.4)
			m.cyl(v.call(0, 0, 0), 0.14, 0.2, 0.32, Color("b8603c"))
			m.cyl(v.call(0, 0.28, 0), 0.17, 0.17, 0.05, Color("3a2a20"))
			m.cyl(v.call(0, 0.32, 0), 0.02, 0.02, 0.4, Color("4aa04a"))
			for i in 5:
				var a := i * TAU / 5.0
				m.ball(v.call(cos(a) * 0.1, 0.76 + sin(a) * 0.1, 0.02), v.call(0.07, 0.07, 0.03), Color("f06aa0"))
			m.ball(v.call(0, 0.76, 0.05), v.call(0.06, 0.06, 0.04), Color("ffe04a"))
		"ky_sock":
			m.size = v.call(0.5, 0.2, 0.3)
			m.box(v.call(-0.1, 0.06, 0), v.call(0.36, 0.1, 0.15), Color("f0ece0")).box(v.call(0.14, 0.06, 0.09), v.call(0.15, 0.1, 0.3), Color("f0ece0"))
			m.box(v.call(-0.2, 0.065, 0), v.call(0.04, 0.11, 0.16), Color("d84a4a")).box(v.call(-0.12, 0.065, 0), v.call(0.04, 0.11, 0.16), Color("d84a4a"))
		"ky_box":
			m.size = v.call(0.7, 0.4, 0.5)
			m.box(v.call(0, 0.2, 0), v.call(0.7, 0.4, 0.5), Color("b08a5a"), 1)
			for i in 5: m.box(v.call(-0.24 + i * 0.12, 0.42, 0), v.call(0.05, 0.16, 0.36), [Color("d83a6a"), Color("4a8ad0"), Color("e8c84a"), Color("5ab06a"), Color("e8e0d0")][i])
			m.box(v.call(0, 0.2, 0.255), v.call(0.42, 0.18, 0.01), Color("f4ecd8"))
		"ky_mint":
			m.size = v.call(0.1, 0.1, 0.1)
			m.cyl(v.call(0, 0.62, 0), 0.05, 0.05, 0.03, Color("8ae0c0"), 0, 0.3)
	return true


static func robot(g: Game) -> void:
	var bad := func(what: String) -> void: push_error("ROBOT FAILED: keys: " + what)
	var s := g.story
	for id: String in LOCKS:
		var q: Dictionary = LOCKS[id]
		await g.go(q.place, g.get_place(q.place).spots.keys()[0])
		var p := g.place
		g.set_hour(float(q.hours[0]) + 1.0 if q.has("hours") else 12.0, true)
		var mid: Vector2 = (q["in"] as Rect2).get_center()
		var inside: Vector3 = {"celldoor": Vector3(85.25, 0, 29.25), "libdoor": Vector3(67.25, 0, 33.75), "boothdoor": Vector3(47.75, 0, 58.25), "transdoor": Vector3(40.25, 0, 17.25)}.get(id, p.nearest_free(Vector3(mid.x, 0, mid.y + 2.0)))
		if p.grid.is_point_solid(p.cell(inside)): bad.call("nowhere to stand in " + id)
		var there := func() -> bool: return not p.grid.get_id_path(p.cell(p.nearest_free(g.norb.position)), p.cell(inside)).is_empty() # whether he could walk in
		if q.has("empty"): # everybody's gone home
			for who: String in p.folk.keys():
				if (q["in"] as Rect2).has_point(Vector2(p.folk[who].position.x, p.folk[who].position.z)): p.drop(who)
		_look(s, p)
		if _needed(s, q): # a case has it open, so shut it as if there was none
			print("KEYS: %s is open for a case" % id)
			if id != "celldoor": p.lock(id, q.shut)
		if there.call(): bad.call("%s isn't shut" % id)
		if not q.has("key"): continue
		var a: Array = q.at
		if not p.things.has(a[0]): bad.call("no key for " + id); continue
		var to: Vector3 = p.things[a[0]].at
		var way := p.path(g.norb.position, to)
		if way.is_empty() or Vector2(way[-1].x - to.x, way[-1].z - to.z).length() > 1.5: bad.call("can't get to the key for %s" % id)
		await s.use(id)
		if opened(id): bad.call("%s opened by itself" % id)
		await s.use(a[0])
		if q.key not in G.items: bad.call("%s wasn't there" % q.key)
		if q.has("hours"): # he'd waited there till it opened
			g.set_hour(float(q.hours[0]) + 1.0, true)
			_look(s, p)
		g.free_for = 99.0
		await g.wait(0.3)
		await use(s, id)
		if not opened(id) or not there.call(): bad.call("%s won't open with its key" % id)
		_look(s, p)
		if not there.call(): bad.call("%s shut again" % id)
		if q.has("hours"): # it's shut again the next time, but not with him in there
			g.set_hour(float(q.hours[1]) + 0.5, true)
			_look(s, p)
			g.norb.position = inside
			g.set_hour(float(q.hours[0]) + 1.0, true)
			_look(s, p)
			if p.doors.any(func(d: Dictionary) -> bool: return d.id == id and d.lock != ""): bad.call("%s shut him in" % id)
	if not medal("ky_all"): bad.call("no medal")
	print("KEYS: ", box())

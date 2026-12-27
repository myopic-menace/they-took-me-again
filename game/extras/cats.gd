class_name Cats
extends RefCounted
## Five cats who live round about, and none of them is his. They're hard to come by: now and then ONE of them is out, somewhere
## that suits it, a little out of the way, for a while. Nobody says where, and nothing depends on it. Once he's met all five
## there's an evening when they've all come to his (and on Cat Day).
## Ash can't stand it if somebody else gets the attention, Margot yells, Magnus chases string (and his tail), Chip rolls
## about, and Alice gets into things.
## Kept in Extras.box("cats"): "met" {who: how many times he's said hello}, "pile" how often he's seen them all at once, "now"
## [which while this is, who's out, which of its spots], "nowt" how many whiles since anybody was.

const KEEPS := ["cats"]
const WHO := ["ash", "margot", "magnus", "chip", "alice"]
const NAMES := {"Ash": "a8b8d0", "Margot": "f0f0f0", "Magnus": "e8d4b0", "Chip": "c8a888", "Alice": "b8a0e0"}
## What to call them before he's read the tag
const STRANGER := {"ash": "A gray cat", "margot": "A cat in a tuxedo", "magnus": "A cat with a dark face", "chip": "A tabby cat", "alice": "A black cat"}
const HELLO := {
	"ash": [["Norb", "The tag says \"ASH\"."], ["Norb", "He's a Russian blue. He's gray. It's a code."], ["Norb", "He's looking at me as if I was late."]],
	"margot": [["Norb", "The tag says \"MARGOT\"."], ["Margot", "MRRROWWW."], ["Norb", "I'm standing right here."], ["Margot", "MRRRROWWWWW."], ["Norb", "...She makes some very good points."]],
	"magnus": [["Norb", "The tag says \"MAGNUS\"."], ["Norb", "He's been following somebody. It's his own tail."], ["Norb", "I've had investigations like that."]],
	"chip": [["Norb", "The tag says \"CHIP\"."], ["Norb", "I said hello, and she fell over."], ["Norb", "She's not hurt. She's just very welcoming."]],
	"alice": [["Norb", "The tag says \"ALICE\"."], ["Norb", "She looked me in the eye. And she did it anyway."], ["Norb", "I've never respected anybody so much."]],
}
const AGAIN := {
	"ash": ["He's purring. He's checking who saw.", "I stopped for one second. He's put my hand back.", "He's not jealous. He'd just like the others to leave.", "He's got green eyes. He KNOWS he's got green eyes."],
	"margot": ["She's dressed for the opera. She's also the opera.", "I petted her. She yelled. I stopped. She yelled louder.", "She's telling me about her day. It's all in capitals.", "White gloves. A black coat. She's here to report a crime."],
	"magnus": ["He's seen the cord on my robe. It's OVER for the cord.", "He nearly had it that time. He was one tail away.", "Blue eyes. No thoughts. One string.", "He's caught it! ...He doesn't know what to DO with it."],
	"chip": ["Over she goes. And over. And over. She's in the next county.", "She's got little light brown spots. It's as if somebody was holding toast.", "I rubbed her belly. I've still got the hand. This is a TRUSTED cat.", "You can't knock her down. She's already there."],
	"alice": ["It was on the box. Now it's not on the box. She's solved it.", "Don't. Alice. Don't. ...She did.", "She's got something in her mouth. It's my pen. It's my GOOD pen.", "She's been in my pocket. She's left me the lint."],
}
const YELLS := ["MRROWWW.", "MROW. MROW. MROW.", "MRRRAAAOW?", "WOW. WOWWW.", "MEH. MEHHHH."]
const MEDALS := {"cats_all": ["Known To The Cats", "Five of them. I didn't choose them. They held a meeting.", "Say hello to all five cats."], "cats_pile": ["No Room On The Rug", "I stood very still for six minutes. My foot's asleep. So's everybody.", "Find all five cats in the basement at once."]}
const FACTS := [
	"A cat's got thirty two muscles in each ear. It uses all of them not to listen.",
	"A group of cats is called a clowder. Or a \"glaring\". I've been IN a glaring.",
	"Siamese kittens are born white. They go dark where they're cold. They're a thermometer.",
	"A cat only meows at people. They don't do it to each other. It's customer service.",
	["basement", "Never make eye contact with a cat. Blink slowly. That's how you sign the contract."],
	"A cat's whiskers are about as wide as the cat. It carries its own ruler.",
	"Cats sleep most of the day. So does everybody who's ever cracked a case.",
	["pudding", "Two people in a doorway each step aside. The SAME side. It's the oldest dance there is."],
]
## Where each of them goes: [place, x, z], or [place, a lot or one of the GROUNDS in Streets, and how far from its corner].
## They end up on the nearest bit of floor. The first is for a town that hasn't got its new streets yet.
const HAUNTS := {
	"ash": [["pudding", 22.0, 43.4], ["fair", 31.0, 22.4], ["longbox", 5.4, 3.4], ["pudding", "big_park", 57.0, 24.0], ["pudding", "B6", 12.0, 10.0], ["pudding", "community", 2.0, 16.5]], # wherever there'd be people looking
	"margot": [["pudding", 35.4, 43.2], ["mall", 41.0, 20.0], ["up_town", 18.0, 40.0], ["pudding", "church", 14.5, 43.0], ["pudding", "radio", 37.5, 9.0], ["pudding", "middle", 2.0, 19.0]], # wherever it carries, and out in the open: she's heard, so she's looked for
	"magnus": [["pudding", 68.0, 43.6], ["lake", 36.0, 28.0], ["up_town", 7.0, 14.2], ["pudding", "C5", 12.0, 10.0], ["pudding", "P5", 12.0, 10.0], ["pudding", "M1", 12.0, 10.0]], # yarn, socks, rope, fishing line
	"chip": [["pudding", 19.5, 36.9], ["lake", 30.0, 24.0], ["farm", 24.0, 32.0], ["pudding", "small_park", 40.0, 38.0], ["pudding", "garden", 25.0, 16.0], ["pudding", "big_park", 80.0, 38.0]], # grass, and room
	"alice": [["pudding", 60.0, 37.2], ["mall", 58.0, 26.0], ["east", 46.0, 30.0], ["pudding", "storage", 46.5, 16.0], ["pudding", "grocery", 46.5, 16.0], ["pudding", "C3", 12.0, 10.0]], # where there's something to get into
}
const HOME := [[4.2, 5.4], [6.4, 4.6], [6.2, 7.2], [3.9, 3.9], [7.6, 6.8]] # when they've all come to his
const TURN := 1500.0 # how long one stays out, or nobody does
const OUT := 0.55 # how often there's anybody at all
const DRY := 3 # but never longer than this many whiles in a row without
const PARTY := 9 # and this often, once he's met them all, it's everybody at his

static var here := {} # who's in this place now: {who: {node, body, mode, t, ...}}
static var _at: Place
static var _look := 0.0


static func box() -> Dictionary: return Extras.box("cats")


static func met() -> Dictionary:
	if not box().get("met") is Dictionary: box()["met"] = {}
	return box()["met"]


static func medal(id: String) -> bool: return (id == "cats_all" and met().size() >= 5) or (id == "cats_pile" and int(box().get("pile", 0)) > 0)
static func left() -> Array: return [["Cats he's met", met().size(), 5, "They turn up when they like. It's never when you're looking.", "I saw a tail go around a corner."]]
static func called(who: String) -> String: return who.capitalize() if met().has(who) else STRANGER[who]


## Which while this is.
static func turn_() -> int: return int(G.seconds / TURN)


## Who's out just now, and where: [who, which of its spots], or nobody. It's settled once for each while, and saved, so going
## back in and out doesn't bring another one.
static func due(g: Game) -> Array:
	var b := box()
	if b.get("now") is Array and int(b.now[0]) == turn_(): return [] if str(b.now[1]) == "" else [str(b.now[1]), int(b.now[2])]
	var who := ""
	var spot := 0
	if randf() < OUT or int(b.get("nowt", 0)) >= DRY or "cat" in Today.list(): # that's one he's been told to find
		var fresh := WHO.filter(func(k: String) -> bool: return not met().has(k))
		who = (fresh if not fresh.is_empty() and randf() < 0.75 else WHO).pick_random()
		var l := range(HAUNTS[who].size()).filter(func(i: int) -> bool: return open(HAUNTS[who][i], g))
		var near := l.filter(func(i: int) -> bool: # more often than not it's this end of town, or he'd never see one
			var q: Array = HAUNTS[who][i]
			return g.place != null and g.norb != null and q[0] == g.place.key and spot_at(q).distance_to(g.norb.position) < 130.0)
		spot = (near if not near.is_empty() and randf() < 0.6 else l).pick_random()
	b["nowt"] = 0 if who != "" else int(b.get("nowt", 0)) + 1
	b["now"] = [turn_(), who, spot]
	return [] if who == "" else [who, spot]


static func spot_at(q: Array) -> Vector3:
	if not q[1] is String: return Vector3(q[1], 0, q[2])
	var c: Vector2i = (Streets.GROUNDS[q[1]][0] as Rect2i).position if Streets.GROUNDS.has(q[1]) else Streets.corner(q[1])
	return Vector3(c.x + q[2], 0, c.y + q[3])


## Whether there's such a place yet, and he could be in it.
static func open(q: Array, _g: Game) -> bool:
	if q[1] is String: return Streets.out(q[1])
	return q[0] == "pudding" or q[0] == "longbox" or G.did("been_" + q[0])


## Whether they've all come to his.
static func all_home() -> bool: return RealDays.today() == "cats" or met().size() >= 5 and (int(box().get("pile", 0)) == 0 or turn_() % PARTY == PARTY - 1)


static func out_(g: Game) -> bool:
	return G.hero == "Norb" and G.special == "" and not g.story.now.get("no_cases", false) and not g.story.now.get("aside", false)


static func people(p: Place) -> void:
	if Game.me == null: return
	here = {}
	_at = p
	_clear(p)
	if out_(Game.me): _settle(Game.me, p)


static func _clear(p: Place) -> void:
	for who: String in WHO: p.remove("cats_" + who)
	if p.has_meta("cats"):
		for n: Variant in p.get_meta("cats"): if is_instance_valid(n): n.queue_free()
	p.set_meta("cats", [])


static func _settle(g: Game, p: Place) -> void:
	if p.key == "basement" and all_home():
		for i in 5: add(p, WHO[i], p.nearest_free(Vector3(HOME[i][0], 0, HOME[i][1])))
		if int(box().get("piled", -1)) != turn_(): box()["pile"] = int(box().get("pile", 0)) + 1
		box()["piled"] = turn_()
		return
	var d := due(g)
	if d.is_empty() or HAUNTS[d[0]][d[1]][0] != p.key: return
	add(p, d[0], p.nearest_free(spot_at(HAUNTS[d[0]][d[1]])))


## He can be in town for hours. When it's somebody else's turn, they change over while he isn't there to see.
static func _change(g: Game) -> void:
	if not out_(g) or g.place.key != "pudding" or Bike.carries(): return
	var b := box()
	if b.get("now") is Array and int(b.now[0]) == turn_(): return
	var me := g.norb.position
	for who: String in here: if is_instance_valid(here[who].node) and here[who].node.position.distance_to(me) < SEEN: return
	here = {}
	_clear(g.place)
	var d := due(g)
	if not d.is_empty() and spot_at(HAUNTS[d[0]][d[1]]).distance_to(me) > SEEN: _settle(g, g.place)


const SEEN := 45.0


static func add(p: Place, who: String, at: Vector3) -> void:
	var id := "cats_" + who
	p.remove(id) # there's only one of each
	var up := 0.36 if who == "alice" else 0.0
	var n := p.put("cats_none", at.x, at.z, 35, {}, {"id": id, "name": called(who), "free": true, "y": up, "reach": 1.35})
	n.scale = Vector3.ONE * 1.2
	var poses := {}
	for k: String in ["sit", "walk", "lie"]:
		var q := Kit.prop("cats_cat", {"who": who, "pose": k})
		q.visible = k == "sit"
		n.add_child(q)
		poses[k] = q
	var c := {"node": n, "poses": poses, "pose": "sit", "home": Vector3(at.x, up, at.z), "mode": "", "t": randf_range(1.0, 4.0), "path": PackedVector3Array(), "look": 0.0}
	if who == "alice": # she's on a box, with something of somebody's
		var b := p.put("cats_box", at.x, at.z, 35, {}, {"free": true})
		var mug := p.put("cats_mug", at.x, at.z, 0, {}, {"free": true})
		mug.position = Vector3(at.x, 0.36, at.z) + Vector3(0.2, 0, 0.16)
		c["mug"] = mug
		p.get_meta("cats").append_array([b, mug])
	here[who] = c
	if who == "chip": # lying whichever way there's most room to roll
		for i in 8:
			if room(p, c, 1.0) or room(p, c, -1.0): break
			n.rotation.y = i * TAU / 8.0


## Whether she can roll over that way (1 or -1) without going through a wall, a couch or a person.
static func room(p: Place, c: Dictionary, way: float) -> bool:
	var a: float = c.node.rotation.y
	var side := Vector3(cos(a), 0, -sin(a)) * way
	for i in 5:
		if p.hits(c.home + side * 0.225 * i, 0.2): return false
	if not p.clear(c.home, c.home + side * 1.1): return false
	var people_: Array = p.folk.values()
	if Game.me and Game.me.norb: people_.append(Game.me.norb)
	for q: Variant in people_:
		if not is_instance_valid(q) or not q.visible: continue
		var at: Vector3 = (q.position - c.home) * Vector3(1, 0, 1)
		if (at - side * clampf(at.dot(side), 0.0, 0.9)).length() < 0.42: return false
	return true


## How far up she has to be, part of the way around, for the lowest bit of her to touch the floor. She used to go through it.
static func off_floor(c: Dictionary, k: float) -> float:
	if not c.has("ups"):
		var l: Array[float] = []
		var all := PackedVector2Array()
		for q: MeshInstance3D in (c.poses.lie as Node3D).find_children("*", "MeshInstance3D", true, false) + ([c.poses.lie] if c.poses.lie is MeshInstance3D else []):
			var to := Transform3D.IDENTITY
			var up: Node3D = q
			while up != c.poses.lie:
				to = up.transform * to
				up = up.get_parent()
			for s in q.mesh.get_surface_count():
				for v: Vector3 in q.mesh.surface_get_arrays(s)[Mesh.ARRAY_VERTEX]:
					v = to * v
					all.append(Vector2(v.x, v.y))
		if not all.is_empty(): all = Geometry2D.convex_hull(all)
		for i in 33:
			var a := -i / 32.0 * TAU
			var low := 0.0
			for v in all: low = minf(low, v.x * sin(a) + v.y * cos(a))
			l.append(-low)
		c["ups"] = l
	var at := clampf(k, 0.0, 1.0) * 32.0
	return lerpf(c.ups[int(at)], c.ups[mini(32, int(at) + 1)], fmod(at, 1.0))


static func pose(c: Dictionary, k: String) -> void:
	if c.pose == k: return
	c.pose = k
	for q: String in c.poses: (c.poses[q] as Node3D).visible = q == k


static func tick(g: Game, dt: float) -> void:
	if _at != g.place: return
	_look -= dt
	if _look <= 0.0:
		_look = 4.0
		_change(g)
	for who: String in here:
		var c: Dictionary = here[who]
		if not is_instance_valid(c.node):
			here = {}
			return
		if c.node.position.distance_to(g.norb.position) > 40.0: continue
		c.t -= dt
		live(g, who, c, dt)
		if g.place.things.has("cats_" + who): g.place.things["cats_" + who]["at"] = c.node.position


static func live(g: Game, who: String, c: Dictionary, dt: float) -> void:
	var n: Node3D = c.node
	var off := (g.norb.position - n.position) * Vector3(1, 0, 1)
	var far := off.length()
	match c.mode:
		"go": # to somebody's feet
			if walk(c, dt, 3.4):
				c.mode = ""
				n.position.y = 0.0
				pose(c, "sit")
				c.t = 3.0
			return
		"follow": # there's a cord hanging off that robe
			if c.t <= 0.0:
				c.mode = ""
				c.t = 2.0
				n.position.y = 0.0
				pose(c, "sit")
				if g.place.things.has("cats_magnus"): g.place.things["cats_magnus"].reach = 1.35
				return
			c["again"] = float(c.get("again", 0.0)) - dt
			if far > 1.0 and c.again <= 0.0:
				c.again = 0.4
				c.path = g.place.path(n.position, g.norb.position)
			if far > 0.8:
				pose(c, "walk")
				walk(c, dt, minf(4.4, 1.4 + far))
			else: # a paw at it
				pose(c, "sit")
				n.position.y = 0.0
				face(n, off, dt)
				n.rotation.x = -absf(sin(c.t * 9.0)) * 0.22
			return
		"spin":
			n.rotation.y += dt * 9.5
			n.position = c.home + Vector3(sin(n.rotation.y), 0, cos(n.rotation.y)) * 0.12
			if c.t <= 0.0:
				c.mode = ""
				c.t = randf_range(2.5, 5.0)
				n.position = c.home # or he'd creep a bit further each time, till he was in the wall
				pose(c, "sit")
			return
		"roll": # over, and over, and back again
			var a: float = 1.0 - maxf(0.0, c.t) / 3.6
			var k: float = sin(a * PI)
			var side := Vector3(cos(c.look), 0, -sin(c.look)) * float(c.get("way", 1.0))
			n.position = c.home + side * k * 0.9
			c.poses.lie.rotation.z = -k * TAU * float(c.get("way", 1.0))
			c.poses.lie.position.y = off_floor(c, k if float(c.get("way", 1.0)) > 0.0 else 1.0 - k)
			if c.t <= 0.0:
				c.mode = ""
				c.t = randf_range(3.0, 6.0)
				c.poses.lie.rotation.z = 0.0
				c.poses.lie.position.y = 0.0
				n.position = c.home
			return
	n.rotation.x = 0.0
	if far < 0.42 and who != "alice" and g.norb.visible: # nobody gets stood in
		for i in 8:
			var to: Vector3 = g.place.nearest_free(n.position - (off.normalized() if far > 0.05 else Vector3(1, 0, 0)).rotated(Vector3.UP, (i + 1) / 2 * (1 if i % 2 else -1) * TAU / 8.0) * 0.9)
			if to.distance_to(g.norb.position) < 0.7 or not g.place.clear(n.position * Vector3(1, 0, 1), to): continue
			c.path = PackedVector3Array([to])
			c.mode = "go"
			return
	match who:
		"ash": if far < 6.0: face(n, off, dt) # is anybody looking?
		"margot":
			if far < 12.0: face(n, off, dt)
			if c.t <= 0.0 and far < CALLS and not g.tied() and g.place.room_of(g.norb.position) == g.place.room_of(n.position): # she's heard before she's seen
				yell(g, c, far)
		"magnus":
			if c.t <= 0.0:
				c.mode = "spin"
				c.t = randf_range(1.6, 3.2)
				c.home = n.position
				pose(c, "walk")
		"chip":
			pose(c, "lie")
			if c.t <= 0.0 and far < 5.5:
				c.t = 0.5
				for way: float in [1.0, -1.0]:
					if not room(g.place, c, way): continue
					c.mode = "roll"
					c.t = 3.6
					c.look = n.rotation.y
					c["way"] = way
					break
		"alice":
			face(n, off, dt)
			if c.has("mug") and is_instance_valid(c.mug) and not c.has("fell") and far < 3.0: c["fell"] = 0.0
			if c.has("fell") and float(c.fell) < 1.0 and is_instance_valid(c.mug): # looking right at him
				if float(c.fell) == 0.0: Sound.play("tick", -8.0)
				c.fell = minf(1.0, float(c.fell) + dt * 1.1)
				var a: float = c.fell
				c.mug.position = Vector3(c.home.x, 0, c.home.z) + Vector3(0.2 + a * 0.32, 0.36 * (1.0 - maxf(0.0, a - 0.55) / 0.45) + 0.05 * float(a >= 1.0), 0.16 + a * 0.16)
				c.mug.rotation.z = -maxf(0.0, a - 0.5) * 3.2
				if a >= 1.0: Sound.play("clunk", -8.0, 1.4)


const CALLS := 18.0 # how far off she's heard
const SEES := 9.0 # and from here on she's on the screen, so there are words over her
const ENOUGH := 4 # she's told him this many times where she is. She'll do it herself

## From her side, louder with every step he takes towards her, and more often. Nobody's to look for her for long: if he's been about and
## hasn't found her, she comes and finds him. Once he's said hello she's got less to say.
static func yell(g: Game, c: Dictionary, far: float) -> void:
	var n: Node3D = c.node
	c["told"] = int(c.get("told", 0)) + 1
	c.t = randf_range(30.0, 45.0) if c.has("petted") else lerpf(5.0, 12.0, far / CALLS) * randf_range(0.9, 1.2)
	Sound.from(n.position, "meow", -6.0 - far * 1.25, 0.85)
	if far < SEES: g.bark(Fresh.of(YELLS), n)
	if c.has("petted") or c.told < ENOUGH or far < 2.5 or Bike.on: return
	c.told = 0
	var me := g.norb.position
	for i in 8:
		var to := g.place.nearest_free(me + ((n.position - me) * Vector3(1, 0, 1)).normalized().rotated(Vector3.UP, (i + 1) / 2 * (1 if i % 2 else -1) * TAU / 8.0) * 1.4)
		if g.place.sky and g.place.underfoot(to) == Roads.ASPHALT or to.distance_to(me) > 2.5: continue # not in the middle of the street
		var way := g.place.path(n.position, to)
		if way.is_empty() or way[-1].distance_to(to) > 0.6: continue
		c.path = way
		c.mode = "go"
		return


static func face(n: Node3D, off: Vector3, dt: float) -> void:
	if off.length() > 0.1: n.rotation.y = lerp_angle(n.rotation.y, atan2(off.x, off.z), minf(1.0, dt * 5.0))


## True once it's there.
static func walk(c: Dictionary, dt: float, fast: float) -> bool:
	var n: Node3D = c.node
	if c.path.is_empty(): return true
	pose(c, "walk")
	var d: Vector3 = (c.path[0] - n.position) * Vector3(1, 0, 1)
	if d.length() < 0.14:
		c.path.remove_at(0)
	else:
		n.position += d.limit_length(fast * dt)
		n.rotation.y = lerp_angle(n.rotation.y, atan2(d.x, d.z), minf(1.0, dt * 12.0))
	c["step"] = float(c.get("step", 0.0)) + dt * fast * 4.0
	n.position.y = absf(sin(c.step)) * 0.05
	c.home = n.position * Vector3(1, 0, 1)
	return c.path.is_empty()


static func verb(id: String) -> String:
	if not id.begins_with("cats_"): return ""
	var who := id.trim_prefix("cats_")
	return "Pet %s" % (who.capitalize() if met().has(who) else (STRANGER[who] as String).to_lower().replace("a ", "the ")) if who in WHO else ""


static func use(s: Story, id: String) -> bool:
	var who := id.trim_prefix("cats_")
	if not id.begins_with("cats_") or who not in WHO: return false
	var g := s.g
	var first := not met().has(who)
	met()[who] = int(met().get(who, 0)) + 1
	Sound.play("purr", -4.0)
	G.nerve = minf(1.0, G.nerve + 0.2)
	if here.has(who) and is_instance_valid(here[who].node): g.norb.face_to(here[who].node.position)
	if first:
		if g.place.things.has(id): g.place.things[id].name = who.capitalize()
		if who == "margot": Sound.play("meow", -4.0, 0.85)
		await g.talk(HELLO[who])
		if met().size() == 5:
			G.points += 1
			g.ui.toast("That's all five cats", "Ash, Margot, Magnus, Chip and Alice. +1 Good Boy Point", Color("ffb070"))
			if not g.robot: Sound.play("win")
		Medals.give(g)
		G.save()
	else: g.bark(AGAIN[who][int(met()[who]) % 4])
	if here.has(who): here[who]["petted"] = true
	react(g, who)
	return true


## Somebody's been petted, and somebody else has seen it.
static func react(g: Game, who: String) -> void:
	if not here.has(who): return
	var c: Dictionary = here[who]
	match who:
		"magnus":
			c.mode = "follow"
			c.t = 14.0
			if g.place.things.has("cats_magnus"): g.place.things["cats_magnus"].reach = 0.0 # he's not to get in the way of a door
		"chip":
			if c.mode == "":
				c.t = 0.0
	if who != "ash" and here.has("ash"):
		var a: Dictionary = here.ash
		var to := g.place.nearest_free(g.norb.position + Vector3(0.7, 0, 0.5))
		a.path = g.place.path(a.node.position, to)
		if not a.path.is_empty(): a.mode = "go"
		if met().has("ash") and not g.robot: g.bark("Mrp.", a.node)


# ================================================================ what they look like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match kind:
		"cats_none": # nothing yet. The three ways a cat can be go on top of it
			m.size = Vector3.ZERO
			m.ball(v.call(0, 0.02, 0), v.call(0.0005, 0.0005, 0.0005), Color("1b1a22")) # too small to see
			return true
		"cats_box":
			m.size = Vector3.ZERO
			m.box(v.call(0, 0.17, 0), v.call(0.72, 0.34, 0.56), Color("b48d5c")).box(v.call(0, 0.345, 0), v.call(0.72, 0.01, 0.07), Color("d8c49a")).box(v.call(0, 0.2, 0.283), v.call(0.3, 0.12, 0.004), Color("f0e8d4"))
			return true
		"cats_mug":
			m.size = Vector3.ZERO
			m.cyl(v.call(0, 0, 0), 0.05, 0.055, 0.11, Color("4a9ad8"), 0, 0, 10).cyl(v.call(0, 0.1, 0), 0.043, 0.043, 0.012, Color("3a2418"), 0, 0, 10).bar(v.call(0.05, 0.03, 0), v.call(0.085, 0.055, 0), 0.012, Color("4a9ad8")).bar(v.call(0.085, 0.055, 0), v.call(0.05, 0.085, 0), 0.012, Color("4a9ad8"))
			return true
		"cats_cat": pass
		_: return false
	m.size = Vector3.ZERO
	var who: String = o.get("who", "ash")
	## [coat, chest and muzzle, face, paws, tail, ears, eyes, collar]
	var c: Array = {
		"ash": ["7f8ca2", "8b98ad", "7f8ca2", "76839a", "74819a", "76839a", "8ae05a", "d8484a"],
		"margot": ["25252d", "f6f6f2", "25252d", "f6f6f2", "25252d", "25252d", "d8d84a", "e85a9a"],
		"magnus": ["ecdfc6", "f4ead6", "5a4032", "5a4032", "4e372b", "4a3428", "5ab8ff", "3a8a5a"],
		"chip": ["94826c", "cbb498", "94826c", "b49c80", "6e5d4c", "7a6856", "b8d05a", "e8a03a"],
		"alice": ["1b1a22", "1f1e28", "1b1a22", "1b1a22", "1b1a22", "1b1a22", "ffd03a", "9a5ae0"]}[who].map(func(h: String) -> Color: return Color(h))
	var head: Vector3
	match str(o.get("pose", "sit")):
		"sit":
			m.ball(v.call(0, 0.13, -0.07), v.call(0.14, 0.13, 0.15), c[0]).ball(v.call(0, 0.23, 0.02), v.call(0.1, 0.17, 0.1), c[0]).ball(v.call(0, 0.23, 0.075), v.call(0.062, 0.11, 0.055), c[1])
			for x: float in [-0.05, 0.05]: m.bar(v.call(x, 0.2, 0.08), v.call(x, 0.03, 0.11), 0.03, c[0]).ball(v.call(x, 0.025, 0.125), v.call(0.034, 0.026, 0.045), c[3])
			m.bar(v.call(0.04, 0.05, -0.19), v.call(0.18, 0.04, -0.1), 0.03, c[4]).bar(v.call(0.18, 0.04, -0.1), v.call(0.19, 0.045, 0.06), 0.028, c[4])
			head = v.call(0, 0.42, 0.06)
		"walk":
			m.ball(v.call(0, 0.22, -0.02), v.call(0.1, 0.1, 0.22), c[0]).ball(v.call(0, 0.22, 0.14), v.call(0.075, 0.085, 0.08), c[1])
			for q: Array in [[-0.055, 0.12, 0.04], [0.055, 0.12, -0.03], [-0.055, -0.15, -0.04], [0.055, -0.15, 0.03]]: m.bar(v.call(q[0], 0.18, q[1]), v.call(q[0], 0.03, q[1] + q[2]), 0.028, c[0]).ball(v.call(q[0], 0.025, q[1] + q[2] + 0.01), v.call(0.032, 0.025, 0.042), c[3])
			m.bar(v.call(0, 0.26, -0.22), v.call(0, 0.42, -0.32), 0.026, c[4]).bar(v.call(0, 0.42, -0.32), v.call(0.03, 0.54, -0.3), 0.024, c[4])
			head = v.call(0, 0.33, 0.24)
		_: # on her back, with everything in the air
			m.ball(v.call(0, 0.11, -0.02), v.call(0.13, 0.11, 0.24), c[0]).ball(v.call(0, 0.165, 0.0), v.call(0.09, 0.07, 0.18), c[1])
			for q: Array in [[-0.06, 0.14, 0.03], [0.07, 0.12, 0.05], [-0.07, -0.14, -0.05], [0.06, -0.15, -0.02]]: m.bar(v.call(q[0], 0.17, q[1]), v.call(q[0] * 1.5, 0.29, q[1] + q[2]), 0.028, c[0]).ball(v.call(q[0] * 1.55, 0.3, q[1] + q[2]), v.call(0.033, 0.033, 0.033), c[3])
			m.bar(v.call(0, 0.08, -0.24), v.call(0.16, 0.04, -0.36), 0.03, c[4])
			head = v.call(0, 0.13, 0.27)
	m.ball(head, v.call(0.098, 0.088, 0.088), c[0]).ball(head + v.call(0, -0.012, 0.03), v.call(0.075, 0.066, 0.068), c[2]).ball(head + v.call(0, -0.032, 0.078), v.call(0.036, 0.026, 0.024), c[1] if who != "magnus" else c[2]).ball(head + v.call(0, -0.018, 0.1), v.call(0.011, 0.008, 0.008), Color("e89a9a") if who in ["chip", "margot"] else Color("3a3238"))
	for x: float in [-1.0, 1.0]:
		m.cyl(head + v.call(x * 0.056, 0.055, 0.0), 0.04, 0.0, 0.085, c[5], 0, 0, 5)
		m.ball(head + v.call(x * 0.036, 0.012, 0.086), v.call(0.021, 0.022, 0.012), c[6], 0, 0.5).ball(head + v.call(x * 0.036, 0.012, 0.097), v.call(0.007, 0.016, 0.005), Color("101014"))
	m.ball(head + v.call(0, -0.075, -0.01 if o.get("pose") != "walk" else -0.05), v.call(0.072, 0.018, 0.068), c[7]).ball(head + v.call(0, -0.088, 0.06 if o.get("pose") != "walk" else 0.02), v.call(0.014, 0.016, 0.01), Color("e8c848"))
	if who == "chip": # stripes, and the little light brown spots
		var y: float = {"sit": 0.24, "walk": 0.31}.get(o.get("pose", "sit"), 0.0)
		for i in 3:
			if y > 0.0: m.ball(v.call(0, y - i * (0.035 if y < 0.3 else 0.0), -0.06 - i * 0.06 + (0.12 if y > 0.3 else 0.0)), v.call(0.09, 0.022, 0.016), Color("5c4c3e"))
			m.ball(head + v.call((i - 1) * 0.03, 0.076, 0.03), v.call(0.008, 0.012, 0.03), Color("5c4c3e"))
		for q: Array in [[0.115, 0.15, -0.02], [-0.12, 0.13, -0.08], [0.09, 0.18, -0.13], [-0.085, 0.2, 0.0]]: m.ball(v.call(q[0], q[1] + (0.08 if y > 0.3 else 0.0), q[2]) * (Vector3.ONE if y < 0.3 else Vector3(0.78, 1, 1)), v.call(0.026, 0.028, 0.032), Color("d8ae78"))
	return true


static func robot(g: Game) -> void:
	var clock := G.seconds
	var outs := 0
	var seen := {}
	for t in 400: # not often, and never two at once
		G.seconds = clock + t * TURN
		var d := due(g)
		if d != due(g): push_error("ROBOT FAILED it changed its mind")
		if d.is_empty(): continue
		outs += 1
		seen[d[0]] = int(seen.get(d[0], 0)) + 1
		if not open(HAUNTS[d[0]][d[1]], g): push_error("ROBOT FAILED %s is somewhere that isn't there" % d[0])
	if outs < 160 or outs > 290: push_error("ROBOT FAILED they're out %d times in 400" % outs)
	if seen.size() < 5: push_error("ROBOT FAILED somebody never comes: %s" % seen)
	print("CATS out %d times in 400, %s" % [outs, seen])
	if all_home(): push_error("ROBOT FAILED they've all come, and he hasn't met them")
	await g.go("pudding", "porch")
	for who: String in WHO:
		for q: Array in HAUNTS[who]:
			if q[1] is String and not Streets.out(q[1]): continue
			if g.place.key != q[0]:
				if q[0] == "longbox": await g.go("pudding", "porch")
				await g.go(q[0], g.get_place(q[0]).spots.keys()[0])
				g.ui.fade(0.0, 0.0)
			var p := g.place
			var bad := func(why: String) -> void: push_error("ROBOT FAILED %s, %s: %s" % [who, q, why])
			_clear(p)
			here = {}
			_at = p
			var at := p.nearest_free(spot_at(q))
			box()["now"] = [turn_(), "", 0] # and nobody else
			add(p, who, at)
			var c: Dictionary = here[who]
			if at.distance_to(spot_at(q)) > 2.6: bad.call("that's a long way from it, %s" % at)
			if q[0] == "pudding" and p.room_of(at) >= 0: bad.call("it's indoors")
			var way := p.path(p.nearest_free(p.spots.values()[0]), at)
			if way.is_empty() or way[-1].distance_to(at) > 1.0: bad.call("he can't walk to it")
			g.norb.position = p.nearest_free(at + Vector3(2.5, 0, 0)) # she only does it for company
			var rolls := 0
			for t in 300:
				tick(g, 0.05)
				rolls += int(c.mode == "roll")
				if who == "chip" and p.hits(c.node.position, 0.12): bad.call("in the wall at %s" % c.node.position)
				if who == "magnus" and c.home.distance_to(c.node.position) > 0.3: bad.call("wandering off")
			if who == "chip" and rolls == 0: bad.call("no room to roll")
			if who != "alice": # and if he's standing where it is, it moves
				c.mode = ""
				g.norb.position = c.node.position * Vector3(1, 0, 1)
				for t in 40: tick(g, 0.05)
				if ((c.node.position - g.norb.position) * Vector3(1, 0, 1)).length() < 0.42: bad.call("he's standing in it")
				if c.node.position.y > 0.1 or p.hits(c.node.position, 0.12): bad.call("it got out of his way into something")
			await use(g.story, "cats_" + who)
			for t in 100: tick(g, 0.05)
			if c.node.position.y > 0.6: bad.call("it's taken off")
	_clear(g.place) # he hears her, and he's no good at looking
	here = {}
	_at = g.place
	var out := g.place.nearest_free(g.place.spots.values()[0])
	add(g.place, "margot", out)
	g.norb.position = out
	for i in 8:
		var to := g.place.nearest_free(out + Vector3(8, 0, 0).rotated(Vector3.UP, i * TAU / 8.0))
		if not g.place.path(out, to).is_empty() and g.place.room_of(to) == g.place.room_of(out) and to.distance_to(out) > g.norb.position.distance_to(out): g.norb.position = to
	var far_ := g.norb.position.distance_to(out)
	for t in 1800: tick(g, 0.05)
	var now_ := g.norb.position.distance_to(here.margot.node.position)
	if far_ < 4.0 or now_ > 2.6: push_error("ROBOT FAILED she was %.1f away, and she's still %.1f away" % [far_, now_])
	if not medal("cats_all"): push_error("ROBOT FAILED he hasn't met them all: %s" % [met()])
	await g.go("basement", "room")
	if not medal("cats_pile") or here.size() != 5: push_error("ROBOT FAILED they haven't all come")
	for who: String in ["magnus", "chip"]: # and somebody's jealous
		await use(g.story, "cats_" + who)
		for t in 100: tick(g, 0.05)
	G.seconds += TURN * (PARTY - turn_() % PARTY)
	await g.go("pudding", "porch")
	if all_home(): push_error("ROBOT FAILED they never go home")
	# in town for hours: they change over, but never where he can see it
	var came := 0
	for t in 40:
		G.seconds += TURN
		var was: Variant = null if here.is_empty() else here.values()[0].node
		var by: bool = was != null and was.position.distance_to(g.norb.position) < SEEN
		tick(g, 5.0)
		var is_: Variant = null if here.is_empty() else here.values()[0].node
		if by and not is_same(was, is_): push_error("ROBOT FAILED one went while he was looking")
		if by: # there was one by the house already, and she stays while he does. He goes for a walk
			_clear(g.place)
			here = {}
			continue
		if is_ == null or is_same(was, is_): continue
		came += 1
		if is_.position.distance_to(g.norb.position) < SEEN - 3.0: push_error("ROBOT FAILED one came out of nowhere")
	if came == 0 and Streets.STAGE > 0: push_error("ROBOT FAILED nobody ever changes over")
	print("CATS came %d times in 40 while he was in town" % came)

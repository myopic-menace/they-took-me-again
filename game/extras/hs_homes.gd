class_name HsHomes
extends RefCounted
## SPOILERS. Homes he can go into that have nothing to do with anything. Each is one lot's worth (hs_lots.gd), with somebody
## living in it, and something that's a bit different the next time. What's in them is in hs_in1.gd and hs_in2.gd.
## A street asks for one by name: HsLots.lot(p, x, z, "south", "b3", {"home": "clocks"}). Never the same one twice.
##
## Extras.box("houses"): done_<home> once he's seen the best of it, and whatever each of them counts.

## "side" is the part of it that isn't his business (closed.gd): two metres along the west side, with a door in it at z. The
## room itself is as big as it would have been, and the whole house is that much wider.
const HOMES := {
	"boxes": {"style": "cape", "paint": 1, "mat": "SOON", "room": "Hollis's front room", "f": ["8a6a4a", 1], "w": ["b8ae96", 0],
		"side": {"z": 5, "name": "The bedroom, probably", "verb": "Knock", "says": ["He hasn't been in there since the first week. He thinks it's more boxes.", "It's leaning. The door's leaning. There's something behind it, and it's square."]}},
	"lava": {"style": "square", "paint": 8, "mat": "MIND THE\nSTEP", "room": "The lava", "f": ["b0583a", 4], "w": ["d8c69a", 8],
		"side": {"z": 5, "name": "Somebody's bedroom", "verb": "Knock", "says": ["\"KEEP OUT. THIS MEANS YOU, MOE.\" It means everybody. It just means Moe the most.", "That's a teenager. They live in there. They come out for cereal."], "answer": ["GET OUT OF MY ROOM!", "I'm not IN your room? THEN GET AWAY FROM THE DOOR!", "MOM! They've got a MAN!"]}},
	"hide": {"style": "farm", "paint": 5, "mat": "(KEEP\nLOOKING)", "room": "Nora's, as far as anyone knows", "f": ["7a5c40", 1], "w": ["a8b4a0", 8],
		"side": {"z": 6, "name": "Out of bounds", "verb": "Knock", "says": ["\"OUT OF BOUNDS.\" It's in the rules. She's very strict about the rules.", "She wouldn't hide in there. It's out of bounds. That's what makes it such a good spot. ...No. She wouldn't."]}},
	"table": {"style": "bungalow", "paint": 6, "mat": "TABLE\nFOR ONE", "room": "The restaurant", "f": ["8a4a3a", 5], "w": ["c8b088", 0],
		"side": {"z": 1, "name": "The back", "verb": "Knock", "says": ["\"STAFF.\" He's the staff. He goes in there to have a word with himself.", "That's where the noodle was made. It needs the length."]}},
	"lost": {"style": "salt", "paint": 3, "mat": "FOUND", "room": "Thelma's shelves", "f": ["84684c", 1], "w": ["b4a4b4", 8],
		"side": {"z": 5, "name": "The back room", "verb": "Knock", "says": ["\"NOT YET LABELED.\" It goes on for a while. I could see it in her face.", "There's a hum. Something in there's been left ON since somebody lost it."]}},
	"piano": {"style": "tudor", "paint": 9, "mat": "B FLAT", "room": "The music room", "f": ["6a4834", 1], "w": ["9a5a52", 8],
		"side": {"z": 2, "name": "Her parlor", "verb": "Knock", "says": ["\"PRIVATE. NO, REALLY.\" The \"NO, REALLY\" is in music.", "That's where the piano that ISN'T for students lives. I can smell the polish."]}},
	"heat": {"style": "ranch", "paint": 7, "mat": "WIPE\nYOUR FEET\n(NO DON'T)", "room": "Burt and Enid's", "f": ["8a7a5c", 4], "w": ["b8a884", 0],
		"side": {"z": 5, "name": "The spare room", "verb": "Knock", "says": ["That's where whoever loses has to sleep. There's a path worn in the carpet.", "It's shut. They're arguing about whether it should be shut."]}},
	"clocks": {"style": "dutch", "paint": 10, "mat": "YOU'RE\nLATE", "room": "The clock room", "f": ["6e5038", 1], "w": ["94a4a0", 0],
		"side": {"z": 6, "name": "The bedroom", "verb": "Knock", "says": ["It's very quiet in there. That's the room with NO clocks. He says it's like being on vacation.", "There's a sign on it. \"BACK IN FIVE MINUTES.\" It doesn't say which five."]}},
	"plants": {"style": "cottage", "paint": 4, "mat": "", "room": "The front room (it's in there)", "f": ["6a5a40", 12], "w": ["a8b890", 0],
		"side": {"z": 6, "name": "A door, I think", "verb": "Knock", "says": ["It's green on the other side as well. I can hear it growing.", "There's a leaf coming out from under it. It's feeling around. I'm not going to be the one who opens that."]}},
	"show": {"style": "brick", "paint": 2, "mat": "WELCOME\n(SAMPLE)", "room": "The model home", "f": ["c8bca4", 4], "w": ["e0dace", 0],
		"side": {"z": 5, "name": "The bedroom", "verb": "Knock", "says": ["It won't open. A model home, with a door that won't open. That's the first REAL thing I've seen in here.", "\"BEDROOM (COMING SOON).\" There's a light on under it."]}},
	"noises": {"style": "trailer", "paint": 0, "mat": "SHHHHH", "room": "The sound department", "f": ["6a6a70", 4], "w": ["8a7a6a", 0]},
	"ball": {"style": "square", "paint": 11, "mat": "BOING", "room": "The ball's room", "f": ["7e6248", 1], "w": ["c0b498", 0],
		"side": {"z": 6, "name": "The kitchen", "verb": "Knock", "says": ["He's in there every night, with a cot and a can opener. The BALL'S got the front room.", "It used to be a bigger door. He's had to give up some of the wall."]}},
	"polls": {"style": "colonial", "paint": 12, "mat": "VOTE", "room": "The polling place", "f": ["84684c", 1], "w": ["a4b0bc", 8],
		"side": {"z": 5, "name": "The count", "verb": "Knock", "says": ["\"COUNTING IN PROGRESS.\" It's been in progress since spring.", "There's a lock on it. It's a very small count. It's a very serious lock."]}},
	"quiz": {"style": "farm", "paint": 13, "mat": "COME ON\nDOWN", "room": "The studio", "f": ["6a5a7a", 4], "w": ["c89a7a", 8],
		"side": {"z": 5, "name": "The green room", "verb": "Knock", "says": ["\"GREEN ROOM.\" I looked under the door. It's beige.", "That's where the contestants wait. There's a sandwich out. It's been waiting as well."]}},
	"jigsaw": {"style": "cape", "paint": 14, "mat": "MIND THE\nEDGES", "room": "Truman's front room", "f": ["7a5e44", 1], "w": ["b0bcc0", 0],
		"side": {"z": 6, "name": "The bedroom", "verb": "Knock", "says": ["He says it's got a skylight. I didn't ask what's IN it.", "It's shut, so the breeze won't get at the pieces. He's thought about wind. That's a professional."]}},
	"letters": {"style": "cabin", "paint": 2, "mat": "NICE MAT", "room": "Floyd's study", "f": ["765638", 1], "w": ["a89c7c", 0],
		"side": {"z": 5, "name": "The stop", "verb": "Knock", "says": ["The door's stopped. It really has. It's doing a very good job.", "It isn't locked. It's stopped. He won't have it touched."]}},
	"paint": {"style": "bungalow", "paint": 15, "mat": "WET\n(MAYBE)", "room": "Harriet's front room", "f": ["927452", 1], "w": ["d8d2c2", 0],
		"side": {"z": 5, "name": "The hall", "verb": "Knock", "says": ["\"WET PAINT.\" The sign's dry. The sign's been painted.", "There's a brush balanced on top of it. That's either a trap or a very busy woman."]}},
	"fish": {"style": "salt", "paint": 7, "mat": "WIPE\nYOUR FINS", "room": "Mr. Prentiss's front room", "f": ["5e6e6a", 4], "w": ["8ab0b0", 8],
		"side": {"z": 5, "name": "The owner's rooms", "verb": "Knock", "says": ["\"MR. PRENTISS. PRIVATE.\" He's got the best room in the house, and he can't get to it.", "Cecil's never been in. He says it's in the lease."]}},
	"sitter": {"style": "cottage", "paint": 3, "mat": "THE\nHALLORANS", "room": "The Hallorans' front room", "f": ["846848", 1], "w": ["c0b8a0", 0]},
	"lift": {"style": "tudor", "paint": 5, "mat": "WATCH\nYOUR STEP", "room": "The first floor", "f": ["5e4434", 1], "w": ["a88a70", 8]},
	"museum": {"style": "brick", "paint": 9, "mat": "OPEN\n(QUIETLY)", "room": "The museum", "f": ["7a6048", 1], "w": ["b4bca4", 0]},
	"weather": {"style": "cabin", "paint": 1, "mat": "MILD", "room": "Channel Otha", "f": ["7e6044", 1], "w": ["a8b8c4", 0]},
}
const LOOKS := {
	"Hollis": {"skin": "e0b090", "hair": "5a3a24", "hair_style": "short", "beard": "full", "top": "6a8a9a", "pat": 16, "legs": "4a4a58", "tall": 1.02, "belly": 0.3},
	"Augie": {"skin": "c89068", "hair": "241c1c", "hair_style": "curl", "top": "d8583a", "legs": "3e4a6a", "shorts": true, "shoes": "e8e4d8", "tall": 0.62},
	"Posy": {"skin": "c89068", "hair": "1e181a", "hair_style": "bun", "top": "e8b83a", "legs": "6a4a7a", "shoes": "d84a7a", "tall": 0.55},
	"Moe": {"skin": "c89068", "hair": "241c1c", "hair_style": "messy", "top": "4a8a5a", "pat": 16, "legs": "5a5a64", "shorts": true, "shoes": "3a3a40", "tall": 0.46},
	"Nora": {"skin": "e8c0a0", "hair": "c4c0ba", "hair_style": "messy", "top": "5a6a5a", "legs": "5a5248", "shoes": "3a3a34", "glasses": "3a3a3a", "tall": 0.93},
	"Luis": {"skin": "b87a54", "hair": "241c1a", "hair_style": "short", "beard": "tache", "top": "ece8dc", "apron": "8a2a2e", "legs": "2a2a30", "tall": 0.99, "belly": 0.4},
	"Thelma": {"skin": "8a5a40", "hair": "b8b4b0", "hair_style": "updo", "dress": "7a5a8a", "pat": 15, "shoes": "4a3a4a", "glasses": "c8a040", "jowl": 0.4, "tall": 0.92, "belly": 0.4},
	"Miss Delphine": {"skin": "f0d0b8", "hair": "e4e0dc", "hair_style": "updo", "dress": "2e4a4e", "shoes": "2a2a2e", "tall": 0.96},
	"Burt": {"skin": "e8b498", "hair": "c0b8ae", "hair_style": "tufts", "top": "c8683a", "legs": "6a5a48", "shorts": true, "shoes": "8a6a4a", "belly": 0.5, "jowl": 1.0, "tall": 0.98},
	"Enid": {"skin": "ecc4a8", "hair": "8a5430", "hair_style": "updo", "top": "7a3a4a", "pat": 15, "legs": "4a4a5a", "shoes": "8a4a5a", "glasses": "7a3a4a", "tall": 0.93},
	"Mortimer": {"skin": "dcae90", "hair": "e8e8e8", "hair_style": "messy", "beard": "tache", "top": "4a4030", "tie": "a83a2a", "legs": "3a342c", "glasses": "c8a040", "tall": 1.0},
	"Ivy": {"skin": "a86e4c", "hair": "3c2620", "hair_style": "waves", "top": "6a8a4a", "straps": "8a6a42", "legs": "8a6a42", "shoes": "4a5a3a", "tall": 0.97},
	"Wendell": {"skin": "e4bc9c", "hair": "b8622c", "hair_style": "short", "top": "6a86a8", "legs": "3a4660", "hat": "cap", "hat_c": "3a4660", "tall": 1.0},
	"Candace": {"skin": "ecc0a0", "hair": "d0a048", "hair_style": "waves", "top": "c8384a", "legs": "2e2e38", "shoes": "2e2e38", "badge": true, "tall": 0.98},
	"Mr. Foley": {"skin": "7a4e38", "hair_style": "short", "beard": "full", "top": "8a5a3a", "pat": 15, "legs": "3e4a5a", "tall": 1.01, "belly": 0.35, "hair": "b4b0a8"},
	"Arnie": {"skin": "e8bc9a", "hair": "c8662a", "hair_style": "messy", "top": "c8a03a", "legs": "5a4a3e", "tall": 1.05},
}
const NAMES := {"Hollis": "a8c4d4", "Augie": "ff9a78", "Posy": "ffd460", "Moe": "9ae0a4", "Nora": "b8c8b0", "Luis": "f0b0a0", "Thelma": "d0b0e8", "Miss Delphine": "a0d0d4",
	"Burt": "f0dca0", "Enid": "f0a8b8", "Mortimer": "e8c878", "Ivy": "b0dc88", "Wendell": "a8c8f0", "Candace": "ff9aa4", "Mr. Foley": "e0b080", "Arnie": "ffd060"}
const FACTS := ["Moving is the third most stressful thing there is. I've never DONE it. I'm not chancing it.",
	"Lava's about two thousand degrees. Carpet's about seventy. You can't tell by looking.",
	"People keep the box the TV came in. For years. They think one day it's going to want to go back.",
	"The average house has three hundred thousand things in it. The basement's doing its share of that by itself.",
	["@Ivy", "Plants breathe out what we breathe in. We're in a LOOP with them. Nobody signed anything."],
	["@Miss Delphine", "A piano's got two hundred and thirty strings. That's two hundred and thirty opinions."],
	["@Mortimer", "They added a second to the year once. They never said where they GOT it."],
	["@Arnie", "Rubber comes out of a tree. It's been trying to get back up there ever since. That's bounce."],
	["@Mr. Foley", "On the radio, a horse is two coconuts. I've never been sure about HORSES since."],
	["@Burt", "Heat goes up. That's why they put the THERMOSTAT on the wall. So it can watch it leave."]]


static func box() -> Dictionary: return Extras.box("houses")
static func num(k: String, or_ := 0) -> int: return int(box().get(k, or_))
static func put(k: String, n := 1) -> void: box()[k] = n


## True if it's been this long since the last time. The clock goes back to nothing when he starts the story again.
static func rested(k: String, secs: float) -> bool:
	var at := float(box().get("at_" + k, -INF))
	return G.seconds - at >= secs or G.seconds < at


static func now(k: String) -> void: box()["at_" + k] = G.seconds


## He's seen the best of this one.
static func done(home: String) -> void: put("done_" + home)


## Where a home is, in this place: {id: its lot, at: its north west corner inside, plan: how it's built}. Nothing if it isn't here.
static func where(p: Place, home: String) -> Dictionary:
	return p.get_meta("hs_homes", {}).get(home, {})


## Whether he's in it.
static func home_now(g: Game) -> String:
	if g.place.inside_house == "" or not g.place.has_meta("hs_homes"): return ""
	for k: String in g.place.get_meta("hs_homes"):
		if where(g.place, k).id == g.place.inside_house: return k
	return ""


## The ones in here, and the ones that are in somebody else's file: `const INSIDES := {"wanda": {...}}`, made the same way as in
## HOMES, with a `static func inside(home: String, r: HsHomes.Fit) -> void` there to furnish it. `r.put()` measures from the
## north west corner of the room, which is as big as the style is (HsParts.STYLES: w, d). The door's at w / 2 + door, in the
## south wall. Keep a metre clear in front of it.
static func known(home: String) -> bool: return HOMES.has(home) or Extras.table("INSIDES").has(home)


static func build(p: Place, x: int, z: int, id: String, o := {}) -> void:
	var home: String = o.home
	var q: Dictionary = HOMES[home] if HOMES.has(home) else Extras.table("INSIDES")[home]
	var side: int = 2 if q.has("side") else 0
	var plan := HsParts.plan(q.style, q.paint, _wider(q.style, side) if side else {})
	var w: int = plan.w
	var d: int = plan.d
	var x0 := x + (HsLots.SIZE - w) / 2
	var z0 := z + 9 - d
	var mid := Vector3(x0 + w / 2.0, 0, z0 + d / 2.0)
	var door := Vector3(mid.x + plan.door, 0, z0 + d)
	HsLots.remember(p, q.style)
	HsLots.yard(p, x, z, id, plan, door, o) # first, or there's grass on his floor
	p.house(id, x0, z0, w, d, {"c": plan.c, "p": plan.p, "roof": "none", "roof_by": func() -> MeshInstance3D:
		var m := Kit.Mesher.new()
		HsParts.top(m, plan)
		var n := Kit.show(m.done())
		n.position = mid
		return n})
	p.room(id, q.room, x0 + side, z0, w - side, d, Color(q.f[0]), q.f[1], Color(q.w[0]), q.w[1])
	p.door(floori(door.x), z0 + d, 0, {"c": plan.dc, "id": "hs_f_" + home, "name": "The front door"})
	var glass: Array = [] # where the windows really are, for the light in them: they're whole tiles here
	for s: Array in plan.win.slice(0, -1) if side else plan.win:
		var n := maxi(1, roundi(s[1]))
		p.window(roundi(mid.x + s[0] - n / 2.0), z0 + d, 0, n)
		glass.append([0, roundi(mid.x + s[0] - n / 2.0) + n / 2.0 - mid.x, 0.95, float(n), 1.05])
	if side:
		Closed.area(p, id, Rect2i(x0, z0, side, d), q.side.merged({"door": [x0 + side, z0 + q.side.z, 1], "id": "hs_%s_side" % home}))
		p.window(x0 + 1, z0 + d, 0)
		p.edges[Vector3i(x0 + 1, z0 + d, 0)]["blind"] = true
	for j: int in ([1, 4] if d > 5 else [2]):
		p.window(x0 + w, z0 + j, 1)
		glass.append([1, d / 2.0 - j - 0.5, 0.95, 1.0, 1.05])
	var trim := Kit.prop("hs_trim", {"plan": plan}) # not put(), which would take it for something in the room
	trim.position = mid
	p.add_child(trim)
	var lamp := p.put("hs_lamp", door.x + 0.78, z0 + d + 0.06, 0, {}, {"free": true})
	for n: Node3D in [trim, lamp]: p._outdoors.append([n, id]) # or they'd hide the room, when he's in it
	p.put("hs_mat", door.x, z0 + d + 0.5, 0, {"t": q.get("mat", ""), "c": "7a5236"}, {"free": true, "y": 0.0 if plan.porch == "none" else 0.09})
	HsLots.lamps(p, id, mid, {"style": q.style, "more": (_wider(q.style, side) if side else {}).merged({"glass": glass})})
	var all: Dictionary = p.get_meta("hs_homes", {})
	all[home] = {"id": id, "at": Vector2i(x0 + side, z0), "plan": plan}
	p.set_meta("hs_homes", all)
	var r := Fit.new(p, home, x0 + side, z0)
	if HsIn1.fit(home, r): return
	if HOMES.has(home):
		HsIn2.fit(home, r)
		HsIn3.fit(home, r)
		HsIn4.fit(home, r)
	for f: GDScript in Extras.having("inside"):
		if f.get_script_constant_map().get("INSIDES", {}).has(home): f.call("inside", home, r)


## The same house with some more of it on the west side, and everything along the front still where it was.
static func _wider(style: String, by: int) -> Dictionary:
	var o: Dictionary = HsParts.STYLES[style]
	var m := {"w": o.w + by, "door": o.door + by / 2.0, "win": o.win.map(func(q: Array) -> Array: return [q[0] + by / 2.0, q[1]]) + [[-o.w / 2.0 + 0.5, 0.8]]}
	for k: String in ["garage", "gablet"]:
		if o.has(k): m[k] = o[k] + by / 2.0
	return m


## Puts things down in a home, measured from its own north west corner. Nothing in here can be gone through: it's
## somebody's house, and they're standing in it.
class Fit:
	var p: Place
	var home: String
	var x: int
	var z: int

	func _init(p_: Place, home_: String, x_: int, z_: int) -> void:
		p = p_
		home = home_
		x = x_
		z = z_

	func put(kind: String, px: float, pz: float, turn := 0.0, o := {}, id := "", name_ := "", look := "", more := {}) -> Node3D:
		var u := {"id": "hs_%s_%s" % [home, id], "name": name_, "look": look} if id != "" else {}
		var had := p.things.size()
		var n := p.put(kind, x + px, z + pz, turn, o, u.merged(more))
		if id != "": p.things[u.id].erase("kind")
		elif p.things.size() > had: p.things.erase(p.things.keys()[-1])
		return n

	func has(id: String) -> bool:
		return p.things.has("hs_%s_%s" % [home, id])

	func gone(id: String) -> void:
		p.remove("hs_%s_%s" % [home, id])

	func person(who: String, px: float, pz: float, turn := 0.0, pose := "stand") -> void:
		if not p.folk.has(who): p.person(who, x + px, z + pz, turn, pose)


static func at_home(p: Place, home: String) -> Fit:
	var h := where(p, home)
	return Fit.new(p, home, h.at.x, h.at.y)


## The house to the east stands between him and whoever's looking, so it's gone while he's inside, the same as his own roof is.
static func _in_the_way(p: Place) -> void:
	if p.has_meta("hs_near"): return
	p.set_meta("hs_near", true)
	for home: String in p.get_meta("hs_homes", {}):
		var h := where(p, home)
		var r: Rect2i = p.houses[h.id].rect
		for n: Node3D in p.get_meta("hs_fronts", []):
			if n.position.x > r.end.x and n.position.x < r.end.x + 14 and absf(n.position.z - r.get_center().y) < 6.0: p._outdoors.append([n, h.id])


static func people(p: Place) -> void:
	_in_the_way(p)
	for home: String in p.get_meta("hs_homes", {}):
		var r := at_home(p, home)
		HsIn1.fill(home, r)
		HsIn2.fill(home, r)
		HsIn3.fill(home, r)
		HsIn4.fill(home, r)


static func tick(g: Game, dt: float) -> void:
	if not g.place.has_meta("hs_homes"): return
	var home := home_now(g)
	HsIn1.beat(g, home, dt)
	HsIn2.beat(g, home, dt)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	return kind.begins_with("hs_in_") and HsThings.build(kind, m, o)


static func verb(id: String) -> String:
	if not id.begins_with("hs_"): return ""
	return HsIn1.VERBS.get(id, HsIn2.VERBS.get(id, HsIn3.VERBS.get(id, HsIn4.VERBS.get(id, ""))))


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("hs_"): return false
	if await WvKind.leave(s, id): return true
	var more := HsAgain.inside(s.g.place.things.get(id, {}), id)
	if more != "":
		s.g.bark(more)
		return true
	return await HsIn1.go(s, id) or await HsIn2.go(s, id) or await HsIn3.go(s, id) or await HsIn4.go(s, id)


## Whether it's somebody who lives in one of these.
static func mine(who: String) -> bool: return LOOKS.has(who) or HsIn3.LOOKS.has(who) or HsIn4.LOOKS.has(who)


static func hello(s: Story, who: String) -> bool:
	if not s.g.place.folk.has(who): return false # just gone home
	if not mine(who): return false
	s.g.face(s.g.place.folk[who], s.g.norb)
	return await HsIn1.meet(s, who) or await HsIn2.meet(s, who) or await HsIn3.meet(s, who) or await HsIn4.meet(s, who)


## The next thing somebody has to say. The first is only said once, and the others come round again.
static func next(k: String, l: Array) -> Array:
	var n := num("t_" + k)
	put("t_" + k, n + 1)
	return l[n] if n < l.size() else l[1 + (n - 1) % (l.size() - 1)]


static func robot(g: Game) -> void:
	while g.story.now.get("id", "") != "after" or g.busy > 0: await g.get_tree().process_frame
	for key: String in ["pudding", "zz_street"]: # and a street that's only there while somebody's building one
		if key != "pudding" and not Extras.table("PLACES").has(key): continue
		if not g.get_place(key).has_meta("hs_homes"): continue
		await g.go(key, g.get_place(key).spots.keys()[0])
		g.ui.fade(0.0, 0.0)
		for home: String in g.place.get_meta("hs_homes"):
			await _visit(g, home)


## Goes in, walks to everything, uses everything and talks to everybody, until there's nothing new.
static func _visit(g: Game, home: String) -> void:
	var p := g.place
	var h := where(p, home)
	var bad := func(what: String) -> void: push_error("ROBOT FAILED, the %s house: %s" % [home, what])
	var rect: Rect2 = Rect2(p.houses[h.id].rect)
	var from := p.nearest_free(Vector3(rect.position.x + rect.size.x / 2.0 + h.plan.door, 0, rect.end.y - 0.6))
	var here := func() -> Array: return p.things.keys().filter(func(k: String) -> bool: return k.begins_with("hs_%s_" % home) or k.begins_with("@") and mine(k.substr(1)) and rect.has_point(Vector2(p.things[k].at.x, p.things[k].at.z)))
	if p.path(p.nearest_free(Vector3(from.x, 0, rect.end.y + 3.0)), from).is_empty(): bad.call("he can't get in")
	for go in 14:
		g.norb.position = from
		p.enter(from)
		await g.get_tree().process_frame
		for id: String in here.call():
			if not p.things.has(id): continue
			var way := p.path(from, p.nearest_free(p.things[id].at))
			if go < 2 and (way.is_empty() or way[-1].distance_to(p.things[id].at) > float(p.things[id].reach) + 0.6): bad.call("can't walk to " + id)
			g.norb.position = p.nearest_free(p.things[id].at)
			await g.story.use(id)
			if g.busy != 0: bad.call("stuck on " + id)
			for i in 3: await g.get_tree().process_frame
		G.seconds += 900.0
		if go % 2 == 1: # out, and back in
			g.norb.position = p.nearest_free(Vector3(from.x, 0, rect.end.y + 3.0))
			for i in 40: await g.get_tree().process_frame
	g.norb.position = p.nearest_free(Vector3(from.x, 0, rect.end.y + 3.0)) # in from the street, with the lights on
	g.set_hour(20.0, true)
	for i in 90: await g.get_tree().process_frame
	var lit := func() -> bool: return p.get_meta("hs_lamps", []).any(func(q: Array) -> bool: return q[0] == h.id and (q[1].visible or q[2].visible))
	if p.inside_house == "" and not lit.call(): bad.call("nobody puts a light on")
	g.norb.position = from
	for i in 6: await g.get_tree().process_frame
	if p.inside_house == h.id and lit.call(): bad.call("the lit windows stay up without a wall")
	if p.inside_house != h.id: bad.call("he walked in, and he isn't inside")
	g.set_hour(12.0, true)
	if home == "lava": await HsIn1.cross(g, bad)
	for id: String in HsAgain.INSIDE:
		if id.begins_with("hs_%s_" % home) and int(p.things.get(id, {}).get("again", 0)) < 2: bad.call("there's no %s to say a second thing about" % id)
	if HOMES.has(home) and num("done_" + home) == 0: bad.call("never got to the best of it")

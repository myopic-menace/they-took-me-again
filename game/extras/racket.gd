class_name Racket
extends RefCounted
## What a step sounds like to somebody else. Two things underfoot give him away: loose gravel, and a board that creaks. Both can be told
## from the floor around them by looking, and there's always a way past that's quiet. A ring goes out as far as it could be heard.
## Whoever hears it (g.guard) stops, turns that way, walks over, looks about, and goes back to what they were doing. Hearing him
## never catches him: he's got to be seen for that, as ever.
##
## For a place of your own:
##   p.ground(x, z, w, d, Racket.STONE, Racket.GRAVEL)   loose gravel. Leave some grass beside it, or stepping stones across
##   Racket.board(p, x, z, turn)                        a board that creaks, about 1.5 by 0.4. Never right across the only way through
##   g.guard(who, look, points, {"deaf": true})        somebody (or a machine) who doesn't hear a thing
##   Racket.at(g, where, how far)                       any other noise: a tin can, a doorbell. `how far` is in metres
## His socks (SOCKS below) go on over the sandals by themselves when he creeps. Extras.box("racket"): socks, told.

const GRAVEL := 30 # the pattern, in world.gdshaderinc
const STONE := Color("b9b2a6")
const BOARD := "no_board"
const KEEPS := ["racket"]
## How far a step carries, in metres: creeping, walking, running.
const FAR := {"board": [2.4, 5.0, 7.5], "gravel": [3.0, 6.0, 9.0]}
const THROUGH := 0.6 # of that, with a wall in the way
const HUSH := {"board": 0.5, "gravel": 0.85} # with the socks on
const LOOKS_FOR := 2.6 # seconds that somebody looks about for, once they're there
const HUH := {"Night Guard Phil": ["Hello? We do have maps!", "Is that the floor, or is it you, sir?"], "Night Guard Bill": ["Mind the loose one!", "That'll be 1911. It creaks."],
	"Sheriff Buckley": ["That's the third board. Nobody's stood on it.", "House is settling. ...House?"], "One Peterson": ["Peterson? Is that you?", "I'm not standing there. So who is?"],
	"Ms. Quill": ["That floor is overdue."]}
const ANYBODY := ["What was that?", "Somebody there?", "Hm?", "That's not the pipes."]
const NOBODY := ["Nobody. Huh.", "Must be the cat.", "It's an old floor.", "I'm hearing things again."]
const OOPS := ["That one was load bearing.", "The floor's an informant.", "That wasn't me. That was 1911.", "It's telling them where I am. In creak.", "Every house has one that talks."]
const CRUNCH := ["It's like walking on cereal.", "Gravel. It's a doorbell for your feet.", "That's not a path. That's an alarm.", "Who puts down LOUD ground?"]
const FACTS := ["Some castles had floors that chirped when you stepped on them. On purpose. They called it a nightingale floor. I call it my mother's landing.",
	"A creak is two pieces of wood that disagree.", "Gravel's the oldest burglar alarm there is. You can't cut the wire.",
	["night", "Sound carries farther at night. That's not spooky, it's the cold air. It's ALSO spooky."]]

static var _rings: Array = [] # [mesh, how far it goes, how old, somebody heard]
static var _said := -99.0


static func box() -> Dictionary: return Extras.box("racket")
static func socks() -> bool: return box().get("socks", false)


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != BOARD: return false
	m.size = Vector3.ZERO # nothing to bump into
	var pale := Color("d2a668")
	m.box(Vector3(0, 0.006, 0), Vector3(1.62, 0.012, 0.5), Color("1c130c")) # the gap round it
	m.at(Vector3.ZERO, Vector3(0, 0, 1.7)).box(Vector3(0, 0.03, 0), Vector3(1.5, 0.03, 0.38), pale, 1) # it's come up at one end
	for x: float in [-0.66, 0.66]:
		for z: float in [-0.11, 0.11]: m.cyl(Vector3(x, 0.045, z), 0.028, 0.024, 0.018, Color("5a5e66"), 0, 0, 6)
	m.bar(Vector3(-0.35, 0.047, 0.03), Vector3(0.2, 0.047, -0.05), 0.012, Color("6a4526")).at()
	return true


static func board(p: Place, x: float, z: float, turn := 0.0) -> void:
	p.put(BOARD, x, z, turn, {}, {"free": true})
	if not p.has_meta("boards"): p.set_meta("boards", [])
	p.get_meta("boards").append([Vector3(x, 0, z), deg_to_rad(turn)])


## What he's standing on, if it's something that talks.
static func underfoot(p: Place, at: Vector3) -> String:
	for q: Array in p.get_meta("boards", []):
		var d: Vector3 = (at - q[0]).rotated(Vector3.UP, -q[1])
		if absf(d.x) < 0.82 and absf(d.z) < 0.3: return "board"
	return "gravel" if p.underfoot(at) == GRAVEL else ""


# ================================================================ a step

static func how_far(what: String, run: bool, creep: bool) -> float:
	var r: float = FAR[what][0 if creep else 2 if run else 1]
	if creep and G.hero == "Norb": r *= (1.0 - Traits.level("sneak") * 0.03) * (float(HUSH[what]) if socks() else 1.0) * (0.75 if Gear.worn("felt") else 1.0)
	return maxf(0.6, r * Settings.by(0.75, 1.0))


## True if the step made a sound of its own.
static func step(g: Game) -> bool:
	if g.place == null or g.norb == null or Bike.on: return false
	var what := underfoot(g.place, g.norb.position)
	if what == "": return false
	var creep := g.norb.sneaking
	var run := g.norb.speed > 3.2 and not creep
	var r := how_far(what, run, creep)
	var vol := -20.0 if creep else -7.0 if run else -11.0
	if what == "board": Sound.play("creak", vol + 3.0, randf_range(1.1, 1.45))
	else: Sound.play("stepgravel", vol, randf_range(0.9, 1.12))
	if g.guards.is_empty() or g.robot or g.tied() or g.story.let_by: return true
	var heard := at(g, g.norb.position, r)
	if heard and G.hero == "Norb" and G.seconds - _said > 25.0:
		_said = G.seconds
		if not box().has("told"):
			box()["told"] = true
			g.ui.toast("They heard that", "The ring's how far it went. %s to creep, or go around it. They'll only come and look." % Controls.key("sneak"), UI.AMBER)
		else: g.bark(Fresh.of(OOPS if what == "board" else CRUNCH))
	return true


## A noise, as far as it goes. True if somebody heard it.
static func at(g: Game, where: Vector3, r: float) -> bool:
	var any := false
	for q: Dictionary in g.guards:
		if hears(g, q, where, r):
			any = true
			_come(g, q, where)
	_ring(g, where, r, any)
	return any


static func hears(g: Game, q: Dictionary, where: Vector3, r: float) -> bool:
	if not is_instance_valid(q.p) or q.get("deaf", false) or q.speed <= 0.0 or q.sleep > 0.0 or q.bored > 0.0: return false
	var far: float = q.p.position.distance_to(where)
	return far < r and (far < r * THROUGH or g.place.clear(q.p.position, where))


static func _come(g: Game, q: Dictionary, where: Vector3) -> void:
	var p: Person = q.p
	if not q.has("heard"): g.ui.bark(p, Fresh.of(HUH.get(p.who, ANYBODY)), Color("ffb050"), 2.0)
	q["heard"] = where
	q["about"] = LOOKS_FOR
	q["stop"] = 0.55 # he gets this long, before they set off
	p.turn(atan2(where.x - p.position.x, where.z - p.position.z))


## Game._guards asks this for each of them. True while they're seeing to a noise, and not on their rounds.
static func seeing_to(g: Game, q: Dictionary, dt: float) -> bool:
	if not q.has("heard"): return false
	var p: Person = q.p
	if q.get("saw", 0.0) > 0.0: # they've got something better to look at
		p.speed = 0.0
		return true
	if q.stop > 0.0:
		q.stop -= dt
		p.speed = 0.0
		if q.stop <= 0.0: q.path = g.place.path(p.position, g.place.nearest_free(q.heard))
		return true
	while not q.path.is_empty() and (q.path[0] - p.position).length() < 0.1: q.path.remove_at(0)
	if not q.path.is_empty() and p.position.distance_to(q.heard) > 0.9:
		var d: Vector3 = q.path[0] - p.position
		p.position += d.limit_length(minf(d.length(), q.speed * dt))
		p.speed = q.speed
		p.turn(atan2(d.x, d.z))
		return true
	p.speed = 0.0
	if fmod(q.about, 0.9) < dt: p.turn(p.rotation.y + PI * 0.62)
	q.about -= dt
	if q.about <= 0.0:
		q.erase("heard")
		q.path = PackedVector3Array() # and on to wherever was next
		q.wait = 0.4
		if randf() < 0.6: g.ui.bark(p, Fresh.of(NOBODY), Color("a0e0a8"), 2.0)
	return true


## Everybody forgets what they heard.
static func hush(g: Game) -> void:
	for q: Dictionary in g.guards: q.erase("heard")


# ================================================================ the ring

static func _ring(g: Game, where: Vector3, r: float, heard: bool) -> void:
	var n := MeshInstance3D.new()
	n.mesh = ImmediateMesh.new()
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.vertex_color_use_as_albedo = true
	m.render_priority = 110
	n.material_override = m
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	n.position = where + Vector3(0, 0.07, 0)
	g.place.add_child(n)
	_rings.append([n, r, 0.0, heard])


static func tick(_g: Game, dt: float) -> void:
	if _rings.is_empty(): return
	for q: Array in _rings.duplicate():
		if not is_instance_valid(q[0]):
			_rings.erase(q)
			continue
		q[2] += dt
		var t: float = q[2] / 0.7
		if t >= 1.0:
			q[0].queue_free()
			_rings.erase(q)
			continue
		var im: ImmediateMesh = q[0].mesh
		im.clear_surfaces()
		im.surface_begin(Mesh.PRIMITIVE_TRIANGLE_STRIP)
		var out: float = q[1] * (1.0 - pow(1.0 - t, 2.4))
		var c := Color(Color("ff9a3c") if q[3] else Color("e8f0ff"), (0.85 if q[3] else 0.5) * (1.0 - t * t))
		for i in 49:
			var a := TAU * i / 48.0
			im.surface_set_color(c)
			im.surface_add_vertex(Vector3(cos(a), 0, sin(a)) * out)
			im.surface_set_color(c)
			im.surface_add_vertex(Vector3(cos(a), 0, sin(a)) * maxf(0.0, out - 0.13))
		im.surface_end()


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: racket, " + t)
	var had: Variant = G.extra.get("racket")
	G.extra.erase("racket")
	var l := Settings.level
	Settings.level = 1
	for what: String in FAR:
		if not (how_far(what, false, true) < how_far(what, false, false) and how_far(what, false, false) < how_far(what, true, false)): bad.call("creeping on %s is no quieter" % what)
	var bare := [how_far("board", false, true), how_far("gravel", false, true)]
	box()["socks"] = true
	if how_far("board", false, true) > bare[0] * 0.6: bad.call("the socks do nothing on a board")
	if how_far("gravel", false, true) < bare[1] * 0.7: bad.call("the socks do too much on gravel")
	await g.go("museum", "rope")
	var p := g.place
	var boards: Array = p.get_meta("boards", [])
	if boards.is_empty(): bad.call("no boards in the museum")
	for q: Array in boards:
		if p.hits(q[0], 0.1): bad.call("there's something on top of the board at %s" % q[0])
	g.guards.clear()
	var near := g.guard("Night Guard Phil", "Night Guard Phil", [Vector3(30, 0, 24), Vector3(38, 0, 24)])
	var deaf := g.guard("Night Guard Bill", "Night Guard Bill", [Vector3(31, 0, 22)], {"deaf": true})
	if not at(g, Vector3(33, 0, 26.5), 6.0): bad.call("nobody heard that")
	if not g.guards[0].has("heard") or g.guards[1].has("heard"): bad.call("the wrong one heard it")
	if at(g, Vector3(30, 0, 24) + Vector3(20, 0, 0), 6.0): bad.call("he hears the whole county")
	for i in 400:
		seeing_to(g, g.guards[0], 0.05)
		if near.position.distance_to(Vector3(33, 0, 26.5)) < 1.2: break
	if near.position.distance_to(Vector3(33, 0, 26.5)) > 1.2: bad.call("he never comes to look")
	for i in 200: if not seeing_to(g, g.guards[0], 0.05): break
	if g.guards[0].has("heard"): bad.call("he never goes back")
	g.guards.clear()
	p.drop(near.who)
	p.drop(deaf.who)
	Settings.level = l
	G.extra.erase("racket")
	if had != null: G.extra["racket"] = had
	print("ROBOT and it creaks")

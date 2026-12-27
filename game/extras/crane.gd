class_name Crane
extends RefCounted
## SPOILERS. Merritt Crane, who writes "CASE CLOSED" in The Pudding Post: quick, tidy, charming, and stops at the first answer that fits.
## In a handful of side missions they're both after the same thing (the ones with a CRANE in them, sd_*.gd):
##   const CRANE := {"on": [a third of the way there, two thirds] (what he says to himself), "note": what's to be printed, "out": what the paper's got,
##     "win", "scoop", "fix": front pages, [headline, under it, story]: he was first, Crane was, and he put it right afterwards}
## The clock's playing time from when he takes it on: SPAN minutes, and never on Gentle. It's in the hint the whole time. If Crane prints first, nothing's
## over: the paper's nearly right, he can still finish it, there's a correction, and it pays half.
##
## Sides.sub(id): cr_t (when he took it on), cr_said (how many times he's been told), cr_out (it's been printed). Extras.box("crane"): post, the front pages so far.

const WHO := "Merritt Crane"
const NAMES := {WHO: "f0d8a0"}
const LOOKS := {WHO: {"skin": "f0c8ac", "hair": "b0482a", "hair_style": "waves", "coat": "b8883a", "top": "f0ece0", "scarf": "2f6a5e", "legs": "3a3444", "shoes": "6a3a24", "glasses": "3a2a22", "hat": "cr_newsboy", "satchel": "7a4a2a", "tall": 0.97}}
const SPAN := [INF, 20.0, 14.0, 10.0] # minutes, by how hard he likes it
const AMBER := Color("f0d8a0")


static func box() -> Dictionary: return Extras.box("crane")
static func all() -> Array: return Sides.files().filter(func(f: GDScript) -> bool: return f.get_script_constant_map().has("CRANE"))
static func out(id: String) -> bool: return Sides.sub(id).has("cr_out")
static func span() -> float: return float(SPAN[clampi(Settings.level, 0, 3)]) * 60.0


## Seconds till it's printed.
static func to_go(id: String) -> float: return span() - (G.seconds - float(Sides.sub(id).get("cr_t", G.seconds)))


## They're both on it, from now.
static func begin(id: String) -> void: Sides.sub(id)["cr_t"] = G.seconds


## What goes on the end of the hint: how long he's got, or that it doesn't matter anymore.
static func note(id: String) -> String:
	var c: Dictionary = Sides.file(id).CRANE
	if out(id): return " (It's in the Post, by Merritt Crane. It's wrong. If I finish it, they'll have to print a correction.)"
	if not is_finite(span()): return ""
	var m := ceili(maxf(to_go(id), 1.0) / 60.0)
	return " (Merritt Crane %s. It goes in the paper in about %s.)" % [c.note, "a minute" if m <= 1 else "%d minutes" % m]


static var _t := 0.0

static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 1.0: return
	_t = 0.0
	if g.place == null or g.norb == null or g.tied() or G.hero != "Norb" or G.special != "" or not g.guards.is_empty(): return
	check(g)


## Who's ahead by now.
static func check(g: Game) -> void:
	for f: GDScript in all():
		var id: String = f.SIDE.id
		if not Sides.on(id) or not Sides.sub(id).has("cr_t") or out(id) or not is_finite(span()): continue
		var gone := 1.0 - to_go(id) / span()
		var said := int(Sides.sub(id).get("cr_said", 0))
		if gone >= 1.0:
			_print(g, id)
			return
		if said < 2 and gone * 3.0 >= said + 1:
			Sides.sub(id)["cr_said"] = int(gone * 3.0)
			g.bark(f.CRANE.on[int(gone * 3.0) - 1])
			return


static func _print(g: Game, id: String) -> void:
	Sides.sub(id)["cr_out"] = true
	_page(id + "_scoop")
	Sound.play("paper")
	g.ui.toast("CASE CLOSED, by Merritt Crane", Sides.file(id).CRANE.out + " It's wrong, though. Finish it, and they'll have to say so.", AMBER)
	G.save()


static func _page(id: String) -> void:
	if not box().has("post"): box()["post"] = []
	if id not in box().post: box().post.append(id)


## He's got to the bottom of it. Whoever was first, he gets the front page, and paid.
static func finish(g: Game, id: String, pay: int, why: String) -> void:
	var late := out(id)
	_page(id + ("_fix" if late else "_win"))
	Sides.finish(g, id)
	Purse.earn(g, ceili(pay / 2.0) if late else pay, why + (" (Half. It was a correction.)" if late else ""))


## A front page of theirs, by its name: sd_x_win. Nothing, if it isn't one.
static func paper(id: String) -> Array:
	var f := Sides.file(id.get_slice("_", 0) + "_" + id.get_slice("_", 1))
	return f.CRANE.get(id.get_slice("_", 2), []) if f != null and f.get_script_constant_map().has("CRANE") else []


## Merritt, somewhere: once in a place, whatever that's for.
static func stand(p: Place, at: Vector3, turn: float, name_: String, pose := "stand") -> Person:
	if p.folk.has(name_): return p.folk[name_]
	var a := p.nearest_free(at)
	var w := p.person(WHO, a.x, a.z, turn, pose, name_)
	p.things["@" + name_].name = WHO
	return w


## A talk with noises in it: [null, "ding"].
static func scene(g: Game, lines: Array) -> void:
	var l: Array = []
	for q: Array in lines + [[null, ""]]:
		if q[0] != null:
			l.append(q)
			continue
		if not l.is_empty(): await g.talk(l)
		l = []
		if q[1] == "": break
		Sound.play(q[1], -4.0, 0.9)
		await g.wait(0.6)


static var _trail: PackedVector3Array = []

## Somebody goes where he's been, a few steps behind: once a frame, while they're out together. `back` is how many steps.
static func tail(p: Place, n: Person, me: Vector3, dt: float, back := 12) -> void:
	if _trail.is_empty() or _trail[-1].distance_to(me) > 12.0: _trail = PackedVector3Array([me])
	elif _trail[-1].distance_to(me) > 0.25: _trail.append(me)
	if _trail.size() > 100: _trail = _trail.slice(30)
	n.speed = 0.0
	if _trail.size() <= back: return
	var to := _trail[_trail.size() - 1 - back]
	var d := (to - n.position) * Vector3(1, 0, 1)
	if d.length() > 18.0: n.position = p.nearest_free(to)
	elif d.length() > 0.15:
		var v := clampf(d.length() * 2.0, 1.0, 6.0)
		n.position += d.normalized() * minf(d.length(), v * dt)
		n.speed = v
		n.turn(atan2(d.x, d.z))


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "cr_newsboy": return false
	var c := Color("6a5a44")
	m.ball(Vector3(0, y + 0.045, -0.02), Vector3(0.215, 0.075, 0.215), c, 15).cyl(Vector3(0, y - 0.03, 0), 0.16, 0.165, 0.05, c.darkened(0.2), 15, 0, 16)
	m.at(Vector3(0, y - 0.01, 0.17), Vector3(14, 0, 0)).ball(Vector3.ZERO, Vector3(0.13, 0.014, 0.09), c.darkened(0.12), 15).at().ball(Vector3(0, y + 0.12, -0.02), Vector3(0.022, 0.014, 0.022), c.darkened(0.3))
	return true


# ================================================================ a test
## The clock, for every one of them: it warns twice, prints once, nothing's lost, and never on Gentle.
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: crane, " + t)
	await g.go("pudding", "porch")
	var was := Settings.level
	for f: GDScript in all():
		var id: String = f.SIDE.id
		var clock: bool = f.CRANE.has("on") # one of them has no hurry in it, and only the one front page
		for k: String in ["win", "scoop", "fix"] if clock else ["win"]:
			if f.CRANE.get(k, []).size() != 3 or paper(id + "_" + k) != f.CRANE[k]: bad.call("%s has no front page for %s" % [id, k])
		if not clock: continue
		for level in 4:
			Settings.level = level
			Sides.box().erase(id)
			Sides.put(id, Sides.ON)
			begin(id)
			var had := 0
			for i in 30:
				Sides.sub(id)["cr_t"] = G.seconds - i * 60.0
				check(g)
				if int(Sides.sub(id).get("cr_said", 0)) > had: had += 1
			if out(id) != (level > 0) or had != (2 if level > 0 else 0): bad.call("%s on %s: said %d, printed %s" % [id, Settings.LEVELS[level][0], had, out(id)])
		if id + "_scoop" not in Post.issues().map(func(q: Array) -> String: return q[0]): bad.call("%s never made the paper" % id)
		Sides.box().erase(id)
		Sides.put(id, Sides.NONE)
	Settings.level = was
	box().clear()

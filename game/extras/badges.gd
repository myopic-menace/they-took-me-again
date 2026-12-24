class_name Badges
extends RefCounted
## Merit badges, for doing a mission WELL: five ways, for any mission The Files can play again (Story.ASIDES and the ones in
## extras/). There's nothing to pick and nothing to lose. It watches while a mission's on, and says what he earned at the end.
## Kept in Extras.box("badges"): "won" {mission: {badge: true}}, "best" {mission: seconds}, "had" {mission: what there was to
## be seen by, or to play}, and "run", how it's going right now, so that it's still there after a break.

const MEDALS := {
	"bg_ten": ["Scout's Honor", "Ten merit badges. The Scouts asked me to leave in 1994. I corrected a KNOT.", "Earn ten merit badges. The Files says how."],
	"bg_forty": ["Eagle Scout (Self-Appointed)", "Forty. I've sewn them on a SASH. I've sewn the sash to a CHAIR.", "Earn forty merit badges."],
	"bg_full": ["Full Marks", "One mission, every badge. There's nothing left to teach me about it. I've told IT.", "Earn every badge there is for one mission."]}
const HATS := [["bg_ranger", "The Ranger", "It's a real ranger's hat. I found it, over and over, until they said I could KEEP it.", "won"]]

## [what it's called, what he has to do, what he says]
const LIST := {
	"hands": ["STEADY HANDS", "Do well at everything in it, and skip nothing.", "Steady hands. They're only steady when it's IMPORTANT."],
	"unseen": ["NOT THERE", "Don't get caught, not even once.", "Nobody saw me. I'd like somebody to KNOW that."],
	"walked": ["NO SWEAT", "Never run.", "I walked it. The whole thing. A gentleman doesn't JOG."],
	"spicy": ["THE HARD WAY", "Do it all on Tricky or harder.", "The hard way. There's an easy way. I looked it in the EYE."],
	"quick": ["AHEAD OF HIMSELF", "Beat his own best time.", "Faster than last time. Last time's FURIOUS."]}
const GOOD := 0.8 # how well is well
const WATCHED := ["fj", "cu"] # the missions with somebody to hide from
const KEEPS := ["badges"] # they come along when he starts the story again
const IDLE := ["dc", "lk"] # and the ones with no small games


static func box() -> Dictionary:
	return Extras.box("badges")


static func sub(k: String) -> Dictionary:
	if not box().has(k): box()[k] = {}
	return box()[k]


static func total() -> int:
	return sub("won").values().reduce(func(n: int, d: Dictionary) -> int: return n + d.size(), 0)


## The mission he's in the middle of, by its prefix, or nothing.
static func on() -> String:
	if not G.flags.has("resume") or G.special != "": return ""
	var k := G.step_id.get_slice("_", 0)
	return k if k in Story.ASIDES or k in Extras.lists("ASIDES") else ""


## Which badges a mission has. Some have nobody to hide from, and some have nothing to play.
static func of(k: String) -> Array:
	var had: Dictionary = sub("had").get(k, {})
	return LIST.keys().filter(func(b: String) -> bool: return (b != "hands" or k not in IDLE or had.has("games")) and (b != "unseen" or k in WATCHED or had.has("guards")))


static func won(k: String) -> Dictionary:
	return sub("won").get(k, {})


## For a case's page: how many it has got him, and out of how many.
static func count(id: String) -> Array:
	var k := Cases.mission(id).get_slice("_", 0)
	return [won(k).size(), of(k).size()]


static func medal(id: String) -> bool:
	match id:
		"bg_ten": return total() >= 10
		"bg_forty": return total() >= 40
		"bg_full": return sub("won").keys().any(func(k: String) -> bool: return won(k).size() >= of(k).size())
	return false


# ================================================================ watching

static func _run(k: String) -> Dictionary:
	var r: Dictionary = sub("run")
	if r.get("of", "") != k:
		r.clear()
		r.merge({"of": k, "t": 0.0, "hands": true, "unseen": true, "walked": true, "spicy": true})
	return r


static func tick(g: Game, dt: float) -> void:
	var k := on()
	if k == "":
		if sub("run").has("of") and not G.flags.has("resume"): _over(g)
		return
	var r := _run(k)
	r.t = float(r.t) + dt
	if (g.norb.speed > 3.4 or g._puffing) and not g.norb.has_meta("led"): r.walked = false
	if Settings.level < 2: r.spicy = false
	if not g.guards.is_empty(): r["guards"] = true


## A small game's finished: how well, and whether he sat through it.
static func played(m: Mini, score: float, skipped: bool) -> void:
	var k := on()
	if k == "" or Game.is_page(m): return
	var r := _run(k)
	r["games"] = true
	if skipped or score < GOOD: r.hands = false
	if Settings.level < 2 or Settings.helping: r.spicy = false


## Somebody's got him.
static func seen() -> void:
	var k := on()
	if k == "": return
	var r := _run(k)
	r["guards"] = true
	r.unseen = false


## It's done. What did he earn?
static func _over(g: Game) -> void:
	var r := sub("run").duplicate()
	var k: String = r.of
	box().erase("run")
	var had: Dictionary = sub("had").get(k, {})
	for w: String in ["games", "guards"]:
		if r.has(w): had[w] = true
	sub("had")[k] = had
	var best := float(sub("best").get(k, 0.0))
	r["quick"] = best > 0.0 and float(r.t) < best
	if best <= 0.0 or r.t < best: sub("best")[k] = snappedf(r.t, 0.1)
	if g.robot and (r.has("guards") != (k in WATCHED) or r.has("games") == (k in IDLE)) and r.t > 1.0 and k != "gt": print("Badges.WATCHED or IDLE could do with %s: %s" % [k, r])
	var mine: Dictionary = won(k)
	var new: Array = of(k).filter(func(b: String) -> bool: return r.get(b, false) and not mine.has(b))
	for b: String in new: mine[b] = true
	sub("won")[k] = mine
	if new.is_empty(): return
	G.points += new.size()
	Sound.play("good")
	g.ui.toast("Merit badge%s: %s" % ["" if new.size() == 1 else "s", ", ".join(new.map(func(b: String) -> String: return LIST[b][0]))],
		"%s  %d of %d for this one. It's in The Files, if he'd like the rest." % [LIST[new[0]][2], mine.size(), of(k).size()], Color("ffd05a"))
	if total() >= 25 and "bg_ranger" not in G.owned: g.story._new_hat("bg_ranger")
	G.save()


static func clock(secs: float) -> String:
	return "%d:%02d" % [int(secs) / 60, int(secs) % 60]


# ================================================================ in The Files

## Draws a mission's badges on its page, from y down, and says how far down it got. Nothing, if it hasn't any.
static func draw(c: Control, id: String, y: float, wide := 410.0) -> float:
	var k := Cases.mission(id).get_slice("_", 0)
	if k == "": return y
	var ink := Color("2a2420")
	var mine := won(k)
	var best := float(sub("best").get(k, 0.0))
	c.draw_string(Kit.bold, Vector2(20, y + 17), "MERIT BADGES: %d OF %d" % [mine.size(), of(k).size()], HORIZONTAL_ALIGNMENT_LEFT, -1, 19, Color("3a6a3a"))
	if best > 0.0: c.draw_string(Kit.bold, Vector2(20, y + 17), "BEST: %s" % clock(best), HORIZONTAL_ALIGNMENT_RIGHT, wide, 17, Color(ink, 0.7))
	y += 26
	for b: String in of(k):
		var got := mine.has(b)
		patch(c, Vector2(37, y + 19), 15.0, b, got)
		c.draw_string(Kit.bold, Vector2(62, y + 16), LIST[b][0], HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color(ink, 1.0 if got else 0.6))
		c.draw_string(Kit.hand, Vector2(62, y + 35), LIST[b][1], HORIZONTAL_ALIGNMENT_LEFT, wide - 44, Mini.fit(Kit.hand, LIST[b][1], 18, wide - 46), Color(ink, 1.0 if got else 0.75))
		y += 42
	return y + 8


## A round cloth patch, with a picture sewn on.
static func patch(c: CanvasItem, at: Vector2, r: float, b: String, on_: bool) -> void:
	var cloth: Color = {"hands": Color("a83028"), "unseen": Color("3a4a7a"), "walked": Color("3a6a3a"), "spicy": Color("c8641e"), "quick": Color("7a4a8a")}[b]
	var thread := Color("f4e0a0")
	if not on_:
		cloth = Color("b8ae94")
		thread = Color("d8d0b8")
	c.draw_circle(at, r + 2.5, thread)
	c.draw_circle(at, r, cloth)
	match b:
		"hands":
			c.draw_rect(Rect2(at + Vector2(-0.38, -0.1) * r, Vector2(0.76, 0.6) * r), thread)
			for i in 4: c.draw_rect(Rect2(at + Vector2(-0.38 + i * 0.2, -0.6) * r, Vector2(0.15, 0.6) * r), thread)
		"unseen":
			c.draw_arc(at + Vector2(0, 0.35) * r, 0.75 * r, PI * 1.15, PI * 1.85, 12, thread, 2.0)
			c.draw_circle(at, 0.24 * r, thread)
			c.draw_line(at + Vector2(-0.6, 0.6) * r, at + Vector2(0.6, -0.6) * r, thread, 2.0)
		"walked":
			for q: Vector2 in [Vector2(-0.3, 0.25), Vector2(0.3, -0.25)]:
				c.draw_circle(at + q * r, 0.24 * r, thread)
				c.draw_circle(at + (q + Vector2(0, -0.32)) * r, 0.18 * r, thread)
		"spicy":
			c.draw_colored_polygon(PackedVector2Array([at + Vector2(0, -0.75) * r, at + Vector2(0.5, 0.1) * r, at + Vector2(0.32, 0.6) * r, at + Vector2(-0.32, 0.6) * r, at + Vector2(-0.5, 0.1) * r]), thread)
			c.draw_circle(at + Vector2(0, 0.32) * r, 0.2 * r, cloth)
		"quick":
			c.draw_arc(at, 0.6 * r, 0, TAU, 20, thread, 2.0)
			c.draw_line(at, at + Vector2(0, -0.45) * r, thread, 2.0)
			c.draw_line(at, at + Vector2(0.3, 0.1) * r, thread, 2.0)


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "bg_ranger": return false
	var felt := Color("b89a62")
	m.cyl(Vector3(0, y - 0.01, 0), 0.31, 0.31, 0.02, felt, 15, 0, 18).cyl(Vector3(0, y, 0), 0.165, 0.13, 0.17, felt, 15, 0, 14).cyl(Vector3(0, y + 0.17, 0), 0.13, 0.02, 0.09, felt, 15, 0, 4)
	m.cyl(Vector3(0, y + 0.005, 0), 0.17, 0.167, 0.035, Color("5a3a20"), 15, 0, 14)
	m.box(Vector3(0, y + 0.075, 0.158), Vector3(0.06, 0.06, 0.02), Color("ffd05a"))
	return true


# ================================================================ the robot

static func robot(g: Game) -> void:
	box().clear()
	G.flags["files"] = true
	var lv := Settings.level
	var step_ := G.step_id
	# one done badly, one done well, and one done well again, and faster
	var m := Mini.Timing.new({})
	var tries := [[1, 0.5, true, 9.0, 0.0, []], [2, 0.9, false, 0.0, 60.0, ["hands", "unseen", "walked", "spicy"]], [1, 1.0, false, 0.0, 30.0, ["quick"]]]
	for i in tries.size():
		var q: Array = tries[i]
		var had := won("gt").size()
		Settings.level = q[0]
		G.flags["resume"] = "after"
		G.step_id = "gt_test"
		if on() != "gt": push_error("ROBOT FAILED it isn't a mission")
		_run("gt").guards = true
		played(m, q[1], false)
		if q[2]: seen()
		g.norb.speed = q[3]
		tick(g, 40.0 + q[4])
		g.norb.speed = 0.0
		var was: Dictionary = JSON.parse_string(JSON.stringify(G.extra.badges)) # saved, and picked up again
		G.extra["badges"] = was
		G.flags.erase("resume")
		G.step_id = "after"
		tick(g, 0.1)
		if won("gt").size() != had + (q[5] as Array).size() or not (q[5] as Array).all(func(b: String) -> bool: return won("gt").has(b)): push_error("ROBOT FAILED badges, try %d: %s" % [i, box()])
		if i == 0: sub("best")["gt"] = 80.0 # so there's something to beat
		if i == 1: sub("best")["gt"] = 80.0
	m.free()
	if not medal("bg_full") or medal("bg_ten"): push_error("ROBOT FAILED the medals")
	Settings.level = lv
	G.step_id = step_
	# every mission has a page, and says so
	var n := 0
	for c: Dictionary in Cases.LIST:
		if Cases.mission(c.id) != "":
			n += 1
			G.cases[c.id] = -1
			G.follow = c.id
	var f := Cases.Files.new()
	await g.play(f)
	await g.get_tree().process_frame
	print("%d missions with badges" % n)

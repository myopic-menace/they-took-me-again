class_name GameNight
extends Node
## Game Night: one to four people on one couch, taking turns at the small games, and whoever's short of a player can have the town.
## It's opened from the title and touches no save. What's kept (who played, the house records) is with the settings.

## Who can be played, how good they are when the town plays them, and what they say: before, winning, and not.
const WHO := {
	"Norb": [0.55, "I've trained for this. I didn't know it was for this.", "I'd like to thank the truth.", "The lighting was hostile."],
	"Mom": [0.86, "Oh, I'll just have the one go.", "Was that good? I wasn't really looking.", "Well, I had something in the oven."],
	"Sheriff Buckley": [0.5, "I'm off duty. Mostly.", "I'll be writing this one up.", "I've seen nothing, and I'll say so in court."],
	"Mrs. Hendershot": [0.68, "I only came to return a dish.", "I'll be telling everyone. Slowly.", "Klaus put me off. He was staring."],
	"Gus": [0.45, "Is this the line for something?", "Free refills on me. They're free anyway.", "I had a spatula in the other hand."],
	"Wanda": [0.72, "Go on, then, hon. Shove over.", "Tip jar's by the door.", "I've been on my feet since five."],
	"Kiran": [0.62, "Statistically, somebody has to lose.", "I kept notes. I'll share them.", "Small sample size."],
	"Dot": [0.58, "I've cleared my calendar. It was clear.", "Ha! Dot, dot, Dot.", "My glasses are at home. Both pairs."],
	"Pete": [0.66, "My hands are steady before noon. What time is it?", "I'd like to paint this moment. Very small.", "It's a scale problem."],
	"Walt": [0.4, "In my day there was one game, and it was a stick.", "The stick taught me that.", "The stick was better."],
	"Big Lorraine": [0.75, "Hold my shoes.", "Put it on the wall, next to the others.", "Best of three. Best of five."],
	"Some Kid": [0.8, "This is so old.", "Too easy.", "It's lagging."],
}
const KINDS := ["HERE", "THE TOWN", "NOBODY"]
const LENGTHS := [[3, "Three rounds"], [5, "Five rounds"], [8, "Eight rounds"]]
const POINTS := [5, 3, 2, 1]

## Each game: its name, what it's about, how long one go may last (0: till it's over), the town's worst and best.
const GAMES := {
	"stack": ["The Tender Tower", "Drop each one on the last. What hangs over falls off.", 0, 3.0, 9.0],
	"catch": ["The Fryer", "Catch the tenders. Don't catch the vegetables.", 0, 9.0, 27.0],
	"invaders": ["Gnome Invaders", "Three lives, forty five seconds, and they only want your lawn.", 45, 3000.0, 10500.0],
	"eat": ["Tenders By The Clock", "Chew left and right. Swallow in the green.", 0, 7.0, 19.0],
	"mow": ["Mow The Lawn", "Cut all of it before the soda gets warm. Watch the gnomes.", 0, 72.0, 108.0],
	"slice": ["Fruit, Respectfully", "Push the way the arrow points. No arrow? Leave it be.", 0, 4.0, 13.0],
	"still": ["One Leg, One Cinder Block", "Stay up. That's all. It gets worse.", 0, 7.0, 34.0],
	"soup": ["Soup", "A very full bowl, and a battle in the way.", 0, 20.0, 92.0],
	"joust": ["The Lists", "Three passes on a mop. Keep the tip on the shield.", 0, 2.0, 9.0],
	"tip": ["The Right Amount Of Hat", "Hold it to tip it. Everybody gets a different amount.", 0, 3.0, 12.0],
	"bottle": ["What The Bottle Said", "Do what it says, in the order it says it. One slip and it's over.", 0, 3.0, 10.0],
	"toss": ["Hat A Gnome", "Eight hats, five gnomes. One of them ducks.", 0, 1.0, 5.4],
	"marsh": ["Marshmallow", "Golden all over. Press when it's done. Don't be proud.", 50, 42.0, 93.0],
	"bowl": ["League Night", "Three frames. Aim, then power.", 0, 11.0, 27.0],
	"raccoon": ["Space Raccoon", "Let go, and hope the next planet catches him.", 60, 1500.0, 12000.0],
	"tax": ["Tax Return 2", "File it or shred it. The rule changes. The rule always changes.", 60, 2500.0, 19000.0],
	"pigeon": ["Pigeon Fighter", "High: down. Low: up. When there's a crumb, peck.", 50, 3500.0, 15000.0],
}

static var _pics := {} # held on to, or they'd be gone before they're drawn
static var last: Variant = null # the one that's on, for the tests
var g: Game
var line_up: Array = [] # {who, kind, level, pts, won}
var rounds := 5
var again := false
var turn: Mini = null # the go somebody's having
var deck: Array = []
var _level := 1


static func modes(g_: Game) -> Array:
	return [["gamenight", "Game Night", open.bind(g_), "One to four people taking turns at the small games.", true]]


static func open(g_: Game) -> void:
	var n := GameNight.new()
	n.g = g_
	g_.add_child(n)
	n.run()


static func play(which: String) -> Mini:
	var l := [_one("Mom", 0, 0, 14), _one("Norb", 0, 1, 11), _one("Some Kid", 1, 1, 9), _one("Wanda", 1, 1, 4)]
	match which:
		"setup": return Setup.new({"line_up": l, "rounds": 5})
		"pick": return Pick.new({"who": l[3], "three": ["soup", "invaders", "stack"], "n": 2, "of": 5, "town": false})
		"pick2": return Pick.new({"who": l[3], "three": ["mow", "tip", "bottle"], "n": 4, "of": 5, "town": true})
		"pass": return Pass.new({"who": l[0], "id": "soup", "pass": true, "best": ["Norb", 61.0]})
		"town": return Pass.new({"who": l[2], "id": "catch", "town": 21.0, "best": ["Mom", 24.0]})
		"scores": return Scores.new({"rows": [[l[0], 24.0, 5, 14], [l[2], 21.0, 3, 9], [l[1], 12.0, 2, 11], [l[3], 12.0, 2, 4]], "id": "catch", "n": 3, "of": 5})
		"last": return LastOne.new({"line_up": l})
		"end": return Podium.new({"line_up": l})
		"end2": return Podium.new({"line_up": l.slice(0, 2)})
	return make(which)


static func _one(who: String, kind: int, level: int, pts := 0) -> Dictionary:
	return {"who": who, "kind": kind, "level": level, "pts": pts, "won": 0}


static func make(id: String) -> Mini:
	match id:
		"stack": return Mini2.Stack.new({"title": "THE TENDER TOWER", "yes": "CRISP.", "no": "TIMBER.", "done": "LOAD BEARING.", "layers": 8, "room": "diner"})
		"catch": return Mini2.Catch.new({"need": 40, "by": ""})
		"invaders": return Mini2.Invaders.new({"waves": 9})
		"eat": return Fair.Eat.new()
		"mow": return Mini2.Mow.new()
		"slice": return Blade.Slice.new({"n": 18, "gap": 1.15, "odd": true, "hurry": true})
		"still": return Blade.Still.new({"long": 0.0})
		"soup": return BigDays.play("soup")
		"joust": return BigDays.play("joust")
		"tip": return Mlady.play("tip")
		"bottle": return Shower.Bottle.new({"party": true})
		"toss": return Fair.Toss.new()
		"marsh": return Camp.Marsh.new()
		"raccoon", "tax", "pigeon": return Quarters.make(id)
	return Mini.Bowl.new({})


## How well it went, in the game's own terms, fine enough that two people seldom tie.
static func measure(id: String, m: Mini) -> float:
	match id:
		"stack": return m.layers.size() - 1 + float(m.top()[1]) / 1000.0
		"catch": return m.got
		"invaders", "raccoon", "tax", "pigeon": return m.points
		"eat": return m.eaten
		"mow": return floorf(100.0 * m.cut.size() / m.total()) + (maxf(m.left, 0.0) if m.cut.size() >= m.total() else 0.0)
		"slice": return maxi(0, m.cut - m.hurt)
		"still": return snappedf(m.stood, 0.1)
		"soup": return roundf(m.soup * 100.0 * minf(m.far, 1.0)) # what he got across with it. Stopping early is no way to win
		"joust": return m.you
		"tip": return m.hits
		"bottle": return m.seq.size() - 1 if m.n > 0 else 0
		"toss":
			var on: int = m.gnomes.filter(func(q: Array) -> bool: return q[2]).size()
			return on + (m.left / 10.0 if on == 5 else 0.0)
		"marsh":
			if m.lit > 0.0: return 0.0
			var k := 0.0
			for d: float in m.done: k += clampf(1.0 - absf(d - 0.8) / 0.8, 0.0, 1.0)
			return roundf(k / 8.0 * 100.0)
	return m.mine


static func says(id: String, v: float) -> String:
	match id:
		"stack": return "%d high, %d across" % [int(v + 0.0001), roundi(fposmod(v + 0.0001, 1.0) * 1000)]
		"catch": return "1 tender" if v == 1 else "%d tenders" % v
		"invaders", "raccoon", "tax", "pigeon": return "%s points" % Quarters.commas(int(v))
		"eat": return "%d eaten" % v
		"mow": return "%d%% cut" % v if v < 100.0 else "All of it, %s left" % Kit.count(int(v - 100.0), "second")
		"slice": return "%d cut" % v
		"still": return "%.1f seconds" % v
		"soup": return "%d%% of the soup" % v
		"joust": return "%d of 9" % v
		"tip": return "%d of 12" % v
		"bottle": return "%d in a row" % v
		"toss": return "%d of 5" % v if v < 5.0 else "All five, %d to spare" % roundi((v - 5.0) * 10)
		"marsh": return "%d%% golden" % v if v > 0.0 else "On fire"
	return "1 pin" if v == 1 else "%d pins" % v


## What the town does with it: near how good they are, never the same twice.
static func town(id: String, who: String, level := 1) -> float: # and it goes easy on somebody who does
	var q: Array = GAMES[id]
	var v := lerpf(q[3], q[4], clampf(float(WHO[who][0]) + [-0.2, 0.0, 0.08, 0.15][clampi(level, 0, 3)] + randf_range(-0.38, 0.24), 0.0, 1.0))
	match id:
		"invaders", "raccoon", "tax", "pigeon": return snappedf(v, 100.0 if id == "invaders" else 10.0)
		"still": return snappedf(v, 0.1)
		"stack": return minf(floorf(v), 8.0) + randi_range(24, 190) / 1000.0
		"toss": return snappedf(v, 0.1) if v >= 5.0 else floorf(v)
	return floorf(v)


## The round's order, the best first, and what each of them gets for it. Whoever ties shares the better place.
static func rank(got: Array, twice := false) -> Array:
	var l := got.duplicate()
	l.sort_custom(func(a: Array, b: Array) -> bool: return a[1] > b[1])
	var out: Array = []
	for q: Array in l:
		var ahead := l.filter(func(r: Array) -> bool: return r[1] > q[1]).size()
		out.append([q[0], q[1], int(POINTS[ahead]) * (2 if twice else 1), 0])
	return out


# ================================================================ the evening

func run() -> void:
	last = self
	_pics.clear()
	process_mode = Node.PROCESS_MODE_ALWAYS
	_level = Settings.level
	g.stopper = stop
	_remember()
	Sound.music("lanes")
	while true:
		var s := Setup.new({"line_up": line_up, "rounds": rounds})
		if not again and await _page(s) < 0.0: break
		rounds = s.rounds if not again else rounds
		again = false
		_keep()
		await _evening()
		var p := Podium.new({"line_up": line_up})
		var what := await _page(p)
		if what < 0.0: break
		again = what > 0.5
	leave()


func leave() -> void:
	if last == self: last = null
	_pics.clear()
	g.stopper = Callable()
	_lend(-1)
	randomize()
	get_tree().paused = false
	g.ui.over.z_index = 0
	if not g.playing: Sound.music("title")
	queue_free()


func _remember() -> void:
	var p: Dictionary = Settings.party
	rounds = int(p.get("rounds", 5))
	for q: Array in p.get("people", [["Norb", 0, _level], ["Sheriff Buckley", 1, 1], ["Dot", 1, 1], ["Mom", 2, 1]]):
		if WHO.has(q[0]): line_up.append(_one(q[0], int(q[1]), int(q[2])))
	for k: String in WHO:
		if line_up.size() < 4 and not line_up.any(func(q: Dictionary) -> bool: return q.who == k): line_up.append(_one(k, 2, 1))


func _keep() -> void:
	Settings.party["people"] = line_up.map(func(q: Dictionary) -> Array: return [q.who, q.kind, q.level])
	Settings.party["rounds"] = rounds
	Settings.save()


static func record(id: String) -> Array:
	return Settings.party.get("best", {}).get(id, [])


func _record(id: String, who: String, v: float) -> void:
	var was := record(id)
	if v <= 0.0 or not was.is_empty() and v <= float(was[1]): return
	if not Settings.party.has("best"): Settings.party["best"] = {}
	Settings.party.best[id] = [who, v]
	Settings.save()


func _evening() -> void:
	var here := line_up.filter(func(q: Dictionary) -> bool: return q.kind < 2)
	var people := here.filter(func(q: Dictionary) -> bool: return q.kind == 0)
	for q: Dictionary in line_up:
		q.pts = 0
		q.won = 0
	if deck.size() < 3: _deal()
	for n in rounds:
		if deck.size() < 3: _deal()
		var who: Dictionary = here[0]
		for q: Dictionary in here:
			if q.pts < who.pts or n == 0 and q.kind == 0 and who.kind != 0: who = q
		var three := deck.slice(0, 3)
		var p := Pick.new({"who": who, "three": three, "n": n, "of": rounds, "town": who.kind == 1})
		var id: String = three[clampi(int(await _page(p)), 0, 2)]
		deck.erase(id)
		var deal := randi()
		var got: Array = []
		var best: Array = []
		for i in here.size(): # each round, somebody else goes first
			var q: Dictionary = here[(i + n) % here.size()]
			var v := 0.0
			if q.kind == 1:
				v = town(id, q.who, people.map(func(p: Dictionary) -> int: return p.level).min())
				await _page(Pass.new({"who": q, "id": id, "town": v, "best": best}))
			else:
				await _page(Pass.new({"who": q, "id": id, "pass": people.size() > 1, "best": best, "mine": record(id)}))
				v = await _go(q, id, deal, best)
				_record(id, q.who, v)
			got.append([q, v])
			if best.is_empty() or v > best[1]: best = [q.who, v]
		await _score(got, id, n, n == rounds - 1)
	var l := LastOne.new({"line_up": here})
	_lend(clampi(people.map(func(q: Dictionary) -> int: return q.level).min(), 0, 3))
	turn = l
	await _page(l)
	turn = null
	_lend(-1)
	await _score(here.map(func(q: Dictionary) -> Array: return [q, float(l.has[here.find(q)])]), "", rounds, false)


func _score(got: Array, id: String, n: int, twice: bool) -> void:
	var l := rank(got, twice)
	for q: Array in l:
		q[0].pts += q[2]
		q[3] = q[0].pts
		if q[1] == l[0][1]: q[0].won += 1
	await _page(Scores.new({"rows": l, "id": id, "n": n, "of": rounds}))


func _deal() -> void:
	var l := GAMES.keys().filter(func(k: String) -> bool: return not deck.has(k))
	l.shuffle()
	deck += l


## Their own difficulty while it's their go. It isn't written down: see Settings.save().
func _lend(level: int) -> void:
	Settings.level = _level if level < 0 else level
	Settings.lent = -1 if level < 0 else _level


## Everybody in a round gets the same deal.
func _go(q: Dictionary, id: String, deal: int, best: Array) -> float:
	_lend(q.level)
	seed(deal)
	var m := make(id)
	turn = m
	var strip := Strip.new()
	strip.who = q.who
	strip.words = "To beat: %s (%s)" % [says(id, best[1]), best[0]] if not best.is_empty() else ""
	strip.secs = float(GAMES[id][2])
	strip.m = m
	strip.set_anchors_preset(Control.PRESET_FULL_RECT)
	strip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_show(m)
	g.ui.over.add_child(strip)
	await m.over
	var v := measure(id, m) if not m.robot or g.robot else 0.0
	turn = null
	g.ui.over.remove_child(strip)
	strip.queue_free()
	_away(m)
	_lend(-1)
	randomize()
	return v


func _show(m: Mini) -> void:
	m.robot = g.robot
	if not g.robot and not m is Setup: m.hold_on(0.6 if m == turn else 0.25) # the press that shut the last page isn't for this one
	m.process_mode = Node.PROCESS_MODE_PAUSABLE
	g.ui.over.add_child(m)


func _away(m: Mini) -> void:
	Sound.static_noise(0.0)
	g.ui.over.remove_child(m)
	m.queue_free()


func _page(m: Mini) -> float:
	_show(m)
	var s: float = await m.over
	_away(m)
	return s


# ================================================================ stopping for a bit

func _input(e: InputEvent) -> void:
	if get_tree().paused or not e.is_action_pressed("g_pause"): return
	if g.ui.over.get_child(-1) is Setup or g.ui.over.get_child(-1) is Podium: return # there, back is back
	get_viewport().set_input_as_handled()
	stop()


func stop(why := "") -> void:
	if get_tree().paused or g.robot or g.ui.over.get_child(-1) is Setup or g.ui.over.get_child(-1) is Podium: return
	get_tree().paused = true
	g.ui.over.z_index = 1
	var back := func() -> void:
		get_tree().paused = false
		g.ui.over.z_index = 0
		g._shut()
	var rows: Array = [["Back to it", back]]
	if turn != null and not turn.ended:
		var m := turn
		rows.append(["That'll do for this go", func() -> void:
			back.call()
			m.end(0.0)])
	rows.append(["Stop Game Night", func() -> void:
		back.call()
		for m: Node in g.ui.over.get_children():
			if m is Mini and not m is Mini.Menu or m is Strip:
				g.ui.over.remove_child(m)
				m.queue_free()
		leave()])
	g.ui.over.add_child(g._awake(Mini.Menu.new({"head": "TAKING A BREATHER", "sub": why if why else "Somebody needs a drink. Or a word.", "back": back, "rows": rows})))


# ================================================================ drawing

static func pic(who: String) -> Texture2D:
	if not _pics.has(who): _pics[who] = Art.pic("face-" + Art.FACES[who])
	return _pics[who]


static func face(c: CanvasItem, who: String, r: Rect2, dim := false) -> void:
	c.draw_rect(r.grow(3), Color(0, 0, 0, 0.6))
	c.draw_texture_rect(pic(who), r, false, Color(0.32, 0.32, 0.34) if dim else Color.WHITE)
	c.draw_rect(r.grow(1), UI.LINE, false, 2.0)


static func arrow(c: CanvasItem, at: Vector2, way: float, col: Color) -> void:
	c.draw_colored_polygon(PackedVector2Array([at + Vector2(9 * way, 0), at + Vector2(-6 * way, -10), at + Vector2(-6 * way, 10)]), col)


## As much of it as fits, on as many lines as it takes.
static func wrapped(c: CanvasItem, at: Vector2, wide: float, s: String, px: int, col: Color, mid := true) -> void:
	c.draw_multiline_string(Kit.ui, at, s, HORIZONTAL_ALIGNMENT_CENTER if mid else HORIZONTAL_ALIGNMENT_LEFT, wide, px, 4, col)


## Something to know each game by.
static func badge(c: CanvasItem, id: String, m: Vector2, k := 1.0) -> void:
	var fried := Color("d89038")
	match id:
		"stack": for i in 5: c.draw_rect(Rect2(m + Vector2(-46 + [0, 6, -4, 8, 2][i], 34 - i * 17) * k, Vector2(84, 14) * k), fried.darkened(i % 2 * 0.15))
		"catch":
			c.draw_rect(Rect2(m + Vector2(-44, 12) * k, Vector2(88, 34) * k), Color("8a9098"), false, 5 * k)
			for i in 3: c.draw_rect(Rect2(m + Vector2(-34 + i * 26, [-36, -14, -44][i]) * k, Vector2(14, 34) * k), fried)
		"invaders": for i in 6:
			var p := m + Vector2(-36 + i % 3 * 36, -26 + i / 3 * 44) * k
			c.draw_colored_polygon(PackedVector2Array([p + Vector2(0, -20) * k, p + Vector2(-13, 6) * k, p + Vector2(13, 6) * k]), Color("e0463a"))
			c.draw_circle(p + Vector2(0, 11) * k, 9 * k, Color("f0c8a0"))
		"eat":
			c.draw_circle(m, 44 * k, Color("e8e4da"))
			for i in 3: c.draw_rect(Rect2(m + Vector2(-30 + i * 22, -22) * k, Vector2(16, 44) * k), fried)
		"mow":
			c.draw_rect(Rect2(m + Vector2(-50, -34) * k, Vector2(100, 70) * k), Color("3a7a3a"))
			for i in 3: c.draw_rect(Rect2(m + Vector2(-50, -34 + i * 26) * k, Vector2([100, 100, 52][i], 13) * k), Color("7ac85a"))
			c.draw_rect(Rect2(m + Vector2(2, 14) * k, Vector2(30, 20) * k), Color("e0463a"))
		"slice":
			for s: float in [-1.0, 1.0]:
				c.draw_arc(m + Vector2(10 * s, 6 * s) * k, 34 * k, -0.6 + (0.0 if s > 0 else PI), -0.6 + (PI if s > 0 else TAU), 20, Color("5ab05a"), 9 * k)
			c.draw_line(m + Vector2(-46, 34) * k, m + Vector2(46, -34) * k, Color("e8f0f8"), 5 * k)
		"still":
			c.draw_rect(Rect2(m + Vector2(-34, 24) * k, Vector2(68, 24) * k), Color("9a9a96"))
			c.draw_line(m + Vector2(0, 24) * k, m + Vector2(4, -16) * k, Color("e8e4da"), 8 * k)
			c.draw_line(m + Vector2(-32, -20) * k, m + Vector2(38, -8) * k, Color("e8e4da"), 7 * k)
			c.draw_circle(m + Vector2(5, -34) * k, 13 * k, Color("f0c8a0"))
		"soup":
			c.draw_arc(m + Vector2(0, -6) * k, 22 * k, 0.0, PI, 24, Color("d8d0c0"), 44 * k)
			c.draw_rect(Rect2(m + Vector2(-42, -12) * k, Vector2(84, 12) * k), Color("e07a2a"))
			for i in 3: c.draw_arc(m + Vector2(-20 + i * 20, -32) * k, 8 * k, -1.2, 1.2, 8, Color(1, 1, 1, 0.5), 3 * k)
		"joust":
			c.draw_line(m + Vector2(-50, 30) * k, m + Vector2(16, -10) * k, Color("c89a5a"), 7 * k)
			for i in 5: c.draw_line(m + Vector2(16, -10) * k, m + Vector2(38 + i * 2, -40 + i * 11) * k, Color("e8e4da"), 5 * k)
		"tip":
			c.draw_rect(Rect2(m + Vector2(-50, 12) * k, Vector2(100, 9) * k), Color("8a6a4a"))
			c.draw_rect(Rect2(m + Vector2(-28, -26) * k, Vector2(56, 38) * k), Color("a07c56"))
			c.draw_rect(Rect2(m + Vector2(-28, 0) * k, Vector2(56, 12) * k), Color("3a2a20"))
		"bottle":
			c.draw_rect(Rect2(m + Vector2(-20, -22) * k, Vector2(40, 66) * k), Color("8ad8f0"))
			c.draw_rect(Rect2(m + Vector2(-9, -42) * k, Vector2(18, 18) * k), Color("ffc8e0"))
			c.draw_rect(Rect2(m + Vector2(-13, -6) * k, Vector2(26, 28) * k), Color("ffffff"))
		"toss":
			c.draw_circle(m + Vector2(0, 20) * k, 22 * k, Color("f0c8a0"))
			c.draw_rect(Rect2(m + Vector2(-38, -4) * k, Vector2(76, 7) * k), Color("a07c56"))
			c.draw_rect(Rect2(m + Vector2(-20, -32) * k, Vector2(40, 28) * k), Color("a07c56"))
		"marsh":
			c.draw_line(m + Vector2(-52, 40) * k, m + Vector2(20, -10) * k, Color("8a6a4a"), 5 * k)
			c.draw_circle(m + Vector2(16, -10) * k, 26 * k, Color("e8b060"))
			c.draw_circle(m + Vector2(22, -16) * k, 16 * k, Color("fff0dc"))
		"raccoon":
			c.draw_circle(m + Vector2(-8, 10) * k, 28 * k, Color("7a5ab8"))
			c.draw_arc(m + Vector2(-8, 10) * k, 42 * k, 0, TAU, 32, Color(1, 1, 1, 0.3), 2 * k)
			c.draw_circle(m + Vector2(26, -18) * k, 15 * k, Color("8a8a92"))
			for x: float in [-1.0, 1.0]:
				c.draw_circle(m + Vector2(26 + 10 * x, -31) * k, 6 * k, Color("5a5a62"))
				c.draw_circle(m + Vector2(26 + 6 * x, -19) * k, 5 * k, Color("1c1c22"))
				c.draw_circle(m + Vector2(26 + 6 * x, -20) * k, 2 * k, Color.WHITE)
		"tax":
			c.draw_rect(Rect2(m + Vector2(-32, -42) * k, Vector2(64, 82) * k), Color("f4efe0"))
			for i in 4: c.draw_rect(Rect2(m + Vector2(-22, -30 + i * 13) * k, Vector2([44, 30, 38, 24][i], 5) * k), Color("8a8074"))
			c.draw_rect(Rect2(m + Vector2(2, 22) * k, Vector2(22, 9) * k), Color("a83028"))
		"pigeon":
			c.draw_circle(m + Vector2(-8, 12) * k, 30 * k, Color("8a94a6"))
			c.draw_circle(m + Vector2(16, -20) * k, 17 * k, Color("9aa4b6"))
			c.draw_colored_polygon(PackedVector2Array([m + Vector2(31, -26) * k, m + Vector2(52, -18) * k, m + Vector2(31, -12) * k]), Color("e8b040"))
			c.draw_circle(m + Vector2(20, -24) * k, 5 * k, Color.WHITE)
			c.draw_circle(m + Vector2(21, -24) * k, 2.6 * k, Color("c8382e"))
		"bowl":
			for i in 3:
				c.draw_circle(m + Vector2(-32 + i * 32, 14) * k, 13 * k, Color("f4f0e6"))
				c.draw_circle(m + Vector2(-32 + i * 32, -16) * k, 8 * k, Color("f4f0e6"))
				c.draw_line(m + Vector2(-38 + i * 32, -4) * k, m + Vector2(-26 + i * 32, -4) * k, Color("e0463a"), 4 * k)


## Along the top while somebody plays: whose go it is, what there is to beat, and the clock if there is one.
class Strip extends Control:
	var who := ""
	var words := ""
	var secs := 0.0
	var left := 0.0
	var m: Mini

	func _ready() -> void: left = secs

	func _process(dt: float) -> void:
		if not is_instance_valid(m): return
		if secs > 0.0 and not m.ended and m.t > 0.0 and not m.robot:
			left -= dt
			if left <= 0.0:
				Sound.play("alert", -8.0)
				m.end(0.0, 0.4)
		queue_redraw()

	func _draw() -> void:
		var top := maxf(2.0, (size.y - 540.0 * m.scale.y) / 2.0 - 48.0)
		var r := Rect2(size.x / 2 - 440.0 * m.scale.x, top, 880.0 * m.scale.x, 42)
		draw_rect(r, Color("1a1d20"))
		draw_texture_rect(GameNight.pic(who), Rect2(r.position + Vector2(2, 2), Vector2(38, 38)), false)
		draw_string(Kit.bold, r.position + Vector2(52, 29), who, HORIZONTAL_ALIGNMENT_LEFT, -1, 24, UI.GREEN)
		draw_string(Kit.ui, r.position + Vector2(300, 29), words, HORIZONTAL_ALIGNMENT_CENTER, r.size.x - 420, 23, UI.TEXT)
		if secs > 0.0: draw_string(Kit.bold, r.position + Vector2(r.size.x - 116, 29), "%d" % ceili(maxf(left, 0.0)), HORIZONTAL_ALIGNMENT_RIGHT, 100, 26, UI.AMBER if left > 10.0 else Color("ff7a6a"))


# ================================================================ who's playing

class Setup extends Mini:
	var l: Array = []
	var rounds := 5
	var at_ := 5
	var no := 0.0 # nobody's here

	func begin() -> void:
		page_only = true
		l = o.line_up
		rounds = o.rounds

	func auto() -> void: end(1.0)

	func step(dt: float) -> void: no = maxf(0.0, no - dt)

	func row(i: int) -> Rect2:
		return Rect2(area.position + Vector2(24, 64 + i * 80), Vector2(832, 74)) if i < 4 else Rect2(area.position + Vector2(24 + (i - 4) * 424, 392), Vector2(408, 62))

	func part(i: int, k: int) -> Rect2: # the face, who's behind it, how hard
		var r := row(i)
		return [Rect2(r.position, Vector2(420, r.size.y)), Rect2(r.position + Vector2(428, 12), Vector2(188, 50)), Rect2(r.position + Vector2(628, 12), Vector2(192, 50))][k]

	func swap(i: int, way: int) -> void:
		var all := GameNight.WHO.keys()
		var k := all.find(l[i].who)
		for n in all.size():
			k = posmod(k + way, all.size())
			if not l.any(func(q: Dictionary) -> bool: return q.who == all[k]): break
		l[i].who = all[k]
		Sound.play("tick", -10.0)

	func press(i: int, k: int) -> void:
		if i == 5:
			if not l.any(func(q: Dictionary) -> bool: return q.kind == 0):
				no = 3.0
				Sound.play("bad", -6.0)
				return
			if l.filter(func(q: Dictionary) -> bool: return q.kind < 2).size() < 2: # nobody plays by himself: the town turns up
				for q: Dictionary in l:
					if q.kind == 2:
						q.kind = 1
						break
			Sound.play("good")
			end(1.0)
		elif i == 4: longer(1)
		elif k == 1:
			l[i].kind = (int(l[i].kind) + 1) % 3
			Sound.play("pick", -8.0)
		elif k == 2 and l[i].kind == 0:
			l[i].level = (int(l[i].level) + 1) % Settings.LEVELS.size()
			Sound.play("pick", -8.0)

	func longer(way: int) -> void:
		var all := GameNight.LENGTHS.map(func(q: Array) -> int: return q[0])
		rounds = all[posmod(all.find(rounds) + way, all.size())]
		Sound.play("tick", -10.0)

	func _input(e: InputEvent) -> void:
		if ended: return
		if e is InputEventMouseMotion:
			for i in 6: if row(i).has_point(mouse_at(e)): at_ = i
			return
		if e is InputEventMouseButton:
			if not e.pressed or e.button_index != MOUSE_BUTTON_LEFT: return
			get_viewport().set_input_as_handled()
			var p := mouse_at(e)
			for i in 6:
				if not row(i).has_point(p): continue
				if i > 3: press(i, 0)
				elif part(i, 0).has_point(p): swap(i, -1 if p.x < row(i).position.x + 110 else 1)
				else: for k in [1, 2]: if part(i, k).has_point(p): press(i, k)
			return
		if not ["g_down", "g_up", "g_left", "g_right", "g_use", "g_lecture", "g_back", "g_pause"].any(func(a: String) -> bool: return e.is_action_pressed(a)): return
		get_viewport().set_input_as_handled() # first, since the last of these takes it off the screen
		if e.is_action_pressed("g_down"): at_ = 0 if at_ > 3 else at_ + 1
		elif e.is_action_pressed("g_up"): at_ = 3 if at_ > 3 else 4 if at_ == 0 else at_ - 1
		elif e.is_action_pressed("g_left") or e.is_action_pressed("g_right"):
			var way := 1 if e.is_action_pressed("g_right") else -1
			if at_ < 4: swap(at_, way)
			else: at_ = 9 - at_
		elif e.is_action_pressed("g_use"): press(at_, 1)
		elif e.is_action_pressed("g_lecture") and at_ < 4: press(at_, 2)
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"): end(-1.0)

	func _draw() -> void:
		frame("GAME NIGHT", ["%s: who it is   %s: who plays them   %s: how hard, just for them" % [Controls.key("move"), Controls.key("use"), Controls.key("lecture")], "%s: how long" % Controls.key("use"), "%s: start   %s: back" % [Controls.key("use"), Controls.key("back")]][maxi(0, at_ - 3)])
		text(area.position + Vector2(236, 38), "Pass it around. Whoever's missing, the town plays.", 21, UI.DIM)
		for i in 4:
			var q: Dictionary = l[i]
			var r := row(i)
			var on := at_ == i
			var out: bool = q.kind == 2
			draw_rect(r, Color("23282c") if on else Color("1a1d20"))
			if on: draw_rect(r, UI.GREEN, false, 2.0)
			GameNight.face(self, q.who, Rect2(r.position + Vector2(40, 5), Vector2(64, 64)), out)
			GameNight.arrow(self, r.position + Vector2(18, 37), -1.0, UI.GREEN if on else UI.DIM)
			GameNight.arrow(self, r.position + Vector2(404, 37), 1.0, UI.GREEN if on else UI.DIM)
			text(r.position + Vector2(122, 47), q.who, 27, UI.DIM if out else Color.WHITE, Kit.bold)
			for k in [1, 2]:
				if k == 2 and q.kind != 0: continue
				var b := part(i, k)
				draw_rect(b, Color("2c3338"))
				middle(b.get_center() + Vector2(0, 8), GameNight.KINDS[q.kind] if k == 1 else Settings.LEVELS[q.level][0], 22, [UI.GREEN, UI.AMBER, UI.DIM][q.kind] if k == 1 else UI.TEXT, Kit.bold)
			if q.kind == 1: middle(part(i, 2).get_center() + Vector2(0, 8), ["Not bad", "Good", "Very good"][clampi(int((float(GameNight.WHO[q.who][0]) - 0.4) / 0.17), 0, 2)], 21, UI.DIM)
		for i in [4, 5]:
			var r := row(i)
			draw_rect(r, Color("2f6b52") if i == 5 else Color("23282c"))
			if at_ == i: draw_rect(r, UI.GREEN, false, 3.0)
			middle(r.get_center() + Vector2(0, 9), "START" if i == 5 else GameNight.LENGTHS.filter(func(q: Array) -> bool: return q[0] == rounds)[0][1], 26, Color.WHITE, Kit.bold)
		if no > 0.0: middle(Vector2(area.get_center().x, area.end.y - 48), "Somebody has to be here. The town won't start without you.", 22, UI.AMBER, Kit.bold)


# ================================================================ which one next

class Pick extends Mini:
	var at_ := 1
	var wait := 1.9 # the town makes up its mind

	func begin() -> void:
		page_only = true
		if o.town: at_ = randi() % 3

	func auto() -> void: end(at_)

	func step(dt: float) -> void:
		if not o.town or ended: return
		wait -= dt
		if wait <= 0.0: end(at_)

	func card(i: int) -> Rect2: return Rect2(area.position + Vector2(26 + i * 279, 126), Vector2(270, 340))

	func _input(e: InputEvent) -> void:
		if ended or o.town: return
		if e is InputEventMouseMotion:
			for i in 3: if card(i).has_point(mouse_at(e)): at_ = i
			return
		if e.is_action_pressed("g_left"): at_ = posmod(at_ - 1, 3)
		elif e.is_action_pressed("g_right"): at_ = (at_ + 1) % 3
		elif pressed(e):
			if e is InputEventMouseButton and not card(at_).has_point(mouse_at(e)): return
			get_viewport().set_input_as_handled()
			Sound.play("good", -4.0)
			end(at_)
			return
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		var who: String = o.who.who
		frame("ROUND %d OF %d" % [o.n + 1, o.of], "" if o.town else "%s: choose   %s: that one" % [Controls.key("move"), Controls.key("use")])
		if o.n == o.of - 1: text(area.position + Vector2(300, 40), "Worth double.", 24, UI.AMBER, Kit.bold)
		GameNight.face(self, who, Rect2(area.position + Vector2(28, 58), Vector2(56, 56)))
		text(area.position + Vector2(100, 95), "%s %s." % [who, "goes first, so picks" if o.n == 0 else "is behind, so picks"], 25, Color.WHITE, Kit.bold)
		for i in 3:
			var r := card(i)
			var id: String = o.three[i]
			var on: bool = at_ == i and (not o.town or wait < 0.9)
			draw_rect(r, Color("262c30") if on else Color("1a1d20"))
			if on: draw_rect(r, UI.GREEN, false, 3.0)
			GameNight.badge(self, id, r.position + Vector2(135, 78), 1.1)
			var name_: String = GameNight.GAMES[id][0]
			draw_multiline_string(Kit.bold, r.position + Vector2(10, 166), name_, HORIZONTAL_ALIGNMENT_CENTER, 250, 24, 2, UI.GREEN if on else Color.WHITE)
			GameNight.wrapped(self, r.position + Vector2(14, 222), 242, GameNight.GAMES[id][1], 20, UI.TEXT)
			var b := GameNight.record(id)
			if not b.is_empty(): GameNight.wrapped(self, r.position + Vector2(8, 330), 254, "Best: " + GameNight.says(id, b[1]), 20, UI.AMBER)


# ================================================================ whose go it is

class Pass extends Mini:
	var shown := 0.0

	func begin() -> void: page_only = true

	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		if not o.has("town") or ended: return
		var was := shown
		shown = minf(1.0, shown + dt / 1.1)
		if int(was * 12) != int(shown * 12): Sound.play("tick", -16.0)
		if t > 3.4: end(1.0)

	func _input(e: InputEvent) -> void:
		if ended or not pressed(e): return
		get_viewport().set_input_as_handled()
		if o.has("town") and shown < 1.0: shown = 1.0
		else:
			Sound.play("good", -6.0)
			end(1.0)

	func _draw() -> void:
		var who: String = o.who.who
		var c := area.get_center()
		var is_town := o.has("town")
		frame(str(GameNight.GAMES[o.id][0]).to_upper(), "%s: %s" % [Controls.key("use"), "go on" if is_town else "I'm ready"])
		GameNight.face(self, who, Rect2(Vector2(c.x - 90, area.position.y + 92), Vector2(180, 180)))
		middle(Vector2(c.x, area.position.y + 78), "%s takes a turn." % who if is_town else "Pass it to %s!" % who if o.get("pass", false) else "Your turn.", 30, Color.WHITE, Kit.bold)
		middle(Vector2(c.x, area.position.y + 312), "\"%s\"" % GameNight.WHO[who][1], 23, UI.DIM)
		if is_town:
			if shown >= 1.0: middle(Vector2(c.x, area.position.y + 372), GameNight.says(o.id, o.town), 38, UI.AMBER, Kit.bold)
			else: middle(Vector2(c.x, area.position.y + 372), ".".repeat(1 + int(t * 5) % 3), 38, UI.AMBER, Kit.bold)
		else:
			GameNight.badge(self, o.id, area.position + Vector2(130, 180), 1.3)
			GameNight.badge(self, o.id, area.position + Vector2(750, 180), 1.3)
			middle(Vector2(c.x, area.position.y + 366), GameNight.GAMES[o.id][1], 24, UI.TEXT)
			middle(Vector2(c.x, area.position.y + 400), "How hard: %s" % Settings.LEVELS[o.who.level][0], 21, UI.DIM)
		if not o.best.is_empty(): middle(Vector2(c.x, area.position.y + 446), "To beat: %s (%s)" % [GameNight.says(o.id, o.best[1]), o.best[0]], 24, UI.GREEN)
		elif not o.get("mine", []).is_empty(): middle(Vector2(c.x, area.position.y + 446), "The best ever here: %s (%s)" % [GameNight.says(o.id, o.mine[1]), o.mine[0]], 24, UI.GREEN)


# ================================================================ how it went

class Scores extends Mini:
	func begin() -> void: page_only = true

	func auto() -> void: end(1.0)

	func _input(e: InputEvent) -> void:
		if ended or not pressed(e): return
		get_viewport().set_input_as_handled()
		if t < 1.6: t = 1.6
		else: end(1.0)

	func _draw() -> void:
		var l: Array = o.rows
		frame("THE LAST TENDER" if o.id == "" else "ROUND %d OF %d: %s" % [o.n + 1, o.of, str(GameNight.GAMES[o.id][0]).to_upper()], "%s: go on" % Controls.key("use"))
		var most := 1
		for q: Array in l: most = maxi(most, q[3])
		var k := smoothstep(0.5, 1.5, t)
		for i in l.size():
			var q: Array = l[i]
			if t < 0.12 * (l.size() - i): continue # the last one first
			var r := Rect2(area.position + Vector2(24, 66 + i * 94), Vector2(832, 86))
			var first: bool = q[1] == l[0][1]
			draw_rect(r, Color("24302a") if first else Color("1a1d20"))
			GameNight.face(self, q[0].who, Rect2(r.position + Vector2(8, 7), Vector2(72, 72)))
			text(r.position + Vector2(98, 34), q[0].who, 25, UI.GREEN if first else Color.WHITE, Kit.bold)
			text(r.position + Vector2(340, 34), ("1 tender" if q[1] == 1 else "%d tenders" % q[1]) if o.id == "" else GameNight.says(o.id, q[1]), 23, UI.TEXT)
			bar(r.position + Vector2(98, 53), 560, (q[3] - q[2] * (1.0 - k)) / most, UI.GREEN if first else UI.AMBER)
			text(r.position + Vector2(676, 52), "+%d" % q[2], 27, UI.AMBER, Kit.bold)
			draw_string(Kit.bold, r.position + Vector2(730, 56), str(roundi(q[3] - q[2] * (1.0 - k))), HORIZONTAL_ALIGNMENT_RIGHT, 88, 38, Color.WHITE)
		if o.n == o.of - 1: middle(Vector2(area.get_center().x, area.end.y - 52), "That was double. One thing left: there's a tender on the table.", 23, UI.AMBER, Kit.bold)


# ================================================================ the last tender

class LastOne extends Mini:
	## Everybody at once. One plate, one lid. When there's a tender under it, it belongs to whoever's quickest.
	const KEYS_ := [KEY_Q, KEY_P, KEY_Z, KEY_M]
	const PADS := [[JOY_BUTTON_LEFT_SHOULDER], [JOY_BUTTON_RIGHT_SHOULDER], [JOY_BUTTON_DPAD_UP, JOY_BUTTON_DPAD_DOWN, JOY_BUTTON_DPAD_LEFT, JOY_BUTTON_DPAD_RIGHT], [JOY_BUTTON_A, JOY_BUTTON_B, JOY_BUTTON_X, JOY_BUTTON_Y]]
	const FAKES := [["BROCCOLI.", "4a9a3a"], ["A CANDLE.", "e8d8a0"], ["A LEMON.", "f0e040"], ["NOTHING.", "121416"], ["A SOCK.", "c8c8d0"]]
	const NEED := 3
	var l: Array = []
	var has: Array = [] # tenders each
	var hurt: Array = [] # out of this one
	var slot: Array = [] # which button is whose, -1 for the town
	var town: Array = [] # when they'll reach
	var state := 0 # reading the rules, lid down, lid up, somebody's got it
	var clock := 0.0
	var real := false
	var fake := 0
	var fakes := 0
	var who := -1
	var said := ""

	func begin() -> void:
		l = o.line_up
		var n := 0
		for q: Dictionary in l:
			has.append(0)
			hurt.append(false)
			town.append(0.0)
			slot.append(n if q.kind == 0 else -1)
			if q.kind == 0: n += 1

	func auto() -> void:
		has[0] = NEED
		end(1.0)

	func alone() -> bool: return slot.max() == 0

	func button(i: int) -> String:
		if slot[i] < 0: return ""
		if alone(): return Controls.key("use")
		return ["LB", "RB", "D-pad", "A, B, X or Y"][slot[i]] if Controls.pad else OS.get_keycode_string(KEYS_[slot[i]])

	func _lid() -> void:
		state = 1
		clock = randf_range(1.3, 3.8)
		who = -1
		if fakes >= 2: real = true
		else: real = randf() < 0.55
		fakes = 0 if real else fakes + 1
		fake = randi() % FAKES.size()
		said = Fresh.of(["Wait for it.", "Hands where we can see them.", "Nobody breathe.", "Is it...", "Steady."])

	func step(dt: float) -> void:
		if ended or state == 0: return
		clock -= dt
		if state == 1 and clock <= 0.0:
			state = 2
			clock = 2.2 if real else 1.0
			Sound.play("pop")
			for i in l.size():
				var good: float = GameNight.WHO[l[i].who][0]
				town[i] = clock - (lerpf(Settings.by(0.95, 0.62), Settings.by(0.55, 0.3), good) + randf_range(-0.05, 0.16)) if slot[i] < 0 and (real or randf() < 0.16) else -9.0
			said = "TENDER!" if real else FAKES[fake][0]
		elif state == 2:
			for i in l.size():
				if state == 2 and slot[i] < 0 and town[i] > 0.0 and clock <= town[i]: reach(i)
			if state == 2 and clock <= 0.0:
				if real: said = "Nobody? NOBODY? It's got a napkin."
				next_()
		elif state == 3 and clock <= 0.0: next_()

	func next_() -> void:
		if has.max() >= NEED:
			Sound.play("win")
			end(1.0, 0.3)
			return
		if real: hurt.fill(false)
		_lid()

	func reach(i: int) -> void:
		if hurt[i] or state in [0, 3]: return
		if state == 2 and real:
			who = i
			has[i] += 1
			state = 3
			clock = 1.7
			said = "%s!" % str(l[i].who).to_upper()
			Sound.play("item")
			return
		town[i] = -9.0
		hurt[i] = true # too soon, or it wasn't one: he sits out till there's been a real one
		said = "%s sits the next one out." % l[i].who
		Sound.play("bad", -4.0)
		if hurt.all(func(b: bool) -> bool: return b): # all of them. Honestly.
			hurt.fill(false)
			said = "All of you. HONESTLY. Everybody back in."

	func _input(e: InputEvent) -> void:
		if ended or not e.is_pressed() or e is InputEventKey and e.echo: return
		if state == 0:
			if not pressed(e): return
			get_viewport().set_input_as_handled()
			Sound.play("good", -6.0)
			_lid()
			return
		if alone():
			if pressed(e): reach(slot.find(0))
			else: return
		elif e is InputEventJoypadButton:
			var k := PADS.find_custom(func(b: Array) -> bool: return e.button_index in b)
			if k < 0 or slot.find(k) < 0: return
			reach(slot.find(k))
		elif e is InputEventKey:
			var k := KEYS_.find(e.physical_keycode)
			if k < 0 or slot.find(k) < 0: return
			reach(slot.find(k))
		else: return
		get_viewport().set_input_as_handled()

	var table: Scenery
	var lid: Scenery

	func _fake(q: Solid, which: int) -> void:
		var col := Color(FAKES[which][1])
		q.deep = 26.0
		match which:
			0:
				q.draw_line(Vector2(0, 0), Vector2(0, -26), Color("9ac070"), 15.0)
				for p: Vector2 in [Vector2(-18, -32), Vector2(18, -32), Vector2(0, -46), Vector2(-9, -30), Vector2(9, -28)]: q.draw_circle(p, 15, col.darkened(0.12 * absf(p.x) / 18.0))
			1:
				q.draw_line(Vector2(0, 0), Vector2(0, -48), col, 20.0)
				q.draw_line(Vector2(0, -56), Vector2(0, -64), Color("3a3028"), 3.0)
				q.draw_circle(Vector2(0, -70), 8, Color("ffb040"))
			2:
				q.draw_circle(Vector2(0, -20), 21, col)
				for x: float in [-22.0, 22.0]: q.draw_circle(Vector2(x, -20), 8, col.darkened(0.1))
			4:
				q.draw_line(Vector2(-8, -58), Vector2(-8, -16), col, 22.0)
				q.draw_line(Vector2(-8, -14), Vector2(22, -10), col, 21.0)
				for y: float in [-54.0, -44.0]: q.draw_line(Vector2(-19, y), Vector2(3, y), Color("c84a42"), 5.0)

	func _draw() -> void:
		frame("THE LAST TENDER", "%s when everybody's ready" % Controls.key("use") if state == 0 else "First to %d. Only grab a tender." % NEED)
		var c := area.get_center() + Vector2(0, 6)
		var wide := 832.0 / l.size()
		if table == null:
			table = Scenery.new(self, Vector2(832, 262), 0, {"tilt": 52.0, "dim": 0.85})
			table.ground(Color("5a4a5a"), 4)
			var top := table.floor_at(416, 128)
			table.m.cyl(top + Vector3(0, 0.0, 0), 0.3, 0.3, 0.7, Color("4a3424")).cyl(top + Vector3(0, 0.7, 0), 2.1, 2.1, 0.14, Color("8a6044"), 17, 0, 40)
			table.m.cyl(top + Vector3(0, 0.84, 0), 0.9, 1.2, 0.07, Color("e8e4da"), 0, 0, 36).cyl(top + Vector3(0, 0.9, 0), 0.86, 0.86, 0.02, Color("d4cfc4"), 0, 0, 36)
			for i in 8: table.prop("chair", 416 + cos(i * TAU / 8.0 + 0.4) * 250, 128 + sin(i * TAU / 8.0 + 0.4) * 160, {"col": "6a5a4a"}, 90.0 - rad_to_deg(i * TAU / 8.0 + 0.4), 1.3)
		table.show(self, Vector2(area.position.x + 24, area.position.y + 110))
		var plate := area.position + Vector2(440, 197)
		if state in [2, 3] and (real or fake != 3):
			var at := plate + Vector2(0, -8)
			if real and state == 3: at = at.lerp(Vector2(area.position.x + 24 + wide * (who + 0.5), area.end.y - 130), smoothstep(1.7, 1.2, clock))
			if real:
				HandsOn.tender(self, at + Vector2(0, -10), 1.0, 0.5)
			else: Solid.stand(self, "fake %d" % fake, at + Vector2(0, 14), 1.0, _fake.bind(fake), {"pitch": 24.0})
		if state < 2: # the lid
			var j := sin(t * 40.0) * (3.0 if state == 1 and clock < 0.35 and Settings.jolts else 0.0)
			if lid == null:
				var m := Kit.Mesher.new()
				m.ball(Vector3(0, 0.1, 0), Vector3(1.12, 1.0, 1.12), Color("a8b2ba"), 0, 0, 14, 32).cyl(Vector3(0, 0, 0), 1.2, 1.14, 0.1, Color("8a949c"), 0, 0, 36).cyl(Vector3(0, 1.06, 0), 0.08, 0.08, 0.14, Color("5a6268")).ball(Vector3(0, 1.26, 0), Vector3(0.17, 0.13, 0.17), Color("5a6268"))
				var it := Node3D.new()
				var top := Kit.show(m.done())
				top.position.y = 1.0
				it.add_child(top)
				lid = Scenery.alone(self, it, Vector2(220, 260), {"tilt": 40.0})
			lid.stand(self, plate + Vector2(j, 70))
		if state > 0: middle(Vector2(c.x, area.position.y + 80), said, 30, UI.AMBER if state != 3 else UI.GREEN, Kit.bold)
		else:
			middle(Vector2(c.x, area.position.y + 72), "Everybody at once. The lid comes off. If it's a TENDER, be first." if not alone() else "The lid comes off. If it's a tender, be quicker than the town.", 23, UI.TEXT)
			middle(Vector2(c.x, area.position.y + 100), "Grab anything else, or grab too soon, and you sit out.", 22, UI.DIM)
		for i in l.size():
			var r := Rect2(area.position + Vector2(24 + wide * i + 4, 376), Vector2(wide - 8, 106))
			draw_rect(r, Color("2c1c1c") if hurt[i] else Color("24302a") if who == i else Color("1a1d20"))
			GameNight.face(self, l[i].who, Rect2(r.position + Vector2(8, 8), Vector2(60, 60)), hurt[i])
			for k in NEED: draw_rect(Rect2(r.position + Vector2(82 + k * 24, 12), Vector2(15, 36)), Color("d89038") if k < has[i] else Color("33383c"))
			text(r.position + Vector2(10, 97), "Sitting out" if hurt[i] else button(i) if slot[i] >= 0 else str(l[i].who), 22, Color("ff9a8a") if hurt[i] else UI.GREEN if slot[i] >= 0 else UI.DIM, Kit.bold)


# ================================================================ and the winner

class Podium extends Mini:
	var l: Array = []
	var at_ := 0
	var bits: Array = []
	var blocks := {}
	var stage: Scenery

	func begin() -> void:
		page_only = true
		l = o.line_up.filter(func(q: Dictionary) -> bool: return q.kind < 2)
		l.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return a.pts > b.pts)
		for i in 90: bits.append([Vector2(randf() * 880, -randf() * 560), randf() * 6.0, Color.from_hsv(randf(), 0.6, 1.0), randf_range(70, 150)])
		Sound.play("win")

	func auto() -> void: end(-1.0)

	func step(dt: float) -> void:
		for b: Array in bits:
			b[0] += Vector2(sin(t * 2.0 + b[1]) * 30.0, b[3]) * dt
			if b[0].y > 540.0: b[0].y -= 560.0

	func place_of(q: Dictionary) -> int: return l.filter(func(r: Dictionary) -> bool: return r.pts > q.pts).size()

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(24 + i * 279, 452), Vector2(272, 44))

	func _input(e: InputEvent) -> void:
		if ended: return
		if e is InputEventMouseMotion:
			for i in 3: if spot(i).has_point(mouse_at(e)): at_ = i
			return
		if e.is_action_pressed("g_left"): at_ = posmod(at_ - 1, 3)
		elif e.is_action_pressed("g_right"): at_ = (at_ + 1) % 3
		elif e.is_action_pressed("g_back") or pressed(e):
			if t < 0.8 or e is InputEventMouseButton and not spot(at_).has_point(mouse_at(e)): return
			get_viewport().set_input_as_handled()
			end(-1.0 if e.is_action_pressed("g_back") else [1.0, 0.0, -1.0][at_])
			return
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		var top := l.filter(func(q: Dictionary) -> bool: return place_of(q) == 0)
		frame("%s WINS" % str(l[0].who).to_upper() if top.size() == 1 else "A TIE! NOBODY'S GOING HOME", "%s: choose   %s: that" % [Controls.key("move"), Controls.key("use")])
		if Settings.jolts:
			for b: Array in bits:
				if b[0].y > 60 and b[0].y < 440: draw_rect(Rect2(area.position + b[0], Vector2(8, 5 + sin(t * 6 + b[1]) * 4)), Color(b[2], 0.55))
		if stage == null:
			stage = Scenery.new(self, Vector2(876, 296), 258, {"tilt": 14.0, "dim": 0.6})
			stage.wall(Color("6a2c3a"), 8).ground(Color("7a5a3e"), 1)
			for i in 26: stage.m.cyl(stage.wall_at(18 + i * 34, 262, 0.12), 0.2, 0.2, 4.2, Color("8a3444") if i % 2 else Color("7a2c3c"), 15)
			for i in 2: stage.prop("lamp", 40 + i * 796, 280)
		stage.show(self, area.position + Vector2(2, 106))
		var wide := 200.0
		var x0 := area.get_center().x - wide * l.size() / 2.0
		for i in l.size():
			var q: Dictionary = l[i]
			var p := place_of(q)
			var up: float = [150.0, 105.0, 70.0, 40.0][p] * smoothstep(0.0, 0.7, t - 0.15 * (l.size() - i))
			var x := x0 + i * wide
			var y := area.position.y + 396 - up
			if not blocks.has(p):
				var m := Kit.Mesher.new()
				var col: Color = [Color("c8a040"), Color("8a9298"), Color("9a6a44"), Color("5a5e64")][p]
				m.soft(Vector3(0, 1.0, 0), Vector3((wide - 12) / 75.0, 2.0, 0.8), 0.05, col).soft(Vector3(0, 1.96, 0.02), Vector3((wide - 4) / 75.0, 0.12, 0.92), 0.04, col.lightened(0.15))
				blocks[p] = Scenery.alone(self, Kit.show(m.done()), Vector2(wide + 10, 200), {"tilt": 12.0})
			blocks[p].stand(self, Vector2(x + wide / 2, y + 150), Rect2(x, area.position.y + 104, wide, 294))
			if up > 38.0: middle(Vector2(x + wide / 2, area.position.y + 386), "%d" % q.pts, 28, Color("101214"), Kit.bold)
			GameNight.face(self, q.who, Rect2(x + wide / 2 - 48, y - 102, 96, 96))
		for i in l.size(): middle(Vector2(x0 + (i + 0.5) * wide, area.position.y + 420), l[i].who, 22, Color.WHITE, Kit.bold)
		middle(Vector2(area.get_center().x, area.position.y + 72), "%s: \"%s\"" % [l[0].who, GameNight.WHO[l[0].who][2]] if top.size() == 1 else "Somebody get another tender.", 23, UI.AMBER)
		var sad: Dictionary = l[-1]
		if top.size() == 1: middle(Vector2(area.get_center().x, area.position.y + 98), "%s: \"%s\"" % [sad.who, GameNight.WHO[sad.who][3]], 21, UI.DIM)
		for i in 3:
			var r := spot(i)
			draw_rect(r, Color("2f6b52") if at_ == i else Color("23282c"))
			if at_ == i: draw_rect(r, UI.GREEN, false, 2.0)
			middle(r.get_center() + Vector2(0, 8), ["Again!", "Change something", "Good night"][i], 24, Color.WHITE, Kit.bold)


# ================================================================ the robot

const FACTS := ["A tie, in most sports, is just two people being too polite.", "The first dice had no spots. Everybody won. Nobody remembers it.", "Whoever says \"it's only a game\" is winning. Write that down.", "Every board game is missing one piece. Same piece. Nobody's ASKED where it goes."]


static func robot(g_: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED game night: " + w)
	for k: String in WHO: if not Art.FACES.has(k): bad.call("no face for " + k)
	for id: String in GAMES: # every one played with bad hands, and whatever comes of it can be said
		var m := make(id)
		g_.ui.over.add_child(m)
		m._soon = 0.0
		m.t = 1.5
		await g_._robot.flail(m)
		var v := measure(id, m)
		print("GAME NIGHT %s: %s" % [id, says(id, v)])
		if v < 0.0 or v > float(GAMES[id][4]) * 1.6 + 12.0: bad.call("%s says %.1f" % [id, v])
		g_.ui.over.remove_child(m)
		m.queue_free()
		for who: String in WHO:
			for i in 20:
				var w := town(id, who)
				if w < 0.0 or says(id, w) == "": bad.call("the town's %s: %.1f" % [id, w])
	var r := rank([["a", 3.0], ["b", 7.0], ["c", 7.0], ["d", 1.0]])
	if r.map(func(q: Array) -> int: return q[2]) != [5, 5, 2, 1]: bad.call("the points are wrong: %s" % [r])
	var was: int = Settings.level
	var step := G.step_id
	var n := GameNight.new()
	n.g = g_
	g_.add_child(n)
	await n.run()
	if Settings.level != was or Settings.lent >= 0: bad.call("somebody else's difficulty is still on")
	if G.step_id != step or g_.stopper.is_valid(): bad.call("it left something behind")

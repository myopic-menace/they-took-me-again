class_name Juice
extends Control
## What flies about over a small game: bits, a few words going up, a shake, and the fuss at the end when he's done well.
## A game says where with pop(), up() and jolt(). What went wrong shakes the page by itself, by the sound of it: see Mini._process().
## Nothing in here is needed to play, and the robot never sees it.

const MOST := 90 # bits at once
const POOR := 0.65 # under this, he can have another go
const RED := Color("ff6a5a")
## What he says when it went well: nothing missed at all, and well enough
const PERFECT := ["TEXTBOOK. I WROTE THE BOOK.", "WITNESSES! I NEED WITNESSES!", "NOT ONE THING WRONG WITH THAT.", "FRAME IT. FRAME THE WHOLE EVENING.", "I'D LIKE THAT WRITTEN DOWN.", "SOMEBODY PHONE SOMEBODY!", "THEY'LL NAME A STREET AFTER ME.", "I'D LIKE TO THANK MY THUMBS.", "THAT GOES IN THE FILE. IN PEN.", "SOMEBODY RING A BELL.", "I DIDN'T EVEN BLINK. I NEED TO BLINK.", "THEY'LL ASK HOW. I WON'T SAY.", "MOTHER! COME AND LOOK!", "CHECK IT. GO ON. CHECK IT.", "I'M GOING TO SIT DOWN NOW. PROUDLY.", "THE HAT DIDN'T EVEN MOVE.", "THAT'S ONE FOR THE MUSEUM.", "CLEAN. LIKE A WHISTLE. LIKE TWO.", "NOBODY MOVE. LET ME REMEMBER THIS."]
const WELL := ["A PROFESSIONAL.", "THAT'LL DO. THAT'LL MORE THAN DO.", "I MEANT TO DO THAT.", "NOBODY'S MORE SURPRISED THAN ME.", "STEADY HANDS. MOSTLY.", "TIP OF THE HAT TO ME.", "I'VE STILL GOT IT. WHATEVER IT IS.", "GOOD. SUSPICIOUSLY GOOD.", "I'D HIRE ME.", "THAT WENT IN THE RIGHT DIRECTION.", "SOMEBODY'S BEEN PRACTICING. ME.", "I'LL TAKE IT. I'LL TAKE IT HOME.", "NOT BAD FOR A MAN IN A COAT.", "THAT'S HOW MY FATHER DID IT. PROBABLY.", "SOLID WORK. I'LL TELL THE FORUM.", "IT'S ALL IN THE WRIST. AND THE HAT.", "WELL, ACTUALLY, I'M QUITE GOOD.", "THE EVIDENCE SUGGESTS TALENT.", "THAT COUNTS. I CHECKED.", "MOSTLY ON PURPOSE.", "I'VE HAD WORSE TUESDAYS.", "A LITTLE BOW. JUST A LITTLE ONE."]
## And when it didn't, and he can have another go
const WORSE := [["NOT MY FINEST WORK", "I had a hair in my eye. It was my OWN hair."], ["THAT WAS THE PRACTICE ONE", "Everybody gets a practice one. It's in the Constitution."], ["THE WIND GOT IT", "Indoors. I KNOW. That's what makes it suspicious."],
	["NOBODY SAW THAT", "I've looked around. Nobody saw. We could just... go again."], ["I WAS BEING MODEST", "I didn't want to show off. I'm ready to show off now."], ["IT'S RIGGED", "I can't prove it's rigged. I'd need another try."],
	["I WAS LEFT UNSUPERVISED", "That's nobody's fault. That's how it was scheduled."], ["LET'S CALL THAT A DRAFT", "The second one's always better. Ask any author."], ["I BLINKED", "It was only the one blink. It was a long one."], ["SOMEBODY MOVED IT", "I'm not saying who. I'm saying I'd like to try again."], ["THAT'S HOW YOU DON'T DO IT", "It was a demonstration. It was very clear."], ["THE HAT SLIPPED", "It's fine now. It's level. I've checked it with a level."], ["I PEAKED TOO EARLY", "I was brilliant in the hallway."], ["I KNOW WHAT I DID", "I won't do it again. I might do it once more."], ["THAT ONE DOESN'T COUNT", "I hadn't said \"go\". You've got to say \"go\"."], ["IT WAS CLOSER THAN IT LOOKED", "It looked awful. So it was only bad."]]

var bits: Array = [] # [where, how fast, color, how long it's got, what it is, how it's turned, how fast it turns]
var ups: Array = [] # [where, words, color, size, how long it's been up]
var shake := 0.0
var glow := 0.0 # round the edge of the page
var glow_c := UI.GREEN
var said := "" # at the bottom of the page, at the end
var under := ""
var said_t := 0.0
var _home := Vector2.ZERO


func _init() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _ready() -> void:
	_home = (get_parent() as Control).position


## Bits, flying out of somewhere. `what`: "dot", "hat", "crumb", "star" or "paper".
func pop(at: Vector2, c := UI.GREEN, n := 10, what := "dot", fast := 260.0) -> void:
	for i in mini(n, MOST - bits.size()):
		var v := Vector2.from_angle(randf() * TAU) * fast * randf_range(0.35, 1.0)
		bits.append([at, v + Vector2(0, -fast * 0.45), c.lerp(Color.WHITE, randf() * 0.35), randf_range(0.45, 0.95), what, randf() * TAU, randf_range(-9.0, 9.0)])


## A few words that go up and away.
func up(at: Vector2, words: String, c := UI.GREEN, px := 26) -> void:
	if ups.size() > 5: ups.pop_front()
	for q: Array in ups:
		if absf(q[0].x - at.x) < 130.0 and absf(q[0].y - 46.0 * q[4] - at.y) < px: q[0].y -= px # out of the way of the new ones
	ups.append([at, words, c, px, 0.0])


func jolt(k := 6.0) -> void:
	if Settings.jolts: shake = maxf(shake, k)


func flash(good: bool) -> void:
	glow = 1.0
	glow_c = UI.GREEN if good else RED
	if not good: jolt(5.0)


## He's finished, and it went well.
func fuss(score: float, best: bool) -> void:
	var all := score >= 0.995
	said = Fresh.of(PERFECT if all else WELL)
	under = "Best yet!" if best else ""
	said_t = 0.001
	var m: Mini = get_parent()
	for i in (3 if all else 2):
		var at := m.area.position + Vector2(m.area.size.x * [0.12, 0.88, 0.5][i], 30)
		pop(at, UI.AMBER, 9, "hat", 330.0)
		pop(at, UI.GREEN, 12, "paper", 300.0)
		if all: pop(at, Color("e8b468"), 7, "crumb", 380.0)
	if all: Sound.play("cheer", -13.0)


func _process(dt: float) -> void:
	var m: Mini = get_parent()
	if shake > 0.0:
		shake = maxf(0.0, shake - dt * 28.0)
		m.position = _home + (Vector2(randf_range(-1, 1), randf_range(-1, 1)) * shake if shake > 0.0 else Vector2.ZERO)
	glow = maxf(0.0, glow - dt * 3.2)
	if said_t > 0.0: said_t += dt
	for b: Array in bits:
		b[1].y += 620.0 * dt
		b[1] *= exp(-dt * 0.9)
		b[0] += b[1] * dt
		b[3] -= dt * 0.8
		b[5] += b[6] * dt
	bits = bits.filter(func(b: Array) -> bool: return b[3] > 0.0)
	for q: Array in ups: q[4] += dt
	ups = ups.filter(func(q: Array) -> bool: return q[4] < 0.9)
	queue_redraw()


func _draw() -> void:
	var m: Mini = get_parent()
	if m._soon > 0.0: return
	if glow > 0.0: draw_rect(m.area.grow(1), Color(glow_c, glow * 0.75), false, 3.0)
	for b: Array in bits:
		var a := clampf(b[3] * 3.0, 0.0, 1.0)
		draw_set_transform(b[0], b[5])
		match b[4]:
			"hat":
				draw_rect(Rect2(-11, 0, 22, 3), Color(0.29, 0.28, 0.34, a))
				draw_rect(Rect2(-6, -8, 12, 8), Color(0.29, 0.28, 0.34, a))
				draw_rect(Rect2(-6, -3, 12, 3), Color(0.62, 0.2, 0.24, a))
			"crumb":
				draw_rect(Rect2(-9, -4, 18, 8), Color(0.78, 0.53, 0.23, a))
				draw_rect(Rect2(-5, -2, 6, 3), Color(0.95, 0.75, 0.44, a))
			"star":
				for i in 2: draw_line(Vector2.from_angle(i * PI / 2) * 7, -Vector2.from_angle(i * PI / 2) * 7, Color(b[2], a), 3.0)
			"paper": draw_rect(Rect2(-4, -2, 9, 5), Color(b[2], a))
			_: draw_circle(Vector2.ZERO, 2.0 + b[3] * 3.0, Color(b[2], a))
	draw_set_transform(Vector2.ZERO)
	for q: Array in ups:
		var f := Kit.title
		var w := f.get_string_size(q[1], HORIZONTAL_ALIGNMENT_LEFT, -1, q[3]).x
		var a := clampf((0.9 - q[4]) * 3.5, 0.0, 1.0)
		var at := Vector2(clampf(q[0].x - w / 2, m.area.position.x + 8, maxf(m.area.position.x + 8, m.area.end.x - w - 8)), maxf(q[0].y - 46.0 * q[4], m.area.position.y + 58 + q[3]))
		draw_rect(Rect2(at + Vector2(-9, -q[3] * 0.98), Vector2(w + 18, q[3] * 1.32)), Color(0.05, 0.05, 0.06, 0.86 * a))
		draw_string(f, at, q[1], HORIZONTAL_ALIGNMENT_LEFT, -1, q[3], Color(q[2], a))
	if said_t > 0.0: # a ribbon over the line at the bottom, which has nothing more to say
		var k := 1.0 - pow(1.0 - minf(said_t / 0.22, 1.0), 3.0)
		var px := 28
		var r := Rect2(m.area.get_center().x - m.area.size.x / 2 * k, m.area.end.y - 41, m.area.size.x * k, 39)
		draw_rect(r, UI.AMBER)
		if k > 0.95:
			var one := Kit.title.get_string_size(said, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
			var two := Kit.bold.get_string_size(under, HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x + 28 if under != "" else 0.0
			var x := r.get_center().x - (one + two) / 2
			draw_string(Kit.title, Vector2(x, r.end.y - 10), said, HORIZONTAL_ALIGNMENT_LEFT, -1, px, Color("1c1814"))
			if under != "": draw_string(Kit.bold, Vector2(x + one + 28, r.end.y - 11), under, HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color("8a2f26"))


# ================================================================ how he's done before

## The best he's done at each, out of a hundred. By what it says at the top of the page.
static func bests() -> Dictionary:
	return Extras.box("bests")


static func best(name_: String) -> int:
	return int(bests().get(name_, -1))


## Keeps it, and says whether it's better than any time before (the first time doesn't count: there's nothing to be better than).
static func keep(name_: String, score: float) -> bool:
	if name_ == "": return false
	var was := best(name_)
	var now := roundi(clampf(score, 0.0, 1.0) * 100.0)
	if now > was: bests()[name_] = now
	return was >= 0 and now > was


## Another go? True if he'd like one.
static func again(g: Game, name_: String, score: float) -> bool:
	var l: Array = Fresh.of(WORSE)
	var yes := [false]
	var now := "This time: %d%%." % roundi(score * 100.0)
	if best(name_) > roundi(score * 100.0): now += "  Best: %d%%." % best(name_)
	var q := Mini.Menu.new({"head": l[0], "sub": l[1], "shade": 0.8, "rows": [
		["Another go", func() -> void: yes[0] = true; q_end(g), 0, now],
		["Good enough", func() -> void: q_end(g), 0, now + "  It counts. The story goes on just the same."]], "back": func() -> void: q_end(g)})
	q.hold_on(0.35) # he may still be hammering a button
	q.set_meta("again", true)
	g.ui.over.add_child(q)
	await q.over
	q.queue_free()
	return yes[0]


static func q_end(g: Game) -> void:
	for m in g.ui.over.get_children():
		if m.has_meta("again") and not m.ended: m.end(1.0)

class_name Grill
extends Turns.Desk
## Somebody knows more than they're saying. He can go easy on them or push, a few times over, and which one works depends on who they are:
## what they're doing with their hands says so. If he keeps getting it wrong they clam up, and then all he can do is wait, and not talk.
## He always comes away with the clue. If he never put a foot wrong, there's a bit more: `extra`, on the case's page when he has to name a name.
##
## who, case, title, ask (what he wants to know), then rounds: [what they say, what they're doing, the kind way, the hard way, which is right
## (0 kind, 1 hard), what they say to it, what they say if it was the wrong one]. extra: a clue. shuts: what they do when they've had enough.

const WAIT := 5.0 # seconds of saying nothing
const HUSH := ["Don't talk. It's the hardest part of the job.", "Say nothing. Look at a lamp.", "They'll fill it. People can't stand it. I can't stand it."]

var n := 0
var pick := 0
var misses := 0
var after := 0.0 # what they've just said stays up for a bit
var says := ""
var warm := true # how they took it
var quiet := -1.0 # how long he's kept his mouth shut, once they've clammed up
var talked := 0
var over_ := false


func matters() -> int: return 1
func rolls() -> Array: return []
func begin() -> void: corner = false
func now() -> Array: return o.rounds[mini(n, o.rounds.size() - 1)]
func box_(i: int) -> Rect2: return Rect2(area.position + Vector2(40 + i * 408, 372), Vector2(392, 104))


func auto() -> void:
	if quiet >= 0.0 or after > 0.0: return
	pick = int(now()[4])
	put_it()


func _input(e: InputEvent) -> void:
	if ended or over_: return
	var w := way(e)
	if quiet >= 0.0:
		if w != Vector2i.ZERO or Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if quiet > 0.3 and quiet < WAIT and talked < 4: # after that they've stopped listening
				talked += 1
				quiet = 0.0
				Sound.play("bonk", -8.0)
		return
	if after > 0.0:
		if Mini.pressed(e) and after < 2.6 + says.length() * 0.03 - 0.7:
			get_viewport().set_input_as_handled()
			after = 0.01
		return
	if w.x != 0: pick = 0 if w.x < 0 else 1
	elif e is InputEventMouseMotion:
		for i in 2: if box_(i).has_point(mouse_at(e)): pick = i
	elif Mini.pressed(e):
		get_viewport().set_input_as_handled()
		if e is InputEventMouseButton and not box_(pick).has_point(mouse_at(e)): return
		put_it()


func put_it() -> void:
	var r := now()
	warm = pick == int(r[4])
	says = r[5] if warm else r[6]
	after = 2.6 + says.length() * 0.03
	if warm: Sound.play("clue", -4.0)
	else:
		misses += 1
		Sound.play("bonk", -6.0)


func step(dt: float) -> void:
	super(dt)
	if over_: return
	if quiet >= 0.0:
		quiet += dt * (4.0 if robot else 1.0)
		if quiet >= WAIT: _done()
		return
	if after <= 0.0: return
	after -= dt * (4.0 if robot else 1.0)
	if after > 0.0: return
	if misses >= 2 and not Settings.easy: quiet = 0.0
	else: _next()


func _next() -> void:
	n += 1
	pick = 0
	if n >= o.rounds.size(): _done()


func _done() -> void:
	over_ = true
	if misses == 0:
		G.looked["grill_" + str(o.get("case", ""))] = 1
		Sound.play("win")
	end(clampf(1.0 - misses * 0.2, 0.4, 1.0), 1.0)


## What somebody let slip because he'd been so good at it, for the case's page.
static func more(id: String) -> String:
	return str(Cases.find(id).get("extra", "")) if G.looked.has("grill_" + id) else ""


func _draw() -> void:
	frame(o.title, "" if quiet >= 0.0 or over_ or after > 0.0 else "%s: pick     %s: say it" % [Controls.key("move"), Controls.key("use")])
	face(o.who, Rect2(area.position + Vector2(40, 66), Vector2(210, 210)), Color.WHITE if quiet < 0.0 else Color(0.6, 0.65, 0.75))
	var bubble := Rect2(area.position + Vector2(274, 66), Vector2(566, 128))
	paper(bubble, Color("f4ecc0") if quiet < 0.0 else Color("c8ccd0"))
	block(bubble.grow_individual(-18, -8, -18, -8), "..." if quiet >= 0.0 else says if after > 0.0 or over_ else now()[0], 27, Turns.BLUE, Kit.hand, true)
	var does: String = o.get("shuts", "Arms folded. That's it. That's the shutters down.") if quiet >= 0.0 else "" if after > 0.0 or over_ else now()[1]
	block(Rect2(area.position + Vector2(278, 206), Vector2(560, 74)), does, 23, UI.AMBER, Kit.hand, true)
	for i in o.rounds.size(): draw_circle(area.position + Vector2(52 + i * 24, 296), 7, UI.GREEN if i < n or over_ else Color(1, 1, 1, 0.18))
	if quiet >= 0.0:
		block(Rect2(area.position + Vector2(40, 330), Vector2(800, 50)), "They've clammed up. Give them a minute." if talked == 0 else HUSH[(talked - 1) % HUSH.size()], 26, UI.TEXT, Kit.hand, true)
		var bar := Rect2(area.position + Vector2(240, 400), Vector2(400, 16))
		draw_rect(bar, Color(1, 1, 1, 0.12))
		draw_rect(Rect2(bar.position, Vector2(bar.size.x * clampf(quiet / WAIT, 0.0, 1.0), 16)), UI.GREEN)
		return
	if over_ or after > 0.0: return
	block(Rect2(area.position + Vector2(280, 292), Vector2(560, 34)), o.ask, 22, UI.TEXT, Kit.ui, true)
	for i in 2:
		var b := box_(i)
		paper(b, Turns.PAPER, i == pick)
		text(b.position + Vector2(16, 28), ["GO EASY", "PUSH"][i], 20, [Color("2f6a38"), Turns.RED][i], Kit.bold)
		block(Rect2(b.position + Vector2(16, 34), b.size - Vector2(32, 40)), now()[2 + i], 23, Turns.BLUE, Kit.hand, true)


## Somebody who always gets it right, somebody who never does, and somebody who can't keep quiet.
static func robot_plays(g: Game, make: Callable) -> void:
	for how in 3:
		var m: Grill = make.call()
		var id := str(m.o.case)
		G.looked.erase("grill_" + id)
		m.robot = false
		g.ui.add_child(m)
		var left_ := 4000
		while not m.ended and left_ > 0:
			left_ -= 1
			if m.quiet < 0.0 and m.after <= 0.0 and not m.over_:
				m.pick = int(m.now()[4]) if how == 0 else 1 - int(m.now()[4])
				m.put_it()
			if how == 2 and m.quiet > 1.0 and m.talked < 3:
				m.talked += 1
				m.quiet = 0.0
			m.step(0.05)
		if not m.ended: push_error("ROBOT FAILED: questioning for %s never ends (%d)" % [id, how])
		if (more(id) != "") != (how == 0): push_error("ROBOT FAILED: questioning for %s, played %d, extra clue is %s" % [id, how, more(id)])
		if how > 0 and m.quiet < 0.0 and not Settings.easy: push_error("ROBOT FAILED: %s never clams up" % id)
		m.queue_free()
		await g.get_tree().process_frame

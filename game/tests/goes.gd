extends Node
## Everything there is to have a go at in goes.gd, on all four challenge levels, by four people: one with slow hands, one who does
## nothing, one who leans on the stick, and one who hits the button over and over. Every go has to end for all of them, and the one with
## slow hands has to manage most of them. -- --show also says how often, and --level=0..3 does only one of them.
const DT := 1.0 / 60.0
const WHO := ["slow hands", "nothing", "leaning", "mashing"]

var bad := 0
var press := InputEventAction.new()


func stick(to: Vector2) -> void:
	for q: Array in [[JOY_AXIS_LEFT_X, to.x], [JOY_AXIS_LEFT_Y, to.y]]:
		var e := InputEventJoypadMotion.new()
		e.axis = q[0]
		e.axis_value = q[1]
		Input.parse_input_event(e)
	Input.flush_buffered_events()


func hold(on: bool) -> void:
	if on: Input.action_press("g_use")
	else: Input.action_release("g_use")


func fail(what: String) -> void:
	bad += 1
	print("FAIL ", what)


## What each of them does this time around. n is how many times around it's been, and mem what they've got in mind.
func hands(who: int, m: Mini, g: Goes, n: int, mem: Dictionary) -> void:
	match who:
		2: stick(Vector2(1, 0))
		3: if n % 9 == 0: m._input(press)
	if who != 0 or g.since < 0.0: return
	var err: float = mem.get_or_add("err", randfn(0.02, 0.09))
	match g.kind:
		"shout": if g.since > 0.35 and n % 11 == 0: m._input(press)
		"pour": hold(g.since > 0.35 and g.k < g.goal + err * 0.5)
		"drop":
			var soon := -cos((g.since - err) * Settings.by(1.6, 1.9))
			if g.since > 0.8 and absf(soon - g.goal) < 0.03: m._input(press)
		"moves":
			if g.since > 0.6 + g.at * 0.45 and g.at < g.row.size() and n % 6 == 0:
				var e := InputEventAction.new()
				e.action = "g_" + (g.row[g.at] if randf() > 0.05 else "up")
				e.pressed = true
				m._input(e)
		"spin": if g.since > 0.4: stick(Vector2.from_angle(g.since * TAU * 1.5))
		"beat":
			if mem.get("i", -1) != g.at:
				mem.i = g.at
				mem.at = randfn(0.02, 0.1)
			if g.at < 3 and absf(g.since - Goes.BEATS[g.at] - mem.at) < DT * 0.6: m._input(press)
		"lean":
			var saw: Array = mem.get_or_add("saw", [])
			saw.append(g.x + g.v * 0.3)
			if saw.size() > 16: saw.pop_front()
			stick(Vector2(clampf(-saw[0] * 3.0, -1.0, 1.0), 0))


func talk(who: int, m: Goes.Sample, n: int, mem: Dictionary) -> void:
	match who:
		2: hold(true)
		3: hold(n % 12 < 5)
		0:
			if not m.talking: return hold(m.t > 1.4)
			var saw: Array = mem.get_or_add("saw", [])
			saw.append(m.y + m.v * 0.2 - m.right_at(m.on))
			if saw.size() > 15: saw.pop_front()
			hold(m.off > -330.0 and saw[0] > 0.0)


func _ready() -> void:
	Controls.set_up()
	Controls.pad = true
	press.action = "g_use"
	press.pressed = true
	seed(7)
	var show_ := "--show" in OS.get_cmdline_user_args()
	var only := -1
	for a in OS.get_cmdline_user_args(): if a.begins_with("--level="): only = int(a.get_slice("=", 1))
	for key: String in Goes.FOR:
		if (Goes.FOR[key] as Array).size() != (Turns.SETS[key].tries as Array).size(): fail("%s has a different number of things to do than to try" % key)
	for level in 4:
		if only >= 0 and level != only: continue
		Settings.level = level
		var tally := {}
		for key: String in Goes.FOR: for i in (Goes.FOR[key] as Array).size(): for who in WHO.size(): for again in (16 if Goes.FOR[key][i][0] == "drop" else 4) if who == 0 else 1: # letting go of things is the hardest to judge from a few
			var m: Turns.Tries = Turns.play(key)
			add_child(m)
			m.set_process(false)
			m.pick = i
			m.go()
			var g := m.go_
			var mem := {}
			var n := 0
			stick(Vector2.ZERO)
			hold(false)
			while m.go_ != null and n < 60 * 14:
				n += 1
				hands(who, m, g, n, mem)
				if m.go_: m.step(DT)
			if m.go_ != null: fail("%s %d never ends for %s" % [key, i, WHO[who]])
			elif i not in m.did: fail("%s %d: nothing came of it" % [key, i])
			var row: Array = tally.get_or_add(g.kind + " / " + WHO[who], [0, 0])
			row[0] += 1
			if g.over > 0: row[1] += 1
			m.queue_free()
		for q: String in tally:
			var part: float = tally[q][1] / float(tally[q][0])
			if show_: print("level %d  %-20s %3d%% of %d" % [level, q, part * 100, tally[q][0]])
			if q.ends_with(WHO[0]) and part < 0.6: fail("level %d: %s only comes off %d%% of the time" % [level, q, part * 100])
		for who in WHO.size():
			var sum := 0.0
			var tries := 8 if who == 0 else 1
			for again in tries:
				var m: Goes.Sample = Turns.play("sample")
				add_child(m)
				m.set_process(false)
				var mem := {}
				var n := 0
				hold(false)
				while not m.ended and n < 60 * 60:
					n += 1
					m.t += DT
					talk(who, m, n, mem)
					m.step(DT)
				if not m.ended and who != 1: fail("the sample never ends for %s" % WHO[who])
				sum += m.how.count(0) / float(m.o.words.size())
				m.queue_free()
			if show_: print("level %d  sample / %-11s %3d%% of the words" % [level, WHO[who], sum / tries * 100])
			if who == 0 and sum / tries < (0.6 if level < 3 else 0.45): fail("level %d: the sample is too hard" % level)
		await get_tree().process_frame
	hold(false)
	print("GOES OK" if bad == 0 else "GOES: %d wrong" % bad)
	get_tree().quit(1 if bad else 0)

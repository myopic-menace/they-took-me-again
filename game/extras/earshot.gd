class_name Earshot
extends RefCounted
## What there is to hear near him, and not everywhere: water, a car going by, a row of washers, sixty clocks. Quiet, and quieter with
## every step away from it. Sound.layer() plays them, one of each at most, and stops them by itself.

## [the thing it comes from, which sound, how far it carries, how loud right beside it, pitch, only indoors]
const FROM := [
	["cv_hall_fountain", "rain", 15.0, -13.0, 1.25, false], ["up_fountain", "rain", 15.0, -13.0, 1.25, false], ["falls", "rain", 26.0, -8.0, 0.8, false],
	["sh_washers", "wash", 9.0, -7.0, 1.0, true], ["sh_dryers", "wash", 9.0, -9.0, 0.8, true],
	["sh_wall", "clocks", 9.0, -6.0, 1.0, true], ["hs_clocks_c3", "clocks", 8.0, -8.0, 0.9, true],
	["sh_tank", "bubbles", 7.0, -8.0, 1.0, true], ["hs_fish_tank", "bubbles", 6.0, -9.0, 1.1, true], ["sv_dntank", "bubbles", 6.0, -9.0, 1.1, true],
	["cv_power_gate", "mains", 30.0, -9.0, 1.0, false], ["cv_water_gate", "mains", 22.0, -14.0, 0.7, false],
	["arcade", "bleeps", 7.0, -11.0, 1.0, true], ["dinerfridge", "mains", 6.0, -16.0, 1.3, true],
]
const FACTS := ["Every power line in America hums the same note. It's between a B flat and a B. That's not a note. That's a PASSWORD."]
const CARRIES := 17.0 # metres, for a car

static var _place: Place = null
static var _here: Array = [] # what there is of it in this place


## Every frame, and while he's talking as well: a fountain doesn't stop to listen.
static func listen(g: Game) -> void:
	if Sound.quiet: return
	hear(g.place, g.norb.position, g.hour, g.life.cars, func(id: String, n: String, db: float, pitch: float) -> void: Sound.layer(id, n, db, pitch))


## `say` is called with everything he can hear from there.
static func hear(p: Place, me: Vector3, hour: float, cars: Array, say: Callable) -> void:
	if p != _place:
		_place = p
		_here = FROM.filter(func(q: Array) -> bool: return p.things.has(q[0]))
	var best := {} # the nearest one, of each sound
	for q: Array in _here:
		if not p.things.has(q[0]) or q[0] == "falls" and (hour > 21.0 or hour < 5.5): continue # they turn it off at night
		if q[5] and p.sky and p.room_of(p.things[q[0]].at) != p.inside: continue
		var k := near(me, p.things[q[0]].at, q[2])
		if k > 0.0 and k > float(best.get(q[1], [0.0])[0]): best[q[1]] = [k, q]
	for n: String in best:
		say.call("near_" + n, n, float(best[n][1][3]) + fades(best[n][0]) - (9.0 if p.sky and p.inside >= 0 and not best[n][1][5] else 0.0), float(best[n][1][4]))
	var loud := 0.0
	var fast := 0.0
	for c: Dictionary in cars:
		if not c.has("lf") or not is_instance_valid(c.get("n")): continue
		var k := near(me, c.n.position, CARRIES) * clampf(0.35 + float(c.v) * 0.11, 0.0, 1.0)
		if k > loud:
			loud = k
			fast = c.v
	if loud > 0.0: say.call("car", "car", -7.0 + fades(loud) - (10.0 if p.inside >= 0 else 0.0), clampf(0.7 + fast * 0.05, 0.7, 1.2))
	if Bike.on and Bike.speed > 0.4: say.call("wheels", "wheels", -14.0 + fades(clampf(Bike.speed / 7.0, 0.0, 1.0)), clampf(0.5 + Bike.speed * 0.09, 0.5, 1.4))


static func near(me: Vector3, at: Vector3, carries: float) -> float: return clampf(1.0 - Vector2(me.x - at.x, me.z - at.z).length() / carries, 0.0, 1.0)
static func fades(k: float) -> float: return maxf(-40.0, linear_to_db(maxf(k, 0.0001)) * 1.6)


static func robot(g: Game) -> void:
	var heard := {}
	var say := func(_id: String, n: String, db: float, pitch: float) -> void:
		if db > 0.0 or pitch < 0.4 or pitch > 2.0 or not ResourceLoader.exists("res://sounds/%s.ogg" % n): push_error("ROBOT FAILED: %s, %.1f, %.2f" % [n, db, pitch])
		heard[n] = true
	for key: String in ["pudding", "east", "up_town", "mall"]:
		var p := g.get_place(key)
		if p == null: continue
		for q: Array in FROM:
			if not p.things.has(q[0]): continue
			heard.clear()
			var at: Vector3 = p.things[q[0]].at
			var was := p.inside
			p.inside = p.room_of(at)
			hear(p, at + Vector3(1, 0, 0), 12.0, [], say)
			if not heard.has(q[1]): push_error("ROBOT FAILED: he can't hear " + q[0])
			heard.clear()
			hear(p, at + Vector3(300, 0, 300), 12.0, [], say)
			if heard.has(q[1]): push_error("ROBOT FAILED: he hears it from the other end of town: " + q[0])
			p.inside = was
	_place = null

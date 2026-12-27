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
	["up_washer", "wash", 9.0, -7.0, 1.0, true], ["up_dryers", "wash", 9.0, -9.0, 0.8, true],
	["mallfountain", "rain", 15.0, -12.0, 1.25, true], ["linda", "lap", 12.0, -9.0, 0.8, true], ["x_stove_95_535", "sizzle", 8.0, -12.0, 0.9, true],
]
## And what makes a noise wherever it's put, without anybody saying so: [which sound, how far it carries, how loud, pitch]. A small game
## that's set somewhere else and has one in its picture has it as well. Nobody's stove is on at home.
const KINDS := {
	"fridge": ["mains", 4.0, -17.0, 1.3], "minifridge": ["mains", 3.0, -19.0, 1.6], "cooler": ["mains", 6.0, -13.0, 1.2], "vending": ["mains", 5.0, -15.0, 1.15], "drinker": ["mains", 3.0, -19.0, 1.4], "icebox": ["mains", 5.0, -14.0, 1.1],
	"gr_cold": ["mains", 8.0, -12.0, 1.0], "sh_meat": ["mains", 6.0, -14.0, 1.25], "et_tubs": ["mains", 5.0, -14.0, 1.35], "transmitter": ["mains", 9.0, -9.0, 1.0], "neoneat": ["mains", 7.0, -14.0, 1.9],
	"tv": ["telly", 6.0, -15.0, 1.0], "clock": ["tock", 5.0, -13.0, 1.0], "nw_clock": ["tock", 6.0, -12.0, 0.9], "sh_tall": ["tock", 6.0, -11.0, 0.75], "arcade": ["bleeps", 7.0, -11.0, 1.0],
	"boiler": ["boiler", 8.0, -10.0, 1.0], "et_oven": ["boiler", 6.0, -11.0, 1.2], "crumbfan": ["boiler", 9.0, -8.0, 1.5], "hp_belt": ["boiler", 6.0, -12.0, 1.7], "hp_carousel": ["boiler", 7.0, -11.0, 1.4],
	"et_wok": ["sizzle", 7.0, -12.0, 1.0], "fryer": ["sizzle", 8.0, -10.0, 1.0], "lunchcounter": ["sizzle", 5.0, -17.0, 0.9], "et_machine": ["steam", 8.0, -9.0, 1.0], "up_popcorn": ["popping", 6.0, -10.0, 1.0],
	"sv_press": ["press", 9.0, -10.0, 1.0], "stamper": ["press", 9.0, -9.0, 0.8], "mixer": ["press", 7.0, -13.0, 1.3], "pumps": ["press", 7.0, -12.0, 0.65], "tenderbelt": ["boiler", 8.0, -11.0, 1.6], "gasmachine": ["press", 9.0, -10.0, 0.7],
	"batterfall": ["rain", 12.0, -11.0, 0.7], "projector": ["projector", 8.0, -9.0, 1.0], "up_screen": ["projector", 11.0, -15.0, 0.9], "hearth": ["hearth", 9.0, -9.0, 1.0], "sh_cages": ["cages", 9.0, -10.0, 1.0], "fishtank": ["bubbles", 6.0, -10.0, 1.1],
}
## What stops when the power's out.
const PLUGGED := ["mains", "telly", "bleeps", "wash", "bubbles", "boiler", "press", "projector", "popping", "steam"]
## A works can be heard from the street, while they're at it.
const WORKS := {"factory": 0.62, "factory2": 0.75}
const FACTS := ["Every power line in America hums the same note. It's between a B flat and a B. So who's HOLDING it there?"]
const CARRIES := 17.0 # metres, for a car

static var _place: Place = null
static var _here: Array = [] # what there is of it in this place: what a line of FROM has, and then where, in which room, and the thing itself
static var _many := -1 # how much of it there was when that was made out
static var _room := -9 # the room he was in, and the ones out of _here that can be heard from there
static var _now: Array = []
static var _wet := 0.0 # how near the water is, looked at now and then
static var _again := 0
static var _at := {} # where the things he hears are, so that each is heard from its own side


## Every frame, and while he's talking as well: a fountain doesn't stop to listen.
static func listen(g: Game) -> void:
	if Sound.quiet: return
	var say := func(id: String, n: String, db: float, pitch: float) -> void: Sound.layer(id, n, db, pitch, Sound.side(_at[id]) if _at.has(id) else 0.0)
	var m: Mini = g.game_on if is_instance_valid(g.game_on) else null
	if m != null and not m.page_only:
		var s := Ambience.game(m)
		if s != "here": _at.clear()
		if s != "here": return pictured(m, s, say) # it's somewhere else, and so are its sounds
	hear(g.place, g.norb.position, g.hour, g.life.cars, say)


const LAPS := ["camp.Row", "lake_says.Jinx", "lake_says.Shouts", "lake_says.Swan", "sd_ducks.Strings", "wv_kayak.River"] # small games on the water
static var _laps := {}


## What's in the picture of a small game, from about where we're looking.
static func pictured(m: Mini, air: String, say: Callable) -> void:
	if air == "": return
	for kind: String in m.get_meta("hums", []):
		var q: Array = KINDS[kind]
		say.call("near_" + str(q[0]), q[0], float(q[2]) - 5.0, q[3])
	var s: Script = m.get_script()
	if not _laps.has(s): _laps[s] = LAPS.any(func(id: String) -> bool: return Ambience.script_of(id) == s)
	if _laps[s]: say.call("lap", "lap", -13.0, 1.0)


static func _make_out(p: Place) -> void:
	_place = p
	_many = p.hums.size()
	_room = -9
	_here = []
	for q: Array in FROM:
		if p.things.has(q[0]): _here.append([q[1], q[2], q[3], q[4], q[5], p.things[q[0]].at, q[0], null])
	for n in p.hums:
		if not is_instance_valid(n): continue
		var kind: String = n.get_meta("kind")
		_here.append(KINDS[kind] + [true, n.position, kind, n])


## `say` is called with everything he can hear from there.
static func hear(p: Place, me: Vector3, hour: float, cars: Array, say: Callable) -> void:
	if p != _place or p.hums.size() != _many: _make_out(p)
	var r := p.room_of(me)
	if r != _room:
		_room = r
		_now = _here.filter(func(q: Array) -> bool: return not q[4] or _stands(p, q) == r)
	var best := {} # the nearest one, of each sound
	var out := BigDay.dark(p)
	for q: Array in _now:
		if out and q[0] in PLUGGED: continue
		if q[6] == "falls" and (hour > 21.0 or hour < 5.5): continue # they turn it off at night
		var k := near(me, q[5], q[1])
		if k <= 0.0 or k <= float(best.get(q[0], [0.0])[0]) or (not p.things.has(q[6]) if q[7] == null else not is_instance_valid(q[7])): continue
		best[q[0]] = [k, q]
	for n: String in best:
		_at["near_" + n] = best[n][1][5]
		say.call("near_" + n, n, float(best[n][1][2]) + fades(best[n][0]) - (9.0 if p.sky and r >= 0 and not best[n][1][4] else 0.0), float(best[n][1][3]))
	if p.sky and r < 0: _outside(p, me, hour, say)
	var loud := 0.0
	var fast := 0.0
	for c: Dictionary in cars:
		if not c.has("lf") or not is_instance_valid(c.get("n")): continue
		var k := near(me, c.n.position, CARRIES) * clampf(0.35 + float(c.v) * 0.11, 0.0, 1.0)
		if k > loud:
			loud = k
			_at["car"] = c.n.position
			fast = c.v
	if loud > 0.0: say.call("car", "car", -7.0 + fades(loud) - (10.0 if p.inside >= 0 else 0.0), clampf(0.7 + fast * 0.05, 0.7, 1.2))
	if Bike.on and Bike.speed > 0.4: say.call("wheels", "wheels", -14.0 + fades(clampf(Bike.speed / 7.0, 0.0, 1.0)), clampf(0.5 + Bike.speed * 0.09, 0.5, 1.4))


## Which room it's in: what hangs on a wall can be right on the line, so it's the one it looks out at.
static func _stands(p: Place, q: Array) -> int:
	return p.room_of(q[5] + ((q[7] as Node3D).basis.z.normalized() * 0.3 if is_instance_valid(q[7]) else Vector3.ZERO))


## The edge of a pond, and a works behind its fence.
static func _outside(p: Place, me: Vector3, hour: float, say: Callable) -> void:
	_again -= 1
	if _again < 0:
		_again = 20
		_wet = shore(p, me)
	if _wet > 0.0: say.call("lap", "lap", -11.0 + fades(_wet), 1.0)
	if p.key != "pudding" or hour < 7.0 or hour > 18.0: return
	for id: String in WORKS:
		if not Streets.out(id): continue
		var r := Rect2(Streets.GROUNDS[id][0])
		var on := Vector2(me.x, me.z).clamp(r.position, r.end)
		var k := near(me, Vector3(on.x, 0, on.y), 16.0)
		_at["works"] = Vector3(on.x, 0, on.y)
		if k > 0.0: say.call("works", "press", -15.0 + fades(k), WORKS[id])


## How near it is to water that hasn't frozen: 1.0 is right beside it.
static func shore(p: Place, me: Vector3) -> float:
	var ice := Seasons.white(p)
	for i in 3:
		var far: float = [1.2, 3.2, 6.0][i]
		for j in 8:
			var at := me + Vector3(far, 0, 0).rotated(Vector3.UP, j * TAU / 8.0)
			if not p.within(floori(at.x), floori(at.z)) or p.room_of(at) >= 0: continue
			var f := p.underfoot(at)
			if f == Place.OPEN or f == 19 and not ice: return [1.0, 0.7, 0.35][i]
	return 0.0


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
			hear(p, at, 12.0, [], say)
			if not heard.has(q[1]): push_error("ROBOT FAILED: he can't hear " + q[0])
			heard.clear()
			hear(p, at + Vector3(300, 0, 300), 12.0, [], say)
			if heard.has(q[1]): push_error("ROBOT FAILED: he hears it from the other end of town: " + q[0])
		_make_out(p)
		for q: Array in _here:
			if q[7] == null: continue
			heard.clear()
			hear(p, q[5] + (q[7] as Node3D).basis.z.normalized() * 0.3, 12.0, [], say)
			if not heard.has(q[0]): push_error("ROBOT FAILED: he can't hear the %s at %s" % [q[6], q[5]])
	BigDay.force = "dark"
	heard.clear()
	var town := g.get_place("pudding")
	_make_out(town)
	for q: Array in _here: hear(town, q[5], 21.0, [], say)
	if PLUGGED.any(func(n: String) -> bool: return heard.has(n)): push_error("ROBOT FAILED: something's still humming in the dark: %s" % [heard.keys()])
	BigDay.force = ""
	var nothing: Vector3 = Kit.prop("there's no such thing").get_meta("size")
	for kind: String in KINDS:
		if Kit.prop(kind).get_meta("size") == nothing: push_error("ROBOT FAILED: there's no such thing as a " + kind)
	for id: String in LAPS:
		if Ambience.script_of(id) == null: push_error("ROBOT FAILED: there's no small game called " + id)
	_place = null

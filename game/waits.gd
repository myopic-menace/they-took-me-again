class_name Waits
## Clues that have to wait for the right time. He's always told that he's waiting, and for what, and he can always wait right there.
## On a stop of a case:
## - "hours": [22, 28], "wait": 23: ten at night till four in the morning. Past midnight it goes on counting.
## - "wet": true: it only shows on wet ground, or in snow. Never ask for snow by itself: nothing may wait for a season.
## - "early": what he says when it isn't time yet.
## Anything else that has a time of its own asks `if await Waits.hold(s, "What he says", 21.5): return`.


static func within(h: Array) -> bool: return G.hour >= h[0] and G.hour <= h[1] or G.hour + 24.0 <= h[1]


## Whether there's snow or mud to leave tracks in.
static func soft(g: Game) -> bool: return Seasons.white(g.place) or g.weather.wet()


static func early(g: Game, stop: Dictionary) -> bool: return stop.has("hours") and not within(stop.hours) or stop.has("wet") and not soft(g)


## The end of the line in the corner: what it's waiting for, as long as it is.
static func note(g: Game, stop: Dictionary) -> String:
	if g.place == null or not early(g, stop): return ""
	if not stop.has("hours"): return " It's too dry. I can wait there."
	return " It's too early. I can wait there." if G.hour < stop.hours[0] else " It's too late today. I can wait there till %s." % ("morning" if fposmod(stop.wait, 24.0) < 12.0 else "tomorrow")


static func clock(h: float) -> String:
	h = fposmod(h, 24.0)
	return "midnight" if h < 1.0 else "noon" if is_equal_approx(h, 12.0) else "%d %s" % [(int(h) + 11) % 12 + 1, "in the morning" if h < 12.0 else "in the afternoon" if h < 18.0 else "at night"]


## True if he'd rather come back. Otherwise it's time now.
static func stop(s: Story, q: Dictionary) -> bool:
	if not early(s.g, q): return false
	return await hold(s, q.early, q.wait if q.has("hours") else -1.0)


## Waiting, right where he is. An hour of -1 is for the next rain.
static func hold(s: Story, words: String, till: float) -> bool:
	var g := s.g
	g.lock()
	await s.say("Norb", words)
	var was := s.right
	if was < 0: s.right = 0 # the robot waits, unless it's been told not to
	var i := await g.ask(["Wait here till it's %s" % clock(till) if till >= 0.0 else "Wait here till it rains", "Come back later"])
	s.right = was
	g.hush()
	if i == 1:
		g.loose()
		return true
	await g.ui.fade(1.0, 0.6)
	if till >= 0.0: Hours.skip(g, fposmod(till, 24.0))
	else:
		Hours.skip(g, fposmod(G.hour + 1.0, 24.0))
		g.weather.soak()
		var left := 1.2
		while left > 0.0 and not g.robot: # it rains for as long as he waits, and not on into the sunshine
			Sound.layer("waited", "rain", -5.0)
			await g.get_tree().process_frame
			left -= g.get_process_delta_time()
	await g.wait(0.4)
	Extras.people(g.place) # whoever's about at this hour
	AfterHours.settle(g)
	await g.ui.fade(0.0, 0.6)
	g.loose()
	return false


# ================================================================ a door that's shut

## Whoever he's come for is behind a door with hours on it, so he can wait on the mat. True if he's been asked.
static func door(s: Story, id: String) -> bool:
	var i := _behind(id)
	if i.is_empty() or not _wanted(s, id, i): return false
	await hold(s, s.g.place.things[id].door.lock, float(i.hours[0]) + 0.05)
	return true


## What's known about the place that a door belongs to: when it opens, and who's in.
static func _behind(id: String) -> Dictionary:
	var k := id.get_slice("_door", 0)
	var in_: Dictionary = {"sh_": Shops, "et_": Eats, "sv_": Services}
	if in_.has(k.left(3)) and id.ends_with("_door"):
		var all: Dictionary = in_[k.left(3)].all()
		return all[k.substr(3)].INFO if all.has(k.substr(3)) else {}
	return CvTown.INFO.get(k.substr(3), {}) if k.begins_with("cv_") else {}


## Who works there. One place has somebody else every day, and lists them all.
static func _staff(i: Dictionary) -> Array:
	var who: Variant = i.get("who", "")
	return (who as Dictionary).keys() if who is Dictionary else who if who is Array else [who]


static func _wanted(s: Story, id: String, i: Dictionary) -> bool:
	if not i.has("hours"): return false
	var at: String = str(Cases.next(G.follow).get("at", "")) if G.follow != "" else s.goal_id()
	at = at.get_slice(":", at.count(":"))
	var who: Array = _staff(i) + i.get("too", []).map(func(q: Array) -> String: return q[0])
	if at.begins_with("@"): return at.substr(1) in who
	var p := s.g.place
	return p.things.has(at) and at != id and p.room_of(p.things[at].at) >= 0 and p.room_of(p.things[at].at) == p.room_of(p.things[id].at + Vector3(0, 0, -1.2))


## Somebody who works in a store is only there when he's near and it's open. Till then it's the store's door he's looking for.
static func stand_in(p: Place, id: String) -> String:
	if p == null or not id.begins_with("@") or p.things.has(id): return id
	for q: Array in [["shops", "sh_"], ["eats", "et_"], ["services", "sv_"]]:
		for k: String in p.get_meta(q[0], {}):
			var door_: String = q[1] + k + "_door"
			if id.substr(1) in _staff(_behind(door_)) and p.things.has(door_): return door_
	return id

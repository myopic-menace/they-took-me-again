class_name AfterHours
extends RefCounted
## Shut means shut. Once there's a night to get to (Hours.whole()), every shop and office keeps the hours on its door, whoever's still
## in there, and whatever he wants from them: at the door, he can wait right there till it opens, so nothing's ever stuck.
## The stores, the places to eat, the services and the city's own buildings lock up by themselves, and so does keys.gd. The rest is
## here: a few old doors that never shut, everybody's front door late at night, and the hours beside the doors that had none.
##
## AfterHours.opens(door): what time it opens, if it's shut for the night, and -1 if it isn't. AfterHours.when_in(thing): the same for
## something behind one, in words. AfterHours.sneaking = door keeps that one as it is, for whoever has let him in some other way.

## door: which house, when it's open, and what's on it when it isn't.
const DOORS := {
	"lanesdoor": {"place": "pudding", "house": "lanes", "open": [10, 24], "shut": "\"PINS ARE SLEEPING. BACK AT TEN.\" I can see them in there. They're all standing up."},
	"ld_d_church": {"place": "pudding", "house": "ld_church", "open": [7, 21], "who": ["Pastor Faye"], "shut": "\"THE OVEN'S OFF. SO ARE WE. BACK AT SEVEN.\" She's checked twice. It says so, twice."},
	"ld_d_lodge": {"place": "pudding", "house": "ld_lodge", "open": [10, 23], "shut": "\"NOBODY IS HERE. NOBODY WAS HERE. TEN TO ELEVEN.\" That's the most honest sign in town."},
	"up_d_bijou": {"place": "up_town", "house": "up_bijou", "open": [11, 24], "who": ["Monty"], "shut": "\"THE END.\" That's all it says. Then, smaller: \"UNTIL ELEVEN.\""}}
## The hours beside doors that somebody else locks, or that nobody does: the door, when it's open, and what else is on the sign.
const SIGNS := {"libdoor": [8, 20, "\"THE BOOKS NEED THEIR REST.\""], "barndoor": [9, 21, "\"NO, YOU CAN'T JUST LOOK.\""], "up_d_barber": [8, 19, "\"IT'LL GROW.\""], "up_d_wash": [7, 22, "\"SOCKS HELD FOR 30 DAYS.\""],
	"nd_door": [9, 22, "\"BAGGED AND BOARDED BY TEN.\""], "up_d_bank": [8, 18, "\"THE PEN STAYS.\""], "lanesdoor": [10, 24, "\"RENT THE SHOES. KEEP THE MEMORIES.\""], "ld_d_church": [7, 21, "\"BRING A DISH.\""],
	"ld_d_lodge": [10, 23, "\"IF ASKED.\""], "up_d_bijou": [11, 24, "\"IT'S THE SAME FILM.\""], "dinerdoor": [0, 24, "\"THE COFFEE NEVER STOPS. WE'VE TRIED.\""], "gulpdoor": [0, 24, "\"SO WHY ARE THERE LOCKS?\" Somebody's written that. It was me."],
	"copdoor": [0, 24, "\"IF I'M OUT, I'M AT THE DINER.\""], "cv_hall_door14": [8, 17, "\"FORMS IN BY FOUR.\""], "cv_hosp_door9": [0, 24, "\"PLEASE DON'T NEED US.\""], "cv_rec_door5": [9, 21, "\"KAYAKS IN BY EIGHT.\""],
	"cv_old_door5": [7, 20, "\"LATER, IF THERE'S A GAME ON.\""], "cv_bus_door8": [5, 24, "\"SO'S THE NUMBER 9. ROUGHLY.\""]}
## Everybody's front door, late at night. The ones in folk_homes.gd are left out: they're asleep in there, and he can ask.
const HOME := [22.5, 7.0]
const NIGHT_IN := ["The lights are off. That's a person who's got a bedtime. I RESPECT it, from a distance.", "It's locked. It's the middle of the night. They're being very normal about it.",
	"There's nobody up. I could knock. Then they'd be up, and it'd be ME that did it.", "It's all dark. Somebody's snoring, in a good way."]
const NEAR := 45.0
const FACTS := [["night", "Everything shuts at night except the diner, the Gulp and the Sheriff. That's coffee, gas and the law. That's all you need for a country."],
	"A sign that says SHUT is just a sign that says open on its other side. They could turn around at any time."]

static var sneaking := ""
static var _next := 0.0
static var _turn := 0


## Shut doors are only for his own ordinary nights: not in a mission, not in somebody else's story.
static func on() -> bool: return G.hero == "Norb" and G.special == "" and Hours.whole() and Game.me != null and Game.me.story != null and Game.me.story.cases_open() and not Game.me.story.now.has("aside")


# ================================================================ which door, and when

## [from, till] for a door, or nothing if it doesn't keep any. Till can be past midnight.
static func hours(id: String) -> Array:
	if DOORS.has(id): return DOORS[id].open
	if Keys.LOCKS.has(id): return [float(Keys.LOCKS[id].hours[1]), float(Keys.LOCKS[id].hours[0])] if strict(id) else []
	if id.begins_with("hs_f_"): return [HOME[1], HOME[0]]
	var key := id.get_slice("_", 1)
	if id.begins_with("sh_") and id.ends_with("_door") and key in Shops.inside(): return Shops.info(key).hours
	if id.begins_with("et_") and id.ends_with("_door") and Eats.all().has(key): return Eats.info(key).hours
	if id.begins_with("sv_") and id.ends_with("_door") and Services.all().has(key) and not Services.never(key): return Services.info(key).hours
	if id.begins_with("cv_") and "_door" in id and CvTown.INFO.get(key, {}).has("hours"): return CvTown.INFO[key].hours
	return []


## The ones in keys.gd that shut because it's late, and not for a reason of their own.
static func strict(id: String) -> bool: return Keys.LOCKS.has(id) and Keys.LOCKS[id].has("hours") and id != "boothdoor"


static func _within(q: Array) -> bool: return G.hour >= float(q[0]) and G.hour < float(q[1]) or G.hour + 24.0 < float(q[1])


static func opens(id: String) -> float:
	if not on(): return -1.0
	var q := hours(id)
	return -1.0 if q.is_empty() or _within(q) or early(id) else fposmod(float(q[0]), 24.0)


## The story sends him there first thing in the morning: then they're in a bit early. It's never the middle of the night.
static func early(id: String) -> bool:
	return G.hour >= 6.5 and G.hour < float(hours(id)[0]) and behind(Game.me.place, Game.me.story.goal_id()) == id


## Whether something's in the room behind one of keys.gd's doors that he's got to be there for at this very hour: a part of a case that says so.
static func at_night(p: Place, room: Rect2) -> bool:
	if G.follow == "": return false
	var n := Cases.next(G.follow)
	if not n.has("hours") or n.get("place", "pudding") != p.key or not p.things.has(n.get("at", "")): return false
	var at: Vector3 = p.things[n.at].at
	return room.has_point(Vector2(at.x, at.z)) and WeeHours.between(n.hours[0], fposmod(float(n.hours[1]), 24.0))


## Behind which door somebody works, if it's one that shuts on whoever wants them.
const WORKS := {"Ms. Quill": "libdoor", "Kiran": "barndoor", "Marlene": "up_d_bank", "Lyle": "up_d_barber", "Noreen": "up_d_wash", "Odile": "nd_door", "Barnaby": "nd_door", "Tilly": "nd_door"}

## He needs them, and they've shut. They're gone till the morning, wherever they'd have been otherwise: he can wait at the door.
static func gone(g: Game, who: String) -> bool:
	if not WORKS.has(who) or opens(WORKS[who]) < 0.0 or not WeeHours.needed(g, who): return false
	var room: Rect2 = Keys.LOCKS[WORKS[who]]["in"]
	return not room.has_point(Vector2(g.norb.position.x, g.norb.position.z)) and not at_night(g.place, room)


## The door that shuts at night between him and that thing, or that person's spot: "" if it's out in the open, or there's none.
static func behind(p: Place, id: String) -> String:
	if id.begins_with("@") and WORKS.has(id.substr(1)): return WORKS[id.substr(1)]
	if not p.things.has(id) or p.things[id].has("door"): return ""
	var w: Person = p.folk.get(id.trim_prefix("@")) if id.begins_with("@") else null
	var at: Vector3 = w.get_meta("away") if WeeHours.away(w) else p.things[id].at
	for dd: Dictionary in p.doors:
		if dd.id == "" or not p.houses.has(dd.house) or hours(dd.id).is_empty(): continue
		if Rect2(p.houses[dd.house].rect).has_point(Vector2(at.x, at.z)): return dd.id
	return ""


## When somebody's in again, for what he reads about a case: "" if they're in now.
static func when_in(id: String) -> String:
	var at := opens(behind(Game.me.place, id)) if on() else -1.0
	return "" if at < 0.0 or id != "" and WeeHours.needed(Game.me, id.trim_prefix("@")) and behind(Game.me.place, id).begins_with("hs_f_") else "It's shut till %s." % Shops.clock(at)


# ================================================================ at the door

static func use(s: Story, id: String) -> bool:
	var q: Dictionary = s.g.place.things.get(id, {})
	if not q.has("door") or q.door.lock == "": return false
	var at := opens(id)
	if at < 0.0 or Keys.LOCKS.has(id) and Keys.LOCKS[id].get("key", "-") in G.items: return false
	var g := s.g
	Sound.play("locked")
	g.lock()
	await g.say("Norb", Fresh.of(NIGHT_IN) if id.begins_with("hs_f_") else str(q.door.lock))
	var was := s.right
	if g.robot and was < 0: s.right = 0 # it waits, unless it's been told not to
	var i := await g.ask(["Wait here till it opens, at %s" % Shops.clock(at), "Never mind"])
	s.right = was
	g.hush()
	if i == 0: await wait(g, at)
	g.loose()
	return true


const UP := ["I counted bricks. There's more than you'd think.", "First in line. It's a line of one. I'm winning it.", "I didn't sleep. I leaned, with my eyes shut.", "That's a whole night of looking at a door. I know that door now.", "My knees have gone to sleep. The rest of me was on duty."]

## The night goes by, and he's still there. Everybody's where they'd be by then.
static func wait(g: Game, to: float) -> void:
	var long := fposmod(to - G.hour, 24.0)
	await g.ui.fade(1.0, 0.6)
	Hours.skip(g, to)
	settle(g)
	await g.wait(0.4)
	await g.ui.fade(0.0, 0.6)
	if long > 4.0: g.bark(Fresh.of(UP))


## Every door and everybody, as they'd be at this hour. He's just had his eyes shut.
static func settle(g: Game) -> void:
	var p := g.place
	Shops.people(p)
	Eats.people(p)
	Services.people(p)
	CvTown.people(p)
	Keys._look(g.story, p)
	people(p)
	for home: String in p.get_meta("hs_homes", {}): _home(p, home)
	WeeHours.people(p)
	TurningIn.people(p)


static func verb(id: String) -> String: return "Try the door" if DOORS.has(id) or id.begins_with("hs_f_") else ""


# ================================================================ Pudding Plaza

const MALL := [10, 21]
const MALL_SHUT := ["Pudding Plaza's shut. The fountain's off. It's just a BASIN, at this hour.", "It's all shutters over there till ten. I've stood there. The mannequins win every time."]

## Before the Number 9 goes to the mall at night. Nobody's thrown out of it, but he can't get in. False if he'd rather stay here.
static func ride(g: Game, to: String) -> bool:
	if to != "mall" or not on() or _within(MALL): return true
	g.lock()
	await g.say("Norb", Fresh.of(MALL_SHUT))
	g.story.right = 0 if g.robot else -1
	var i := await g.ask(["Go, and wait at the doors till %s" % Shops.clock(MALL[0]), "Never mind"])
	g.story.right = -1
	g.hush()
	if i == 0:
		await g.ui.fade(1.0, 0.6)
		Hours.skip(g, MALL[0])
	g.loose()
	return i == 0


# ================================================================ locking up

static func _room(p: Place, id: String) -> Rect2:
	return Rect2(p.houses[DOORS[id].house].rect)


## Shuts one, unless he's in it, or on the step. True if that's how it is now.
static func _shut(p: Place, id: String, room: Rect2, late: bool, why: String) -> bool:
	var dd: Array = p.doors.filter(func(d: Dictionary) -> bool: return d.id == id)
	if dd.is_empty() or dd[0].lock not in ["", why]: return false # somebody else has it nailed up
	if late and Game.me and Game.me.norb and Game.me.place == p:
		var me := Vector2(Game.me.norb.position.x, Game.me.norb.position.z)
		if room.has_point(me): late = false # a story can put him down in there
		elif dd[0].lock == "" and (room.grow(0.6).has_point(me) or me.distance_to(Vector2(dd[0].at.x, dd[0].at.z)) < 1.6): return false
	if late != (dd[0].lock != ""):
		if late: p.lock(id, why)
		else: p.unlock(id)
	return late


static func _doors(p: Place) -> void:
	for id: String in DOORS:
		if DOORS[id].place != p.key or id == sneaking or not p.things.has(id): continue
		var room := _room(p, id)
		var late := _shut(p, id, room, opens(id) >= 0.0 and not at_night(p, room), DOORS[id].shut)
		for who: String in DOORS[id].get("who", []): _send(p, who, late)


## Somebody's gone to bed, or they're back. They're kept where they stood, like everybody in wee_hours.gd.
static func _send(p: Place, who: String, off: bool) -> void:
	var w: Person = p.folk.get(who)
	if w == null or off == WeeHours.away(w) or not off and w.get_meta("late", false) != true: return
	var thing: Dictionary = p.things["@" + who]
	if off:
		w.set_meta("away", w.position)
		w.set_meta("late", true)
		w.set_meta("reached", thing.get("reach", 1.4))
		w.speed = 0.0
		w.position = Vector3(w.position.x, WeeHours.UNDER, w.position.z)
		thing["reach"] = 0.0
	else:
		w.position = w.get_meta("away")
		w.remove_meta("away")
		w.remove_meta("late")
		thing["at"] = w.position
		thing["reach"] = w.get_meta("reached", 1.4)


static func _far(p: Place, home: String, at: Vector3) -> float: return Vector2(p.houses[HsHomes.where(p, home).id].rect.get_center()).distance_to(Vector2(at.x, at.z))


static func _home(p: Place, home: String) -> void:
	if FolkHomes.WHO.has(home): return
	var id := "hs_f_" + home
	var room := Rect2(p.houses[HsHomes.where(p, home).id].rect)
	var dd: Array = p.doors.filter(func(d: Dictionary) -> bool: return d.id == id)
	if dd.is_empty(): return
	var in_: Array = p.folk.keys().filter(func(who: String) -> bool:
		var w: Person = p.folk[who]
		if not is_instance_valid(w): return false
		var at: Vector3 = w.get_meta("away") if WeeHours.away(w) else w.position
		return room.has_point(Vector2(at.x, at.z)))
	var late := opens(id) >= 0.0
	if late and dd[0].lock == "": late = not in_.any(func(who: String) -> bool: return WeeHours.needed(Game.me, who) or Extras.wants("@" + who)) # they've waited up
	late = _shut(p, id, room, late, NIGHT_IN[1])
	for who: String in in_: _send(p, who, late)


static func people(p: Place) -> void:
	if G.hero != "Norb" or p.key not in ["pudding", "up_town"]: return
	for id: String in SIGNS:
		var it := "ah_%s_hours" % id
		if not p.things.has(id): continue
		var is_open := not on() or _within(SIGNS[id])
		if not p.things.has(it) or p.things[it].get("open") != is_open: _sign(p, id, it, is_open)
	if Game.me == null or Game.me.place != p or Game.me.norb == null: return
	_doors(p)


## OPEN on one side and SHUT on the other, beside the door.
static func _sign(p: Place, id: String, it: String, is_open: bool) -> void:
	var q: Array = SIGNS[id]
	var dd: Dictionary = p.things[id].door
	if p.things.has(it): p._outdoors = p._outdoors.filter(func(o: Array) -> bool: return o[0] != p.things[it].node)
	p.remove(it)
	var when := "All day and all night." if q[1] - q[0] >= 24 else "%s to %s." % [Shops.clock(q[0]), Shops.clock(q[1])]
	p.put("sh_hours", dd.at.x + (1.2 if id == "up_d_barber" else -1.2), dd.at.z + 0.1, 0, {"open": int(is_open)}, {"id": it, "name": "Opening hours", "look": "%s %s" % [when, q[2]], "reach": 0.9, "free": true})
	if id == "up_d_bijou": p.things[it].node.position.y -= 0.7 # out from under all those bulbs
	p.things[it]["open"] = is_open
	p._outdoors.append([p.things[it].node, dd.house])
	p._note_writing(p.things[it].node)


static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0: return
	_next = 0.4
	var p := g.place
	if p == null or g.norb == null or p.key not in ["pudding", "up_town"] or G.hero != "Norb": return
	_doors(p)
	for id: String in SIGNS: # one a go
		var it := "ah_%s_hours" % id
		if not p.things.has(it): continue
		var is_open: bool = not on() or _within(SIGNS[id])
		if p.things[it].get("open") != is_open:
			_sign(p, id, it, is_open)
			break
	var l: Array = p.get_meta("hs_homes", {}).keys()
	for i in l.size():
		_turn = (_turn + 1) % l.size()
		if _far(p, l[_turn], g.norb.position) > NEAR: continue
		_home(p, l[_turn])
		break


static func robot(g: Game) -> void:
	var fail := func(ok: bool, why: String) -> void: if not ok: push_error("ROBOT FAILED: afterhours: " + why)
	fail.call(on(), "there's no night to shut for")
	var follow := G.follow
	G.follow = ""
	var shut := func(p: Place, id: String) -> bool: return p.doors.any(func(d: Dictionary) -> bool: return d.id == id and d.lock != "")
	for key: String in ["pudding", "up_town"]:
		await g.go(key, "porch" if key == "pudding" else "bus")
		var p := g.place
		var stand := g.norb.position
		var doors := p.doors.map(func(d: Dictionary) -> String: return d.id).filter(func(id: String) -> bool: return id != "" and not hours(id).is_empty())
		var all_night := 0
		for h: float in [3.0, 12.5, 23.5]:
			g.set_hour(h, true)
			settle(g)
			for id: String in doors:
				var dd: Dictionary = p.doors.filter(func(d: Dictionary) -> bool: return d.id == id)[0]
				g.norb.position = p.nearest_free(dd.at + Vector3(0, 0, 9))
				if id.begins_with("sh_"): Shops.people(p)
				var q := hours(id)
				if id.begins_with("hs_f_"): continue # they may have waited up for him: looked at below
				if q[1] - q[0] >= 24:
					all_night += int(h == 3.0)
					fail.call(not shut.call(p, id), "%s is shut at %s, and it never shuts" % [id, h])
				else: fail.call(shut.call(p, id) == not _within(q), "%s is %s at %s" % [id, "shut" if shut.call(p, id) else "open", h])
			for id: String in SIGNS:
				if not p.things.has(id): continue
				fail.call(p.things["ah_%s_hours" % id].open == _within(SIGNS[id]), "the sign's wrong at %s, at %s" % [id, h])
				fail.call(not p.grid.is_point_solid(p.cell(p.things[id].at + Vector3(0, 0, 1))), "there's no getting to " + id)
		g.norb.position = stand
		if key == "pudding":
			for id: String in ["dinerdoor", "gulpdoor", "copdoor"]:
				g.set_hour(3.0, true)
				settle(g)
				fail.call(not shut.call(p, id), "%s is shut at night, and that's where the Fizz is" % id)
			for home: String in p.get_meta("hs_homes", {}):
				if FolkHomes.WHO.has(home): continue
				g.set_hour(12.0, true)
				settle(g)
				fail.call(not shut.call(p, "hs_f_" + home), "nobody's let anybody into %s by day" % home)
				break
		print("AFTER HOURS: %d doors in %s, %d all night" % [doors.size(), key, all_night])
	# he can wait at one, and then it's open
	await g.go("pudding", "porch")
	for id: String in ["lanesdoor", "barndoor"]:
		g.set_hour(2.0, true)
		settle(g)
		var at: Vector3 = g.place.things[id].at
		g.norb.position = g.place.nearest_free(at + Vector3(0, 0, 1.4))
		var key: String = Keys.LOCKS.get(id, {}).get("key", "")
		var had: bool = key in G.items
		G.items.erase(key)
		fail.call(await use(g.story, id), "there's no waiting at " + id)
		if had: G.items.append(key)
		await g.wait(0.2)
		fail.call(is_equal_approx(floorf(g.hour), float(hours(id)[0])) and not shut.call(g.place, id), "%s didn't open, at %s" % [id, g.hour])
	# whoever's out at night
	g.set_hour(12.0, true)
	var cars := Traffic.want(g.place, g.norb.position, 13.0)
	fail.call(Traffic.want(g.place, g.norb.position, 1.0) <= mini(1, cars), "there's traffic at one in the morning")
	G.follow = follow

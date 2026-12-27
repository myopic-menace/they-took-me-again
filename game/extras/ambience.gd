class_name Ambience
extends RefCounted
## What a place sounds like behind the music, by what sort of place it is: a home isn't a shop, and downtown isn't the woods. Sound.air()
## plays it, one at a time. What comes from one thing in it, a fish tank or a stove, is in earshot.gd. They're made by around() in
## art/src/build_audio.py. None of them has anything in it that he'd go and look for: no doorbell, no telephone, no steps, no voices.

## Every house there is, by its id, or by what its id begins with, the longest first. "" is no sound at all, and that's a sound as well.
const HOUSES := {
	# the old town
	"norb": "airhome", "ida": "airhome", "steve": "airhome", "library": "airbooks", "cops": "airoffice", "circuit": "airshop", "diner": "airfood", "gulp": "aircold", "lanes": "airlanes", "bingo": "airhall",
	# the new one: what's sold, what's eaten, what's done for him, and what belongs to everybody
	"sh_": "airshop", "sh_gr": "aircold", "sh_bu": "aircold", "sh_fl": "aircold", "sh_an": "airbooks", "sh_ck": "airbooks", "et_": "airfood", "et_ic": "aircold", "et_mo": "airhall", "et_bb": "airhome", "et_mt": "airhome",
	"sv_": "airoffice", "sv_fu": "airbooks", "sv_tt": "airshop", "cv_": "airhall", "cv_hosp": "airoffice", "cv_old": "airhome", "ld_church": "airhall", "ld_lodge": "airbooks",
	"up_": "airshop", "up_bijou": "airhall", "up_bank": "airoffice", "up_fire": "airhall", "oodle": "aircold", "nd": "airbooks",
	# further off
	"barn": "airbarn", "king": "airshop", "queen": "airshop", "inn": "airhome", "falls": "airshop", "golf": "airshop", "booth": "airroom", "moonshop": "airshop", "fk": "airroom", "lost": "airshop", "hut": "airroom",
	"mall": "airhall", "wpud": "airoffice", "mess": "airhall", "cabin": "airbarn", "under": "aircave", "eat": "airfair", "butter": "aircold", "spook": "airbarn", "school": "airhall", "plant": "airworks",
	"noir": "airbooks", "terminal": "airhall", "tavern": "airfood", "dungeon": "aircave", "museum": "airhall", "dmv": "airoffice", "show": "airhome", "court": "airhall", "bunker": "airoffice", "con": "airhall", "hall": "airhall",
	"alley": "airlanes", "cx": "airbooks", "of": "airbooks", "rink": "airhall", "stacks": "airbooks", "bod": "airhall", "shop": "aircold", "ex": "airbooks", "tr": "airbooks", "stor": "airhall", "cave": "aircave", "meet": "airoffice",
	"lk": "airbooks", "mn": "airshop", "ca": "airbooks", "tt_room": "airhome", "sp": "airboiler", "mi": "aircave", "ey": "airworks", "dr": "airbooks", "base": "airboiler", "zbase": "airship", "makeup": "airroom", "props": "airshop", "edit": "airroom", "rex": "airhome",
	"pet": "airhome", "cop": "airhome", "qui": "airbooks", "sev": "airhome", "led": "airhome", "jog": "airhome", "kid": "airhome",
}
## Rooms that aren't like the rest of the building.
const ROOMS := {
	"Staff only": "airroom", "Screen One. Of One": "airhall", "The Pudding Room": "airhall", "Restrooms": "airroom",
	"Lids & Lords": "airshop", "Circuit Hut": "airshop", "Food court": "airfood", "Quarter Life": "airshop", "Everything's $1.50": "airshop", "Security": "airoffice",
	"Record library": "airbooks", "Studio A": "airroom", "Transmitter room": "airroom", "Apartment 0B": "airhome", "Homeowners Association": "airoffice", "Lost Property": "airshop", "Pudding Falls Metro": "airhall",
	"Room 3": "airbooks", "Science": "airbooks", "Cafeteria": "airfood", "Principal's Office": "airoffice", "Boiler room": "airboiler",
	"plant/The front desk": "airoffice", "The Sauce Vault": "airboiler", "The Top Office": "airbooks", "Not A Room": "airoffice", "The Bar": "airfood", "The Blue Casserole": "airfood",
	"Guards' Office": "airoffice", "The Vault": "airbooks", "Tea Room": "airfood", "The Viewing Gallery": "airhall", "Records": "airoffice", "Judge's Chambers": "airbooks", "Snack Machine": "aircold", "Jury Room": "airbooks",
	"Landing": "aircave", "Swamp Gas": "airworks", "Reading room": "airbooks", "The Mayor's Office": "airoffice", "The Kitchen": "airfood", "The back": "airroom", "The watchman's office": "airoffice", "Ice": "aircold",
}
## And places that sound the same all over, whatever's in them.
const WHOLE := {"quest": "", "sim": "", "dream": "", "lint": "airroom", "shower": "airroom", "ship": "airship", "audit": "airship", "home": "airship", "zib": "airship", "office": "airoffice", "noir": "airtownnight", "under": "aircave", "nw_inn": "airhome"}
const TOWNS := ["up_town", "cv_row", "sh_row", "et_row", "sv_row"] # all of it's downtown
const WOODS := ["bk_woods", "hill", "lake", "dy_hill"]
const PATCH := 8 # metres: how finely town's divided up into what it sounds like
const SOON := 2.5 # seconds in another part of town before it sounds like it

## Small games that aren't set where he's standing, by file and class: "handson.Bag". Any other sounds like the room he's in, or like out of
## doors if that's what's drawn behind it. "out", "town" and "woods" go by the hour and by the time of year.
const GAMES := {
	"out": "bigdays.Death bigdays.Joust everybody_games.Beds everybody_games.Learner firstgames.Envelopes firstgames.Herd firstgames.Shot flock.Press give_it_back.Harp hold_this.Hold homemade.Pull mini2.Mow neighbors_don.Chair neighbors_hose.Sunny odd_more.Mow ohio.Commute one_over.Movers onemore.Ten quarters.Lawn sd_acre.Backs sd_career.Hands sd_ducks.Strings sd_four.Kick sd_inch.Toss sd_inch.Heels sd_inch.Measure sd_paper.Behind sd_radio.Quiet sd_stand.Moving sd_lent.TwoMan sd_nine14.Switches snowfight.Fight stand.Rush standin_games.Cross standin_games.Round suggest.Wish swapmeet_games.Walk swapmeet_games.Dig the_bump.Bump the_plot.Right zibs.Footage",
	"town": "dayoff_games.Line mlady.Tip spy_games.Tail the_line.Shuffle the_steady.Stare tuesday.Called tuesday.Catch",
	"woods": "camp.Cups camp.Marsh camp.Row camp.Tip cover_games.Key dayoff_games.Clouds lake_says.Jinx lake_says.Shouts lake_says.Swan wv_kayak.River",
	"airfair": "fair.Eat fair.Race fair.Toss fairgames.Loop fairgames.Scream fairgames.Stroll",
	"airlanes": "mini.Bowl mom.Eleven wv_lanes.Lane",
	"airfood": "handson_more.Pies kitchen.Dip mini2.Catch mlady.Dinner mlady.Talk sh_donuts.Dozen",
	"airhome": "candle_games.Quiet candle_games.Calls firstgames.Cupboards firstgames.Stories handson.Dishes mini2.Pairs mom.Sew suspect.Eaves under.Tiptoe",
	"airboiler": "candle_games.Sit",
	"airworks": "kitchen.Line plant.Belt plant.Mix under.Train",
	"airhall": "concon_games.Aisle concon_games.Comment concon_games.Line concon_games.Quiz concon_games.Runway hair.Scan hair.Strut live.Filibuster school.Dodge",
	# he has to listen, or keep time, and there's nothing else on
	"": "fairgames.Ride handson.Rig heist.Safe hm_minis.Dial hs_in1.Scale hum.Dial mini.Radio murder_games.Pulse noir.Bass noir.Song nw_phone.Tone sd_mine.Noises onair.Dial onair.Hunt school.Combo sd_echo.Late sd_echo.Shift sd_knock.Answer sh_music.Tune spoon_games.Whose spy_games.Listen",
}

static var _parts := {} # what's been worked out about town so far: a patch of it -> "town", "woods" or ""
static var _part := "" # which of them he's in, by the sound of it
static var _of: Place = null
static var _since := 0.0
static var _games := {} # a small game's script -> what it sounds like
static var _known: Array[String] = [] # what's got a line of its own in HOUSES, the longest first


## Every frame: what's to be heard behind it all.
static func now(g: Game, dt: float) -> String:
	if g.place != _of:
		_of = g.place
		_parts.clear()
		_since = 99.0
	var m: Mini = g.game_on if is_instance_valid(g.game_on) else null
	if m != null and not m.page_only:
		var s := game(m)
		if s in ["out", "town", "woods"]: return outdoors(s, g.hour, Looker.white())
		if s != "here": return s
	return here(g.place, g.norb.position, g.hour, dt)


static func here(p: Place, at: Vector3, hour: float, dt := 99.0) -> String:
	var r := p.room_of(at)
	if r >= 0: return room(p, r)
	if WHOLE.has(p.key): return WHOLE[p.key]
	if not p.sky: return "airroom" if p.key != "moon" else "" # there's no air up there for it to be in
	if p.key == "fair": return "airfair"
	var part := part_of(p, at)
	_since = _since + dt if part != _part else 0.0
	if _since > SOON:
		_part = part
		_since = 0.0
	return outdoors(_part, hour, Seasons.white(p))


## Nobody sings in the snow, by day or by night.
static func outdoors(part: String, hour: float, white: bool) -> String:
	if white: return "airwinter"
	var bare := Seasons.now() == "autumn" and Seasons.at() > 2.4 or Seasons.now() == "winter" # the crickets have gone as well
	if not (Hours.light(hour - 0.2) and Hours.light(hour)): return "airtownnight" if part == "town" else "airwinter" if bare else "airnight"
	if part == "town": return "airtown"
	if bare: return "airfall"
	return "airwoods" if part == "woods" else "airday"


static func room(p: Place, r: int) -> String:
	if WHOLE.has(p.key) and p.key not in ["noir", "under"]: return WHOLE[p.key]
	var q: Dictionary = p.rooms[r]
	return ROOMS.get("%s/%s" % [q.house, q.name], ROOMS.get(q.name, house(q.house)))


static func house(id: String) -> String:
	if HOUSES.has(id): return HOUSES[id]
	if _known.is_empty():
		_known.assign(HOUSES.keys().filter(func(k: String) -> bool: return k.ends_with("_")))
	for k in _known:
		if id.begins_with(k): return HOUSES[k]
	return "airhome" if Streets.LOTS.has(id) else "airroom"


## Which part of town that is. It goes by what's standing there: a couple of shops make it downtown, and nothing at all makes it the woods.
static func part_of(p: Place, at: Vector3) -> String:
	if p.key in TOWNS: return "town"
	if p.key in WOODS: return "woods"
	if p.key not in ["pudding", "noel"]: return ""
	var k := Vector2i(floori(at.x / PATCH), floori(at.z / PATCH))
	if not _parts.has(k): _parts[k] = _look(p, (Vector2(k) + Vector2(0.5, 0.5)) * PATCH)
	return _parts[k]


static func _look(p: Place, at: Vector2) -> String:
	var shops := 0
	var near := 99.0
	for id: String in p.houses:
		var far := _far(Rect2(p.houses[id].rect), at)
		near = minf(near, far)
		if far < 20.0 and house(id) not in ["airhome", "airroom", "airbarn"]: shops += 1
	if shops >= 2: return "town"
	for id: String in Streets.LOTS:
		var c := Streets.corner(id)
		near = minf(near, _far(Rect2(c.x, c.y, 14, 14), at))
	for id: String in Streets.GROUNDS: near = minf(near, _far(Rect2(Streets.GROUNDS[id][0]), at))
	return "woods" if near > 12.0 else ""


static func _far(r: Rect2, at: Vector2) -> float: return at.distance_to(at.clamp(r.position, r.end))


## What a small game sounds like: one of the airs, "out", "town" or "woods", or "here" for the room he's really in.
static func game(m: Mini) -> String:
	var s: Script = m.get_script()
	if not _games.has(s): _games[s] = _listed(s)
	if _games[s] != null: return _games[s]
	if m.has_meta("air"): return m.get_meta("air") # looker.gd's rooms
	return "out" if m.has_meta("outside") and not m.has_meta("inside") else "here"


static func _listed(s: Script) -> Variant:
	for air: String in GAMES:
		for id: String in (GAMES[air] as String).split(" "):
			if script_of(id) == s: return air
	return null


## "handson.Bag" -> its script, or null if there's no such thing.
static func script_of(id: String) -> Script:
	for dir: String in ["res://", "res://extras/"]:
		var file := dir + id.get_slice(".", 0) + ".gd"
		if ResourceLoader.exists(file): return (load(file) as GDScript).get_script_constant_map().get(id.get_slice(".", 1))
	return null


static func robot(g: Game) -> void:
	var is_there := func(n: String, who: String) -> void:
		if n != "" and not ResourceLoader.exists("res://sounds/%s.ogg" % n): push_error("ROBOT FAILED: %s sounds like %s, and there's no such sound" % [who, n])
	for k: String in HOUSES: is_there.call(HOUSES[k], k)
	for k: String in ROOMS: is_there.call(ROOMS[k], k)
	for k: String in WHOLE: is_there.call(WHOLE[k], k)
	for air: String in GAMES:
		if air not in ["out", "town", "woods"]: is_there.call(air, "a small game")
		for id: String in (GAMES[air] as String).split(" "):
			if script_of(id) == null: push_error("ROBOT FAILED: there's no small game called " + id)
	for t: float in [0.5, 1.5, 2.8, 3.5]:
		Seasons.hold = t
		for part: String in ["", "town", "woods"]:
			for h: float in [1.0, 12.0]: is_there.call(outdoors(part, h, t > 3.0), part + " out of doors")
	Seasons.hold = -1.0
	var p := g.get_place("pudding")
	for r in p.rooms.size():
		if room(p, r) == "airroom" and p.rooms[r].name not in ROOMS: push_error("ROBOT FAILED: nobody's said what %s (%s) sounds like. It goes in Ambience.HOUSES" % [p.rooms[r].name, p.rooms[r].house])
	for q: Array in [["diner", "town"], ["norb", ""]]:
		var c := Rect2(p.houses[q[0]].rect)
		if part_of(p, Vector3(c.get_center().x, 0, c.end.y + 3.0)) != q[1]: push_error("ROBOT FAILED: it doesn't sound like \"%s\" outside %s" % [q[1], q[0]])

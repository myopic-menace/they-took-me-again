class_name Atlas
extends Mini
## The map he has drawn himself, on the back of a diner place mat. One page for where he is, and one for everywhere.

## What he has written on it. [x, z, words]
const NOTES := {
	"pudding": [[14, 22.5, "HOME BASE"], [31, 23, "Mrs. H. (watching)"], [45, 26, "Steve (REGULAR??)"], [68, 23.5, "Library"], [82, 24, "Sheriff"], [96.5, 24, "Square"], [110, 24, "Circuit Barn"], [15, 51.5, "The Comet (MY BOOTH)"], [33, 51.5, "Gulp 'n' Go"], [71, 51.5, "Pudding Lanes"], [108, 49.5, "Bingo (SHUT. WHY.)"], [60, 74.5, "here be trees"]],
	"farm": [[11, 4, "Barn"], [23, 5, "ROCKET?"], [47, 3, "THE CORN"], [43.5, 14, "\"sorry\""], [10, 37, "cows (normal)"], [25, 30.5, "cows (NOT normal)"], [60, 46, "to town"]],
	"east": [[10, 15, "Mattress King"], [25, 15, "Mattress Queen"], [44, 11, "The Restless Inn"], [72, 11, "The Falls (all 4 feet)"], [16, 37, "Mini golf"], [46, 41, "Drive-in"], [76, 41, "The fork (WATCHING ME)"], [50, 32, "Route 9"]],
	"mall": [[11, 3, "HATS"], [25, 7, "Circuit Hut"], [41, 3, "TENDERS. nuggets."], [60, 8, "Arcade"], [11, 32, "Santa??"], [41, 30, "Fountain"], [74, 12, "Photos"]],
	"hill": [[39, 5, "WPUD"], [52, 8, "The mast"], [4, 13, "A guy"], [9, 26, "steamy car"], [30, 34, "bus"]],
	"lake": [[26, 9, "LAKE. (monster)"], [30, 20, "Ranger"], [14, 31, "HATS IN WOODS"], [50, 24, "Camp Soggy Bottom"], [64, 37, "crumbs"], [36, 47, "bus"]],
	"fair": [[11, 6, "HAUNTED (closed)"], [14, 15, "HATS"], [46, 15, "TENDER. ON A STICK."], [62, 5, "The Big Wheel"], [11, 27, "ME (butter)"], [26, 28, "The Eating Tent"], [61, 38, "Stage"], [22, 50, "Geese. FAST."], [61, 30, "cows (spinning)"], [38, 53, "bus"]],
	"under": [[8, 2, "Mr. U."], [23, 2, "A LAWN??"], [39, 2, "the drain"], [54, 2, "Lost Property"], [30, 34, "TRAIN"], [26, 15, "Lower Maple Street"]],
	"home": [[12, 14, "Museum of ME"], [30, 38, "Gift shop"], [38, 28, "Plaza"], [66, 6, "Glorna's"], [66, 28, "saucer"], [10, 46, "way home"]],
	"moon": [[39, 9, "Shop"], [39, 27, "Pumps"], [62, 12, "SOCKS"], [45, 52, "a flag"], [75, 52, "Big switch"], [11, 6, "Parking"]],
	"con": [[37, 5, "Stage"], [14, 3, "Lecture"], [8, 18, "Skin And Things"], [20, 34, "way out"]],
	"school": [[9, 8, "Room 3"], [25, 10, "BIRDS?"], [41, 9, "TENDERS"], [59, 8, "Principal"], [17, 20, "Locker 88"], [18, 34, "gym. NO."], [37, 32, "Band"], [49, 28, "RECORDS"], [61, 40, "out"]],
	"ship": [[7, 4, "PROBES??"], [17, 5, "Now serving: 4"], [30, 5, "cows. FLOATING."], [40, 7, "HIDE in these"], [51, 5, "act NORMAL"], [8, 21, "Guest \"rooms\""], [21, 17, "fake living room"], [34, 22, "Lunch. It's beige."], [45, 16, "MY FILE"], [54, 21, "steering??"], [27, 32, "way home"]],
	"museum": [[17, 19, "Leaflets"], [33, 19, "Old spoons"], [20, 7, "HATS. HATS. HATS."], [36, 7, "Guards. Tea."], [45, 18, "LASERS"], [51, 8, "The Vault"], [55, 18, "scones??"]],
	"airport": [[20, 15, "Check-in"], [32, 18, "Shoes OFF"], [47, 15, "Sit here. FOREVER."], [24, 6, "Lost bags"], [41, 6, "Gate 1"], [53, 6, "Gate 2 (WHY)"], [72, 10, "Runway?"], [66, 30, "good hedge"]],
	"plant": [[11, 28, "Sign here"], [33, 28, "RIVER OF BATTER"], [57, 28, "Crumbs"], [73, 28, "SAUCES. 4 of them."], [67, 10, "Who picks the SHAPES"], [42, 10, "not a room (it's a room)"], [20, 10, "The boss"]],
	"noir": [[12, 9, "My office. Rain."], [27, 9, "Trouble"], [48, 9, "More trouble"], [65, 14, "Alley. TROUBLE."], [59, 34, "Docks (wet)"]],
	"sim": [[28, 19, "\"Maple Street\""], [60, 12, "the back of EVERYTHING"], [65, 26, "Options"]],
	"quest": [[13, 9, "Inn. Soggy."], [18, 22, "Village"], [42, 20, "Bridge (toll?)"], [57, 20, "Forest. Badgers."], [70, 21, "Hall Of Coasters"], [70, 9, "MIRROR"], [83, 10, "Mittens"]],
	"lint": [[21, 31, "where I fell"], [15, 23, "Town"], [40, 22, "THE GREAT FLOOR"], [61, 22, "Under The Bed"], [75, 29, "Shop"], [19, 8, "a dial??"]],
	"ohioland": [[9, 30, "way in"], [20, 16, "Traffic. For fun."], [34, 20, "a LINE"], [20, 42, "Lawn. Don't touch."], [35, 37, "\"food\""], [62, 43, "Stage"], [49, 17, "MY ROOM"]],
	"court": [[14, 22, "Sign the book"], [14, 14, "Lost things"], [14, 7, "JAIL"], [30, 14, "JUSTICE"], [26, 7, "The judge"], [36, 7, "Evidence"], [44, 15, "Justice snacks"], [44, 7, "Jury. 12 bowls."]],
	"bunker": [[6, 15, "Way out"], [15, 8, "Reception"], [28, 6, "\"NO.\""], [41, 7, "NOT aliens (sure)"], [13, 21, "Coats"], [22, 21, "Coffee. Beige."], [32, 21, "GAS"], [44, 21, "Reading room"]],
	"lanes89": [[13, 5, "Lanes"], [28, 5, "PARTY"], [28, 15, "Shoes"], [24, 27, "Cars (OLD)"]],
	"basement": [[3, 1, "Rig"], [3, 10, "Bed"], [9, 3, "Up"], [12.5, 0.6, "Mom's side"]],
}


static func notes(which: String) -> Array:
	if which == "bk_woods": return Back.notes() + Bike.notes(which) # as he finds them
	if which == "pudding": return NOTES[which] + Streets.notes() + Bike.notes(which) + Rooftops.notes(which)
	var l: Array = NOTES.get(which, Extras.table("PLACES").get(which, {}).get("notes", []))
	return l if l.is_empty() else l + Bike.notes(which)


## The ones he's been near enough to write down. He knows his own town, and his own basement.
static func written(which: String) -> Array:
	return notes(which) if which in ["pudding", "bk_woods", "basement"] else notes(which).filter(func(n: Array) -> bool: return Drawn.has(which, n[2]))


## Whether there's a map of it at all. It's asked every frame, and town has more on it than can be listed that often.
static func mapped(which: String) -> bool: return which == "pudding" or not notes(which).is_empty()


## Everywhere: [place, name, where on the page, how you get there]
const WORLD := [
	["basement", "My basement", Vector2(150, 330), "You're never far from it. In your heart."],
	["under", "Under my basement", Vector2(150, 430), "Through the hatch, by Mom's laundry."],
	["pudding", "Pudding Falls", Vector2(290, 250), "Up the stairs. Out the door. Sorry."],
	["up_town", "Upper Pudding", Vector2(395, 222), "The turn just past Circuit Barn, on foot."],
	["bk_woods", "Out Back", Vector2(212, 206), "The gap in the trees, by the library."],
	["farm", "Tillery Farm", Vector2(130, 180), "The turn by the house, on foot."],
	["east", "Route 9", Vector2(470, 330), "The Number 9, from Gravy Boulevard."],
	["mall", "Pudding Plaza", Vector2(620, 260), "The Number 9."],
	["hill", "WPUD Hill", Vector2(520, 194), "The Number 9. It goes up."],
	["lake", "Lake Disappointment", Vector2(720, 390), "The Number 9. All the way."],
	["fair", "The Harvest Fair", Vector2(560, 428), "The Number 9. Follow the smell."],
	["school", "Pudding Falls High", Vector2(330, 390), "The Number 9. After dark."],
	["home", "Vleem", Vector2(730, 120), "Lane 13. Bring socks."],
	["con", "Human-Con", Vector2(800, 200), "A tube, on Vleem."],
	["moon", "The Moon", Vector2(560, 100), "Glorna's saucer, on Mild Street."],
]
var page := 0
var at_ := 0
var k := 6.0
var mid := Vector2.ZERO
var place: Place
var sheet: Control # the paper, which cuts off whatever runs over its edge
var look := Vector2.ZERO # how far he has dragged it
var _seen := Vector2.INF
var _since := 0.0


func begin() -> void:
	place = Game.me.place
	sheet = Control.new()
	sheet.clip_contents = true
	sheet.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sheet.draw.connect(_here)
	add_child(sheet)
	for i in WORLD.size():
		if WORLD[i][0] == place.key: at_ = i
	for i in WORLD.size(): # or on where he's going, if that's somewhere else
		if WORLD[i][0] == Track.bound() and known(WORLD[i][0]): at_ = i


	open_ = leads()
	for i in open_.size(): # one he was reading about in The Files
		if o.get("show", "") == open_[i][0]: sel = i
	if o.has("show") and open_[sel][0] != o.show: # it's somewhere else
		page = 1
		away = [o.show, "", Track.title(o.show)] + ([Game.me.story.case_hint(o.show)] if o.show != Track.STORY else [_story()[0]])
		for i in WORLD.size():
			if WORLD[i][0] == Track.where(o.show) and known(WORLD[i][0]): at_ = i


func auto() -> void:
	end()


## What he could be getting on with here, nearest first, after what he's on now: [its row in The Files, the thing to go to, what it's called, what to do].
var open_: Array = []
var sel := 0 # the one he's looking at
var away: Array = [] # or this, if it isn't in this place at all

func leads() -> Array:
	var st := Game.me.story
	var l: Array = [now_()]
	if Otherwise.lost(Game.me): return l
	var me := Game.me.norb.position
	var more: Array = []
	if (Track.now() != Track.STORY or not Game.me.errand.is_empty()) and Track.story_goal() != "": more.append([Track.STORY, st.goal_id()] + _story())
	if st.cases_open():
		for id: String in here_too(): more.append([id, str(Cases.next(id).at).get_slice(":", str(Cases.next(id).at).count(":")), Track.title(id), st.case_hint(id)])
		if not Game.me.errand.is_empty() and G.follow != "" and st.case_id() != "": more.append([G.follow, st.case_id(), Track.title(G.follow), st.case_hint(G.follow)])
	more = more.filter(func(q: Array) -> bool: return st.target(q[1]) != null)
	more.sort_custom(func(a: Array, b: Array) -> bool: return me.distance_squared_to(st.target(a[1])) < me.distance_squared_to(st.target(b[1])))
	return l + more


static func _story() -> Array:
	var ui := Game.me.ui
	return [ui.goal_label.text, Controls.words(ui._goal_words)]


## What he's on now, as one of those.
func now_() -> Array:
	var e := Game.me.errand
	if Game.me._errand_id() != "": return ["", _aim(), "To: " + ("where it goes" if e[2] == "there" else str(e[2])), ""]
	if on_case(): return [G.follow, _aim(), Track.title(G.follow), Game.me.story.case_hint(G.follow)]
	return [Track.STORY, _aim()] + _story()


## Whether it's a case that he's on, and not the story: some only say what to look for, and have no arrow.
static func on_case() -> bool:
	var st := Game.me.story
	return G.follow != "" and st.cases_open() and not Cases.next(G.follow).is_empty() and st.case_wait(G.follow) == ""


## Another one of them, and the map's turned so that it's on it.
func _look_at(n: int) -> void:
	sel = posmod(n, open_.size())
	look = Vector2.ZERO
	opened = false
	Sound.play("tick")


func _track() -> void:
	Track.pick(away[0] if page == 1 else open_[sel][0])
	away = []
	Hints.used("track")
	Sound.play("item")
	open_ = leads()
	sel = 0


## The one under the mouse, if there is one.
func _under(e: InputEvent) -> int:
	var pointer := mouse_at(e) - sheet.position
	if not Rect2(Vector2.ZERO, sheet.size).has_point(pointer): return -1
	var best := -1
	var distance := 14.0
	for i in open_.size():
		var a: Variant = Game.me.story.target(open_[i][1])
		if a == null: continue
		var gap := spot(a.x, a.z).distance_to(pointer)
		# Several leads can send him to the same person. Honour the one he's previewing.
		if gap < distance or (i == sel and best >= 0 and gap == distance):
			distance = gap
			best = i
	return best


func _input(e: InputEvent) -> void:
	if ended:
		return
	if e.is_action_pressed("g_next") or e.is_action_pressed("g_prev"):
		var l := [0, 2, 1] if vast() else [0, 1]
		page = l[posmod(l.find(page) + (1 if e.is_action_pressed("g_next") else -1), l.size())]
		Sound.play("tick")
	elif page == 1 and e.is_action_pressed("g_right"): at_ = go(Vector2.RIGHT)
	elif page == 1 and e.is_action_pressed("g_left"): at_ = go(Vector2.LEFT)
	elif page == 1 and e.is_action_pressed("g_down"): at_ = go(Vector2.DOWN)
	elif page == 1 and e.is_action_pressed("g_up"): at_ = go(Vector2.UP)
	elif page == 1 and e is InputEventMouseMotion:
		for i in WORLD.size():
			if known(WORLD[i][0]) and mouse_at(e).distance_to(area.position + WORLD[i][2]) < 34: at_ = i
	elif page != 1 and e.is_action_pressed("g_bag") and open_.size() > 1: _look_at(sel + 1)
	elif page == 0 and place.w + place.d > 110 and e.is_action_pressed("g_lecture"):
		_look_at(sel)
	elif page != 1 and e is InputEventMouseMotion:
		var hit := _under(e)
		if hit >= 0: sel = hit
	elif page != 1 and e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		var hit := _under(e)
		if hit > 0:
			sel = hit
			_track()
	elif page == 1 and not away.is_empty() and e.is_action_pressed("g_use"): _track()
	elif page != 1 and sel > 0 and e.is_action_pressed("g_use"): _track()
	elif e.is_action_pressed("g_back") or e.is_action_pressed("g_map") or e.is_action_pressed("g_use"):
		end()
	else:
		return
	get_viewport().set_input_as_handled()


func step(dt: float) -> void:
	sheet.visible = page != 1
	sheet.position = area.position + Vector2(20, 66)
	sheet.size = Vector2(840, 416 - lift())
	if page == 2: sheet.queue_redraw()
	if page == 0:
		look = (look - Controls.stick() * dt * 420.0).limit_length(maxf(700.0, (place.w + place.d) * k * 0.6))
		_since += dt
		if look != _seen or _since > 0.05: # there's a lot of town on it, and when he isn't moving it only blinks
			_seen = look
			_since = 0.0
			sheet.queue_redraw()


## A place so big that there's a page with all of it on, too.
func vast() -> bool: return place.w + place.d > 300


## The nearest place that way on the page, or where he is, if there's nothing over there.
func go(d: Vector2) -> int:
	var best := at_
	var least := INF
	for i in WORLD.size():
		var to: Vector2 = WORLD[i][2] - WORLD[at_][2]
		var on := to.dot(d)
		if i == at_ or on < 8.0 or not known(WORLD[i][0]): continue
		var far := on + absf(to.dot(d.orthogonal()))
		if far < least:
			least = far
			best = i
	return best


static func named(p: String) -> String:
	for q: Array in WORLD:
		if q[0] == p and known(p): return q[1]
	return ""


static func reach(_s: Story) -> Dictionary:
	var o := {}
	for q: Array in WORLD: o[q[0]] = known(q[0])
	return o


## A place is on the page once he could have been there.
static func known(p: String) -> bool:
	var s := Game.me.story
	return {"basement": true, "pudding": true, "under": Story._hatch_open(), "farm": s.at_least("cows_look"), "east": s.at_least("busride"), "mall": G.chapter >= 4, "hill": G.chapter >= 4, "lake": G.chapter >= 4, "fair": G.chapter >= 4,
		"home": s.at_least("arrive"), "moon": s.at_least("after") or G.did("moon_left"), "con": s.at_least("after"), "school": G.did("diploma")}.get(p, false) or G.did("been_" + p) or Game.me.place.key == p


## Seen from the same corner as the game, so up is up.
func spot(x: float, z: float) -> Vector2:
	return mid + Vector2((x - z) * k, (x + z) * k * 0.58)


func quad(r: Rect2, c: Color) -> void:
	sheet.draw_colored_polygon(PackedVector2Array([spot(r.position.x, r.position.y), spot(r.end.x, r.position.y), spot(r.end.x, r.end.y), spot(r.position.x, r.end.y)]), c)


## Roads and water, scribbled in: [where, what color]. A big town has a lot of them, so they're only looked for once.
func _roads() -> Array:
	if place.has_meta("map_roads"): return place.get_meta("map_roads")
	var l: Array = []
	for z in range(0, place.d if place.key != "bk_woods" else 0, 2):
		var from := -1
		var was := -1
		for x in place.w + 1:
			var p := place._ground_p[z * place.w + x] if x < place.w and place.room_at[z * place.w + x] < 0 else -1
			if p == Place.OPEN: p = 19
			if p != was:
				if was in [7, 19]: l.append([Rect2(place.x0 + from, place.z0 + z, x - from, 2), Color("b8ac92") if was == 7 else Color("9ab8c8")])
				from = x
				was = p
	place.set_meta("map_roads", l)
	return l


func edge(r: Rect2, c: Color, w: float) -> void:
	sheet.draw_polyline(PackedVector2Array([spot(r.position.x, r.position.y), spot(r.end.x, r.position.y), spot(r.end.x, r.end.y), spot(r.position.x, r.end.y), spot(r.position.x, r.position.y)]), c, w)


func _draw() -> void:
	frame("NORB'S MAP: " + ([_street(), "EVERYWHERE", "ALL OF TOWN"][page]), "")
	out_at("%s%s Turn it over     %s Fold it, badly" % [Controls.key("prev"), Controls.key("next"), Controls.key("back")])
	var paper := Rect2(area.position + Vector2(20, 54), Vector2(840, 440 - lift()))
	draw_rect(paper, Color("e8dcc0"))
	for i in 22: # a scalloped place mat
		draw_circle(paper.position + Vector2(i * 40, 0), 12, Color("121416"))
		draw_circle(Vector2(paper.position.x + i * 40, paper.end.y), 12, Color("121416"))
	draw_circle(paper.position + Vector2(742, 366), 40, Color("c8a878", 0.35)) # coffee
	draw_circle(paper.position + Vector2(742, 366), 33, Color("e8dcc0"))
	var ink := Color("3a3f6a")
	if page == 1:
		_everywhere(ink)
	_foot()


## The street he's on, over the map.
func _street() -> String:
	var me := Game.me.norb.position
	var on := Streets.on(me.x, me.z) if place.key == "pudding" else named(place.key)
	return on.to_upper() if on != "" else "RIGHT HERE"


## Whether the one he's looking at isn't what he's on.
func _other() -> bool: return not away.is_empty() if page == 1 else sel > 0


## Which one he's looking at, as one of those from leads().
func _on() -> Array: return away if page == 1 and _other() else open_[sel if page != 1 else 0]


func _wide() -> float: return 836.0 - (Kit.ui.get_string_size("%s Track this one" % Controls.key("use"), HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x + 24 if _other() else 0.0)


## A long hint has two lines under the map, and the map's that much shorter.
func lift() -> float:
	if Otherwise.lost(Game.me) or open_.is_empty(): return 0.0
	return 22.0 if Kit.ui.get_string_size(_on()[3], HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x > _wide() else 0.0


## Under the map: what the one he's looking at is, where, and what to do about it.
func _foot() -> void:
	if Otherwise.lost(Game.me) or open_.is_empty(): return
	var other := _other()
	var q := _on()
	var at := area.position + Vector2(22, 513 - lift())
	var where := whereabouts(q[1], Track.bound() if not other else place.key if page != 1 else Track.where(q[0]), q[0])
	var wide := _wide()
	if other: out_at("%s Track this one" % Controls.key("use"), area.position + Vector2(860, 526))
	var c := UI.AMBER if other else UI.GREEN
	var long := Kit.bold.get_string_size(q[2], HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
	draw_string(Kit.bold, at, q[2], HORIZONTAL_ALIGNMENT_LEFT, wide, 21, c)
	if where != "" and long + 40 < wide: draw_string(Kit.ui, at + Vector2(long + 14, 0), where, HORIZONTAL_ALIGNMENT_LEFT, wide - long - 14, fits(where, wide - long - 14, 20), UI.TEXT)
	if lift() == 0.0: draw_string(Kit.ui, at + Vector2(0, 20), q[3], HORIZONTAL_ALIGNMENT_LEFT, wide, fits(q[3], wide, 18), UI.DIM)
	else: draw_multiline_string(Kit.ui, at + Vector2(0, 20), q[3], HORIZONTAL_ALIGNMENT_LEFT, wide, fits(q[3], wide * 1.85, 18), 2, UI.DIM)


## As big as that, or as small as it has to be.
static func fits(s: String, wide: float, px: int) -> int:
	while px > 13 and Kit.ui.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > wide: px -= 1
	return px


## Where a thing is, in words: what it's in, what street that's on, and how far from him. Or how to get to the place that it's in.
static func whereabouts(id: String, there: String, lead := "") -> String:
	var g := Game.me
	if there != g.place.key:
		for q: Array in WORLD:
			if q[0] != there or not known(there): continue
			var full := _known(lead) if lead != "" and there == "pudding" else ""
			if full != "" and g.place.key == "basement": return _short(full) + ". Up the stairs." if _short(full) == "Home" else "%s. %s" % [full.trim_prefix("A house, "), q[3]]
			var spot_: String = word(lead) if lead != "" and there == "pudding" else q[1]
			var how: String = "Home, and down the stairs." if there == "basement" else "Back the way I came." if there == "pudding" and g.place.key != "basement" else q[3]
			return "%s. %s" % [q[1] if spot_ == q[1] else "%s, %s" % [spot_, q[1]], how]
		return ""
	var a: Variant = g.story.target(id) if id != "" else null
	if a == null: return "Somewhere right here." if on_case() and id == "" and Cases.next(G.follow).has("amiss") else ""
	var by := address(g.place, a)
	var far := Vector2(a.x - g.norb.position.x, a.z - g.norb.position.z)
	var way := "Right here" if far.length() < 4.0 else "%d steps %s" % [roundi(far.length() * 1.4 / 5.0) * 5, ["east", "southeast", "south", "southwest", "west", "northwest", "north", "northeast"][posmod(roundi(far.angle() / (PI / 4.0)), 8)]]
	return (by + (" " if by.right(1) in ["?", "!", "."] else ". ") if by != "" else "") + way + "."


static var _road := ["", 0, ""]

## What the map says about where it is, without the steps: those would never stand still in the corner.
static func road(id: String, there: String) -> String:
	var now := Time.get_ticks_msec()
	if _road[0] != id + there or now > _road[1]:
		var at: Variant = Game.me.story.target(id) if there == Game.me.place.key else null
		var said := _numbered(Game.me.place, at) if at != null else whereabouts(id, there) if there != Game.me.place.key else ""
		if at == null and there == "pudding" and Game.me.place.key == "basement" and _from_afar(id) != "": said = "%s. %s" % [_from_afar(id).trim_prefix("A house, "), said.trim_prefix(str(WORLD.filter(func(q: Array) -> bool: return q[0] == there)[0][1]) + ". ")]
		_road = [id + there, now + 700, said + ("" if said == "" or said.right(1) in ["?", "!", "."] else ".")]
	return _road[2]


## The same, with the number that's on the mailbox if it's a house: the streets are long.
static func _numbered(p: Place, at: Vector3) -> String:
	var said := address(p, at)
	if p.key != "pudding" or not said.begins_with("A house, "): return said
	for h: String in p.houses:
		var r := Rect2(p.houses[h].rect)
		if not r.grow(0.6).has_point(Vector2(at.x, at.z)): continue
		var l: Array = p.get_meta("lf_numbers", []).filter(func(q: Array) -> bool: return q[0].x > r.position.x - 2.0 and q[0].x < r.end.x + 2.0 and q[0].z > r.end.y - 1.0 and q[0].z < r.end.y + 9.0)
		if not l.is_empty(): return "%s %s" % [l[0][1], said.trim_prefix("A house, ")]
	return said.trim_prefix("A house, ")


## A word for where the next bit of that is, for a list: a building, a street, or the place, if it isn't town.
static func word(id: String) -> String:
	var there := Track.where(id)
	if there != "pudding": return named(there) if there != "basement" else "Basement"
	var said := _short(_known(id))
	return said if said != "" else named(there)


static func _short(address_: String) -> String:
	var said := address_.split(", ")
	return "Home" if said[0] == "HOME BASE" else said[-1] if said[0] == "A house" and said.size() > 1 else said[0] if said[0] != "A house" else ""


## The address of the next bit of that in town, from wherever he is. Town may not be built yet, and most people only turn up once he's there, so some of it is written down.
static func _known(id: String) -> String:
	var q := Game.me.story.now if id == Track.STORY else Cases.next(id)
	var it := Game.me.story.goal_id() if id == Track.STORY and Game.me.place.key == "pudding" else "" # from anywhere else that's only the door from here
	if it == "":
		var at: Variant = q.get("at", "")
		it = str(at.call() if at is Callable else at)
	it = it.get_slice(":", it.count(":"))
	if _from_afar(it) != "": return _from_afar(it)
	var hint := Game.me.ui.goal_sub.text if id == Track.STORY else str(q.get("hint", "")) # or else he goes by what he's been told
	var first := hint.length()
	var said := ""
	for n: String in (Streets.names() + Streets.notes() + Streets.GROUNDS.values()).map(func(o: Array) -> String: return str(o[2]).get_slice(" (", 0)):
		var at := hint.findn(n) if " " in n else -1 # one word could be anything
		if at >= 0 and at < first:
			first = at
			said = n
	return said


## Where somebody or something in town is, from anywhere. "" if he can't know.
static func _from_afar(it: String) -> String:
	var p: Place = Game.me.places.get("pudding")
	if p != null and p.things.has(it): return address(p, p.things[it].at)
	var wait := Clients.spot(it.trim_prefix("@")) # always out walking, but not till he's been
	if wait != Vector3.INF: return Streets.on(wait.x, wait.z)
	if Known.TOWN.has(it): return Known.TOWN[it]
	var who: Dictionary = Dossier.folk().get(it.trim_prefix("@"), {})
	if who.has("at") and who.at[0] == "pudding" and it.trim_prefix("@") in Dossier.met(): return str(who.at[1]).trim_prefix("The ")
	return ""


## What he calls the building it's in, or what it's next to, and the street.
static func address(p: Place, at: Vector3) -> String:
	var here := Vector2(at.x, at.z)
	var name_ := ""
	if p.key != "pudding": # one roof over all of it, so it's whichever's nearest, if he's been there
		var near := notes(p.key).filter(func(n: Array) -> bool: return n.size() > 2)
		if near.is_empty(): return ""
		near.sort_custom(func(a: Array, b: Array) -> bool: return here.distance_squared_to(Vector2(a[0], a[1])) < here.distance_squared_to(Vector2(b[0], b[1])))
		return str(near[0][2]).get_slice(" (", 0) if near[0] in written(p.key) and here.distance_to(Vector2(near[0][0], near[0][1])) < 12.0 else ""
	var least := 4.0
	var in_ := Rect2()
	for h: String in p.houses:
		if Rect2(p.houses[h].rect).grow(0.6).has_point(here): in_ = Rect2(p.houses[h].rect)
	for n: Array in notes(p.key):
		var from := Vector2(n[0], n[1])
		var far := from.distance_to(from.clamp(in_.position, in_.end)) if in_.has_area() else here.distance_to(from) # it's written over the roof, often
		if far < least:
			least = far
			name_ = n[2]
	name_ = name_.get_slice(" (", 0)
	var on := Streets.on(at.x, at.z)
	if name_ == "" and in_.has_area(): # the school, the church. Or somebody's house
		for g: Array in Streets.GROUNDS.values():
			if g[1] <= Streets.STAGE and Rect2(g[0]).encloses(in_): name_ = g[2]
		if name_ == "": name_ = "A house"
	if name_ == "" and on == "" and p.things.has("es_float") and Vector2(p.things.es_float.at.x, p.things.es_float.at.z).distance_to(here) < 9.0: return "The pier, Last Street"
	if name_ == "" and on == "": # out on the grass somewhere
		for g: Array in Streets.GROUNDS.values():
			if g[1] <= Streets.STAGE and Rect2(g[0]).has_point(here): name_ = g[2]
	return name_ if on == "" else on if name_ == "" else "%s, %s" % [name_, on]


func _here() -> void:
	var paper := Rect2(Vector2.ZERO, sheet.size)
	var ink := Color("3a3f6a")
	var w := float(place.w)
	var d := float(place.d)
	var all := page == 2
	var long_ := w + d if all else minf(w + d, 200.0) # a big town isn't drawn any smaller, but for the page with all of it on
	k = minf(paper.size.x * 0.94 / long_, paper.size.y * 0.9 / (long_ * 0.58))
	mid = Vector2(paper.get_center().x - (w - d) * k * 0.5, paper.get_center().y - (w + d) * k * 0.29)
	if all: mid = paper.get_center() - spot(place.x0 + w / 2, place.z0 + d / 2) + mid - Vector2(0, 14)
	elif w + d > 110: # too big for the paper, so it's folded round where he is
		k *= 1.75
		var me := Game.me.norb.position
		mid = Vector2.ZERO
		mid = paper.get_center() - spot(lerpf(place.x0 + w / 2, me.x, 0.8 if w + d < 200.0 else 1.0), lerpf(place.z0 + d / 2, me.z, 0.8 if w + d < 200.0 else 1.0))
		if not opened: drawn = Sides.frame() if place.key == "pudding" and sel == 0 and Game.me.errand.is_empty() else Vector3.ZERO
		if drawn.z > 0.0: # what he's marked on it, all at once
			opened = true
			k = drawn.z
			mid = Vector2.ZERO
			mid = paper.get_center() - spot(drawn.x, drawn.y)
		elif not opened and paper.size.x > 1.0: _open_at(paper, me)
		mid += look
	quad(Rect2(place.x0, place.z0, w, d), Color("dccfae"))
	if place.key == "bk_woods": Back.sketch(self) # only what he's walked on
	for q: Array in _roads(): quad(q[0], q[1])
	for r: Dictionary in place.rooms:
		quad(Rect2(r.rect), Color("f4ecd8"))
	for r: Dictionary in place.rooms:
		edge(Rect2(r.rect), Color(ink, 0.45), 1.5)
	for h: String in place.houses:
		if all: quad(Rect2(place.houses[h].rect), Color(ink, 0.5))
		else: edge(Rect2(place.houses[h].rect), ink, 3.0)
	for id: String in place.folk if not all else {}: # everyone he knows the name of
		if not Life.WHO.has(id) and not WeeHours.away(place.folk[id]):
			var f: Vector3 = place.folk[id].position
			sheet.draw_circle(spot(f.x, f.z), 4, Color("5a7a4a"))
	Hum.sketch(self)
	var street := Trouble.spot() if place == Game.me.place else []
	var st := Game.me.story
	var me := Game.me.norb.position
	var here := spot(me.x, me.z)
	var c := _aim() # what the arrow's on
	var to := Game.me.norb.facing() # which way he's looking
	var ahead := (spot(me.x + to.x, me.z + to.z) - here).normalized()
	var me_at := Vector2(16, -10) if ahead.x < 0.1 or ahead.y > 0.3 else Vector2(-46, -10) # on the side he isn't facing
	var flags := [] # these go on last, and on top
	if not street.is_empty(): flags.append([street[0], Color("d8860a"), street[1] if not all else ""])
	if sel > 0: flags.append([st.target(open_[sel][1]), Color("b86a10"), "THIS ONE"])
	if c != st.goal_id() and not _same_edge(st.goal_id(), c): flags.append([st.target(st.goal_id()), Color("a83028"), "STORY" if not all else ""])
	if sel == 0 or not _same_edge(open_[sel][1], c): flags.append([st.target(c), Color("2a7a4a"), "GO HERE" if Track.bound() == place.key else "THIS WAY"])
	flags = flags.filter(func(f: Array) -> bool: return f[0] != null)
	taken = [Rect2(here - Vector2(14, 14), Vector2(28, 28)), Rect2(here + me_at + Vector2(-3, -21), Vector2(38, 26))]
	taken.append(Rect2(0, sheet.size.y - 46, 190, 46)) # and these have the bottom corners
	taken.append(Rect2(0 if all else sheet.size.x - 330, sheet.size.y - 40, 330, 40))
	if place.key == "pudding": _names(ink)
	_compass(ink)
	_beside.clear()
	for f: Array in flags: taken.append(Rect2(on_paper(spot(f[0].x, f[0].z)) - Vector2(17, 17), Vector2(34, 34)))
	var dots := _dots(st)
	_specks.assign(dots.map(func(at: Vector2) -> Rect2: return Rect2(at - Vector2(9, 9), Vector2(18, 18))))
	for f: Array in flags: _find_room(f[0], f[2])
	for n: Array in written(place.key) if not all else Streets.parts():
		var s: String = n[2]
		var q := spot(n[0], n[1])
		var wide := Kit.hand.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
		q.x -= wide / 2
		if q.x + wide > 40 and q.x < sheet.size.x - 40: # don't write off the edge of the paper
			q.x = clampf(q.x, 8, maxf(8.0, sheet.size.x - wide - 8))
		if q.x + wide < 0 or q.x > sheet.size.x or q.y < 14 or q.y > sheet.size.y - 4: continue # not half a name, along the edge
		q = room_for(q, wide)
		if q == Vector2.INF: continue
		sheet.draw_rect(Rect2(q + Vector2(-3, -16) * _grown(), Vector2(wide + 6, 21 * _grown())), Color("e8dcc0", 0.75))
		sheet.draw_string(Kit.hand, q, s, HORIZONTAL_ALIGNMENT_LEFT, -1, 21, ink)
	if place.key == "pudding":
		Sides.sketch(self) # what he's marked on it for a mission
		Pointed.sketch(self)
		Wayside.sketch(self) # and what somebody's told him about
	_others(st, dots)
	for i in flags.size():
		if i == 0 and not street.is_empty() or not Otherwise.lost(Game.me): _ring(flags[i][0], flags[i][1], flags[i][2])
	var q := here
	var r := 11.0 + sin(t * 5.0) * 2.0
	sheet.draw_line(q + Vector2(-r, -r), q + Vector2(r, r), Color("1a1a1e"), 5)
	sheet.draw_line(q + Vector2(r, -r), q + Vector2(-r, r), Color("1a1a1e"), 5)
	q += ahead * 27.0
	sheet.draw_colored_polygon(PackedVector2Array([q + ahead * 9, q - ahead * 6 + ahead.orthogonal() * 9, q - ahead * 6 - ahead.orthogonal() * 9]), Color("1a1a1e"))
	q = here
	if place.w + place.d > 110 and not all: # it goes on past the edge of the paper
		var way := "%s Look around    %s Reset view" % [Controls.key("move"), Controls.key("lecture")]
		var long := Kit.ui.get_string_size(way, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x + 22
		sheet.draw_rect(Rect2(8, sheet.size.y - 42, long, 34), Color(0.05, 0.05, 0.06, 0.88))
		sheet.draw_string(Kit.ui, Vector2(18, sheet.size.y - 18), way, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, UI.TEXT)
	scrap(q + me_at, "ME", 26, Color("1a1a1e"))


## What the streets are called, written along them, or past the end of them on the page with all of town.
func _names(ink: Color) -> void:
	var over := (spot(1, 0) - spot(0, 0)).angle()
	var up := (spot(0, -1) - spot(0, 0)).angle()
	if page == 2 or k < 2.5: # too small to write along every block
		for n: Array in Streets.ends():
			var long := Kit.hand.get_string_size(n[2], HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x
			var at := spot(n[0], n[1])
			var way := Vector2.from_angle(up if n[3] else over) * long * (-1 if n[3] else 1)
			var paper := Rect2(Vector2.ZERO, sheet.size).grow(-10.0)
			at += (at + way).clamp(paper.position, paper.end) - (at + way) # all of it's on the paper
			for i in 5: taken.append(Rect2(at + way * (i / 4.0) - Vector2(8, 7), Vector2(16, 14)))
			sheet.draw_set_transform(at, up if n[3] else over)
			sheet.draw_string(Kit.hand, Vector2(-long if n[3] else 0.0, 5), n[2], HORIZONTAL_ALIGNMENT_LEFT, -1, 16, ink)
		sheet.draw_set_transform(Vector2.ZERO)
		return
	for n: Array in Streets.names():
		var at := spot(n[0], n[1])
		if not Rect2(Vector2.ZERO, sheet.size).grow(60).has_point(at): continue
		var wide := Kit.hand.get_string_size(n[2], HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x
		sheet.draw_set_transform(at, up if n[3] else over)
		sheet.draw_string(Kit.hand, Vector2(-wide / 2, 7), n[2], HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color(ink, 0.9))
		sheet.draw_set_transform(Vector2.ZERO)
		for i in 5: taken.append(Rect2(at + Vector2.from_angle(up if n[3] else over) * wide * (i / 4.0 - 0.5) * 0.9 - Vector2(9, 8), Vector2(18, 16)))


## Where there's a dot for everything else he could be getting on with here.
func _dots(st: Story) -> Array[Vector2]:
	var l: Array[Vector2] = []
	if not st.cases_open() or Otherwise.lost(Game.me): return l
	for i in range(1, open_.size()):
		var a: Variant = st.target(open_[i][1])
		if a == null or i == sel or open_[i][0] == Track.STORY: continue # that has a ring of its own
		l.append(spot(a.x, a.z))
	return l


func _others(st: Story, dots: Array[Vector2]) -> void:
	if not st.cases_open() or Otherwise.lost(Game.me) or open_.size() < 2: return
	for d in dots:
		sheet.draw_circle(d, 8 if page == 0 else 5, Color("e8dcc0"))
		sheet.draw_circle(d, 6 if page == 0 else 4, Color("c87818"))
	var words := "%s See what else is open" % Controls.key("bag")
	var long := Kit.ui.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x
	var o := Vector2(sheet.size.x - long - 18 if page == 0 else 38.0, sheet.size.y - 18)
	sheet.draw_rect(Rect2(o + Vector2(-30, -24), Vector2(long + 40, 34)), Color(0.05, 0.05, 0.06, 0.88))
	sheet.draw_circle(o + Vector2(-14, -7), 6, Color("e8982a"))
	sheet.draw_string(Kit.ui, o, words, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, UI.TEXT)


## The open cases with the next bit in this place, besides the one he's tracking.
static func here_too() -> Array:
	var l: Array = []
	for c: Dictionary in Cases.LIST:
		if c.id != G.follow and Cases.is_open(c.id) and Track.where(c.id) == Game.me.place.key and Game.me.story.case_wait(c.id) == "": l.append(c.id)
	return l


## People say "south of the lake", so here's which way that is. North is up and to the right, the way he folds it.
func _compass(ink: Color) -> void:
	var o := Vector2(sheet.size.x - 46, 50)
	var up := (spot(0, -1) - spot(0, 0)).normalized()
	var over := (spot(1, 0) - spot(0, 0)).normalized()
	taken.append(Rect2(o - Vector2(46, 46), Vector2(92, 92)))
	sheet.draw_circle(o, 42, Color("e8dcc0", 0.9))
	sheet.draw_line(o - over * 20, o + over * 20, Color(ink, 0.6), 2, true)
	sheet.draw_line(o - up * 20, o + up * 20, ink, 3, true)
	sheet.draw_colored_polygon(PackedVector2Array([o + up * 26, o + up * 15 + up.orthogonal() * 6, o + up * 15 - up.orthogonal() * 6]), ink)
	for l: Array in [["N", up], ["S", -up], ["E", over], ["W", -over]]:
		var at: Vector2 = o + l[1] * 33 + Vector2(-Kit.hand.get_string_size(l[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 19).x / 2, 6)
		sheet.draw_string(Kit.hand, at, l[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 19, ink)


var taken: Array = [] # where there's writing already
var _specks: Array[Rect2] = [] # and the dots, which a name only covers if there's nowhere else for it


static func _grown() -> float: return Kit.grown(Kit.hand)


## Where else a name can go, across and in lines down, nearest first: far from its own house it'd be on somebody else's.
const NUDGES: Array[Vector2] = [Vector2(0, 0), Vector2(18, 0), Vector2(-18, 0), Vector2(0, -0.5), Vector2(0, 0.5), Vector2(36, 0), Vector2(-36, 0), Vector2(26, -0.5),
	Vector2(-26, -0.5), Vector2(26, 0.5), Vector2(-26, 0.5), Vector2(0, -1), Vector2(0, 1), Vector2(54, 0), Vector2(-54, 0), Vector2(0, -2), Vector2(0, 2), Vector2(0, -3)]


## The nearest clear bit of paper to write on, if there is one.
func room_for(q: Vector2, wide: float) -> Vector2:
	var big := _grown()
	for full: Array in [taken + _specks, taken] if page == 0 else [taken + _specks]:
		for by in NUDGES:
			var to := by * Vector2(1, 23.0 * big)
			var r := Rect2(q + to + Vector2(-3, -16 * big), Vector2(wide + 6, 21 * big))
			if (page != 2 or r.position.y > 6.0) and not full.any(func(o: Rect2) -> bool: return o.intersects(r)):
				taken.append(r)
				return q + to
	return Vector2.INF # there isn't any


## What the green one's round.
func _aim() -> String:
	var st := Game.me.story
	var c: String = Game.me._errand_id()
	if c == "": c = st.case_id()
	return c if c != "" or on_case() else st.goal_id() # some cases only say what to look for


## It's opened so that where he's going is on it, as long as he still is too.
var opened := false
var drawn := Vector3.ZERO # or on what he's drawn, for a mission: the middle of it, and how big

func _open_at(paper: Rect2, me: Vector3) -> void:
	opened = true
	var a: Variant = Game.me.story.target(open_[sel][1] if sel < open_.size() else _aim())
	if a == null or Otherwise.lost(Game.me): return
	if sel > 0: # he's asked to see that one, wherever he is himself
		look = paper.get_center() - spot(a.x, a.z)
		return
	var room := paper.grow(-60).grow_individual(0, 0, 0, -20)
	var to := spot(a.x, a.z)
	var here := spot(me.x, me.z)
	var by := to.clamp(room.position, room.end) - to
	look = (here + by).clamp(room.position, room.end) - here


## Where on the paper that goes: right there, or at the edge that's nearest, when he hasn't looked that far.
func on_paper(q: Vector2) -> Vector2: return q.clamp(Vector2(24, 24), sheet.size - Vector2(24, 64)) if sheet.size.x > 100.0 and not Rect2(10, 10, sheet.size.x - 20, sheet.size.y - 56).has_point(q) else q


## Two of them off the same side of the paper, one on top of the other.
func _same_edge(a: String, b: String) -> bool:
	var x: Variant = Game.me.story.target(a)
	var y: Variant = Game.me.story.target(b)
	if x == null or y == null: return false
	var p := spot(x.x, x.z)
	var q := spot(y.x, y.z)
	return on_paper(p) != p and on_paper(q) != q and on_paper(p).distance_to(on_paper(q)) < 90.0


## Words on a scrap of paper of their own, so that whatever's under them doesn't run into them.
func scrap(at: Vector2, words: String, px: int, c: Color) -> void:
	var wide := Kit.hand.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
	sheet.draw_rect(Rect2(at + Vector2(-3, -px * 0.78), Vector2(wide + 6, px)), Color("e8dcc0", 0.85))
	sheet.draw_string(Kit.hand, at, words, HORIZONTAL_ALIGNMENT_LEFT, -1, px, c)


var _beside := {} # what a mark says -> where that goes, from the middle of its ring


## The words go on whichever side of a mark has the least on it already: names of streets, other marks, and him.
func _find_room(a: Vector3, words: String) -> void:
	if words == "": return
	var q := on_paper(spot(a.x, a.z))
	var wide := Kit.hand.get_string_size("THIS WAY" if q != spot(a.x, a.z) else words, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x
	var paper := Rect2(Vector2.ZERO, sheet.size)
	var least := INF
	var best := Rect2()
	for o: Vector2 in [Vector2(20, 20), Vector2(-20 - wide, 20), Vector2(20, -6), Vector2(-20 - wide, -6), Vector2(-wide / 2, 42), Vector2(-wide / 2, -25)]:
		var r := Rect2(q + o + Vector2(-3, -19), Vector2(wide + 6, 24))
		if not paper.encloses(r): continue
		var under := 0.0
		for w: Rect2 in taken: under += r.intersection(w).get_area()
		if under >= least: continue
		least = under
		best = r
		_beside[words] = o
	if least < INF: taken.append(best)


func _ring(a: Vector3, c: Color, words: String) -> void:
	var to := spot(a.x, a.z)
	var q := on_paper(to)
	var at: Vector2 = _beside.get(words, Vector2(20, 20))
	if q != to and page == 0 and drawn.z > 0.0 and look == Vector2.ZERO: return # it's what he's drawn that matters, till he looks around
	if q == to: sheet.draw_arc(q, 15 + sin(t * 4.0) * 2, 0, TAU, 24, c, 4)
	else: # off the edge of the paper, that way
		var d := (to - q).normalized()
		var tip := q + d * (12.0 + sin(t * 4.0) * 3.0)
		sheet.draw_colored_polygon(PackedVector2Array([tip, tip - d * 26 + d.orthogonal() * 13, tip - d * 26 - d.orthogonal() * 13]), c)
		words = words.replace("GO HERE", "THIS WAY").replace("GOES HERE", "THIS WAY")
	if words != "": scrap(q + at, words, 24, c)


func _everywhere(ink: Color) -> void:
	var o := area.position
	var at := {}
	for p: Array in WORLD: at[p[0]] = o + p[2]
	for l: Array in [["basement", "pudding"], ["basement", "under"], ["pudding", "farm"], ["pudding", "bk_woods"], ["pudding", "east"], ["east", "mall"], ["pudding", "hill"], ["east", "lake"], ["east", "fair"], ["pudding", "school"], ["pudding", "home"], ["home", "con"], ["home", "moon"]]:
		if known(l[0]) and known(l[1]):
			var a: Vector2 = at[l[0]]
			var b: Vector2 = at[l[1]]
			for i in range(0, int(a.distance_to(b)), 14):
				draw_line(a.move_toward(b, i), a.move_toward(b, minf(i + 8, a.distance_to(b))), Color(ink, 0.6), 3)
	var open := {}
	for c: Dictionary in Cases.LIST:
		var n := Cases.next(c.id)
		if not n.is_empty() and G.did("files"):
			var w: String = n.get("place", "pudding")
			if ":" in (n.at as String): w = (n.at as String).get_slice(":", 0)
			open[w] = open.get(w, []) + [c.title]
	for i in WORLD.size():
		var p: Array = WORLD[i]
		var q: Vector2 = o + p[2]
		if not known(p[0]):
			middle(q, "?", 30, Color(ink, 0.35), Kit.hand)
			continue
		draw_circle(q, 24 if i == at_ else 19, ink)
		draw_circle(q, 20 if i == at_ else 16, Color("f4ecd8"))
		if place.key == p[0]:
			draw_line(q + Vector2(-9, -9), q + Vector2(9, 9), Color("a83028"), 5)
			draw_line(q + Vector2(9, -9), q + Vector2(-9, 9), Color("a83028"), 5)
		elif open.has(p[0]):
			middle(q + Vector2(0, 8), str(open[p[0]].size()), 24, Color("a83028"), Kit.bold)
		if Track.bound() == p[0] and place.key != p[0]:
			draw_arc(q, 29 + sin(t * 4.0) * 2, 0, TAU, 28, Color("2a7a4a"), 4)
			middle(q + Vector2(0, -36), "GO HERE", 22, Color("2a7a4a"), Kit.hand)
		middle(q + Vector2(0, 42), p[1], 22, ink, Kit.hand)
	var me: Array = WORLD[at_]
	var box := Rect2(o + Vector2(180, 70), Vector2(330, 98)) # the one corner with nothing on it
	draw_rect(box, Color("f4ecd8"))
	draw_rect(box, ink, false, 2)
	text(box.position + Vector2(12, 26), me[1], 23, ink, Kit.bold)
	text(box.position + Vector2(12, 48), me[3], 18, ink)
	var l: Array = open.get(me[0], [])
	if G.follow != "" and Track.where(G.follow) == me[0] and Track.title(G.follow) in l: # what he's tracking comes first
		l.erase(Track.title(G.follow))
		l.push_front(Track.title(G.follow))
	draw_multiline_string(Kit.ui, box.position + Vector2(12, 69), "Nothing open here. Suspicious." if l.is_empty() else "Open: " + ", ".join(l.slice(0, 2)) + (" and %d more" % (l.size() - 2) if l.size() > 2 else ""), HORIZONTAL_ALIGNMENT_LEFT, 310, 17, 2, Color("a83028"))

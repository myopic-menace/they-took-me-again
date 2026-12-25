class_name Atlas
extends Mini
## The map he has drawn himself, on the back of a diner place mat. One page for where he is, and one for everywhere.

## What he has written on it. [x, z, words]
const NOTES := {
	"pudding": [[14, 22.5, "HOME BASE"], [31, 23, "Mrs. H. (watching)"], [45, 26, "Steve (REGULAR??)"], [68, 23.5, "Library"], [82, 24, "Sheriff"], [96.5, 24, "Square"], [110, 24, "Circuit Barn"], [15, 51.5, "The Comet (MY BOOTH)"], [33, 51.5, "Gulp 'n' Go"], [71, 51.5, "Pudding Lanes"], [108, 49.5, "Bingo (SHUT. WHY.)"], [84, 41, "Maple Street"], [90, 69.5, "Gravy Boulevard"], [60, 74.5, "here be trees"]],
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
	"ohioland": [[9, 30, "way in"], [20, 16, "Traffic. For FUN."], [34, 20, "a LINE"], [20, 42, "Lawn. Don't touch."], [35, 37, "\"food\""], [62, 43, "Stage"], [49, 17, "MY ROOM"]],
	"court": [[14, 22, "Sign the book"], [14, 14, "Lost things"], [14, 7, "JAIL"], [30, 14, "JUSTICE"], [26, 7, "The judge"], [36, 7, "Evidence"], [44, 15, "Justice snacks"], [44, 7, "Jury. 12 bowls."]],
	"bunker": [[6, 15, "Way out"], [15, 8, "Reception"], [28, 6, "\"NO.\""], [41, 7, "NOT aliens (sure)"], [13, 21, "Coats"], [22, 21, "Coffee. Beige."], [32, 21, "GAS"], [44, 21, "Reading room"]],
	"lanes89": [[13, 5, "Lanes"], [28, 5, "PARTY"], [28, 15, "Shoes"], [24, 27, "Cars (OLD)"]],
	"basement": [[3, 1, "Rig"], [3, 10, "Bed"], [9, 3, "Up"], [12.5, 0.6, "Mom's side"]],
}


static func notes(which: String) -> Array:
	if which == "bk_woods": return Back.notes() + Bike.notes(which) # as he finds them
	if which == "pudding": return NOTES[which] + Streets.notes() + Bike.notes(which)
	var l: Array = NOTES.get(which, Extras.table("PLACES").get(which, {}).get("notes", []))
	return l if l.is_empty() else l + Bike.notes(which)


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


func auto() -> void:
	end()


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
	elif e.is_action_pressed("g_back") or e.is_action_pressed("g_map") or e.is_action_pressed("g_use"):
		end()
	else:
		return
	get_viewport().set_input_as_handled()


func step(dt: float) -> void:
	sheet.visible = page != 1
	sheet.position = area.position + Vector2(20, 66)
	sheet.size = Vector2(840, 416)
	if page == 2: sheet.queue_redraw()
	if page == 0:
		look = (look - Controls.stick() * dt * 420.0).limit_length(maxf(700.0, (place.w + place.d) * k * 0.6))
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
	return {"basement": true, "pudding": true, "under": G.did("case_knock") or int(G.cases.get("knock", 0)) != 0, "farm": s.at_least("cows_look"), "east": s.at_least("busride"), "mall": G.chapter >= 4, "hill": G.chapter >= 4, "lake": G.chapter >= 4, "fair": G.chapter >= 4,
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
			if p != was:
				if was in [7, 19]: l.append([Rect2(place.x0 + from, place.z0 + z, x - from, 2), Color("b8ac92") if was == 7 else Color("9ab8c8")])
				from = x
				was = p
	place.set_meta("map_roads", l)
	return l


func edge(r: Rect2, c: Color, w: float) -> void:
	sheet.draw_polyline(PackedVector2Array([spot(r.position.x, r.position.y), spot(r.end.x, r.position.y), spot(r.end.x, r.end.y), spot(r.position.x, r.end.y), spot(r.position.x, r.position.y)]), c, w)


func _draw() -> void:
	frame("NORB'S MAP: " + (["RIGHT HERE", "EVERYWHERE", "ALL OF TOWN"][page]), "")
	out_at("%s%s Turn it over     %s Fold it, badly" % [Controls.key("prev"), Controls.key("next"), Controls.key("back")])
	var paper := Rect2(area.position + Vector2(20, 54), Vector2(840, 440))
	draw_rect(paper, Color("e8dcc0"))
	for i in 22: # a scalloped place mat
		draw_circle(paper.position + Vector2(i * 40, 0), 12, Color("121416"))
		draw_circle(paper.position + Vector2(i * 40, 440), 12, Color("121416"))
	draw_circle(paper.position + Vector2(742, 366), 40, Color("c8a878", 0.35)) # coffee
	draw_circle(paper.position + Vector2(742, 366), 33, Color("e8dcc0"))
	var ink := Color("3a3f6a")
	if page == 1:
		_everywhere(ink)


func _here() -> void:
	var paper := Rect2(Vector2.ZERO, sheet.size)
	var ink := Color("3a3f6a")
	var w := float(place.w)
	var d := float(place.d)
	var all := page == 2
	var long_ := w + d if all else minf(w + d, 200.0) # a big town isn't drawn any smaller, but for the page with all of it on
	k = minf(paper.size.x * 0.94 / long_, paper.size.y * 0.9 / (long_ * 0.58))
	mid = Vector2(paper.get_center().x - (w - d) * k * 0.5, paper.get_center().y - (w + d) * k * 0.29)
	if all: mid = paper.get_center() - spot(place.x0 + w / 2, place.z0 + d / 2) + mid
	elif w + d > 110: # too big for the paper, so it's folded round where he is
		k *= 1.75
		var me := Game.me.norb.position
		mid = Vector2.ZERO
		mid = paper.get_center() - spot(lerpf(place.x0 + w / 2, me.x, 0.8 if w + d < 200.0 else 1.0), lerpf(place.z0 + d / 2, me.z, 0.8 if w + d < 200.0 else 1.0))
		if not opened and paper.size.x > 1.0: _open_at(paper, me)
		var drawn := Sides.frame() if place.key == "pudding" else Vector3.ZERO
		if drawn.z > 0.0: # what he's marked on it, all at once
			k = drawn.z
			mid = Vector2.ZERO
			mid = paper.get_center() - spot(drawn.x, drawn.y)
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
	var st := Game.me.story
	var me := Game.me.norb.position
	var here := spot(me.x, me.z)
	var c := _aim() # what the arrow's on
	taken = [Rect2(here + Vector2(-14, -32), Vector2(58, 46))] # these three go on last, and on top
	for id: String in [st.goal_id(), c]:
		var a: Variant = st.target(id) if id != "" else null
		if a != null:
			var o := on_paper(spot(a.x, a.z))
			var long := 110.0
			taken.append(Rect2(o + Vector2(-17 if o.x + long < sheet.size.x else 17 - long, -17), Vector2(long, 42)))
	taken.append(Rect2(0, sheet.size.y - 46, 190, 46)) # and these have the bottom corners
	taken.append(Rect2(sheet.size.x - 330, sheet.size.y - 40, 330, 40))
	_compass(ink)
	for n: Array in notes(place.key) if not all else Streets.parts():
		var s: String = n[2]
		var q := spot(n[0], n[1])
		var wide := Kit.hand.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
		q.x -= wide / 2
		if q.x + wide > 40 and q.x < sheet.size.x - 40: # don't write off the edge of the paper
			q.x = clampf(q.x, 8, maxf(8.0, sheet.size.x - wide - 8))
		q = room_for(q, wide)
		sheet.draw_rect(Rect2(q + Vector2(-3, -16), Vector2(wide + 6, 21)), Color("e8dcc0", 0.75))
		sheet.draw_string(Kit.hand, q, s, HORIZONTAL_ALIGNMENT_LEFT, -1, 21, ink)
	if place.key == "pudding": Sides.sketch(self) # what he's marked on it for a mission
	_others(st)
	if c != st.goal_id(): _flag(st.goal_id(), Color("a83028"), "STORY")
	_flag(c, Color("2a7a4a"), "GO HERE" if Track.bound() == place.key else "THIS WAY")
	var q := here
	var r := 11.0 + sin(t * 5.0) * 2.0
	sheet.draw_line(q + Vector2(-r, -r), q + Vector2(r, r), Color("1a1a1e"), 5)
	sheet.draw_line(q + Vector2(r, -r), q + Vector2(-r, r), Color("1a1a1e"), 5)
	if place.w + place.d > 110 and not all: # it goes on past the edge of the paper
		var way := "%s Look around" % Controls.key("move")
		var long := Kit.ui.get_string_size(way, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x + 22
		sheet.draw_rect(Rect2(8, sheet.size.y - 42, long, 34), Color(0.05, 0.05, 0.06, 0.88))
		sheet.draw_string(Kit.ui, Vector2(18, sheet.size.y - 18), way, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, UI.TEXT)
	sheet.draw_string(Kit.hand, q + Vector2(14, -8), "ME", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color("1a1a1e"))


## A dot for everything else he could be getting on with here.
func _others(st: Story) -> void:
	if not st.cases_open() or Otherwise.lost(Game.me): return
	var n := 0
	for id: String in here_too():
		var a: Variant = st.target(str(Cases.next(id).at).get_slice(":", str(Cases.next(id).at).count(":")))
		if a == null: continue
		n += 1
		sheet.draw_circle(spot(a.x, a.z), 8 if page == 0 else 5, Color("e8dcc0"))
		sheet.draw_circle(spot(a.x, a.z), 6 if page == 0 else 4, Color("c87818"))
	if n == 0: return
	var words := "something else that's open"
	var long := Kit.hand.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
	var o := Vector2(sheet.size.x - long - 14, sheet.size.y - 12)
	sheet.draw_rect(Rect2(o + Vector2(-26, -20), Vector2(long + 34, 28)), Color("e8dcc0", 0.92))
	sheet.draw_circle(o + Vector2(-12, -6), 6, Color("c87818"))
	sheet.draw_string(Kit.hand, o, words, HORIZONTAL_ALIGNMENT_LEFT, -1, 21, Color("3a3f6a"))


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


## The nearest clear bit of paper to write on, a line up or down.
func room_for(q: Vector2, wide: float) -> Vector2:
	for dy: float in [0.0, -23.0, 23.0, -46.0, 46.0, -69.0]:
		var r := Rect2(q + Vector2(-3, -16 + dy), Vector2(wide + 6, 21))
		if not taken.any(func(o: Rect2) -> bool: return o.intersects(r)):
			taken.append(r)
			return q + Vector2(0, dy)
	return q


## What the green one's round.
func _aim() -> String:
	var st := Game.me.story
	var c: String = Game.me._errand_id()
	if c == "": c = st.case_id()
	return c if c != "" else st.goal_id()


## It's opened so that where he's going is on it, as long as he still is too.
var opened := false

func _open_at(paper: Rect2, me: Vector3) -> void:
	opened = true
	var a: Variant = Game.me.story.target(_aim())
	if a == null or Otherwise.lost(Game.me): return
	var room := paper.grow(-60).grow_individual(0, 0, 0, -20)
	var to := spot(a.x, a.z)
	var here := spot(me.x, me.z)
	var by := to.clamp(room.position, room.end) - to
	look = (here + by).clamp(room.position, room.end) - here


## Where on the paper that goes: right there, or at the edge that's nearest, when he hasn't looked that far.
func on_paper(q: Vector2) -> Vector2: return q.clamp(Vector2(24, 24), sheet.size - Vector2(24, 64)) if sheet.size.x > 100.0 and not Rect2(Vector2.ZERO, sheet.size).grow(-10).has_point(q) else q


func _flag(id: String, c: Color, words: String) -> void:
	if Otherwise.lost(Game.me): return
	var a: Variant = Game.me.story.target(id)
	if a == null:
		return
	var to := spot(a.x, a.z)
	var q := on_paper(to)
	if q == to: sheet.draw_arc(q, 15 + sin(t * 4.0) * 2, 0, TAU, 24, c, 4)
	else: # off the edge of the paper, that way
		var d := (to - q).normalized()
		var tip := q + d * (12.0 + sin(t * 4.0) * 3.0)
		sheet.draw_colored_polygon(PackedVector2Array([tip, tip - d * 26 + d.orthogonal() * 13, tip - d * 26 - d.orthogonal() * 13]), c)
		words = words.replace("GO HERE", "THIS WAY")
	var wide := Kit.hand.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x
	sheet.draw_string(Kit.hand, q + Vector2(18 if q.x + 26 + wide < sheet.size.x else -18 - wide, 20), words, HORIZONTAL_ALIGNMENT_LEFT, -1, 24, c)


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

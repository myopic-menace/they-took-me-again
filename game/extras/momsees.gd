class_name MomSees
extends RefCounted
## What Mom's noticed: what he's got on, what he's done to the bicycle, and what's on The Board when she's down there with the laundry.
## Everything's said once, and only about what's really there. When there's something, she calls him over as he goes by.
##
## A row is [what it's about, how much of it, the words]. What it's about is asked in is_so(). For "wears" it's the second thing she says about
## an outfit (the first is Disguise.MOM), so he has to have it on. It reads what other files have saved, never the files, so any can be missing.
##
## Extras.box("momsees"): since {row: when it was first so}, said {row: 1}, last, called (the row she's called him over for), home (she's brought the bicycle back)

const SEES := {
	"hv": ["wears", "hv", [["Mom", "I sewed a name in that vest, hon. In case you lose it."], ["Norb", "It's a DISGUISE, Mother. It can't have my name in it."], ["Mom", "It says Dave."]]],
	"st": ["wears", "st", [["Mom", "The store called. They wanted to know when you're on next."], ["Norb", "I don't WORK there."], ["Mom", "I said Tuesday."]]],
	"dl": ["wears", "dl", [["Mom", "You left that parcel on my stairs, hon."], ["Norb", "It's part of the outfit."], ["Mom", "I know. I signed for it."]]],
	"tr": ["wears", "tr", [["Mom", "Did you have a nice time, sweetie?"], ["Norb", "I haven't BEEN anywhere. It's a disguise."], ["Mom", "Well, you needed it. You look rested."]]],
	"gu": ["wears", "gu", [["Mom", "I left the back door open last night."], ["Norb", "WHY?"], ["Mom", "Well, we've got a guard now."]]],
	"sc": ["wears", "sc", [["Mom", "Ida wants to know if you do knees."], ["Norb", "I don't do ANYTHING, Mother. It's a coat."], ["Mom", "That's what her last one said. She'd like Thursday."]]],
	"bw": ["wears", "bw", [["Mom", "Ida saw a ghost in our yard."], ["Norb", "That was me. It's a BEE suit."], ["Mom", "I know, hon. I told her he's family."]]],
	"tx": ["wears", "tx", [["Mom", "Go out and come in again, hon."], ["Norb", "Why?"], ["Mom", "Ida was looking for her glasses."]]],

	"home": ["home", 1, [["Mom", "I found your bicycle, hon. It was clear across town."], ["Norb", "You CARRIED it?"], ["Mom", "I rode it. I went the long way."]]],
	"paint": ["paint", "", [["Mom", "You've painted the bicycle."], ["Norb", "Now nobody'll know whose it is."], ["Mom", "I know. I wrote our number on the seat."]]],
	"horn": ["part", "bi_horn", [["Mom", "Was there a goose out front, hon?"], ["Norb", "That was my horn."], ["Mom", "Oh. I threw it some bread."]]],
	"stream": ["part", "bi_stream", [["Mom", "I love the ribbons."], ["Norb", "They're instruments. They measure the wind."], ["Mom", "Which way's it going?"], ["Norb", "Backward. Every time."]]],
	"cards": ["part", "bi_cards", [["Mom", "I had the girls over, and they heard a motorcycle."], ["Norb", "That was me."], ["Mom", "I know, sweetie. I told them it was a motorcycle."]]],
	"lamp": ["part", "bi_lamp gb_lamp", [["Mom", "I like that light on your bicycle. I can see you coming."], ["Norb", "So can everybody."], ["Mom", "Well, I'm the only one who puts the soup on."]]],
	"basket": ["part", "gb_basket", [["Mom", "Oh, you got a basket!"], ["Norb", "It's for FREIGHT."], ["Mom", "Would it hold a quart of milk?"], ["Norb", "...Two percent, or whole?"]]],
	"gears": ["part", "gb_gears", [["Mom", "Has it still got brakes, now that it goes so fast?"], ["Norb", "It's got TWO kinds."], ["Mom", "What's the other kind?"], ["Norb", "The hedge."]]],
	"miles": ["miles", 6.0, [["Mom", "How far have you gone on that thing?"], ["Norb", "{miles} miles. I keep a log."], ["Mom", "You could've been halfway to Dayton, hon."], ["Norb", "I know. That's why I keep turning around."]]],

	"board1": ["board", 4, [["Mom", "I saw that board of yours when I did the laundry."], ["Norb", "That's classified."], ["Mom", "I know, hon. I only read the left side."]]],
	"board2": ["board", 10, [["Mom", "That red yarn on your board. Is that my good red?"], ["Norb", "It's EVIDENCE now."], ["Mom", "It was going to be a scarf."], ["Norb", "Whose?"], ["Mom", "Eat something, sweetie."]]],
	"board3": ["board", 18, [["Mom", "I straightened up the pictures on your board."], ["Norb", "They were crooked on purpose. It's how I'd know if somebody touched them."], ["Mom", "Did it work?"], ["Norb", "...It worked perfectly."]]],
	"board4": ["board", 27, [["Mom", "There was an empty spot in the middle of your board, hon."], ["Norb", "That's where the ANSWER goes."], ["Mom", "I put a coupon there. It's good till Friday."]]],
	"string": ["string", 3, [["Mom", "I had to duck under your yarn to get to the dryer."], ["Norb", "That's a CONSPIRACY, Mother."], ["Mom", "Could you conspire a little higher, hon?"]]],
	"you": ["you", "al_out", [["Mom", "I put a photo of you up on your board, hon. You'd left yourself out."], ["Norb", "I'm the investigator."], ["Mom", "Well, you were at every single one of them."]]],
}
## The one she puts up (wall.gd). It's her own copy, out of the album.
const PINS := {"ms_you": ["Norbert", "Mother's put me up. I'm not a suspect. ...It's a very good photo."]}
const CALLS := ["Norbert? Have you got a second, hon?", "Come here a minute, sweetie.", "Oh, Norbert. While I think of it."]
const FACTS := ["A disguise is ninety percent posture. The other ten percent is a clipboard.", "Geese honk so the ones at the back know where the front is. I honk for the SAME reason.",
	["pudding", "Yarn's the only thing you can use to connect two facts and then wear."]]

const LATER := 100.0 # it's never the first thing she says
const REST := 420.0
const NEAR := 4.5

static var _t := 0.0


static func box() -> Dictionary: return Extras.box("momsees")
static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]
static func miles() -> float: return float(Bike.box().get("m", 0.0)) / 1609.0


static func is_so(id: String) -> bool:
	var q: Array = SEES[id]
	match q[0]:
		"wears":
			var d := Extras.box("disguise")
			return d.get("on", "") == q[1] and d.get("met", {}).has("Mom_" + q[1])
		"home": return box().has("home")
		"paint": return Bike.built() and Bike.box().get("c", "red") != "red"
		"part": return Bike.built() and Array(q[1].split(" ")).any(func(k: String) -> bool: return Bike.own().has(k))
		"miles": return Bike.built() and miles() >= q[1]
		"string": return Extras.box("wall").get("tied", {}).values().any(func(l: Array) -> bool: return l.size() >= q[1])
		"you": return Extras.box("wall").get("on", false) and int(G.cases.get("ew_glass", 0)) < 0 and MomBook.tex(q[1]) != null
		"board": return Cases.closed() >= q[1]
	return false


static func rested() -> bool: return G.seconds >= float(box().get("last", -REST)) + REST


## What she'd bring up now, the longest there first, except that what he's got on can't wait.
static func due() -> String:
	if not rested(): return ""
	var best := ""
	var at := INF
	for id: String in SEES:
		if sub("said").has(id) or not is_so(id): continue
		if not sub("since").has(id): sub("since")[id] = G.seconds
		var t := float(sub("since")[id])
		if G.seconds < t + LATER: continue
		if SEES[id][0] == "wears": return id
		if t < at:
			at = t
			best = id
	return best


static func mom(g: Game) -> Person:
	var m: Variant = g.place.folk.get("Mom")
	return m if is_instance_valid(m) and m.visible and m.pose not in ["lie", "asleep"] and not m.has_meta("up_late") and not m.has_meta("sd_lim") else null


static func words(id: String) -> Array:
	return SEES[id][2].map(func(l: Array) -> Array: return [l[0], l[1].replace("{miles}", str(int(miles())))])


static func tick(g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0: return
	_t = 0.5
	if Bike.box().get("home", false): box()["home"] = 1
	if g.robot or g.busy > 0 or not YouDid.on(g) or Bike.on: return
	var id := due()
	var m := mom(g)
	if id == "" or m == null or box().get("called", "") == id or m.position.distance_to(g.norb.position) > NEAR: return
	box()["called"] = id
	g.face(m, g.norb)
	g.bark(CALLS[sub("said").size() % CALLS.size()], m)


static func hello(s: Story, who: String) -> bool:
	if who != "Mom" or not YouDid.on(s.g) or mom(s.g) == null: return false
	var id := due()
	if id == "": return false
	sub("said")[id] = 1
	box()["last"] = G.seconds
	s.g.face(s.g.place.folk[who], s.g.norb)
	if id == "you": _put_up()
	await s._case_talk(words(id))
	return true


static func _put_up() -> void:
	var up: Dictionary = Extras.box("wall").get_or_add("up", {})
	if up.has("ms_you"): return
	MomBook.tex(SEES.you[1]).get_image().save_png(Photos.path("ms_you")) # there's no thumb on hers
	up["ms_you"] = up.size() + 1


# ================================================================ the robot

static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED: Mom sees: " + w)
	var were := {}
	for k: String in ["momsees", "bike", "disguise", "wall", "album"]:
		were[k] = Extras.box(k).duplicate(true)
		Extras.box(k).clear()
	var closed := G.cases
	var at := G.seconds
	G.cases = {}
	G.hour = 11.0
	await g.go("pudding", "porch")
	g.norb.position = g.place.nearest_free((g.place.folk["Mom"] as Person).position + Vector3(0, 0, 1.2))
	await g.wait(0.5)
	if due() != "": bad.call("nothing's happened, and she's seen %s" % due())
	Bike.box().merge({"built": true, "c": "blue", "m": 1609.0 * 11.4, "home": true})
	for id: String in SEES: if SEES[id][0] == "part": Bike.own()[(SEES[id][1] as String).get_slice(" ", 0)] = 1
	Extras.box("disguise")["met"] = {}
	for q: Dictionary in Cases.LIST: G.cases[q.id] = -1
	G.cases["ew_glass"] = -1
	Extras.box("wall").merge({"on": true, "tied": {"ew_glass": ["ew_g1", "ew_g2", "ew_g3"]}})
	MomBook.sub("p")["al_out"] = 1
	MomBook._held[MomBook.path("al_out")] = ImageTexture.create_from_image(Image.create(100, 80, false, Image.FORMAT_RGB8))
	DirAccess.make_dir_recursive_absolute(Photos.dir())
	_t = 0.0
	tick(g, 1.0)
	Bike.box()["home"] = false
	due()
	if due() != "": bad.call("she's said it the moment she saw it")
	var n := 0
	for w: String in ["", "hv", "st", "dl", "tr", "gu", "sc", "bw", "tx", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""]:
		if w != "":
			Extras.box("disguise")["on"] = w
			G.seconds += REST
			if due() == w: bad.call("she's on the second thing about %s before the first" % w)
			Extras.box("disguise")["met"]["Mom_" + w] = 1
			due()
		G.seconds += REST + LATER
		var id := due()
		if w != "" and id != w: bad.call("he's got %s on, and she's talking about %s" % [w, id])
		if id == "": break
		for l: Array in words(id):
			if l[1].contains("{"): bad.call("a hole in " + l[1])
			if l[1].length() > 110: bad.call("%s goes on" % id)
		if not await hello(g.story, "Mom"): bad.call("she won't say %s" % id)
		if due() != "": bad.call("she doesn't stop")
		n += 1
	if n != SEES.size(): bad.call("%d said, out of %d" % [n, SEES.size()])
	if not Extras.box("wall").get("up", {}).has("ms_you") or not FileAccess.file_exists(Photos.path("ms_you")): bad.call("she never put him up")
	MomBook._held.erase(MomBook.path("al_out"))
	G.cases = closed
	G.seconds = at
	for k: String in were:
		Extras.box(k).clear()
		Extras.box(k).merge(were[k])
	print("ROBOT: Mom's noticed %d things" % n)

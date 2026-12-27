class_name SdInch
extends RefCounted
## Inches. The strip on Dot's door says he's four inches shorter than he is. So he goes and measures the rest of town, one end to the other.
## A long one: Maple Street, then three places in the west in any order, then the east side, then downtown, and home.
## SPOILERS: docs/spoilers/long-SPOILERS.md
##
## Sides.sub("sd_inch"): how far he's got, a key each, see step(). west {arnie, craig, field}: which of the three he's measured. named (she's told him the name).

const SIDE := {"id": "sd_inch", "n": 1.9, "long": true, "title": "Inches", "sticker": "idea",
	"lead": "I've been six foot since I was nineteen. The strip on Dot's door says I'm five foot eight. Somebody's got four of my inches.",
	"truth": "Nobody took them. The whole town's two inches short, and everybody's been standing up straight so nobody'd notice."}
const NAMES := {}
const FACTS := ["A foot was somebody's FOOT, once. Nobody ever says whose. I'd want to be told.", "Every ruler was measured with another ruler. You go back far enough, and there's just a man with his hands apart."]

const JAN := "Jogging Janice, at the field"
const TAPE := "Man With A Tape Measure, at the gate"
const GLAD := "Gladys, at the station"
const DALE := "Sheriff Buckley, on the steps"
const TAPE2 := "Man With A Tape Measure, on the steps"
const MAN := "Man With A Tape Measure"

const STRIP := [33.75, 61.12] # beside Dot's door, on the outside
const MARKS := [15.09, 32.14] # the kitchen's side of the door frame
const HOOPS := [-97.6, 34.2]
const GATE := [34.0, 3.4] # from the corner of the garden
const BENCH := [135.5, 26.0]
const MASTER := [134.6, 25.17]
const FAR := 45.0 # meters. Anybody who's come out for this is only there when he's near


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func been(k: String) -> bool: return sub().get("west", {}).has(k)
static func many() -> int: return sub().get("west", {}).size()
static func on(k: String) -> bool: return Sides.on(SIDE.id) and step() == k
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func light() -> bool: return G.hour >= 7.0 and G.hour < 19.5

## Where he's got to.
static func step() -> String:
	if not has("stick"): return "marks"
	if not has("strip"): return "strip"
	if many() < 3: return "west"
	if not has("sort"): return "sort"
	if not has("gate"): return "gate"
	if not has("fire"): return "fire"
	if not has("court"): return "court"
	return "home" if has("horse") else "store"


static func can(p: Place) -> bool:
	return p.key == "pudding" and ["cv_field", "cv_fire", "cv_court", "sh_hw_in"].all(func(k: String) -> bool: return p.spots.has(k)) and p.things.has("gulpdoor") and p.things.has("hs_ball_chart") and p.things.has("chart") and garden(p) != Vector2.INF


static func garden(p: Place) -> Vector2: return Parks.corner(p, "plot") if Parks.has_(p, "plot") else Vector2.INF


## What there is to point at: somebody, if they're out, or else the place.
static func point(l: Array) -> String:
	var p: Place = Game.me.place
	for id: String in l: if p.things.has(id): return id
	return l[-1]


static func note() -> Dictionary:
	match step():
		"marks": return {"hint": "I'm six foot at home. It's on the kitchen door frame, in Mother's writing. I'm going to go and stand by it.", "at": "sd_in_marks"}
		"strip": return {"hint": "I've got Mother's good yardstick. Now I'm going to measure the strip on DOT'S door.", "at": "sd_in_strip"}
		"west":
			var l: Array = []
			var at := ""
			for q: Array in [["craig", "Craig's basketball hoop, at the west end of Maple Street", ["sd_in_hoops"]], ["arnie", "Arnie's rubber band ball, on Syrup Street", ["@Arnie", "hs_ball_chart"]], ["field", "the football field, at the high school (by day)", ["@" + JAN, "cv_field_score"]]]:
				if been(q[0]): continue
				l.append(q[1])
				if at == "" or Game.me.norb != null and Game.me.place.things.has(at) and Game.me.place.things.has(point(q[2])) and _far(point(q[2])) < _far(at): at = point(q[2])
			return {"hint": "Three things in town have got their size WRITTEN on them. " + ". ".join(l.map(func(t: String) -> String: return t.left(1).to_upper() + t.substr(1))) + ".", "at": at}
		"sort": return {"hint": "I've got it all written down. I've only got to stand still for a minute and think."}
		"gate": return {"hint": "There's a man with a tape measure who gets pie. He's hanging a gate, at the community garden. That's Noodle Street, the far EAST end. (By day.)", "at": point(["@" + TAPE, "sd_in_gate"])}
		"fire": return {"hint": "One of his pies had a little fire hat in it. The fire station's on Biscuit Street, the far east end. (By day.)", "at": point(["@" + GLAD, "cv_fire_out"])}
		"court": return {"hint": "I've got eight paint sticks, for the Sheriff's heels. He's on the courthouse steps, on Gravy Boulevard. The east end. (By day.)", "at": point(["@" + DALE, "cv_court_out"])}
		"store": return {"hint": "The very first yardstick's on the wall at Grommet & Daughter. Maple Street, downtown." + ("" if Shops.open("hw") else " It opens at 7 AM."), "at": point(["@Birdie", "sh_hw_door"])}
	return {"hint": "So how tall am I? There's a door frame at home that's got some EXPLAINING to do.", "at": "sd_in_marks"}


static func _far(id: String) -> float: return Game.me.place.things[id].at.distance_to(Game.me.norb.position)


static func got() -> Array:
	var l: Array = ["The strip on Dot's door: I'm five foot eight. It came from CINCINNATI."]
	if has("stick"): l.append("The door frame at home: I'm six foot. Same as always.")
	if has("strip"): l.append("I measured the strip with Mother's yardstick. Its six foot is six foot four.")
	if been("arnie"): l.append("Arnie's ball: four foot, by the yardstick. A man from Florida said three foot nine. Arnie gave him a glass of water.")
	if been("craig"): l.append("Craig's two hoops: they both say ten foot. One's higher. He's only good on the OLD one.")
	if been("field"): l.append("The football field: a hundred yards, by the yardstick. Janice ran it in ten seconds. The Olympics asked what kind of WATCH she had.")
	if has("sort"): l.append("Everything from Pudding Falls is right. Everything from anywhere ELSE is too big. It isn't the things. It's the stick.")
	if has("gate"): l.append("The man with the tape measure isn't broken. Every yard in town is two inches short. Whenever he tells somebody, he gets a pie.")
	if has("fire"): l.append("Gladys: there was a meeting. There's somebody it would finish, if they heard.")
	if has("court"): l.append("On the back of the stick: \"COMPLIMENTS OF GROMMET & DAUGHTER.\" The whole town voted not to tell Birdie.")
	if has("horse"): l.append("Her dad cut two inches off the yardstick, so a horse wouldn't rock. She's always known. I'm NOT to tell them she knows.")
	if over(): l.append("Me: five foot nine. It's in Mother's writing. On both sides.")
	return l


# ================================================================ what's out there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not can(p): return
	if not p.things.has("sd_in_strip"):
		p.put("sd_in_strip", STRIP[0], STRIP[1], 0, {"pen": int(over())}, {"id": "sd_in_strip", "name": "A strip of numbers", "reach": 1.2, "free": true})
		p.things.sd_in_strip.at = Vector3(STRIP[0], 0, STRIP[1] + 0.6)
	if Sides.at(SIDE.id) == Sides.WAITING: return
	if not p.things.has("sd_in_marks"):
		p.put("sd_in_marks", MARKS[0], MARKS[1], 90, {}, {"id": "sd_in_marks", "name": "The door frame", "reach": 1.1, "free": true})
		p.things.sd_in_marks.at = Vector3(MARKS[0] + 0.7, 0, MARKS[1]) # where he stands, or there's wall in between
	if has("strip") and not p.things.has("sd_in_hoops"):
		p.put("sd_in_hoops", HOOPS[0], HOOPS[1], 0, {}, {"id": "sd_in_hoops", "name": "Craig's hoops", "reach": 2.2, "free": true})
	if not p.things.has("sd_in_gate"):
		var c := garden(p)
		p.put("sd_in_gate", c.x + GATE[0], c.y + GATE[1], 0, {"hung": int(has("horse"))}, {"id": "sd_in_gate", "name": "A gate", "reach": 1.5, "free": true})
	if not p.things.has("sd_in_master"):
		p.put("sd_in_master", MASTER[0], MASTER[1], 0, {}, {"id": "sd_in_master", "name": "The first yardstick", "reach": 1.2, "free": true})
		p.things.sd_in_master.at = Vector3(MASTER[0], 0, MASTER[1] + 0.6)
	if not p.things.has("sd_in_bench"): p.put("sd_in_bench", BENCH[0], BENCH[1], 0, {"mane": int(over()), "bare": int(has("horse"))}, {"id": "sd_in_bench", "name": "A workbench", "reach": 1.4, "free": true})
	_out(p)


## Who's come out for it, where, which way they're facing, and when.
static func _who(p: Place) -> Array:
	var c := garden(p)
	return [
		[JAN, "Jogging Janice", p.spots.cv_field, 0.0, on("west") and not been("field")],
		[TAPE, MAN, Vector3(c.x + GATE[0] + 1.5, 0, c.y + GATE[1] + 0.9), 320.0, on("gate")],
		[GLAD, "Gladys", p.spots.cv_fire, 0.0, on("fire")],
		[DALE, "Sheriff Buckley", p.spots.cv_court, 0.0, on("court")],
		[TAPE2, MAN, p.spots.cv_court + Vector3(2.0, 0, 0.5), 280.0, on("court")]]


static func _out(p: Place) -> void:
	if Game.me == null or Game.me.norb == null or Game.me.place != p: return
	if p.things.has("@Birdie") and on("store"): p.things["@Birdie"].reach = 2.4 # from the front of the counter, or it's the keys behind her that get the button
	for q: Array in _who(p):
		var d: float = Game.me.norb.position.distance_to(q[2])
		if not p.folk.has(q[0]) and q[4] and light() and d < FAR:
			var a := p.nearest_free(q[2])
			p.person(q[1], a.x, a.z, q[3], "stand", q[0])
			p.things["@" + q[0]].name = q[1]
		elif p.folk.has(q[0]) and (d > FAR + 10.0 or not q[4] and d > 22.0): p.drop(q[0])


static var _t := 0.0
static var _still := 0.0

static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 0.5 or g.place == null or g.norb == null: return
	_still = _still + _t if g.busy == 0 else 0.0
	_t = 0.0
	if g.place.key != "pudding" or G.hero != "Norb" or G.special != "" or Sides.at(SIDE.id) < Sides.ON or not g.place.things.has("sd_in_strip"): return
	_out(g.place)
	if on("sort") and _still > 2.0 and not Bike.on: # it was the last thing he did, and he hadn't got to the end of it
		_still = 0.0
		_sort(g)


static func verb(id: String) -> String:
	return {"sd_in_strip": "Look at the numbers", "sd_in_marks": "Look at the marks", "sd_in_hoops": "Look up", "sd_in_gate": "Look at the gate", "sd_in_master": "Look at it", "sd_in_bench": "Look at the bench"}.get(id, "")


static func wants(id: String) -> bool:
	if id == "sd_in_strip" and Sides.at(SIDE.id) == Sides.WAITING: return true
	if not Sides.on(SIDE.id): return false
	match step():
		"marks", "home": return id == "sd_in_marks"
		"strip": return id == "sd_in_strip"
		"west": return id == "@Arnie" and not been("arnie") or id == "sd_in_hoops" and not been("craig") or id == "@" + JAN
		"gate": return id == "@" + TAPE
		"fire": return id == "@" + GLAD
		"court": return id == "@" + DALE
		"store": return id == "@Birdie"
	return false


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("sd_in_"): return false
	var g := s.g
	match id:
		"sd_in_strip":
			if Sides.at(SIDE.id) == Sides.WAITING: await _begin(g)
			elif over(): g.bark(Fresh.of(["Somebody's written \"6 FT\" on it, in ballpoint. Four inches down from the other one. It's DOT'S writing.", "I'm six foot. It's in pen."]))
			elif on("strip"): await _strip(g)
			else: g.bark("\"5, 8.\" It isn't even sorry.")
		"sd_in_marks":
			if on("marks"): await _marks(g)
			elif on("home"): await _home(g)
			elif over(): g.bark(Fresh.of(["Five foot nine. On both sides. I check it when I go by.", "There's room above it. She's LEFT room."]))
			else: g.bark("Six foot. In pencil, with the date. That's a legal document.")
		"sd_in_hoops":
			if on("west") and not been("craig"): await _craig(g)
			else: g.bark(Fresh.of(["\"10 FT.\" And \"10 FT.\" They're not even LOOKING at each other.", "The old one's got a net like a sock. He loves that net."]))
		"sd_in_gate":
			if on("gate") and g.place.folk.has(TAPE): await _gate(g)
			elif has("horse"): g.bark(Fresh.of(["It shuts. There's a little sign on it. \"THIRTY SIX INCHES. LOCAL.\"", "He's done it. It took nine years, and a hinge."]))
			else: g.bark("It's a gate. It's leaning on the hole it's supposed to go in." + (" There's nobody here at night." if on("gate") and not light() else ""))
		"sd_in_master":
			if on("store"): await _store(g)
			else: g.bark("That's the first one. Everybody else's stick was copied off THAT one." if has("horse") else "It's a yardstick. It's got a NAIL of its own. That's respect.")
		"sd_in_bench":
			if on("store"): await _store(g)
			elif not over(): g.bark("It's a workbench. It's got a coat on it, and a box of tools. It's a bit LOW, for a workbench." if not has("horse") else "He's looking at me. ...He's got a VISE for a nose.")
			else: g.bark(Fresh.of(["He's got a mane now. It's yarn. There's a sign round his neck. \"NOT A WORKBENCH.\"", "He doesn't rock. I checked."]))
	return true


## Other people's people. He's talking to them about THIS, or not at all.
static func first(s: Story, id: String) -> bool:
	var g := s.g
	if over():
		if id != "@Birdie" or has("named"): return false
		sub()["named"] = true
		await g.talk([["Birdie", "I've named him."], ["Norb", "What is it?"], ["Birdie", "There."], ["Norb", "Where?"], ["Birdie", "That's his NAME, hon."]])
		return true
	if on("west"):
		if id in ["@Arnie", "hs_ball_ball"] and not been("arnie") and g.place.folk.has("Arnie"): await _arnie(g)
		elif id == "@Craig From School" and not been("craig") and g.place.things.has("sd_in_hoops"): await _craig(g)
		elif id == "@" + JAN: await _field(g)
		else: return false
		return true
	if on("gate") and id == "@" + TAPE: await _gate(g)
	elif on("fire") and id == "@" + GLAD: await _fire(g)
	elif on("court") and id in ["@" + DALE, "@" + TAPE2]: await _court(g)
	elif on("store") and id == "@Birdie": await _store(g)
	elif id == "@" + GLAD: await g.talk([["Gladys", "Go ON! And keep them out of the RAIN! They swell!"]])
	elif id == "@" + TAPE: await g.talk([[MAN, "Thirty four. Thirty four. It's a beautiful number, when somebody's with you."]])
	elif id == "@" + DALE: await g.talk([["Sheriff Buckley", "Go on in and see her, son. And watch the rake."]])
	elif id == "@" + JAN: await g.talk([["Jogging Janice", "Can't stop! I'm warming DOWN!"]])
	else: return false
	return true


# ================================================================ Maple Street

static func _begin(g: Game) -> void:
	g.lock()
	g.cam(Vector3(STRIP[0], 0.9, STRIP[1]), 6.0)
	await g.talk([["Norb", "There's a strip of tape on the door, with numbers on it."], ["Dot", "It's for robbers. They walk out, I look, I tell Dale how tall."], ["Norb", "What does it say for ME?"], ["Dot", "Five eight."], ["Norb", "I'm six foot."],
		["Dot", "Door says five eight."], ["Norb", "I've been six foot since I was NINETEEN, Dot."], ["Dot", "Then you're four inches overdue."],
		["Norb", "Where did it come from?"], ["Dot", "Cincinnati. It was free with the gum."], ["Norb", "How tall are you?"], ["Dot", "Six foot."], ["Norb", "...You're sitting down."], ["Dot", "It's a high stool."]])
	g.cam_back()
	g.loose()
	Sides.begin(g, SIDE.id)
	people(g.place)


static func _marks(g: Game) -> void:
	g.lock()
	g.norb.turn(deg_to_rad(90))
	await g.talk([["Norb", "Mother! I need a witness. And a book."], ["Mom", "Stand up straight, hon."]])
	Sound.play("bonk", -8.0)
	await g.talk([["Mom", "Six foot. Same as always."], ["Norb", "I'm six foot HERE, and I'm five foot eight at the gas station. That's forty yards. I'm losing an inch every ten yards."], ["Mom", "Oh, dear."], ["Norb", "If I'd ever gone to Chicago, there'd have been nothing LEFT of me."], ["Mom", "Is that why you never went, sweetie?"], ["Norb", "..."], ["Norb", "It is now."],
		["Norb", "I need to measure that door. Have we got a yardstick?"], ["Mom", "Which one, hon? There's the good one, and there's the one for pants."], ["Norb", "The GOOD one. It's evidence."], ["Mom", "That's what I thought you'd want."]])
	sub()["stick"] = true
	g.loose()
	Sides.found(g, SIDE.id, "At home I'm six foot. It's in writing. I've got the good yardstick, and I'm going back to that door.")


static func _strip(g: Game) -> void:
	g.lock()
	await g.talk([["Norb", "Nobody move. I'm going to measure your door."], ["Dot", "It's open. It won't move."]])
	if await g.play(Measure.new({"how": "up"})) <= 0.0:
		g.loose()
		return
	await g.talk([["Norb", "That's six foot, on the stick. And the DOOR doesn't get to six foot till up here."], ["Norb", "There's four extra inches in this door. I KNOW those inches."], ["Dot", "You're standing in the way of the robbers."],
		["Norb", "They come off me, and they turn up on a door. What else in town's got its size written on it?"], ["Dot", "Arnie's rubber band ball, on Syrup Street. Four foot. Craig's hoop, down the west end of Maple. Ten."], ["Dot", "And the football field. That's a hundred yards, or it was."],
		["Norb", "If they're taking inches off a FOOTBALL FIELD, they'd need a truck."], ["Dot", "Gum's sixty cents."]])
	sub()["strip"] = true
	people(g.place)
	g.loose()
	Sides.found(g, SIDE.id, "The door's six foot is six foot four. Somebody's moving inches around this town. I'm going to measure everything.")


# ================================================================ the west side

static func _one(g: Game, k: String, words: String) -> void:
	if not sub().has("west"): sub()["west"] = {}
	sub().west[k] = 1
	Sides.found(g, SIDE.id, words)
	if many() == 3:
		await g.wait(1.2)
		await _sort(g)


static func _arnie(g: Game) -> void:
	g.lock()
	await g.talk([["Norb", "The chart says she's four foot. I've got to check."], ["Arnie", "No."], ["Norb", "It's only a number."], ["Arnie", "I had a man here from Florida. From the record people. He brought a tape measure, and it was broken."], ["Norb", "Broken HOW?"], ["Arnie", "It said three foot nine."],
		["Arnie", "He got quite upset. I gave him a glass of water, and he went home without it."], ["Norb", "Have you still got it?"], ["Arnie", "It's in that drawer. I don't like it looking at her."]])
	if await g.play(Measure.new({"how": "wide"})) <= 0.0:
		g.loose()
		return
	await g.talk([["Norb", "It says three foot nine. And Mother's stick says four."], ["Arnie", "Shh. Don't tell her."], ["Norb", "The ball?"], ["Arnie", "..."], ["Arnie", "Her too."],
		["Norb", "How tall are you, Arnie?"], ["Arnie", "Six foot. My whole family's six foot."],
		["Arnie", "There's another one, you know. Right here in town. Man with a broken tape. He's been hanging a gate at the community garden for nine years."], ["Norb", "What did you do?"], ["Arnie", "I gave him a pie. You give a man a pie, he stops talking."]])
	await _one(g, "arnie", "Three foot nine, by the Florida tape. Four, by ours. And when Arnie met another man with a broken tape, he gave him a pie.")
	g.loose()


static func _craig(g: Game) -> void:
	g.lock()
	g.cam(Vector3(HOOPS[0], 1.6, HOOPS[1] + 0.8), 9.0)
	await g.talk([["Craig From School", "Hey! Norb! You came to see my hoops?"], ["Norb", "You've got two."], ["Craig From School", "That one came with the house. I'm unbelievable on it. So I sent away for a real one."], ["Norb", "They both say ten foot."], ["Craig From School", "They're both ten foot."], ["Norb", "They're not the same HEIGHT, Craig."], ["Craig From School", "It's the slope."], ["Norb", "There isn't a slope."], ["Craig From School", "...Go on. Throw one."]])
	if await g.play(Toss.new()) <= 0.0:
		g.cam_back()
		g.loose()
		return
	await g.talk([["Norb", "I can't miss on the old one. And I can't even REACH the new one."], ["Craig From School", "Yeah. The new one's defective."], ["Norb", "How do you know it's the NEW one?"], ["Craig From School", "Because I'm good at basketball, Norb."],
		["Norb", "How tall are you?"], ["Craig From School", "Six foot. Why, how tall are you?"], ["Norb", "It's under investigation."],
		["Craig From School", "Hey. Don't tell anybody about the hoop. It'd break somebody's heart."], ["Norb", "Whose?"], ["Craig From School", "..."], ["Craig From School", "Mine, a little bit."]])
	g.cam_back()
	await _one(g, "craig", "Two hoops, and they both say ten foot. The new one's seven inches higher. Craig says it's defective.")
	g.loose()


static func _field(g: Game) -> void:
	var p := g.place
	g.lock()
	await g.talk([["Jogging Janice", "Did you see that? A hundred yards! Ten seconds FLAT!"], ["Norb", "Is it a hundred, though? Has anybody checked it lately?"], ["Jogging Janice", "It's painted ON!"], ["Norb", "So's my door."], ["Norb", "I'm going to need you to stand on that end."]])
	g.ui.fade(1.0, 0.5)
	await g.wait(0.7)
	for i in 3:
		Sound.play("tick", -4.0)
		await g.wait(0.35)
	g.norb.position = p.nearest_free(p.spots.cv_field)
	g.set_hour(minf(G.hour + 1.0, 18.5), true)
	g.ui.fade(0.0, 0.6)
	await g.wait(0.5)
	await g.talk([["Norb", "Ninety eight. Ninety nine."], ["Norb", "A HUNDRED."], ["Norb", "It's exactly a hundred. It's a hundred to the inch. Nobody's touched it."], ["Jogging Janice", "Of course it is! I'm the fastest woman in the state on this!"], ["Norb", "Have you told anybody?"], ["Jogging Janice", "I wrote to the Olympics! They wrote BACK!"], ["Norb", "What did they say?"], ["Jogging Janice", "\"What kind of watch have you got?\""],
		["Jogging Janice", "I ran one in Upper Pudding once! It was LONGER there!"], ["Norb", "The race?"], ["Jogging Janice", "The YARDS!"],
		["Norb", "How tall are you, Janice?"], ["Jogging Janice", "Six foot! In these shoes!"], ["Jogging Janice", "Don't you spread it around! There's somebody who'd take it hard!"], ["Norb", "WHO?"], ["Jogging Janice", "Can't stop!"]])
	await _one(g, "field", "I laid that yardstick down a hundred times. The football field's exactly right. So why does she only win HERE?")
	g.loose()


## All of it on the ground in front of him, and what the two heaps have in common.
static func _sort(g: Game) -> void:
	g.lock()
	await g.talk([["Norb", "That's everything in town with its size written on it. Half of it's right, and half of it's too big."], ["Norb", "Nobody only steals half an inch. There's a system."]])
	await g.play(Sort.new())
	await g.talk([["Norb", "Everything that's right came from here. Everything that's wrong came on a truck."], ["Norb", "So either somebody's been stretching the whole rest of the world..."], ["Norb", "..."], ["Norb", "What was there EVERY time?"]])
	var i := await g.ask(["Me", "The yardstick", "A pie"])
	g.hush()
	if i == 0: await g.talk([["Norb", "Me. I was there every time. I've been following myself since MAPLE STREET."], ["Norb", "But I haven't got numbers on me. What's got numbers on it?"]])
	elif i == 2: await g.talk([["Norb", "There was only the one pie. I wasn't even OFFERED any."], ["Norb", "What was in my hand?"]])
	await g.talk([["Norb", "It's the stick. It's Mother's good yardstick."], ["Norb", "It says six foot. It says a hundred yards. It's always right, because I've only ever checked it on things that were made with one just LIKE it."], ["Norb", "So the man in the garden hasn't got a broken tape."], ["Norb", "He's got the only one in town that works."]])
	sub()["sort"] = true
	g.loose()
	Sides.found(g, SIDE.id, "Nothing's too big. We're too small. All of us. And there's a man in the community garden who knows it.")


# ================================================================ the east side

static func _gate(g: Game) -> void:
	g.lock()
	var p := g.place
	g.face(p.folk[TAPE], g.norb)
	await g.talk([[MAN, "Thirty six. ...Thirty six. ...Thirty six."], ["Norb", "It doesn't fit."], [MAN, "It's a thirty six inch gate. They told me it's a thirty six inch gap."], [MAN, "I only came out here to hang it. That was nine years ago."], ["Norb", "What does your tape say?"], [MAN, "You don't want to know what my tape says."], ["Norb", "I've got a stick."]])
	if await g.play(Measure.new({"how": "gate"})) <= 0.0:
		g.loose()
		return
	await g.talk([[MAN, "Two inches."], ["Norb", "Every yard. Every yard in town."], [MAN, "So it isn't me."], ["Norb", "It isn't you."], [MAN, "I thought I'd lost it. I've been measuring gnomes, to see if I'd still got the knack."],
		["Norb", "Who've you told?"], [MAN, "Everybody. They go very quiet. And in the morning there's a pie on my step. No name on it."], ["Norb", "How MANY pies?"], [MAN, "Fourteen."], [MAN, "One had a little fire hat stuck in it. One came in an evidence bag."],
		["Norb", "How tall are you?"], [MAN, "Five eleven and a quarter."], ["Norb", "...You're the first person I've believed."],
		[MAN, "I've got the Sheriff to do next. On the courthouse steps. State rule. He's got to be five foot eight."], ["Norb", "He says he's five ten."], [MAN, "They all say something."]])
	sub()["gate"] = true
	g.loose()
	Sides.found(g, SIDE.id, "Our yard's two inches short. Fourteen people know it, and they're saying it with pie. One of them's got a fire hat.")


static func _fire(g: Game) -> void:
	g.lock()
	g.face(g.place.folk[GLAD], g.norb)
	await g.talk([["Norb", "Your engine's sticking out."], ["Gladys", "It likes the air!"], ["Norb", "It's twenty inches too long for the station."], ["Gladys", "It was always a big BABY!"], ["Norb", "Gladys. Did you send a man a pie?"], ["Gladys", "..."], ["Gladys", "Is there a fire?"], ["Norb", "No."], ["Gladys", "I wish there WAS one."],
		["Gladys", "It was cherry. We had a meeting. Thirteen of us."], ["Norb", "He got FOURTEEN pies."], ["Gladys", "Well, I only sent the ONE!"], ["Gladys", "There's somebody in this town it'd finish, if they ever heard."], ["Norb", "Is it ME?"], ["Gladys", "No! ...Why? What have YOU got?"], ["Norb", "How tall are you, Gladys?"], ["Gladys", "I was six foot in 1952!"],
		["Gladys", "Dale's up on those steps right now, two inches short, with that tape man coming. You take him these."], ["Norb", "These are PAINT STICKS."], ["Gladys", "Eight of them! They were FREE! Get them under his heels!"], ["Norb", "That's tampering with a sheriff."], ["Gladys", "It's hardware, son! GO!"]])
	sub()["fire"] = true
	g.loose()
	Sides.found(g, SIDE.id, "There was a meeting. It's somebody it would finish. She wouldn't say who. She gave me eight paint sticks, for the Sheriff's heels.")


static func _court(g: Game) -> void:
	var p := g.place
	g.lock()
	if not p.folk.has(TAPE2) or not p.folk.has(DALE): _out(p)
	if not p.folk.has(TAPE2) or not p.folk.has(DALE):
		g.loose()
		return
	g.face(p.folk[DALE], g.norb)
	await g.talk([["Sheriff Buckley", "Keep walking, son."], ["Norb", "Gladys sent me. I've got eight sticks."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "Get behind me."], [MAN, "Back straight, please, Sheriff. This won't take a minute."]])
	if await g.play(Heels.new()) <= 0.0:
		g.loose()
		return
	await g.talk([[MAN, "Five foot eight. Right on the line."], ["Sheriff Buckley", "Five ten."], [MAN, "..."], [MAN, "I'll put eight."]])
	var man: Person = p.folk.get(TAPE2)
	if man: await g.walk(man, p.nearest_free(man.position + Vector3(5.0, 0, 1.0)), 3.0)
	await g.talk([["Norb", "You're five foot SIX, Dale."], ["Sheriff Buckley", "Keep your voice down."], ["Norb", "It's ME, isn't it? I'm the one it'd finish."], ["Sheriff Buckley", "No, son."], ["Norb", "I'm really five foot EIGHT!"], ["Sheriff Buckley", "I know. It's in your file."], ["Sheriff Buckley", "In pen."], ["Norb", "..."], ["Norb", "Then WHO?"], ["Sheriff Buckley", "Turn your stick over."],
		["Norb", "\"COMPLIMENTS OF GROMMET & DAUGHTER.\""], ["Sheriff Buckley", "Her dad made the first one himself. 1956. He gave a copy to every house in town. We built the place with them. Then somebody bought a door from Cleveland."], ["Norb", "And nobody told Birdie?"], ["Sheriff Buckley", "It's his yard, son. It's about the last thing of his that's still going. You want to walk in there and tell her it's wrong?"], ["Sheriff Buckley", "So we voted."],
		["Norb", "I tell everybody EVERYTHING, Dale. It's the only thing I do."], ["Sheriff Buckley", "I know it."]])
	sub()["court"] = true
	people(p)
	g.loose()
	Sides.found(g, SIDE.id, "It's Birdie. They've all been standing up straight for Birdie. ...But nobody cuts a yardstick short for no reason. What was he doing?")


# ================================================================ downtown

static func _store(g: Game) -> void:
	var p := g.place
	g.lock()
	await g.talk([["Birdie", "Watch the rake. You've brought your own stick. Is something the matter with it?"], ["Norb", "NO. It's perfect. It's exactly as long as it is."], ["Birdie", "Hm."], ["Norb", "Is that the first one? On the wall?"], ["Birdie", "That's Dad's. Every stick in town was copied off that one."]])
	g.cam(Vector3(MASTER[0], 1.6, MASTER[1] + 0.4), 5.0)
	await g.wait(0.8)
	await g.talk([["Norb", "(One end's painted. The other end's been SAWN. And all thirty six lines are squeezed in after.)"], ["Norb", "(So there's two inches missing. And a man like that never threw away a piece of wood in his life.)"], ["Norb", "...That's a nice workbench."]])
	g.cam(Vector3(BENCH[0], 0.7, BENCH[1]), 6.0)
	await g.talk([["Birdie", "It used to rock. I was six. I'd be up there, and it'd go clunk, clunk. Then one day it didn't."]])
	g.norb.position = p.nearest_free(Vector3(BENCH[0] - 0.4, 0, BENCH[1] + 1.1))
	g.face(g.norb, p.things.sd_in_bench.node)
	g.norb.pose = "crouch"
	await g.wait(0.6)
	await g.talk([["Norb", "There's a block of wood under this leg. It's got lines on it. It's two inches."], ["Norb", "There's something written on it. In pencil."]])
	var ok := await g.play(StepBack.new())
	g.norb.pose = "stand"
	if ok <= 0.0:
		g.cam_back()
		g.loose()
		return
	await g.talk([["Norb", "..."], ["Norb", "Birdie. This isn't a workbench."], ["Birdie", "It's got a vise on it."], ["Norb", "It's got a tail."], ["Norb", "It's got ears."], ["Birdie", "I hang my coat on those."]])
	await g.wait(1.0)
	await g.talk([["Birdie", "..."], ["Norb", "You asked him for a horse. And he brought you this, and he said..."], ["Birdie", "He said, \"There.\""], ["Birdie", "I thought he'd just run out of words. He only ever had about nine."], ["Norb", "And it rocked. So he cut the end off his yardstick."],
		["Birdie", "He was out here every night, with his hand on it. I thought he was checking the varnish."], ["Birdie", "..."], ["Birdie", "Well. So that's why they're short."], ["Norb", "You knew?"], ["Birdie", "Hon, I've sold lumber in this town for fifty years. They come in, and they say, \"It's too long, Birdie.\" Then they look at me. And then they say, \"It's fine.\""],
		["Birdie", "I thought it was nice of them not to say."], ["Norb", "They had a MEETING! There were fourteen PIES!"], ["Birdie", "I know. The rhubarb was me."], ["Birdie", "Now, don't you tell them I know. It'd break their hearts."]])
	var i := await g.ask(["I won't say a word", "I tell everybody everything", "What do I say?"])
	g.hush()
	await g.talk([[["Norb", "I won't say a word."], ["Birdie", "You'll burst."], ["Norb", "I'll do it in the basement."]], [["Norb", "I tell everybody everything."], ["Birdie", "And do they believe you?"], ["Norb", "..."], ["Norb", "No."], ["Birdie", "Then you go right ahead, hon."]], [["Norb", "What do I say, if somebody asks?"], ["Birdie", "You say, \"It's fine.\""]]][i])
	await g.talk([["Norb", "I'll put this back under him."], ["Birdie", "Him?"], ["Norb", "I'm only going by the ears."], ["Norb", "What's he called?"], ["Birdie", "Give me a minute, hon. I'm only six."]])
	sub()["horse"] = true
	g.cam_back()
	for k: String in ["sd_in_gate", "sd_in_bench"]: p.remove(k)
	people(p)
	g.loose()
	Sides.found(g, SIDE.id, "He didn't make a mistake. He cut two inches off the whole TOWN, so that a horse wouldn't rock.")


# ================================================================ and home

static func _home(g: Game) -> void:
	var p := g.place
	g.lock()
	await g.talk([["Norb", "Mother. That's a Grommet stick. So this isn't six foot. NOTHING'S six foot."], ["Mom", "Come around this side, hon."], ["Norb", "There's marks on the OTHER side."], ["Norb", "\"NORBERT. FIVE FOOT EIGHT.\""], ["Norb", "..."], ["Norb", "You knew?"], ["Mom", "I've always done you twice, sweetie. One's for you, and one's for the pants."],
		["Norb", "Why didn't you say?"], ["Mom", "You came up to supper so straight that night."]])
	await g.wait(1.0)
	await g.talk([["Mom", "Stand there. No, this side. Let me get the book."]])
	Sound.play("bonk", -8.0)
	await g.wait(0.5)
	await g.talk([["Mom", "Five foot nine."], ["Norb", "The DOOR says five eight."], ["Mom", "Nobody stands up straight for a gas station, hon."], ["Norb", "..."], ["Norb", "Write it down. On BOTH sides."], ["Mom", "I'll have to let those pants out again."], ["Norb", "Mother? How tall are YOU?"]])
	await g.wait(0.7)
	await g.talk([["Mom", "Six foot."]])
	g.loose()
	Sides.finish(g, SIDE.id)
	for k: String in ["sd_in_strip", "sd_in_bench"]: p.remove(k)
	people(p)
	Purse.earn(g, 25, "It was on the mat, in a pie box. \"FROM ALL THIRTEEN OF US. YOU DIDN'T HEAR IT FROM US.\"")


# ================================================================ measuring things

## Whether there's snow outside, for a small game that shows some of it.
static func snowy() -> bool: return Game.me != null and is_instance_valid(Game.me.place) and Seasons.white(Game.me.place)


class Measure extends Mini:
	## up: a yardstick end over end, up a door. wide: a tape across a ball, at the widest. gate: his tape against the stick, side by side.
	const TITLE := {"up": "DOT'S DOOR", "wide": "THE BALL", "gate": "THE GATE"}
	const IN := 4.2 # pixels to an inch, up the door
	var how := "up"
	var n := 0 # sticks laid so far
	var at := 0.0 # where the end of the one in his hand is
	var mark := 0.0 # where it ought to go
	var says := ""
	var off := 0.0
	var gone := 0.0 # it's done, and how long ago
	var y := -70.0 # how far up or down the ball he's holding the tape
	var x := -110.0

	func begin() -> void:
		how = o.get("how", "up")
		at = 26.0
		says = {"up": "Start at the bottom.", "wide": "Find where she's widest.", "gate": "Line up the two ends."}[how]

	func step(dt: float) -> void:
		if ended: return
		if gone > 0.0:
			gone += dt
			if gone > (3.4 if how == "gate" else 2.4): end(clampf(1.0 - off * 0.02, 0.4, 1.0))
			return
		var v := Input.get_vector("g_left", "g_right", "g_up", "g_down") if not robot else Vector2.ZERO
		match how:
			"up": at = clampf(at - v.y * dt * 90.0, -14.0, 84.0) + sin(t * 2.3) * dt * 5.0
			"wide": y = clampf(y + v.y * dt * 90.0, -110.0, 110.0)
			"gate": x = clampf(x + v.x * dt * 160.0, -120.0, 120.0)

	func press() -> void:
		if ended or gone > 0.0: return
		match how:
			"up":
				var d := at - mark
				if absf(d) > (4.5 if Settings.easy else 3.0):
					says = "That's leaving a gap." if d > 0.0 else "That's counting some of it twice."
					off += 4.0
					Sound.play("tick", -8.0)
					return
				n += 1
				off += absf(d)
				Sound.play("tick", -2.0)
				mark = n * 34.0
				at = mark + (16.0 if n == 1 else 0.0)
				says = "One yard. Now flip it over, and go on from the line." if n == 1 else "Two yards. That's six foot. ...The door doesn't think so."
				if n == 2: _done()
			"wide":
				if absf(y) > (18.0 if Settings.easy else 11.0):
					says = "\"%s.\" She's wider than that." % _feet(_chord())
					off += 5.0
					Sound.play("tick", -8.0)
					return
				y = 0.0
				says = "\"3 ft 9.\" And the yardstick says four."
				_done()
			"gate":
				if absf(x) > (12.0 if Settings.easy else 7.0):
					says = "The ends don't match yet."
					off += 5.0
					Sound.play("tick", -8.0)
					return
				x = 0.0
				says = "They start together."
				_done()

	func _done() -> void:
		gone = 0.01
		Sound.play("clue")

	func _chord() -> float: return 45.0 * sqrt(maxf(0.0, 1.0 - pow(y / 135.0, 2.0)))
	static func _feet(inches: float) -> String: return "%d ft %d" % [int(inches / 12.0), int(inches) % 12]

	func auto() -> void:
		match how:
			"up": at = move_toward(at, mark, 3.0)
			"wide": y = move_toward(y, 0.0, 6.0)
			"gate": x = move_toward(x, 0.0, 10.0)
		if {"up": absf(at - mark) < 0.5, "wide": absf(y) < 1.0, "gate": absf(x) < 1.0}[how]: press()

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif e is InputEventMouseMotion and gone <= 0.0:
			var q := mouse_at(e) - area.position - Vector2(24, 62)
			match how:
				"up": at = clampf((330.0 - q.y) / IN, -14.0, 84.0)
				"wide": y = clampf(q.y - 173.0, -110.0, 110.0)
				"gate": x = clampf(q.x - 270.0, -120.0, 120.0)
		elif Mini.pressed(e): press()
		else: return
		get_viewport().set_input_as_handled()

	var set_: Scenery

	func _shopfront() -> void: # the front of the Gulp 'n' Go, as it is outside
		set_ = Scenery.new(self, Vector2(832, 346), 330, {"tilt": 4.0})
		set_.open().wall(Color("d2c9ae"), 9).ground(Looker.ground(Color("9a9a94")), 13)
		set_.panel(Rect2(120, -10, 270, 342), Color("35604a"), 0, 0.08).panel(Rect2(138, -10, 234, 330), Color("4a7a5a"), 0, 0.12)
		set_.panel(Rect2(162, 24, 186, 120), Color("9ac0c8"), 0, 0.14, 0.08).panel(Rect2(162, 196, 186, 92), Color("437050"), 0, 0.14)
		set_.m.ball(set_.wall_at(352, 176, 0.2), Vector3.ONE * 0.11, Color("d8c070")).box(set_.wall_at(255, 166, 0.18), Vector3(2.3, 0.07, 0.05), Color("d8c070"))
		set_.panel(Rect2(440, -10, 60, 340), Color("f2ead2"), 0, 0.03) # the strip, with the real ones on it
		set_.panel(Rect2(620, -10, 230, 230), Color("e8e0d0"), 0, 0.05).panel(Rect2(632, -10, 200, 218), Color("5a7a88"), 0, 0.07, 0.08)
		set_.prop("newsbox", 690, 336)

	func _library() -> void: # wherever there's room for a ball that big
		set_ = Scenery.new(self, Vector2(832, 346), 290, {"tilt": 10.0, "dim": 0.8}).sheltered()
		set_.wall(Color("8a7a66"), 1, Color("4a3426")).ground(Color("7a583e"), 1)
		set_.prop("ropeline", 150, 330)
		set_.prop("ropeline", 690, 330)
		var c := set_.wall_at(416, 173, 2.0)
		set_.m.cyl(c - Vector3(0, 1.95, 0), 1.3, 1.1, 0.4, Color("5a4030"), 1, 0, 24).ball(c, Vector3.ONE * 1.76, Color("a85a48"), 15, 0, 14, 28)
		for i in 60: # nine thousand of them, more or less
			var up := Vector3(sin(i * 2.399) * sin(i * 0.7 + 0.4), cos(i * 1.31), cos(i * 2.399) * sin(i * 0.7 + 0.4)).normalized()
			var side := up.cross(Vector3(0.3, 0.2, 1.0)).normalized()
			var fore := side.cross(up)
			for k in 7:
				var p0 := side * cos(k * 0.2) + fore * sin(k * 0.2)
				var p1 := side * cos((k + 1) * 0.2) + fore * sin((k + 1) * 0.2)
				if p0.z > -0.2: set_.m.bar(c + p0 * 1.76, c + p1 * 1.76, 0.045, Color(["c87a50", "8a4a58", "5a7a8a", "c8a858", "6a8a5a", "b86a78"][i % 6]), 0, 0, 5)

	func _gate() -> void:
		set_ = Scenery.new(self, Vector2(832, 346), 270, {"sky": Looker.sky(Color("9ac0d0")), "tilt": 12.0})
		set_.ground(Looker.ground(Color("7a9a5c")), 6, 9.0)
		for i in 9: set_.prop("tree" if i % 3 == 1 else "pine", 10 + i * 104, 232, {}, i * 40.0, 0.7)
		for q: float in [111.0, 721.0]: set_.m.box(set_.floor_at(q, 336) + Vector3(0, 2.4, 0), Vector3(0.42, 4.8, 0.4), Color("d8d0bc"), 1) # the two posts
		for i in 12: set_.prop("tuft", 20 + i * 74, 310 + (i * 13) % 30)
		for q: Array in [[-0.6, 0.0], [10.9, 0.0]]: for y: float in [0.7, 1.4]: set_.m.box(set_.floor_at(q[0] * 75.0, 330) + Vector3(0, y, 0), Vector3(3.0, 0.16, 0.1), Color("c8c0ac"), 1)

	func _draw() -> void:
		frame(TITLE[how], ("" if gone > 0.0 else {"up": "Up and down. %s to mark it", "wide": "Up and down. %s to read it", "gate": "Left and right. %s when the ends line up"}[how] % Controls.key("use")))
		var a := area.position + Vector2(24, 62)
		match how:
			"up": _door(a)
			"wide": _ball(a)
			"gate": _both(a)
		draw_rect(Rect2(a + Vector2(0, 352), Vector2(832, 50)), Color("1c1f20"))
		middle(a + Vector2(416, 385), says, 24, UI.GREEN if gone > 0.0 else UI.TEXT, Kit.hand)

	## A yardstick standing on end, painted with all thirty six, whatever there's room for.
	func _stick(p: Vector2, tall: float, c: Color) -> void:
		draw_rect(Rect2(p - Vector2(0, tall), Vector2(24, tall)), c)
		draw_rect(Rect2(p - Vector2(0, tall), Vector2(24, tall)), Color("6a4a28"), false, 2)
		for i in range(1, 36): draw_line(p + Vector2(0, -i * tall / 36.0), p + Vector2(18 if i % 12 == 0 else 11 if i % 3 == 0 else 6, -i * tall / 36.0), Color("4a3018"), 1.5)

	func _door(a: Vector2) -> void:
		if set_ == null: _shopfront()
		set_.show(self, a)
		for i in range(1, 75):
			var yy := 330.0 - i * IN
			if yy < 2.0: break
			var ft := i % 12 == 0
			draw_line(a + Vector2(440, yy), a + Vector2(500 if ft else 456, yy), Color("a83a34") if ft else Color("5a5650"), 2.5 if ft else 1.0)
			if ft: text(a + Vector2(462, yy + 19), "%d ft" % (i / 12), 17, Color("a83a34"), Kit.bold)
		for i in n: # where he's drawn a line
			var yy := 330.0 - (i + 1) * 34.0 * IN
			_stick(a + Vector2(512, 330.0 - i * 34.0 * IN), 34.0 * IN, Color("e0b868", 0.45))
			draw_line(a + Vector2(434, yy), a + Vector2(600, yy), Color("2a4a8a"), 3)
		if gone > 0.0:
			var top := 330.0 - 68.0 * IN
			draw_line(a + Vector2(540, top), a + Vector2(600, top + 22), Color("3a2a1c"), 2)
			text(a + Vector2(610, top + 34), "SIX FOOT", 26, Color("3a2a1c"), Kit.bold)
			draw_line(a + Vector2(508, top), a + Vector2(508, 330.0 - 72.0 * IN), Color("c8402e"), 6)
			draw_line(a + Vector2(500, 330.0 - 72.0 * IN), a + Vector2(600, 330.0 - 72.0 * IN), Color("a83a34"), 2)
			text(a + Vector2(610, 330.0 - 72.0 * IN + 9), "ALSO SIX FOOT", 26, Color("a83a34"), Kit.bold)
			return
		_stick(a + Vector2(512, 330.0 - at * IN), 34.0 * IN, Color("e0b868"))
		draw_line(a + Vector2(506, 330.0 - mark * IN), a + Vector2(560, 330.0 - mark * IN), Color("2a4a8a"), 3)

	func _ball(a: Vector2) -> void:
		if set_ == null: _library()
		set_.show(self, a)
		var c := a + Vector2(416, 173)
		var w := 135.0 * sqrt(maxf(0.0, 1.0 - pow(y / 135.0, 2.0)))
		var l := c + Vector2(-w, y)
		draw_rect(Rect2(l, Vector2(w * 2, 17)), Color("f0d860"))
		for i in int(_chord()): draw_line(l + Vector2(i * 6.0, 0), l + Vector2(i * 6.0, 12 if i % 12 == 0 else 6), Color("3a3020"), 1.5)
		draw_rect(Rect2(l + Vector2(w * 2 - 4, -8), Vector2(34, 32)), Color("3a3a40"))
		for s: float in [-1.0, 1.0]: draw_line(c + Vector2(s * w, y - 34), c + Vector2(s * w, y + 40), Color("fff4d8", 0.8), 2)
		text(a + Vector2(650, 40), _feet(_chord()), 30, Color("fff4d8"), Kit.bold)
		if gone > 0.0:
			draw_set_transform(c + Vector2(-135, 40), 0.0, Vector2.ONE)
			draw_rect(Rect2(0, 0, 270, 22), Color("e0b868"))
			for i in 48: draw_line(Vector2(i * 270.0 / 48.0, 0), Vector2(i * 270.0 / 48.0, 14 if i % 12 == 0 else 7), Color("4a3018"), 1.5)
			draw_set_transform(Vector2.ZERO)
			text(a + Vector2(650, 80), "...or 4 ft 0", 26, Color("ffe070"), Kit.bold)

	## His against ours. They start together, and then one of them runs out.
	func _both(a: Vector2) -> void:
		if set_ == null: _gate()
		set_.show(self, a)
		var long := 580.0 # that's his thirty four
		draw_rect(Rect2(a + Vector2(126, 96), Vector2(long, 46)), Color("e0b868"))
		draw_rect(Rect2(a + Vector2(126, 96), Vector2(long, 46)), Color("6a4a28"), false, 2)
		for i in 37:
			var xx := 126.0 + i * long / 36.0
			draw_line(a + Vector2(xx, 142), a + Vector2(xx, 122 if i % 6 == 0 else 132), Color("4a3018"), 2)
			if i % 6 == 0 and i > 0 and i < 36: middle(a + Vector2(xx, 118), str(i), 17, Color("4a3018"), Kit.bold)
		var to := 126.0 + x
		draw_rect(Rect2(a + Vector2(to, 170), Vector2(long, 40)), Color("f0d860"))
		for i in 35:
			var xx := to + i * long / 34.0
			draw_line(a + Vector2(xx, 170), a + Vector2(xx, 190 if i % 6 == 0 else 180), Color("3a3020"), 2)
			if i % 6 == 0 and i > 0: middle(a + Vector2(xx, 206), str(i), 16, Color("a83a34") if i % 12 == 0 else Color("3a3020"), Kit.bold)
		draw_line(a + Vector2(126, 84), a + Vector2(126, 226), Color("fff4d8", 0.8), 2)
		draw_rect(Rect2(a + Vector2(132, 64), Vector2(148, 24)), Color(0.05, 0.05, 0.06, 0.8))
		text(a + Vector2(140, 82), "MOTHER'S STICK", 18, UI.TEXT, Kit.bold)
		draw_rect(Rect2(a + Vector2(132, 222), Vector2(92, 24)), Color(0.05, 0.05, 0.06, 0.8))
		text(a + Vector2(140, 240), "HIS TAPE", 18, UI.TEXT, Kit.bold)
		if gone > 0.8:
			for q: Array in [["36", 40.0], ["34", 224.0]]:
				draw_rect(Rect2(a + Vector2(676, q[1]), Vector2(60, 48)), Color("1c1f20"))
				middle(a + Vector2(706, q[1] + 38), q[0], 40, Color("fff4d8"), Kit.bold)


class Toss extends Mini:
	## Three at the old hoop, and three at the new one. Hold, and let go. He can't miss, and then he can't do anything else.
	const FLY := 0.9
	const OLD := Vector2(330, 128)
	const NEW := Vector2(650, 62)
	const HIT := ["In.", "In again.", "I'm a natural."]
	const LOW := ["It's short.", "I threw it as high as a person can.", "That hoop's in the sky."]
	var n := 0
	var force := 0.0
	var held := false
	var fly := -1.0
	var sent := 0.0
	var says := "The old one first."
	var got_ := 0
	var short_ := 0

	func hold() -> bool: return Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func step(dt: float) -> void:
		if ended: return
		if fly >= 0.0:
			fly += dt / FLY
			if fly > 1.7: _land()
			return
		if robot: return
		if hold() and t > 0.4:
			held = true
			force = minf(1.0, force + dt * 0.9)
		elif held: throw_it()

	func throw_it() -> void:
		held = false
		sent = force
		force = 0.0
		fly = 0.0
		says = ""
		Sound.play("whoosh", -8.0)

	## On the old one, anything from a third of the way up will do.
	func goes_in() -> bool: return n < 3 and sent > (0.18 if Settings.easy else 0.3)

	func _land() -> void:
		fly = -1.0
		t = 0.0
		if n < 3 and not goes_in():
			short_ += 1
			says = "Harder. I was being polite."
			if short_ < 4: return
		if n < 3: says = HIT[n]
		else: says = LOW[n - 3]
		n += 1
		if n == 3: says = "Three out of three. Now the new one. It's the same height."
		if n == 6: end(1.0, 1.4)

	func auto() -> void:
		if fly < 0.0 and n < 6:
			force = 0.7
			throw_it()

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif not e.is_action("g_use") and not e is InputEventMouseButton: return
		get_viewport().set_input_as_handled()

	func ball() -> Vector2:
		var from := Vector2(110 if n < 3 else 480, 262)
		if fly < 0.0: return from
		var hoop := OLD if n < 3 else NEW
		var top := hoop.y - 46.0 if goes_in() else hoop.y + 14.0 + (1.0 - sent) * 60.0
		var k := minf(fly, 1.0)
		var to := hoop + Vector2(0, 6) if goes_in() else Vector2(hoop.x - 34.0, hoop.y + 40.0 + (1.0 - sent) * 40.0)
		var mid := 2.0 * top - (from.y + to.y) * 0.5
		var q := Vector2(lerpf(from.x, to.x, k), lerpf(lerpf(from.y, mid, k), lerpf(mid, to.y, k), k))
		if fly > 1.0:
			var f := fly - 1.0
			q += Vector2(0.0 if goes_in() else -f * 130.0, f * f * 420.0)
		return Vector2(q.x, minf(q.y, 300.0))

	func _hoop(at: Vector2, worn: bool) -> void:
		var c := Color("d8d4cc") if worn else Color("fbfbff")
		var p := func(x: float, y: float, z := 0.0) -> Vector3: return drive.over(at.x + x, at.y + y, 310) + Vector3(0, 0, z)
		drive.m.bar(p.call(62, -40), p.call(62, 312 - at.y), 0.085, Color("7a6a5a") if worn else Color("4a5a78"), 0, 0, 8)
		drive.m.box(p.call(44, -21), Vector3(0.12, 1.12, 1.5), c).box(p.call(38, -21), Vector3(0.04, 1.0, 1.36), Color("c8402e")).box(p.call(36, -21), Vector3(0.04, 0.88, 1.24), c)
		for i in 16: drive.m.bar(p.call(3, 0) + Vector3(cos(i * TAU / 16.0), 0, sin(i * TAU / 16.0)) * 0.44, p.call(3, 0) + Vector3(cos((i + 1) * TAU / 16.0), 0, sin((i + 1) * TAU / 16.0)) * 0.44, 0.035, Color("e07a30"))
		if not worn: for i in 12: drive.m.bar(p.call(3, 0) + Vector3(cos(i * TAU / 12.0), 0, sin(i * TAU / 12.0)) * 0.43, p.call(3, 34) + Vector3(cos(i * TAU / 12.0 + 0.4), 0, sin(i * TAU / 12.0 + 0.4)) * 0.28, 0.015, Color("f4f0e4"))
		else: for i in 5: drive.m.bar(p.call(3, 0) + Vector3(cos(i * TAU / 5.0), 0, sin(i * TAU / 5.0)) * 0.43, p.call(3, 18 + i * 4) + Vector3(cos(i * TAU / 5.0), 0, sin(i * TAU / 5.0)) * 0.34, 0.015, Color("c8c0b0"))

	var drive: Scenery
	var basket: Scenery

	func _drive() -> void:
		var day := G.hour > 6.5 and G.hour < 19.5
		drive = Scenery.new(self, Vector2(832, 346), 244, {"sky": (Color("9ac0d4") if not SdInch.snowy() else Color("a4b6c4")) if day else Color("2c3a54"), "night": not day, "tilt": 14.0})
		drive.homes(1, not day)
		drive.m.box(drive.floor_at(416, 330) + Vector3(0, 0.02, 0), Vector3(12, 0.05, 2.6), Looker.ground(Color("8e8e8a"), 0.6), 13)
		_hoop(OLD, true)
		_hoop(NEW, false)
		var b := Kit.Mesher.new().ball(Vector3(0, 0.19, 0), Vector3.ONE * 0.19, Color("d8783a"), 0, 0, 10, 16).cyl(Vector3(0, 0.18, 0), 0.196, 0.196, 0.02, Color("6a3418"), 0, 0, 18)
		for i in 12: for x: float in [0.0, 0.07]: b.bar(Vector3(x, 0.19 + cos(i * TAU / 12.0) * 0.19, sin(i * TAU / 12.0) * 0.19), Vector3(x, 0.19 + cos((i + 1) * TAU / 12.0) * 0.19, sin((i + 1) * TAU / 12.0) * 0.19), 0.01, Color("6a3418"), 0, 0, 4)
		basket = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 70))

	func _draw() -> void:
		frame("CRAIG'S DRIVEWAY", "Hold %s, and let go to throw" % Controls.key("use") if n < 6 else "")
		var a := area.position + Vector2(24, 62)
		if drive == null: _drive()
		drive.show(self, a)
		for h: Vector2 in [OLD, NEW]:
			draw_rect(Rect2(a + h + Vector2(72, 104), Vector2(76, 30)), Color("f4f0e4"))
			middle(a + h + Vector2(110, 126), "10 FT", 20, Color("a83a34"), Kit.bold)
		if n >= 6: for h: Vector2 in [OLD, NEW]: draw_dashed_line(a + Vector2(0, h.y), a + Vector2(832, h.y), Color("fff4d8", 0.8), 2, 10)
		var me := a + Vector2(84 if n < 3 else 454, 312)
		var hand_ := a + ball() + Vector2(-6, 4) if fly < 0.0 else a + Vector2(110 if n < 3 else 480, 236)
		Dolls.draw(self, "Norb", me, 0.85, {"face": 1.0, "right": hand_, "left": hand_ + Vector2(-2, 6), "walk": 0.0})
		draw_set_transform(a + ball(), fly * 7.0 if fly >= 0.0 else 0.0)
		basket.stand(self, Vector2(0, 14))
		draw_set_transform(Vector2.ZERO)
		if held: bar(me + Vector2(-50, -128), 100, force, UI.AMBER)
		draw_rect(Rect2(a + Vector2(0, 352), Vector2(832, 50)), Color("1c1f20"))
		middle(a + Vector2(416, 385), says, 24, UI.TEXT, Kit.hand)


class Sort extends Mini:
	## Everything he's measured, a card each. Left if it was right to the inch, right if it was too big. Then he turns them over.
	const CARDS := [["The door frame at home", "6 FT", true, "Pudding Falls"], ["The strip on Dot's door", "6 FT", false, "Cincinnati"], ["Arnie's rubber band ball", "4 FT", true, "Pudding Falls"], ["The tape from the drawer", "6 FT", false, "Florida"],
		["Craig's old hoop", "10 FT", true, "Pudding Falls"], ["Craig's new hoop", "10 FT", false, "Out of a catalog"], ["The football field", "100 YDS", true, "Pudding Falls"]]
	const SAID := ["Six foot, on the stick.", "Six foot FOUR, on the stick.", "Four foot, on the stick.", "Six foot four, laid out flat.", "He can't miss it.", "He can't REACH it.", "I did it a hundred times."]
	var n := 0
	var says := SAID[0]
	var slips := 0
	var gone := 0.0
	var slide := 0.0
	var way := 0

	func step(dt: float) -> void:
		if ended: return
		if gone > 0.0:
			gone += dt
			if gone > 5.2: end(clampf(1.0 - slips * 0.15, 0.4, 1.0))
		elif slide > 0.0:
			slide += dt * 5.0
			if slide >= 1.0:
				slide = 0.0
				n += 1
				if n < CARDS.size(): says = SAID[n]
				else:
					gone = 0.01
					says = "And on the back it says where they're from."

	func put(right: bool) -> void:
		if ended or gone > 0.0 or slide > 0.0: return
		if right != CARDS[n][2]:
			slips += 1
			says = "No. " + SAID[n]
			Sound.play("tick", -6.0)
			return
		way = -1 if right else 1
		slide = 0.01
		Sound.play("paper", -8.0)

	func auto() -> void:
		if gone <= 0.0 and slide <= 0.0: put(CARDS[n][2])

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif gone > 1.6 and Mini.pressed(e): end(clampf(1.0 - slips * 0.15, 0.4, 1.0))
		elif e.is_action_pressed("g_left"): put(true)
		elif e.is_action_pressed("g_right"): put(false)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: put(mouse_at(e).x < area.get_center().x)
		else: return
		get_viewport().set_input_as_handled()

	func _card(at: Vector2, i: int, small: bool) -> void:
		var z := Vector2(250, 44) if small else Vector2(280, 150)
		var back := gone > 0.5 + i * 0.16
		draw_rect(Rect2(at - z / 2 + Vector2(3, 4), z), Color(0, 0, 0, 0.3))
		draw_rect(Rect2(at - z / 2, z), Color("f4ecd4") if not back else Color("d8e4c8") if CARDS[i][2] else Color("ecc8b8"))
		if small:
			middle(at + Vector2(0, 7), CARDS[i][3] if back else CARDS[i][0], fit(Kit.bold, CARDS[i][3] if back else CARDS[i][0], 19, 238), Color("2a2622"), Kit.bold)
			return
		middle(at + Vector2(0, -22), CARDS[i][0], fit(Kit.bold, CARDS[i][0], 25, 264), Color("2a2622"), Kit.bold)
		middle(at + Vector2(0, 34), "\"%s\"" % CARDS[i][1], 34, Color("a83a34"), Kit.bold)

	func _draw() -> void:
		frame("WHAT IT SAYS, AND WHAT IT IS", "Left if it's right. Right if it's too big" if gone <= 0.0 else "")
		var a := area.position + Vector2(24, 62)
		Solid.table(self, Rect2(a, Vector2(832, 346)), Color("74583e"))
		middle(a + Vector2(142, 34), "RIGHT TO THE INCH", 22, Color("d8e4c8"), Kit.bold)
		middle(a + Vector2(690, 34), "TOO BIG", 22, Color("ecc8b8"), Kit.bold)
		var c := [0, 0]
		for i in mini(n, CARDS.size()):
			var side := 0 if CARDS[i][2] else 1
			_card(a + Vector2([142, 690][side], 76 + c[side] * 54), i, true)
			c[side] += 1
		if n < CARDS.size(): _card(a + Vector2(416 + way * slide * 120.0, 175), n, false)
		draw_rect(Rect2(a + Vector2(0, 352), Vector2(832, 50)), Color("1c1f20"))
		middle(a + Vector2(416, 385), says, 24, UI.GREEN if gone > 0.0 else UI.TEXT, Kit.hand)


class Heels extends Mini:
	const TALL := 1.5 # so that he's 211 high, and eight sticks make it 248
	## Eight paint sticks have to go under the Sheriff's heels while the man's reading the top of his tape. Hold to slide, let go when he hums.
	enum Doing {UP, HUM, DOWN}
	const NEED := 1.0 # seconds a stick
	const COVER := ["\"Lace,\" I said. He hasn't GOT laces.", "I said I'd dropped a mint. He helped me look.", "I said it was a very nice step.", "I waved. He waved back."]
	var doing := Doing.UP
	var left := 2.6
	var in_ := 0.0 # how many sticks are under
	var on := false
	var looked := false
	var seen := 0.0
	var caught := 0
	var told := 0.0
	var gone := 0.0
	var kind := 1.0

	func helped() -> void: kind = 0.7
	func begin() -> void: if Settings.easy: kind = 0.75
	func hold() -> bool: return Input.is_action_pressed("g_use") or Input.is_action_pressed("g_right") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func step(dt: float) -> void:
		if ended: return
		if gone > 0.0:
			gone += dt
			if gone > 1.6: end(clampf(1.0 - caught * 0.2, 0.3, 1.0))
			return
		told = maxf(0.0, told - dt)
		if not robot: on = hold() and t > 0.5 and told <= 1.4
		left -= dt
		if left <= 0.0: _next()
		if on and doing != Doing.DOWN:
			var was := int(in_)
			in_ = minf(8.0, in_ + dt / NEED)
			if int(in_) > was: Sound.play("tick", -4.0, 0.9 + in_ * 0.05)
		seen = maxf(0.0, seen + (dt if on and doing == Doing.DOWN else -dt * 0.5))
		if seen > 0.22 / kind:
			seen = 0.0
			caught += 1
			told = 3.0
			in_ = floorf(in_)
			Sound.play("bonk", -8.0)
		if in_ >= 8.0:
			gone = 0.01
			Sound.play("good", -4.0)

	func _next() -> void:
		match doing:
			Doing.UP:
				doing = Doing.HUM
				left = 0.6 / kind
				Sound.play("hum", -10.0)
			Doing.HUM:
				doing = Doing.UP if looked and randf() < 0.25 else Doing.DOWN # he only fools him once he's seen him do it
				looked = true
				left = randf_range(0.8, 1.7)
			_:
				doing = Doing.UP
				left = randf_range(1.5, 3.0)

	func auto() -> void: on = doing == Doing.UP

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif not e.is_action("g_use") and not e.is_action("g_right"): return
		get_viewport().set_input_as_handled()

	var steps: Scenery
	var arm_: Node3D
	var was_ := Vector2.ZERO

	func _draw() -> void:
		frame("STAND UP STRAIGHT", "Hold %s to slide them under. Let go when he hums" % Controls.key("use") if gone <= 0.0 else "")
		var a := area.position + Vector2(24, 62)
		if steps == null: # the front of city hall
			steps = Scenery.new(self, Vector2(832, 346), 276)
			steps.open().wall(Color("c8c2b0"), 2).ground(Looker.ground(Color("b8b2a4"), 0.5), 13)
			for i in 5: steps.m.cyl(steps.wall_at(43 + i * 190, 276, 0.1), 0.3, 0.27, 4.2, Color("e4e0d2"), 0, 0, 14).box(steps.wall_at(43 + i * 190, 268, 0.12), Vector3(0.76, 0.2, 0.6), Color("d4cfc0"))
			for i in 2: steps.panel(Rect2(112 + i * 570, 90, 74, 120), Color("f0ece0")).panel(Rect2(118 + i * 570, 97, 62, 106), Color("5a7080"), 0, 0.05)
			arm_ = steps.put(Kit.show(Kit.Mesher.new().bar(Vector3.ZERO, Vector3(-3.0, 0, 0), 0.15, Color("a88a5c"), 15, 0, 10, 0.2).bar(Vector3(-0.02, 0, 0), Vector3(-0.12, 0, 0), 0.17, Color("8a6e46"), 15, 0, 10).ball(Vector3(0.1, 0, 0), Vector3(0.17, 0.13, 0.15), Color("e0b090")).ball(Vector3(0.24, 0.03, 0.05), Vector3(0.1, 0.05, 0.06), Color("e0b090")).done()), Vector3.ZERO)
		var hand := Vector2(236 + (fmod(in_, 1.0) * 60.0 if on else 0.0), 292 - in_ * 4.6) # and whose hand that is
		arm_.position = steps.over(hand.x, hand.y, 330) + Vector3(0, Scenery.HIGH, 0)
		arm_.rotation.z = atan2(326.0 - hand.y, hand.x - 14.0)
		if on or hand != was_: steps.again()
		was_ = hand
		steps.show(self, a)
		var rise := in_ * 4.6
		var f := a + Vector2(400, 300 - rise) # his heels
		for i in 8: # the ones that are in, and the one on its way
			var k := clampf(in_ - i, 0.0, 1.0)
			if k <= 0.0: continue
			draw_rect(Rect2(a + Vector2(lerpf(250, 366, k), 300 - (i + 1) * 4.6), Vector2(72, 4)), Color(["e8d8b0", "d8c498"][i % 2]))
		_sheriff(f)
		_tape(a + Vector2(560, 300), a.y + 300 - 248)
		draw_rect(Rect2(a + Vector2(620, 14), Vector2(196, 40)), Color("1c1f20"))
		middle(a + Vector2(718, 41), "%d of 8 sticks" % int(in_), 21, UI.AMBER, Kit.bold)
		draw_rect(Rect2(a + Vector2(0, 352), Vector2(832, 50)), Color("1c1f20"))
		middle(a + Vector2(416, 385), "\"Five foot eight.\"" if gone > 0.0 else COVER[(caught - 1) % 4] if told > 0.0 else ["He's reading the top.", "\"Hmmmm...\"", "He's looking down."][doing], 24, UI.GREEN if gone > 0.0 else [UI.TEXT, UI.AMBER, Color("ff8a78")][doing] if told <= 0.0 else UI.TEXT, Kit.hand)

	func _sheriff(f: Vector2) -> void: # his hat's off, for this
		Dolls.draw(self, Cast.look("Sheriff Buckley").merged({"hat": ""}, true), f, TALL, {"walk": 0.0, "nod": -0.05 if told > 1.0 else 0.0})

	func _tape(f: Vector2, line_: float) -> void:
		var down := doing == Doing.DOWN and gone <= 0.0
		draw_line(Vector2(f.x - 70, f.y), Vector2(f.x - 70, f.y - 262), Color("f0d860"), 9)
		draw_line(Vector2(f.x - 190, line_), Vector2(f.x - 60, line_), Color("c8402e"), 3)
		text(Vector2(f.x - 56, line_ + 6), "5' 8\"", 19, Color("a83a34"), Kit.bold)
		Dolls.draw(self, Dolls.stranger(Color("d8c060"), Color("e0b090"), Color("6a5a48"), "", Color("4a5a6a")).merged({"beard": "tache", "glasses": "26242a", "hair_style": "ring"}, true), f, 1.4, {"face": -1.0, "turn": 30.0, "gaze": Vector2(-0.25, 0.4 if down else -0.2), "walk": 0.0, "left": Vector2(f.x - 68, f.y - 34 if down else line_ + 16), "crouch": 0.35 if down else 0.0})


class StepBack extends Mini:
	## He's got his nose right up against it. Hold to step back, and see what it's the foot of.
	const LINES := ["\"WHOA.\"", "It's under the short leg.", "It dips in the middle. Who builds a bench with a dip?", "There's a rope on the back. It's been combed.", "Those aren't coat hooks.", "..."]
	const PATH := [[0.0, 556, 322, 5.2], [0.08, 556, 318, 4.6], [0.28, 470, 262, 2.4], [0.36, 470, 262, 2.4], [0.48, 390, 185, 1.9], [0.57, 390, 185, 1.9], [0.67, 236, 210, 1.9], [0.75, 236, 210, 1.9], [0.86, 632, 110, 1.9], [0.93, 632, 110, 1.9], [1.0, 416, 173, 1.0]] # how far back, where he's looking, and how close it is
	var k := 0.0 # how far back he is
	var on := false
	var gone := 0.0
	var room: Scenery

	func begin() -> void:
		room = Scenery.new(self, Vector2(832, 346), 330, {"tilt": 5.0, "dim": 0.9})
		room.m.box(Vector3(0, 4.0, -0.05), Vector3(30, 9.0, 0.1), Color("8a9a8c"), 1).box(Vector3(0, -0.05, 3.0), Vector3(30, 0.1, 6.4), Color("7e6046"), 1)
		for i in 12: room.panel(Rect2(-60 + i * 84, 10, 74, 120), Color("7a5a3c"), 1, 0.3).m.ball(room.wall_at(-23 + i * 84, 74, 0.34), Vector3.ONE * 0.07, Color("c8a858"))
		var w := Color("b07a48")
		var d := Color("8a5a32")
		var p := func(x: float, y: float, z: float) -> Vector3: return room.wall_at(x, y, z)
		for q: Array in [[250, 178, 216, 322, 0.5, d, 0.12], [530, 178, 536, 322, 0.5, d, 0.12], [286, 180, 268, 328, 1.4, w, 0.15], [540, 180, 556, 312, 1.4, w, 0.15]]: room.m.bar(p.call(q[0], q[1], q[4]), p.call(q[2], q[3], q[4]), q[6], q[5], 1, 0, 8, q[6] * 0.8)
		var at: Vector3 = p.call(556, 322, 1.4) # and what's under that one
		room.m.box(at, Vector3(0.7, 0.2, 0.3), Color("e0b868"), 1)
		for i in 3: room.m.box(at + Vector3(-0.26 + i * 0.28, 0.07, 0.152), Vector3(0.012, 0.07, 0.004), Color("4a3018"))
		var top := [[210, 157, 58], [250, 158, 50], [290, 163, 44], [340, 168, 34], [390, 171, 30], [436, 165, 36], [480, 162, 42], [520, 155, 54], [562, 149, 66]] # it sits lower in the middle
		for i in top.size() - 1:
			var q: Array = top[i]
			var e: Array = top[i + 1]
			room.m.bar(p.call(q[0], q[1], 0.95), p.call(e[0], e[1], 0.95), q[2] / 150.0, w, 1, 0, 12, e[2] / 150.0)
		room.m.ball(p.call(212, 157, 0.95), Vector3.ONE * 0.39, w, 1)
		room.m.bar(p.call(545, 146, 0.95), p.call(630, 60, 0.95), 0.36, w, 1, 0, 12, 0.28) # where the tools hang
		room.m.bar(p.call(624, 62, 0.95), p.call(698, 104, 0.95), 0.3, w, 1, 0, 12, 0.18).ball(p.call(628, 60, 0.95), Vector3.ONE * 0.31, w, 1)
		room.m.ball(p.call(702, 105, 0.95), Vector3.ONE * 0.18, Color("7a828a")).box(p.call(706, 104, 1.1), Vector3(0.07, 0.4, 0.2), Color("5a6268")) # a vise, for a nose
		room.m.ball(p.call(652, 64, 1.22), Vector3(0.07, 0.07, 0.04), Color("2a2018")) # a knot
		for q: float in [604.0, 628.0]: room.m.bar(p.call(q + 6, 46, 1.0), p.call(q + 6, 8, 1.0), 0.13, d, 1, 0, 7, 0.02)
		for i in 7: room.m.bar(p.call(212, 134, 0.95), p.call(160 + i * 5, 238 + (i % 3) * 9, 0.8 + i * 0.05), 0.035, Color("d8c090"), 15, 0, 5) # and a rope, for whatever that's for
		for q: Array in [[120, 0.3, "7a8a92"], [760, 0.3, "a85a48"]]: room.m.box(p.call(q[0], 300, 0.8), Vector3(1.1, 0.8, 0.7), Color(q[2]), 1)
		var words := Kit.label(Transform3D(Basis.IDENTITY, at + Vector3(0.02, -0.03, 0.156)), "WHOA", 0.12, Color("3a3430"))
		words.position.y += Scenery.HIGH
		room.view.add_child(words)

	func hold() -> bool: return Input.is_action_pressed("g_use") or Input.is_action_pressed("g_down") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func step(dt: float) -> void:
		if ended: return
		if gone > 0.0:
			gone += dt
			if gone > 2.6: end(1.0)
			return
		if not robot: on = hold() and t > 0.8
		if on: k = minf(1.0, k + dt / 9.0)
		if k >= 1.0:
			gone = 0.01
			Sound.play("clue")

	func auto() -> void: on = true

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif not e.is_action("g_use") and not e.is_action("g_down"): return
		get_viewport().set_input_as_handled()

	func line() -> String: return LINES[0 if k < 0.18 else 1 if k < 0.42 else 2 if k < 0.62 else 3 if k < 0.81 else 4 if k < 0.97 else 5]

	func _draw() -> void:
		frame("UNDER THE WORKBENCH", "Hold %s to step back" % Controls.key("use") if gone <= 0.0 else "")
		var i := 0
		while i < PATH.size() - 2 and k > PATH[i + 1][0]: i += 1
		var w := smoothstep(PATH[i][0], PATH[i + 1][0], k)
		var a := area.position + Vector2(24, 62)
		room.near(Vector2(PATH[i][1], PATH[i][2]).lerp(Vector2(PATH[i + 1][1], PATH[i + 1][2]), w), lerpf(PATH[i][3], PATH[i + 1][3], w))
		room.show(self, a)
		if gone > 0.0: draw_rect(Rect2(a, Vector2(832, 346)), Color("ffe8a8", 0.8 * minf(1.0, gone)), false, 8)
		draw_rect(Rect2(a + Vector2(0, 352), Vector2(832, 50)), Color("1c1f20"))
		middle(a + Vector2(416, 385), line(), 24, UI.GREEN if gone > 0.0 else UI.TEXT, Kit.hand)


# ================================================================ what it all looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_in_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_in_strip":
			m.box(Vector3(0, 1.0, 0), Vector3(0.2, 2.0, 0.02), Color("f6f0dc"), 0, 0.05)
			for i in 11: m.box(Vector3(-0.04, 0.17 + i * 0.17, 0.014), Vector3(0.1, 0.025, 0.01), Color("a83a34"), 0, 0.03)
			m.say(Vector3(0.02, 1.9, 0.02), Vector3.ZERO, "6 FT", 0.11, Color("a83a34"))
			if int(o.get("pen", 0)) == 1: m.say(Vector3(0.02, 1.76, 0.02), Vector3.ZERO, "6 FT", 0.1, Color("2a4a9a"), "hand")
		"sd_in_marks":
			m.box(Vector3(0, 1.05, 0.01), Vector3(0.14, 2.1, 0.02), Color("efe6d0"), 0, 0.03)
			for i in 9: m.box(Vector3(-0.01, 0.7 + i * 0.13, 0.025), Vector3(0.1, 0.012, 0.005), Color("4a4a58"))
		"sd_in_hoops":
			for q: Array in [[-1.1, 2.72, Color("7a6a5a"), Color("d8d0c0")], [1.1, 2.9, Color("4a5a78"), Color("f6f6fa")]]:
				var x: float = q[0]
				var y: float = q[1]
				m.cyl(Vector3(x, 0, -0.4), 0.06, 0.06, y + 0.4, q[2])
				m.box(Vector3(x, y + 0.24, -0.24), Vector3(1.1, 0.75, 0.05), q[3])
				m.box(Vector3(x, y + 0.12, -0.21), Vector3(0.45, 0.32, 0.01), Color("c8402e")).box(Vector3(x, y + 0.12, -0.205), Vector3(0.37, 0.24, 0.01), q[3])
				for i in 10: m.bar(Vector3(x, y, 0.06) + Vector3(cos(i * TAU / 10), 0, sin(i * TAU / 10)) * 0.23, Vector3(x, y, 0.06) + Vector3(cos((i + 1) * TAU / 10), 0, sin((i + 1) * TAU / 10)) * 0.23, 0.02, Color("e07a30"))
				for i in 8: m.bar(Vector3(x, y, 0.06) + Vector3(cos(i * TAU / 8), 0, sin(i * TAU / 8)) * 0.22, Vector3(x, y - 0.38, 0.06) + Vector3(cos(i * TAU / 8 + 0.3), 0, sin(i * TAU / 8 + 0.3)) * 0.13, 0.008, Color("f4f0e4"))
				m.box(Vector3(x, 1.25, -0.32), Vector3(0.5, 0.24, 0.03), q[3], 0, 0.03).say(Vector3(x, 1.25, -0.3), Vector3.ZERO, "10 FT", 0.17, Color("a83a34"))
		"sd_in_gate":
			for x: float in [-0.52, 0.52]: m.box(Vector3(x, 0.65, 0), Vector3(0.14, 1.3, 0.14), Color("e8e2d0")).soft(Vector3(x, 1.34, 0), Vector3(0.2, 0.09, 0.2), 0.03, Color("d8d0bc"))
			for s: float in [-1.0, 1.0]: for i in 5: m.box(Vector3(s * (0.72 + i * 0.22), 0.5, 0), Vector3(0.1, 0.9, 0.04), Color("e8e2d0"))
			for s: float in [-1.0, 1.0]: m.box(Vector3(s * 1.14, 0.7, -0.03), Vector3(1.1, 0.08, 0.03), Color("d8d0bc"))
			var hung := int(o.get("hung", 0)) == 1
			m.at(Vector3(0, 0, 0) if hung else Vector3(0.16, 0.02, 0.3), Vector3(0, 0, 0) if hung else Vector3(-13, 0, 5))
			for i in 5: m.box(Vector3(-0.36 + i * 0.18, 0.55, 0), Vector3(0.12, 0.95 + 0.06 * (2 - absi(i - 2)), 0.04), Color("5a8a5a"))
			for y: float in [0.25, 0.85]: m.box(Vector3(0, y, -0.03), Vector3(0.9 if hung else 1.02, 0.08, 0.03), Color("4a7a4c"))
			if hung: m.box(Vector3(0, 0.62, 0.04), Vector3(0.44, 0.2, 0.02), Color("f4ecd4"), 0, 0.03).say(Vector3(0, 0.62, 0.055), Vector3.ZERO, "LOCAL", 0.12, Color("3a5a3a"))
			m.at()
		"sd_in_master":
			m.box(Vector3(0, 2.0, 0.02), Vector3(0.98, 0.09, 0.02), Color("e0b868"))
			for i in 12: m.box(Vector3(-0.45 + i * 0.082, 1.975, 0.033), Vector3(0.008, 0.04, 0.004), Color("4a3018"))
			m.box(Vector3(0.485, 2.0, 0.031), Vector3(0.015, 0.09, 0.004), Color("f4e4c0"))
		"sd_in_bench": _bench(m, int(o.get("mane", 0)) == 1, int(o.get("bare", 0)) == 1)
		_: return false
	return true


## Four legs, a dip in the middle, somewhere to hang a coat. Nobody's ever asked.
static func _bench(m: Kit.Mesher, mane: bool, bare: bool) -> void:
	m.size = Vector3(1.5, 1.0, 0.5)
	var w := Color("a87444")
	var d := Color("8a5a32")
	for x: float in [-0.5, 0.42]: for z: float in [-0.16, 0.16]: m.bar(Vector3(x, 0.66, z), Vector3(x * 1.16, 0.0, z * 1.25), 0.05, d)
	m.box(Vector3(-0.48, 0.74, 0), Vector3(0.34, 0.2, 0.42), w, 1).box(Vector3(-0.05, 0.69, 0), Vector3(0.56, 0.16, 0.42), w, 1).box(Vector3(0.4, 0.75, 0), Vector3(0.36, 0.22, 0.42), w, 1)
	m.box(Vector3(0.49, 0.025, 0.2), Vector3(0.12, 0.05, 0.12), Color("e8c878"), 0, 0.03)
	m.at(Vector3(0.62, 1.0, 0), Vector3(0, 0, -38))
	m.box(Vector3.ZERO, Vector3(0.24, 0.52, 0.2), w, 1)
	m.at(Vector3(0.86, 1.2, 0), Vector3(0, 0, -24))
	m.box(Vector3.ZERO, Vector3(0.42, 0.2, 0.18), w, 1)
	m.at()
	m.box(Vector3(1.06, 1.1, 0), Vector3(0.1, 0.18, 0.24), Color("6a747c"))
	for z: float in [-0.07, 0.07]: m.bar(Vector3(0.7, 1.3, z), Vector3(0.66, 1.44, z), 0.028, d)
	for i in 5: m.bar(Vector3(-0.65, 0.78, 0), Vector3(-0.8 - (i % 2) * 0.04, 0.32 + (i % 3) * 0.05, -0.06 + i * 0.03), 0.018, Color("d8c090"))
	if not bare: # her coat's on it, and her tools, and nobody's looked twice
		m.at(Vector3(0.68, 1.08, 0), Vector3(0, 0, -30))
		m.soft(Vector3(0.02, 0.06, 0), Vector3(0.36, 0.56, 0.36), 0.1, Color("4a5a78")).soft(Vector3(0.05, -0.24, 0.12), Vector3(0.3, 0.34, 0.14), 0.05, Color("435270"))
		m.at()
		m.soft(Vector3(0.88, 1.2, 0), Vector3(0.36, 0.24, 0.3), 0.08, Color("4a5a78"))
		m.box(Vector3(-0.05, 0.88, 0.02), Vector3(0.44, 0.2, 0.24), Color("b8402e")).bar(Vector3(-0.2, 1.05, 0.02), Vector3(0.1, 1.05, 0.02), 0.015, Color("3a3a40"))
		m.cyl(Vector3(-0.46, 0.84, 0.05), 0.07, 0.07, 0.15, Color("a8b8bc")).cyl(Vector3(-0.42, 0.84, -0.12), 0.05, 0.05, 0.1, Color("d8b060"))
	if not mane: return
	for i in 7: m.ball(Vector3(0.42 + i * 0.045, 0.98 + i * 0.05, 0), Vector3(0.06, 0.07, 0.07), Color("c8503c"))
	m.box(Vector3(0.62, 0.86, 0.23), Vector3(0.44, 0.17, 0.02), Color("f4ecd4"), 0, 0.03).say(Vector3(0.62, 0.86, 0.245), Vector3.ZERO, "NOT A WORKBENCH", 0.05, Color("2a2622"))


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: inches, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	g.ui.black.color.a = 0.0
	g.ui.fade(0.0, 0.01)
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("something it needs isn't there")
		print("ROBOT nothing to measure")
		return
	var there := func(id: String, at: Vector3) -> void: # he can walk to it, and there's an arrow to it
		var a := p.nearest_free(at)
		if p.path(p.nearest_free(p.spots.porch), a).is_empty(): bad.call("he can't get to %s" % id)
		Sides.nip(g, a)
		if not p.things.has(id): bad.call("there's no %s" % id)
		elif p.things[id].at.distance_to(g.norb.position) > float(p.things[id].reach) + 0.7: bad.call("%s is out of reach, %.1f" % [id, p.things[id].at.distance_to(g.norb.position)])
		elif wants(id): # and he gets the button for it, whatever else is next to it
			for i in 90: if g.tied(): await g.get_tree().process_frame
			tick(g, 0.6)
			g.norb.rotation.y = atan2(p.things[id].at.x - g.norb.position.x, p.things[id].at.z - g.norb.position.z)
			g._about_was = [] # look at everything again
			g._reach()
			if g.near != id: bad.call("the button's for %s, not %s" % [g.near, id])
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	await there.call("sd_in_strip", Vector3(STRIP[0], 0, STRIP[1] + 0.7))
	await s.use("sd_in_strip")
	if not on("marks"): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	var go := func(k: String, id: String, at: Vector3) -> void: # everything he can do too early, and then what he's there for
		if step() != k: return bad.call("it's %s, not %s" % [step(), k])
		for j: String in ["sd_in_strip", "sd_in_marks", "sd_in_gate"]: if p.things.has(j) and j != id: await s.use(j)
		if step() != k: bad.call("it got past %s by itself" % k)
		await there.call(id, at)
		if note().hint == "" or not p.things.has(note().at) and k != "sort": bad.call("no arrow at %s: %s" % [k, note()])
		await s.use(id)
		if g.busy != 0: bad.call("he's stuck after %s" % k)
	await go.call("marks", "sd_in_marks", Vector3(MARKS[0] + 0.7, 0, MARKS[1]))
	await go.call("strip", "sd_in_strip", Vector3(STRIP[0], 0, STRIP[1] + 0.7))
	await go.call("west", "@Arnie", Vector3(-94.1, 0, -28.0))
	await go.call("west", "sd_in_hoops", Vector3(HOOPS[0], 0, HOOPS[1] + 1.4))
	if many() != 2: bad.call("he's measured %d of three" % many())
	G.hour = 23.0
	Sides.nip(g, p.spots.cv_field)
	if p.folk.has(JAN): bad.call("she's out at night")
	if not p.things.has(note().at): bad.call("nothing to point at by night")
	G.hour = 11.0
	await go.call("west", "@" + JAN, p.spots.cv_field + Vector3(1, 0, 0))
	if not has("sort"): bad.call("he never sorted it out")
	sub().erase("sort") # and if he'd shut the game in the middle of that
	for i in 8: tick(g, 0.6)
	while g.busy != 0: await g.wait(0.05)
	if not has("sort"): bad.call("he doesn't pick it up again")
	var c := garden(p)
	await go.call("gate", "@" + TAPE, Vector3(c.x + GATE[0] + 1.6, 0, c.y + GATE[1] + 1.4))
	await go.call("fire", "@" + GLAD, p.spots.cv_fire + Vector3(0, 0, 1))
	if p.folk.has(TAPE): bad.call("he's still at the gate")
	await go.call("court", "@" + DALE, p.spots.cv_court + Vector3(-0.5, 0, 1))
	await go.call("store", "@Birdie", Vector3(136.6, 0, 28.7))
	for id: String in ["sd_in_master", "sd_in_bench", "sd_in_gate"]: await s.use(id)
	await go.call("home", "sd_in_marks", Vector3(MARKS[0] + 0.7, 0, MARKS[1]))
	if not over(): return bad.call("it never ends")
	await there.call("@Birdie", Vector3(136.6, 0, 28.7))
	await s.use("@Birdie")
	if not has("named"): bad.call("she never told him the name")
	for id: String in ["sd_in_strip", "sd_in_marks", "sd_in_hoops", "sd_in_gate", "sd_in_master", "sd_in_bench"]:
		if p.things.has(id): await s.use(id)
		else: bad.call("%s is gone" % id)
	if got().size() != 12: bad.call("his page has %d lines" % got().size())
	_by_hand(bad)
	print("ROBOT six foot, all of them")
	G.extra.erase("sides")


## The small games, played by somebody careful, somebody careless and nobody.
static func _by_hand(bad: Callable) -> void:
	for how: String in ["up", "wide", "gate"]:
		var m := Measure.new({"how": how})
		m.area = Rect2(0, 0, 880, 540)
		m.begin()
		m.press()
		if m.gone > 0.0 or m.n > 0: bad.call("anywhere will do, %s" % how)
		for i in 2:
			m.at = m.mark + 1.0
			m.y = 4.0
			m.x = 3.0
			m.press()
		if m.gone <= 0.0: bad.call("he's on it, and it doesn't count, %s" % how)
		m.free()
	var t := Toss.new()
	for i in 12:
		t.sent = 0.05 if i < 4 else 0.9
		if t.n < 6 and t.n != 5: t._land()
	if t.n != 5: bad.call("the hoops never end")
	t.sent = 1.0
	if t.goes_in(): bad.call("he reached the new one")
	t.free()
	var q := Sort.new()
	q.put(false)
	if q.slide > 0.0 or q.slips != 1: bad.call("any heap will do")
	q.free()
	var h := Heels.new()
	h.robot = true
	h.on = true
	for i in 900: # never lets go
		if h.gone <= 0.0: h.step(0.033)
	if h.caught == 0: bad.call("nobody ever catches him")
	h.free()
